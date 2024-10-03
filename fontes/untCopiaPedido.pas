unit untCopiaPedido;

interface

uses SysUtils,Classes,Dialogs,generics.collections,SQLExpr,DBXCommon,Forms,Windows;


type TItem = class
  private
    Fidprd       :Integer;
    Fidestrutura :Integer;
    Fidpadrao    :Integer;
    Fnseqitem    :Integer;
    Fidextra     :Integer;
    Fvalororig   :Double;
    Fvalor       :Double;
    Fvalordesc   :Double;
    Fpercdesc    :Double;
    Fqtde        :Double;
    Fextpad      :String;

    procedure setIdprd(const value: Integer);
    procedure setIdestrutura(const value: Integer);
    procedure setIdpadrao(const value: Integer);
    procedure setIdextra(const value: Integer);
    procedure setValorOrig(const value: Double);
    procedure setValor(const value: Double);
    procedure setValorDesc(const value: Double);
    procedure setPercDesc(const value: Double);
    procedure setQtde(const value :Double);
    procedure setExtPad(const value :String);
    procedure setNseqitem(const value :Integer);

  public
    property IdPrd       :Integer read Fidprd write setIdprd;
    property IdEstrutura :Integer read Fidestrutura write setIdestrutura;
    property Idpadrao    :Integer read Fidpadrao write setIdPadrao;
    property IdExtra     :Integer read Fidextra write setIdExtra;
    property ValorOrig   :Double  read Fvalororig write setvalororig;
    property Valor       :Double  read Fvalor write setvalor;
    property ValorDesc   :Double  read Fvalordesc write setvalordesc;
    property PercDesc    :Double  read Fpercdesc write setpercdesc;
    property Qtde        :Double  read Fqtde write setqtde;
    property ExtPad      :String  read Fextpad write setextpad;
    property NseqItem    :Integer read Fnseqitem write setnseqitem;


end;

type
  TListaItens = TList<TItem>;


 function CopiaPedidoParcial (idmovorigem: integer;itens :TListaItens;status,statusOrigem:String;dtentrega :TDateTime): Integer;
 function CopiaPedidoStatus(idmovorigem, idmovorigempedido: integer; status,statusOrigem:String; ultimodesmembramento: boolean; btrans :Boolean = true;nummov :String = '';statuseng :String = ''): Integer;
 function CopiaItensPedido(idmovorigem: integer;nummovorigem:String; status,statusOrigem:String; DtEntrega: TDateTime; itens :TListaItens;nseqitens :String = ''): Integer;
 function CountPos(const subtext: string; Text: string): Integer;


 function  GeraSequencial(idmov :integer; tipo, numeromov: string): Integer;
 function  ExisteAcessorios (idmov:Integer;nseqitem :Integer = 0) :Boolean;
 procedure CalculaTotalPedido(idmov: Integer);
 procedure GravaRelacionamento(idmovorigem:Integer;idmovdestino:Integer);
 procedure RemoveItensPedido (idmov:Integer;itens :TListaItens);
 procedure AtualizaItensPedido (idmovorigem:Integer;idmov:Integer;itens :TListaItens; nummovorigem:String;nseqitens :String = ''; StatusOrigem: String = ''; sTipo: string = ''; nummovaux: String = '');
 function  VerificaItensConcluidos (idmov: Integer;nseqitem :Integer = 0; nseqsel :String = '') :Boolean;
 procedure AtualizaPedidoConcluido(idmov:Integer;idmovorigem:Integer;nummov:String;btrans :Boolean = true; StatusOrigem: String = ''; bEtapaFinalizada: Boolean = true);
 function  ValidaExclusao(cid: String): Boolean;
 function  VerificaMovAberto(idmov :Integer):Boolean;
 procedure GravaDescFichaTecnica(idmov :Integer);
 function  ItemDesmembrado (idmov :Integer; idseq :Integer):Boolean;
 function  ExisteEstoqueFicha(idmov: Integer):Boolean;
 function  ExisteFicha(idmov: Integer):Boolean;
 procedure BaixaEstoqueFicha(idficha,qtde:Integer);
 procedure RetornaEstoqueFicha(idficha,qtde:Integer);
 function  RetornaPedidoOriginal(NumMov: String): Integer;
 //procedure CriaReposicaoEstoque(idmov,idmovorigem: Integer);
 procedure AtualizaEstoqueFicha(idmov,idmovorig:Integer;nseqitem :Integer = 0 ;bEstorno :boolean = false);




implementation

uses untFuncoes,udmPrincipal, System.StrUtils, untCadPedido;

{ TCopiaPedido }


procedure CalculaTotalPedido(idmov: Integer);
var
  qAux :TSQLQuery;
  txt :String;
  ValorBruto,ValorIPI,
  ValorST,ValorLiquido :Double;
begin
    CriaQuery(qAux);

    qAux.SQL.Text := ' SELECT ISNULL( SUM(VALORTOTAL) ,0) VTOTAL, ISNULL( ROUND(SUM(VALORIPI),2) ,0) VTIPI, ISNULL( ISNULL(SUM(VALORST),0),0) VTST ' +
                     ' FROM CRMITEMMOVIMENTO WHERE IDMOV = ' + IntToStr(idmov);
    qAux.Open;

    ValorBruto := qAux.FieldByName('VTOTAL').AsFloat;
    ValorIPI   := qAux.FieldByName('VTIPI').AsFloat;

    if qAux.FieldByName('VTST').AsFloat > 0 then
      ValorST := qAux.FieldByName('VTST').AsFloat
    else
      ValorST := 0;

    ValorLiquido:= ValorBruto + ValorIPI + ValorST;

    qAux.Close;
    qAux.SQL.Text := ' UPDATE CRMMOVIMENTO SET VALORBRUTO = :VALORBRUTO, ' +
                     ' VALORIPI = :VALORIPI, VALORST = :VALORST, ' +
                     ' VALORLIQUIDO = :VALORLIQUIDO ' +
                     ' WHERE IDMOV = :IDMOV ' +
                     ' AND CODCOLIGADA = :CODCOLIGADA ';

    qAux.ParamByName('VALORBRUTO').AsFloat := ValorBruto;
    qAux.ParamByName('VALORIPI').AsFloat := ValorIPI;
    qAux.ParamByName('VALORST').AsFloat := ValorST;
    qAux.ParamByName('VALORLIQUIDO').AsFloat := ValorLiquido;
    qAux.ParamByName('IDMOV').AsInteger := idmov;
    qAux.ParamByName('CODCOLIGADA').AsInteger := fGetColigada;

    qAux.ExecSQL();
    FreeAndNil(qAux);
end;

function CalculaDesconto(nColigada, nIdMov, nSeqItem: integer;
  DescontoItem, DescontoGeral: Real): Real;

var
  qAux :TSQLQuery;
begin
  CriaQuery(qAux);

  with qAux do
  begin
    Close;
    SQL.Text := ' UPDATE crmPedItemAcess SET VALOR = ROUND((VALORORIGINAL * ' + FormataFloatSQL(1-DescontoItem/100) + ' * ' + FormataFloatSQL(1-DescontoGeral/100) + ' ) , 2) ' +
                   ' WHERE CODCOLIGADA = ' + IntToStr(nColigada) +
                   '   AND IDMOV = ' + IntToStr(nIDMOV) +
                   '   AND NSEQITEM = ' + IntToStr(nSeqItem);
    ExecSQL;

    Close;
    SQL.Text := ' UPDATE CRMESTRUVENDAPRODUTOS SET VALOR = ROUND((VALORORIGINAL * ' + FormataFloatSQL(1-DescontoItem/100) + ' * ' + FormataFloatSQL(1-DescontoGeral/100) + ' ) , 2) ' +
                   ' WHERE CODCOLIGADA = ' + IntToStr(nColigada) +
                   '   AND IDMOV = ' + IntToStr(nIDMOV) +
                   '   AND NSEQITMMOV = ' + IntToStr(nSeqItem);
    ExecSQL;

    Close;
    SQL.Text := ' UPDATE crmPedItemAcess2 SET VALOR = ROUND((VALORORIGINAL * ' + FormataFloatSQL(1-DescontoItem/100) + ' * ' + FormataFloatSQL(1-DescontoGeral/100) + ' ), 2) ' +
                   ' WHERE CODCOLIGADA = ' + IntToStr(nColigada) +
                   '   AND IDMOV = ' + IntToStr(nIDMOV) +
                   '   AND NSEQITEM = ' + IntToStr(nSeqItem);
    ExecSQL;

    Close;
    SQL.Text := ' UPDATE crmPedItemAcessBARRAMENTOS SET VALOR = ROUND((VALORORIGINAL * ' + FormataFloatSQL(1-DescontoItem/100) + ' * ' + FormataFloatSQL(1-DescontoGeral/100) + ' ), 2) ' +
                   ' WHERE CODCOLIGADA = ' + IntToStr(nColigada) +
                   '   AND IDMOV = ' + IntToStr(nIDMOV) +
                   '   AND NSEQITEM = ' + IntToStr(nSeqItem);
    ExecSQL;

    Close;
    SQL.Text := ' SELECT SUM(ISNULL(TOTAL,0)) PRECOLIQUIDO FROM ( ' +

                   ' SELECT (VALOR * QTDE) TOTAL from CRMESTRUVENDAPRODUTOS ' +
                   ' WHERE codcoligada = ' + IntToStr(nColigada) +
                   '   and idmov = ' + IntToStr(nIdMov) +
                   '   and NSEQITMMOV = ' + IntToStr(nSeqItem) +

                   ' UNION ALL ' +

                   ' SELECT (VALOR * qtde) TOTAL from crmPedItemAcess2 ' +
                   ' WHERE codcoligada = ' + IntToStr(nColigada) +
                   '   and idmov = ' + IntToStr(nIdMov) +
                   '   and nseqitem = ' + IntToStr(nSeqItem) +

                   ' UNION ALL ' +

                   ' SELECT (VALOR*QTDE) TOTAL from crmPedItemAcessBARRAMENTOS ' +
                   ' WHERE codcoligada = ' + IntToStr(nColigada) +
                   '   and idmov = ' + IntToStr(nIdMov) +
                   '   and nseqitem = ' + IntToStr(nSeqItem) +

                   ' ) TABELA ';
    Open;

    Result := FieldByName('PRECOLIQUIDO').AsFloat;
    FreeAndNil(qAux);
  end;
end;

procedure GravaDescFichaTecnica(idmov :Integer);
var
  qAux,qAux2 :TSQLQuery;
  iditem,idprd,txt :string;
  iditmseq: integer;
begin
  CriaQuery(qAux);
  CriaQuery(qAux2);

   //Item do Movimento

  qAux.SQL.Text :=   ' SELECT NSEQITEM,IDPRD FROM CRMITEMMOVIMENTO I (NOLOCK)  '    +
                     ' LEFT JOIN CRMITMFICHATECNICADESC (NOLOCK) D ON D.IDMOV = I.IDMOV '    +
                     ' AND D.IDITEM = I.NSEQITEM   '     +
                     ' WHERE I.IDMOV = ' + IntToStr(idmov) +
                     ' AND D.IDFICHATECNICA IS NULL   ' ;

  qAux.Open;

  while not qAux.Eof do
  begin
        iditem  :=  qAux.FieldByName('NSEQITEM').AsString;
        idprd :=  qAux.FieldByName('IDPRD').AsString;


        qAux2.Close;
        qAux2.SQL.Text := ' SELECT DISTINCT I.CODCOLIGADA,I.IDFICHATECNICA, I.QTDE,F.DESCRICAO,F.ACABAMENTO,    ' +
                          ' F.CHAPA,F.DESENHO,F.DIMENSAO, F.MATERIAL, F.PROCESSO FROM CRMITMFICHATECNICA (NOLOCK) I              ' +
                          ' INNER JOIN CRMFICHATECNICA (NOLOCK) F ON F.IDFICHATECNICA = I.IDFICHATECNICA ' +
                          ' AND I.IDPRD = ' +  idprd;

        qAux2.Open;

        while not qAux2.Eof do
        begin
          txt := 'INSERT INTO [dbo].[CRMITMFICHATECNICADESC]  ' +
                 '([CODCOLIGADA]                              ' +
                 ',[IDFICHATECNICA]                           ' +
                 ',[IDMOV]                                    ' +
                 ',[TIPO]                                     ' +
                 ',[IDITEM]                                   ' +
                 ',[DESCRICAO]                                ' +
                 ',[ACABAMENTO]                               ' +
                 ',[CHAPA]                                    ' +
                 ',[DESENHO]                                  ' +
                 ',[DIMENSAO]                                 ' +
                 ',[MATERIAL]                                 ' +
                 ',[PROCESSO]                                 ' +
                 ',[QTDE])                                    ' +
                 ' VALUES                                     ' +
                 '( ' + qAux2.FieldByName('CODCOLIGADA').AsString                     + ',' +
                        qAux2.FieldByName('IDFICHATECNICA').AsString                  + ',' +
                        IntToStr(idmov)                                               + ',' +
                        '''I'','                                                      +
                        iditem                                                        + ',' +
                        QuotedStr(qAux2.FieldByName('DESCRICAO').AsString)            + ',' +
                        QuotedStr(qAux2.FieldByName('ACABAMENTO').AsString)           + ',' +
                        FormataFloatSQL(qAux2.FieldByName('CHAPA').AsFloat)           + ',' +
                        QuotedStr(qAux2.FieldByName('DESENHO').AsString  )            + ',' +
                        QuotedStr(qAux2.FieldByName('DIMENSAO').AsString )            + ',' +
                        QuotedStr(qAux2.FieldByName('MATERIAL').AsString )            + ',' +
                        QuotedStr(qAux2.FieldByName('PROCESSO').AsString )            + ',' +
                        FormataFloatSQL(qAux2.FieldByName('QTDE').AsFloat )

                              + ') SET NOCOUNT ON' ;
            pExec(txt);

          qAux2.Next;
        end;

      qAux.Next;
  end;

  qAux.SQL.Clear;
  qAux.Close;
  qAux2.SQL.Clear;
  qAux2.Close;



   //ITENS PADROES
  qAux.SQL.Text :=   ' SELECT ID,IDPRD FROM CRMESTRUVENDAPRODUTOS I (NOLOCK)  '    +
                     ' LEFT JOIN CRMITMFICHATECNICADESC (NOLOCK) D ON D.IDMOV = I.IDMOV '    +
                     ' AND D.IDITEM = I.ID   '     +
                     ' WHERE I.IDMOV = ' + IntToStr(idmov) +
                     ' AND D.IDFICHATECNICA IS NULL   ' ;

  qAux.Open;

  while not qAux.Eof do
  begin
        iditem  :=  qAux.FieldByName('ID').AsString;
        idprd :=  qAux.FieldByName('IDPRD').AsString;


        qAux2.Close;
        qAux2.SQL.Text := ' SELECT I.CODCOLIGADA,I.IDFICHATECNICA, I.QTDE,F.DESCRICAO,F.ACABAMENTO,    ' +
                          ' F.CHAPA,F.DESENHO,F.DIMENSAO, F.MATERIAL, F.PROCESSO FROM CRMITMFICHATECNICA (NOLOCK) I              ' +
                          ' INNER JOIN CRMFICHATECNICA (NOLOCK) F ON F.IDFICHATECNICA = I.IDFICHATECNICA ' +
                          ' AND I.IDPRD = ' +  idprd;

        qAux2.Open;

        while not qAux2.Eof do
        begin
          txt := 'INSERT INTO [dbo].[CRMITMFICHATECNICADESC]  ' +
                 '([CODCOLIGADA]                              ' +
                 ',[IDFICHATECNICA]                           ' +
                 ',[IDMOV]                                    ' +
                 ',[TIPO]                                     ' +
                 ',[IDITEM]                                   ' +
                 ',[DESCRICAO]                                ' +
                 ',[ACABAMENTO]                               ' +
                 ',[CHAPA]                                    ' +
                 ',[DESENHO]                                  ' +
                 ',[DIMENSAO]                                 ' +
                 ',[MATERIAL]                                 ' +
                 ',[PROCESSO]                                 ' +
                 ',[QTDE])                                    ' +
                 ' VALUES                                     ' +
                 '( ' + qAux2.FieldByName('CODCOLIGADA').AsString                + ',' +
                        qAux2.FieldByName('IDFICHATECNICA').AsString             + ',' +
                        IntToStr(idmov)                                          + ',' +
                        '''P'','                                                      +
                        iditem                                                    + ',' +
                        QuotedStr(qAux2.FieldByName('DESCRICAO').AsString)        + ',' +
                        QuotedStr(qAux2.FieldByName('ACABAMENTO').AsString)       + ',' +
                        FormataFloatSQL(qAux2.FieldByName('CHAPA').AsFloat)       + ',' +
                        QuotedStr(qAux2.FieldByName('DESENHO').AsString  )        + ',' +
                        QuotedStr(qAux2.FieldByName('DIMENSAO').AsString  )        + ',' +
                        QuotedStr(qAux2.FieldByName('MATERIAL').AsString  )        + ',' +
                        QuotedStr(qAux2.FieldByName('PROCESSO').AsString )        + ',' +
                        FormataFloatSQL(qAux2.FieldByName('QTDE').AsFloat )
                            + ') SET NOCOUNT ON' ;
            pExec(txt);

          qAux2.Next;
        end;

      qAux.Next;
  end;

  qAux.SQL.Clear;
  qAux.Close;
  qAux2.SQL.Clear;
  qAux2.Close;


   //ITENS EXTRAS
  qAux.SQL.Text :=   ' SELECT ID,IDPRD,COPIADO FROM CRMPEDITEMACESS2 I (NOLOCK)  '    +
                     ' LEFT JOIN CRMITMFICHATECNICADESC (NOLOCK) D ON D.IDMOV = I.IDMOV AND D.IDITEM = I.ID   '     +
                     ' WHERE I.IDMOV = ' + IntToStr(idmov) +
                     ' AND D.IDFICHATECNICA IS NULL   ' +
                     ' AND I.IDPRD IS NOT NULL ';
  qAux.Open;

  while not qAux.Eof do
  begin
        iditem  :=  qAux.FieldByName('ID').AsString;
        idprd :=  qAux.FieldByName('IDPRD').AsString;

        if (qAux.FieldByName('COPIADO').AsInteger = 0) then
        begin
          txt :=
            'SELECT I.CODCOLIGADA,I.IDFICHATECNICA,I.IDITMSEQ,F.DESCRICAO,F.ACABAMENTO,F.CHAPA,F.DESENHO,F.DIMENSAO,F.MATERIAL, F.PROCESSO, I.QTDE, I.DATACRIACAO, I.USUARIOCRIACAO, I.DATAALTERACAO, I.USUARIOALTERACAO ' +
            '   FROM CRMITMFICHATECNICA (NOLOCK) I ' +
            '     INNER JOIN CRMFICHATECNICA (NOLOCK) F ON F.IDFICHATECNICA = I.IDFICHATECNICA AND I.IDPRD = ' +  idprd +
            ' WHERE F.ITEMCOMUM = 1';
        end
        else
        begin
          txt :=
            'SELECT DISTINCT I.CODCOLIGADA,I.IDFICHATECNICA,Z.IDITMSEQ,F.DESCRICAO,F.ACABAMENTO,F.CHAPA,F.DESENHO,F.DIMENSAO, F.MATERIAL, F.PROCESSO, Z.QTDE , Z.DATACRIACAO, Z.USUARIOCRIACAO, Z.DATAALTERACAO, Z.USUARIOALTERACAO ' +
            '   FROM CRMITMFICHATECNICADESC (NOLOCK) I ' +
            '     INNER JOIN CRMITMFICHATECNICA Z ON Z.CODCOLIGADA = I.CODCOLIGADA AND Z.IDFICHATECNICA = I.IDFICHATECNICA AND Z.IDPRD = ' + idprd +
            '     INNER JOIN CRMFICHATECNICA (NOLOCK) F ON F.IDFICHATECNICA = I.IDFICHATECNICA ' +
            'WHERE I.IDMOV = ' + IntToStr(idmov) + ' AND I.TIPO = ''E''';
        end;

        qAux2.Close;
        qAux2.SQL.Text := txt;
        qAux2.Open;

        while not qAux2.Eof do
        begin
          txt := 'INSERT INTO [dbo].[CRMITMFICHATECNICADESC]  ' +
                 '([CODCOLIGADA]                              ' +
                 ',[IDFICHATECNICA]                           ' +
                 ',[IDMOV]                                    ' +
                 ',[TIPO]                                     ' +
                 ',[IDITEM]                                   ' +
                 ',[DESCRICAO]                                ' +
                 ',[ACABAMENTO]                               ' +
                 ',[CHAPA]                                    ' +
                 ',[MATERIAL]                                 ' +
                 ',[PROCESSO]                                 ' +
                 ',[QTDE]                                     ' +
                 ',[DESENHO], IDITMSEQ                        ' +
                 ',[DIMENSAO], INCLUSAOPC)                    ' +
                 ' VALUES                                     ' +
                 '( ' + qAux2.FieldByName('CODCOLIGADA').AsString                + ',' +
                        qAux2.FieldByName('IDFICHATECNICA').AsString             + ',' +
                        IntToStr(idmov)                                          + ',' +
                        '''E'','                                                      +
                        iditem                                                   + ',' +
                        QuotedStr(qAux2.FieldByName('DESCRICAO').AsString)       + ',' +
                        QuotedStr(qAux2.FieldByName('ACABAMENTO').AsString)      + ',' +
                        FormataFloatSQL(qAux2.FieldByName('CHAPA').AsFloat)      + ',' +
                        QuotedStr(qAux2.FieldByName('MATERIAL').AsString)      + ',' +
                        QuotedStr(qAux2.FieldByName('PROCESSO').AsString)      + ',' +
                        FormataFloatSQL(qAux2.FieldByName('QTDE').AsFloat )    + ',' +
                        QuotedStr(qAux2.FieldByName('DESENHO').AsString)         + ',' +
                        IntToStr(qAux2.FieldByName('IDITMSEQ').AsInteger)        + ',' +
                        QuotedStr(qAux2.FieldByName('DIMENSAO').AsString )       + ',2) SET NOCOUNT ON ' ;
            pExec(txt);

            iditmseq := GeraCodigo('CRMITMFICHATECNICA', 'Z', 1);

            txt := 'INSERT INTO [dbo].[CRMITMFICHATECNICA]  ' +
                 '([CODCOLIGADA]                              ' +
                 ',[IDITMSEQ]                                 ' +
                 ',[IDFICHATECNICA]                           ' +
                 ',[QTDE]                                     ' +
                 ',[IDMOV]                                    ' +

                 ',[DATACRIACAO]                                    ' +
                 ',[USUARIOCRIACAO]                                    ' +
                 ',[DATAALTERACAO]                                    ' +
                 ',[USUARIOALTERACAO]                                    ' +

                 ',[IDEXTRA])                                 ' +
                 ' VALUES                                     ' +
                 '( ' + qAux2.FieldByName('CODCOLIGADA').AsString                + ',' +
                        IntToStr(iditmseq)                                       + ',' +
                        qAux2.FieldByName('IDFICHATECNICA').AsString             + ',' +
                        StringReplace(qAux2.FieldByName('QTDE').AsString,',','.', [rfReplaceAll,rfIgnoreCase])+ ', ' +
                        IntToStr(idmov)                                          + ',' +

                                     QuotedStr(FormatDateTime('YYYY-MM-DD HH:NN:SS', qAux2.FieldByName('DATACRIACAO').AsDateTime)) + ',' +
                                     QuotedStr(qAux2.FieldByName('USUARIOCRIACAO').AsString) + ',' +
                                     QuotedStr(FormatDateTime('YYYY-MM-DD HH:NN:SS', qAux2.FieldByName('DATAALTERACAO').AsDateTime)) + ',' +
                                     QuotedStr(qAux2.FieldByName('USUARIOALTERACAO').AsString) + ',' +

                        iditem                                                   + ') SET NOCOUNT ON ' ;
            pExec(txt);

          qAux2.Next;
        end;

      qAux.Next;
  end;

  FreeAndNil(qAux);
  FreeAndNil(qAux2);

end;


procedure CalculaItens(idmov:Integer);
var vlAux, vlAliquota, vlTotal, vlLiquido : Real;
    vlIPI, bcIPI, vlAliqIPI, vValorUnitarioDesconto : Real;
    vlICMS, bcICMS, vlAliqICMS : Real;
    vlICMSub, bcICMSSub : Real;
    ValorUnitario,ValorTotal,
    BaseIPI,ValorIPI,BaseICMS,
    ValorICMS,BaseST,ValorST : Double;
    qAux,qAux2 :TSQLQuery;
begin
    CriaQuery(qAux);
    CriaQuery(qAux2);

    qAux.SQL.Text := ' SELECT I.CODCOLIGADA,VALORMANUAL,PERCENTUALDESCONTO,VALORUNITORIGINAL,' +
                     ' I.NSEQITEM,VALORUNITARIO,VALORTOTAL,QUANTIDADE,ALIQUOTAIPI,BASEIPI,' +
                     ' I.VALORIPI,ALIQUOTAICMS,BASEICMS,VALORICMS,BASEST,I.VALORST,I.ALIQUOTAST,' +
                     ' M.IDNAT,M.DESCONTO FROM CRMITEMMOVIMENTO I ' +
                     ' INNER JOIN CRMMOVIMENTO M ON M.IDMOV = I.IDMOV ' +
                     ' AND M.CODCOLIGADA = I.CODCOLIGADA' +
                     ' AND I.IDMOV = ' + IntToStr(idmov);

     qAux.Open;

     while not qAux.Eof do
     begin
       if (qAux.FieldByName('VALORMANUAL').AsString = 'N') then
          vValorUnitarioDesconto := CalculaDesconto(qAux.FieldByName('CODCOLIGADA').AsInteger,
                                                             idmov,
                                                             qAux.FieldByName('NSEQITEM').AsInteger,
                                                             qAux.FieldByName('PERCENTUALDESCONTO').AsFloat,
                                                             qAux.FieldByName('DESCONTO').AsFloat)
       else
          vValorUnitarioDesconto := qAux.FieldByName('VALORUNITARIO').AsFloat;

       ValorUnitario := vValorUnitarioDesconto;
       ValorTotal := qAux.FieldByName('QUANTIDADE').AsFloat * vValorUnitarioDesconto;


       //IPI
       bcIPI := qAux.FieldByName('QUANTIDADE').AsFloat * qAux.FieldByName('VALORUNITARIO').AsFloat;
       vlIPI := ( bcIPI * qAux.FieldByName('ALIQUOTAIPI').AsFloat ) / 100 ;

       BaseIPI := bcIPI;
       ValorIPI := vlIPI;

       //ICMS
       bcICMS := qAux.FieldByName('QUANTIDADE').AsFloat * qAux.FieldByName('VALORUNITARIO').AsFloat;
       vlICMS := TBRound( TBRound(( bcICMS * qAux.FieldByName('ALIQUOTAICMS').AsFloat ),2) / 100,2 );

       BaseICMS := bcICMS;
       ValorICMS:= vlICMS;

       //ICMS SUBST
       with qAux2 do
       begin
         Close;
         SQL.Text :=    ' SELECT FATORSUBST, FATORICMS ' +
                        ' FROM DNATUREZA (NOLOCK) ' +
                        ' WHERE IDNAT = ' + IntToStr( qAux.FieldByName('IDNAT').AsInteger ) +
                        ' AND CODCOLIGADA = ' + IntToStr( fGetColigada ) +
                        ' AND FATORSUBST > 0 ';
         Open;

         if not IsEmpty then
         begin
           bcICMSSub := TBRound( ( ( TBRound(qAux.FieldByName('VALORTOTAL').AsFloat,2) +
           TBRound(vlIPI,2) ) * ( FieldByName('FATORSUBST').AsFloat / 100 ) ) +
           ( TBRound(qAux.FieldByName('VALORTOTAL').AsFloat,2) + TBRound(vlIPI,2) ) ,2 );

           vlICMSub := TBRound( (bcICMSSub * qAux.FieldByName('ALIQUOTAST').AsFloat) / 100, 2 );

           BaseST := bcICMSSub;
           ValorST := vlICMSub - vlICMS;
         end
         else
          begin
            BaseST := 0;
            ValorST := 0;
          end;

          // Atualiza o Item do Movimento
          Close;
          SQL.Text :=   ' UPDATE CRMITEMMOVIMENTO             ' +
                        ' SET VALORUNITARIO = :VALORUNITARIO, ' +
                        ' VALORTOTAL = :VALORTOTAL,           ' +
                        ' BASEIPI = :BASEIPI,                 ' +
                        ' VALORIPI = :VALORIPI,               ' +
                        ' BASEICMS = :BASEICMS,               ' +
                        ' VALORICMS = :VALORICMS,             ' +
                        ' BASEST = :BASEST,                   ' +
                        ' VALORST = :VALORST                  ' +
                        ' WHERE IDMOV = :IDMOV                ' +
                        ' AND NSEQITEM = :NSEQITEM            ' +
                        ' AND CODCOLIGADA = :CODCOLIGADA      ' ;

          ParamByName('VALORUNITARIO').AsFloat := ValorUnitario;
          ParamByName('VALORTOTAL').AsFloat := ValorTotal;
          ParamByName('BASEIPI').AsFloat := BaseIPI;
          ParamByName('VALORIPI').AsFloat := ValorIPI;
          ParamByName('BASEICMS').AsFloat := BaseICMS;
          ParamByName('VALORICMS').AsFloat := ValorICMS;
          ParamByName('BASEST').AsFloat := BaseST;
          ParamByName('VALORST').AsFloat := ValorST;
          ParamByName('IDMOV').AsFloat := idmov;
          ParamByName('NSEQITEM').AsFloat := qAux.FieldByName('NSEQITEM').AsInteger;
          ParamByName('CODCOLIGADA').AsFloat := qAux.FieldByName('CODCOLIGADA').AsInteger;

          ExecSQL;
       end;
       qAux.next;
     end;

     FreeAndNil(qAux);
     FreeAndNil(qAux2);
end;


procedure GravaRelacionamento(idmovorigem:Integer;idmovdestino:Integer);
var
  txt:String;
begin
  txt := ' INSERT INTO CRMMOVRELAC (CODCOLORIGEM,IDMOVORIGEM,CODCOLDESTINO,IDMOVDESTINO) ' +
         ' VALUES (' + IntToStr(fGetColigada) + ',' + IntToStr(idmovorigem) + ',' +
           IntToStr(fGetColigada) + ',' + IntToStr(idmovdestino) + ')';

  pExec(txt);
end;


procedure RemoveItensPedido (idmov:Integer;itens :TListaItens);
var
  i:Integer;
  txt: String;
begin
  for i := 0 to itens.Count -1 do
  begin
      if itens.Items[i].ExtPad = 'P' then
      begin
        txt :=   ' DELETE FROM CRMESTRUVENDAPRODUTOS '+
                 ' WHERE CODCOLIGADA = ' + IntToStr(fGetColigada) +
                 ' AND ID = ' + IntToStr(itens.Items[i].IdEstrutura);
        pExec(txt);

        txt :=  ' DELETE FROM CRMPEDITEMACESS '+
                ' WHERE CODCOLIGADA = ' + IntToStr(fGetColigada) +
                ' AND ID = ' + IntToStr(itens.Items[i].Idpadrao);
        pExec(txt);
      end
      else
      begin
        txt :=   ' DELETE FROM CRMPEDITEMACESS2 '+
                 ' WHERE CODCOLIGADA = ' + IntToStr(fGetColigada) +
                 ' AND ID = ' + IntToStr(itens.Items[i].IdExtra);
        pExec(txt);
      end;
  end;
  CalculaItens(idmov);
  CalculaTotalPedido(idmov);
end;

procedure AtualizaItensPedido (idmovorigem:Integer;idmov:Integer;itens :TListaItens;nummovorigem: String;nseqitens :String = '';
                               StatusOrigem: String = ''; sTipo: string = ''; nummovaux: String = '');
var
  i,iIDMOVORIGEM:Integer;
  txt,StatusEng,sSql,sNUMEROMOV: String;
  qAux: TSQLQuery;
begin
  if (itens <> nil) then
  begin
    for i := 0 to itens.Count -1 do
    begin
        if itens.Items[i].ExtPad = 'P' then
        begin
          txt :=   ' UPDATE CRMPEDITEMACESS SET ENVIADO = 1 '+
                   ' WHERE CODCOLIGADA = ' + IntToStr(fGetColigada) +
                   ' AND ID = ' + IntToStr(itens.Items[i].Idpadrao) +
                   ' AND ENVIADO <> 3';
          pExec(txt);
        end
        else
        begin
          txt :=   ' UPDATE CRMPEDITEMACESS2 SET ENVIADO = 1 '+
                   ' WHERE CODCOLIGADA = ' + IntToStr(fGetColigada) +
                   ' AND ID = ' + IntToStr(itens.Items[i].IdExtra) +
                   ' AND ENVIADO <> 3';
          pExec(txt);
        end;
    end;
  end;

  CriaQuery(qAux);

 // if (nseqitens = '') then
 // begin
    // Verifica os Itens do movimento se ja tiveram seus acessorios baixados.
    qAux.SQL.Text := ' SELECT DISTINCT(NSEQITEM) FROM CRMITEMMOVIMENTO (NOLOCK) ' +
                     ' WHERE IDMOV = ' + IntToStr(idmovorigem) +
                     ' AND CODCOLIGADA = ' + IntToStr(fGetColigada);

    qAux.Open;

    while not qAux.Eof do
    begin
      if VerificaItensConcluidos(idmovorigem,qAux.Fields[0].AsInteger,nseqitens) then
      begin
        txt := ' UPDATE CRMITEMMOVIMENTO SET ENVIADO = 1 ' +
               ' WHERE IDMOV = ' + IntToStr(idmovorigem) +
               ' AND CODCOLIGADA = ' + IntToStr(fGetColigada) +
               ' AND NSEQITEM = ' +  qAux.Fields[0].AsString +
               ' AND ENVIADO <> 3';

        pExec(txt);
      end;
      qAux.Next;
    end;



 // end
 { else
  begin
     txt := ' UPDATE CRMITEMMOVIMENTO SET ENVIADO = 1 ' +
            ' WHERE IDMOV = ' + IntToStr(idmovorigem) +
            ' AND CODCOLIGADA = ' + IntToStr(fGetColigada) +
            ' AND NSEQITEM in (' +  nseqitens + ')';

     pExec(txt);
  end;      }



  // Verifica os STATUS de acordo com o tanto de redebimentos.
  if (VerificaItensConcluidos(idmovorigem,0)) then
  begin
    StatusEng := 'Concluído';

    qAux.Close;
    qAux.SQL.Text := 'SELECT isnull(ULTIMODESMEMBRAMENTO, 0) ULTIMODESMEMBRAMENTO, STATUS FROM CRMMOVIMENTO (NOLOCK) WHERE IDMOV = ' + IntToStr(idmovorigem);
    qAux.Open;
    if (qAux.FieldByName('ULTIMODESMEMBRAMENTO').AsInteger = 0) AND (qAux.FieldByName('STATUS').AsString <> 'Engenharia') then
    begin
      sSql := ' UPDATE CRMMOVIMENTO SET NUMEROMOV = ' + QuotedStr(nummovorigem) +
         ' WHERE CODCOLIGADA = ' + IntToStr(fGetColigada) +
         ' AND IDMOV = ' + IntToStr(idmov);
    end
    else
    begin
      sSql := ' UPDATE CRMMOVIMENTO SET NUMEROMOV = ' + QuotedStr(nummovorigem) + ', ULTIMODESMEMBRAMENTO = 1 ' +
         ' WHERE CODCOLIGADA = ' + IntToStr(fGetColigada) +
         ' AND IDMOV = ' + IntToStr(idmov);
    end;

    pExec(sSql);
  end
  else
  begin
    if sTipo = 'P' then
    begin
      qAux.Close;
      qAux.SQL.Text := 'SELECT NUMEROMOV FROM CRMMOVIMENTO (NOLOCK) WHERE IDMOV = ' + IntToStr(idmov);
      qAux.Open;
      sNUMEROMOV := qAux.FieldByName('NUMEROMOV').AsString;
      iIDMOVORIGEM := RetornaPedidoOriginal(sNUMEROMOV);

      sSql := 'UPDATE CRMMOVIMENTOCOMPOSICAO SET SEQUENCIAL = SEQUENCIAL + 1 WHERE CODCOLIGADA = 1 AND IDMOV = ' + IntToStr(iIDMOVORIGEM) + ' AND TIPO = ' + quotedStr(sTipo);
      pExec(sSql);
    end
    else
    begin
      sSql := 'UPDATE CRMMOVIMENTOCOMPOSICAO SET SEQUENCIAL = SEQUENCIAL + 1 WHERE CODCOLIGADA = 1 AND NUMEROMOV = ' + quotedStr(nummovaux) + ' AND TIPO = ' + quotedStr(sTipo);
      pExec(sSql);
    end;

    if (itens = nil) and (nseqitens <> '') then
      StatusEng := 'Executando'
    else
    begin
      qAux.Close;
      qAux.SQL.Text := ' SELECT IDMOV FROM CRMPEDITEMACESS (NOLOCK) ' +
                       ' WHERE CODCOLIGADA = ' + IntToStr(fgetColigada) +
                       ' AND IDMOV = ' + IntToStr(idmovorigem) +
                       ' AND ENVIADO = 1 ';

      qAux.Open;

      if not qAux.IsEmpty then
//        StatusEng := 'Executando'
        StatusEng := 'Aguardando'
      else
      begin
        qAux.Close;
        qAux.SQL.Text := ' SELECT IDMOV FROM CRMPEDITEMACESS2 (NOLOCK) ' +
                         ' WHERE CODCOLIGADA = ' + IntToStr(fgetColigada) +
                         ' AND IDMOV = ' + IntToStr(idmovorigem) +
                         ' AND ENVIADO = 1 ';

        qAux.Open;

        if not qAux.IsEmpty then
//          StatusEng := 'Executando'
          StatusEng := 'Aguardando'
      end;
    end;
  end;

  //if (StatusEng = 'Concluído') and (StatusOrigem <> 'Expedição')  then
    AtualizaPedidoConcluido(idmov,idmovorigem,nummovorigem,false,StatusOrigem, ((StatusEng = 'Concluído') and (StatusOrigem <> 'Expedição')));

  // Atualiza Status
  if StatusEng <> '' then
  begin
    txt := ' UPDATE CRMMOVIMENTO SET STATUSENG = ' + QuotedStr(StatusEng) +
           ' ,USUARIOALTERACAO = ' + QuotedStr(fGetUsuario) +
           ' ,DATAALTERACAO = ' + QuotedStr(FormatDateTime('YYYY-MM-DD',date)) ;

    if (StatusEng = 'Concluído') and (StatusOrigem = 'Engenharia') then
      txt := txt + ',FIMPROJETO = ' + QuotedStr(FormatDateTime('YYYY-MM-DD HH:mm:ss',now));


    txt := txt + ' WHERE CODCOLIGADA = ' + IntToStr(fgetColigada) +
                 ' AND IDMOV = ' + IntToStr(idmovorigem);

    pExec(txt);

    if ((StatusEng = 'Executando')  or (StatusEng = 'Concluído'))  and (StatusOrigem = 'Engenharia') then
    begin
      txt := ' UPDATE CRMMOVIMENTO SET INICIOPROJETO = ' + QuotedStr(FormatDateTime('YYYY-MM-DD HH:mm:ss',now)) +
             ' ,USUARIOALTERACAO = ' + QuotedStr(fGetUsuario) +
             ' ,DATAALTERACAO = ' + QuotedStr(FormatDateTime('YYYY-MM-DD',date)) ;

      txt := txt + ' WHERE CODCOLIGADA = ' + IntToStr(fgetColigada) +
                   ' AND IDMOV = ' + IntToStr(idmovorigem) +
                   ' AND INICIOPROJETO IS NULL ';

      pExec(txt);
    end;

  end;
  FreeAndNil(qAux);
end;

function GeraSequencial(idmov: integer; tipo, numeromov: string): Integer;
var
  qAux :TSQLQuery;
  iSeq, iIDMOVORIGEM :Integer;
  sSql, sNUMEROMOV: string;
begin
  CriaQuery(qAux);

  if (tipo = 'P') then
  begin
    // acha o IDMOV de origem
    qAux.Close;
    qAux.SQL.Text := 'SELECT NUMEROMOV FROM CRMMOVIMENTO (NOLOCK) WHERE CODCOLIGADA = 1 AND IDMOV = ' + IntToStr(idmov);
    qAux.Open;
    sNUMEROMOV := qAux.FieldByName('NUMEROMOV').AsString;
    iIDMOVORIGEM := RetornaPedidoOriginal(sNUMEROMOV);

    // verificar se existe a tabela de controle de numeracao do pedido
    qAux.Close;
    qAux.SQL.Text := 'SELECT SEQUENCIAL FROM CRMMOVIMENTOCOMPOSICAO (NOLOCK) WHERE CODCOLIGADA = 1 AND IDMOV = ' + IntToStr(iIDMOVORIGEM) + ' AND TIPO = ' + quotedStr(tipo);
    qAux.Open;
  end
  else
  begin
    iIDMOVORIGEM := idmov;

    // verificar se existe a tabela de controle de numeracao do pedido
    qAux.Close;
    qAux.SQL.Text := 'SELECT SEQUENCIAL FROM CRMMOVIMENTOCOMPOSICAO (NOLOCK) WHERE CODCOLIGADA = 1 AND NUMEROMOV = ' + quotedStr(numeromov) + ' AND TIPO = ' + quotedStr(tipo);
    qAux.Open;
  end;

  if (qAux.IsEmpty) then
  begin
    iSeq := 1;

    sSql := 'INSERT INTO CRMMOVIMENTOCOMPOSICAO VALUES (1, ' + IntToStr(iIDMOVORIGEM) + ', 0, ' + quotedStr(tipo) + ', ' + iif(numeromov = '', 'NULL', quotedStr(numeromov)) + ')';
    qAux.Close;
    qAux.SQL.Text := sSql;
    qAux.ExecSQL();
    qAux.Close;
  end
  else
  begin
    iSeq := qAux.FieldByName('SEQUENCIAL').AsInteger + 1;

   { sSql := 'UPDATE CRMMOVIMENTOCOMPOSICAO SET SEQUENCIAL = ' + IntToStr(iSeq) + ' WHERE CODCOLIGADA = 1 AND (IDMOV = ' + IntToStr(iIDMOVORIGEM) + ' OR NUMEROMOV = ' + quotedStr(numeromov) + ') AND TIPO = ' + quotedStr(tipo);
    qAux.Close;
    qAux.SQL.Text := sSql;
    qAux.ExecSQL();
    qAux.Close; }
  end;

  FreeAndNil(qAux);

  result := iSeq;
end;


function CopiaPedidoParcial(idmovorigem: integer;itens :TListaItens;status,statusOrigem:String;dtentrega :TDateTime): Integer;
var
  txt, tag :string;
  idMov, id,i,idnat :integer;
  qAux,qAux2 :TSQLQuery;
  AliqIPI,AliqICMS,AliqST :Double;
  PercDesconto,VlrDesconto :Double;
  trans: TDBXTransaction;
  numeromov :String;
begin
  txt := '';


  try

    dmPrincipal.Conn.CloseDataSets;
    trans := dmPrincipal.Conn.BeginTransaction(TDBXIsolations.ReadCommitted);

    id := GeraCodigo('PVP000000', 'T');
    idMov := id;

    if (status = 'Engenharia') or (status = 'Planejamento') or ((status = 'Expedição') and (statusOrigem = 'Expedição')) then
      numeromov := Format('%6.6d',[idmovorigem])  + '.' + IntToStr(GeraSequencial(idmovorigem, 'P', ''))
    else
      numeromov := Format('%6.6d',[idmov]);

  if (frmCadPedido <> Nil) and (frmCadPedido.MantemUsuarioOriginal = True) then
  txt := 'INSERT INTO CRMMOVIMENTO '+
                          '(CODCOLIGADA, '+
                           'IDMOV, '+
                           'STATUS, '+
                           'IDTIPOPEDIDO, '+
                           'DATAEMISSAO, '+
                           'DATAENTREGA, '+
                           'PRAZOENTREGA, '+
                           'CODFILIAL, '+
                           'CODCFO, '+
                           'CODCOLCFO, '+
                           'CODLOC, '+
                           'IDNAT, '+
                           'CODCPG, '+
                           'NUMPEDIDO, '+
                           'CODRPR, '+
                           'IDREVISAOORCAMENTO, '+
                           'ORCAMENTOELABORADOPOR, ' +
                           'CONTATOORCAMENTO, '+
                           'TIPOFRETE, '+
                           'CODTRA, '+
                           'HISTORICO, '+
                           'USUARIOCRIACAO, '+
                           'DATACRIACAO, '+
                           'USUARIOALTERACAO, '+
                           'DATAALTERACAO, '+
                           'VALORBRUTO, '+
                           'VALORLIQUIDO, '+
                           'VALORIPI, '+
                           'VALORST, '+
                           'COMISSAO, '+
                           'INTEGRADO, '+
                           'IDMOTIVO, '+
                           'CODTMV, '+
                           'SERIE, '+
                           'STATUSORIGINAL, '+
                           'MOTIVOBLOQUEIO, '+
                           'MOTIVODESBLOQUEIO, '+
                           'USUARIODESBLOQUEIO, '+
                           'DATADESBLOQUEIO, '+
                           'USUARIOBLOQUEIO, '+
                           'DATABLOQUEIO, '+
                           'USUARIOINTEGRACAO, '+
                           'DATAINTEGRACAO, '+
                           'IDMOVGERADO, '+
                           'NORDEMGERADO, '+
                           'USUARIOESTORNO, '+
                           'DATAESTORNO, '+
                           'OBS, '+
                           'PINTURAEXTINT,			   ' +
                           'PLACAMONTAGEM,			   ' +
                           'BASESOLEIRA,		     	 ' +
                           'ESPECIALPINTURAEXTINT, ' +
                           'ESPECIALPLACAMONTAGEM, ' +
                           'ESPECIALBASESOLEIRA,   ' +
                           'CAMADAMEDIATEMPO,      ' +
                           'CAMADAMEDIAABRIGADO,   ' +
                           'CAMADAMEDIA,           ' +
                           'LOTERAL7032,           ' +
                           'LOTEMUNSELLN65,        ' +
                           'LOTERAL7035,           ' +
                           'LOTELARANJAMUNSELL25,  ' +
                           'LOTEPRETORAL9011,      ' +
                           'FUNDOPRIMER,           ' +
                           'ESPECIALPINTURAEXTINT2,' +
                           'CAMADAENCONTRADA1,  ' +
                           'CAMADAENCONTRADA2,  ' +
                           'ESPECIALLOTE,       ' +
                           'DESCONTO, '   +
                           'ATIVIDADE, '   +
                           'VALIDADEATIVIDADE, '   +
                           'ACESSOMANUTENCAO, ' +
                           'ALIMENTACAOENTRADA, ' +
                           'GRAUPROTECAO, ' +
                           'ACESSOPINTURA, ' +
                           'TIPOACESSOTRASEIRO, ' +
                           'ACESSOMANUTENCAOENTRADA, ' +
                           'INSPECAOFINAL, ' +
                           'FLAGOPERACAOTRIANGULAR, ' +
                           'FINALIDADE, ' +
                           'CODCOLCFOTRIANGULAR,' +
                           'CODCFOTRIANGULAR,' +
                           'ACESSOMANUTENCAOSAIDA, ' +
                           'DATAMETAFINALIZACAO, ' +
                           'ENTRADACAMPO, ' +
                           'SAIDACAMPO, ' +
                           'USUARIOPVAPROVADO, ' +
                           'DATAPVAPROVADO, ' +
                           'CLIENTEFINAL, ' +
                           'TENSAONOMINAL, ' +
                           'MODELODISJUNTOR, ' +
                           'DISJUNTORENTRADA, ' +
                           'LATERALPERSONALIZADA, ' +
                           'POLODISJUNTORENTRADA, ' +
                           'POLODISJUNTORALIMENTADOR, ' +
                           'TERMINALDISJUNTORENTRADA, ' +
                           'TERMINALALIMENTADORRENTRADA, ' +
                           'DATAREPROGRAMACAO, ' +
                           'CORRENTECC, ' +
                           'CORRENTENOMINAL, ' +

                           'NUMEROMOV )' +
                  '(SELECT CODCOLIGADA, '+
                          inttostr(id)+', '+
                          QuotedStr(status)  +', '+
                          'IDTIPOPEDIDO, '+
                          'dateadd(dd,0, datediff(dd,0, getDate())), '+
                          QuotedStr(FormatDateTime('YYYY-MM-DD',dtentrega)) + ',' +
                          'PRAZOENTREGA, '+
                          'CODFILIAL, '+
                          'CODCFO, '+
                          'CODCOLCFO, '+
                          'CODLOC, '+
                          'IDNAT, '+
                          'CODCPG, '+
                          'NUMPEDIDO, '+
                          'CODRPR, '+
                          'IDREVISAOORCAMENTO, '+
                          'ORCAMENTOELABORADOPOR, ' +
                          'CONTATOORCAMENTO, '+
                          'TIPOFRETE, '+
                          'CODTRA, '+
                          'HISTORICO, '+
                          'USUARIOCRIACAO, '+
                          'DATACRIACAO, '+
                          'NULL, '+
                          'NULL, '+
                          'VALORBRUTO, '+
                          'VALORLIQUIDO, '+
                          'VALORIPI, '+
                          'VALORST, '+
                          'COMISSAO, '+
                          '''N'', '+
                          'IDMOTIVO, '+
                          'CODTMV, '+
                          'SERIE, '+
                          'STATUSORIGINAL, '+
                          'null, '+
                          'null, '+
                          'null, '+
                          'null, '+
                          'null, '+
                          'null, '+
                          'null, '+
                          'null, '+
                          'NULL, '+
                          'NULL, '+
                          'NULL, '+
                          'NULL, '+
                           QuotedStr('ADIANTAMENTO DO PEDIDO ORIGINAL ' + IntToStr(idMovOrigem)) + ', ' +
                          'PINTURAEXTINT,			' +
                          'PLACAMONTAGEM,			' +
                          'BASESOLEIRA,			' +
                          'ESPECIALPINTURAEXTINT, ' +
                          'ESPECIALPLACAMONTAGEM, ' +
                          'ESPECIALBASESOLEIRA,   ' +
                          'CAMADAMEDIATEMPO,      ' +
                          'CAMADAMEDIAABRIGADO,   ' +
                          'CAMADAMEDIA,           ' +
                          'LOTERAL7032,           ' +
                          'LOTEMUNSELLN65,        ' +
                          'LOTERAL7035,           ' +
                          'LOTELARANJAMUNSELL25,  ' +
                          'LOTEPRETORAL9011,      ' +
                          'FUNDOPRIMER,           ' +
                          'ESPECIALPINTURAEXTINT2,' +
                          'CAMADAENCONTRADA1,  ' +
                          'CAMADAENCONTRADA2,  ' +
                          'ESPECIALLOTE,       ' +
                          'DESCONTO, ' +
                          'ATIVIDADE, '   +
                          'VALIDADEATIVIDADE, '   +
                          'ACESSOMANUTENCAO, ' +
                          'ALIMENTACAOENTRADA, ' +
                          'GRAUPROTECAO, ' +
                          'ACESSOPINTURA, ' +
                           'TIPOACESSOTRASEIRO, ' +
                           'ACESSOMANUTENCAOENTRADA, ' +
                           'INSPECAOFINAL, ' +
                           'FLAGOPERACAOTRIANGULAR, ' +
                           'FINALIDADE, ' +
                           'CODCOLCFOTRIANGULAR,' +
                           'CODCFOTRIANGULAR,' +
                           'ACESSOMANUTENCAOSAIDA, ' +
                           'DATAMETAFINALIZACAO, ' +
                           'ENTRADACAMPO, ' +
                           'SAIDACAMPO, ' +
                          'USUARIOPVAPROVADO, ' +
                          'DATAPVAPROVADO, ' +
                           'CLIENTEFINAL, ' +
                           'TENSAONOMINAL, ' +
                           'MODELODISJUNTOR, ' +
                           'DISJUNTORENTRADA, ' +
                           'LATERALPERSONALIZADA, ' +
                           'POLODISJUNTORENTRADA, ' +
                           'POLODISJUNTORALIMENTADOR, ' +
                           'TERMINALDISJUNTORENTRADA, ' +
                           'TERMINALALIMENTADORRENTRADA, ' +
                           'DATAREPROGRAMACAO, ' +
                           'CORRENTECC, ' +
                           'CORRENTENOMINAL, ' +

                          QuotedStr(numeromov) +
                     ' FROM CRMMOVIMENTO (NOLOCK) ' +
                     ' WHERE IDMOV = ' + IntToStr(idmovorigem) +
                     ' AND CODCOLIGADA = '+IntToStr(fGetColigada)+') '
  else
  txt := 'INSERT INTO CRMMOVIMENTO '+
                          '(CODCOLIGADA, '+
                           'IDMOV, '+
                           'STATUS, '+
                           'IDTIPOPEDIDO, '+
                           'DATAEMISSAO, '+
                           'DATAENTREGA, '+
                           'PRAZOENTREGA, '+
                           'CODFILIAL, '+
                           'CODCFO, '+
                           'CODCOLCFO, '+
                           'CODLOC, '+
                           'IDNAT, '+
                           'CODCPG, '+
                           'NUMPEDIDO, '+
                           'CODRPR, '+
                           'IDREVISAOORCAMENTO, '+
                           'ORCAMENTOELABORADOPOR, ' +
                           'CONTATOORCAMENTO, '+
                           'TIPOFRETE, '+
                           'CODTRA, '+
                           'HISTORICO, '+
                           'USUARIOCRIACAO, '+
                           'DATACRIACAO, '+
                           'USUARIOALTERACAO, '+
                           'DATAALTERACAO, '+
                           'VALORBRUTO, '+
                           'VALORLIQUIDO, '+
                           'VALORIPI, '+
                           'VALORST, '+
                           'COMISSAO, '+
                           'INTEGRADO, '+
                           'IDMOTIVO, '+
                           'CODTMV, '+
                           'SERIE, '+
                           'STATUSORIGINAL, '+
                           'MOTIVOBLOQUEIO, '+
                           'MOTIVODESBLOQUEIO, '+
                           'USUARIODESBLOQUEIO, '+
                           'DATADESBLOQUEIO, '+
                           'USUARIOBLOQUEIO, '+
                           'DATABLOQUEIO, '+
                           'USUARIOINTEGRACAO, '+
                           'DATAINTEGRACAO, '+
                           'IDMOVGERADO, '+
                           'NORDEMGERADO, '+
                           'USUARIOESTORNO, '+
                           'DATAESTORNO, '+
                           'OBS, '+
                           'PINTURAEXTINT,			   ' +
                           'PLACAMONTAGEM,			   ' +
                           'BASESOLEIRA,		     	 ' +
                           'ESPECIALPINTURAEXTINT, ' +
                           'ESPECIALPLACAMONTAGEM, ' +
                           'ESPECIALBASESOLEIRA,   ' +
                           'CAMADAMEDIATEMPO,      ' +
                           'CAMADAMEDIAABRIGADO,   ' +
                           'CAMADAMEDIA,           ' +
                           'LOTERAL7032,           ' +
                           'LOTEMUNSELLN65,        ' +
                           'LOTERAL7035,           ' +
                           'LOTELARANJAMUNSELL25,  ' +
                           'LOTEPRETORAL9011,      ' +
                           'FUNDOPRIMER,           ' +
                           'ESPECIALPINTURAEXTINT2,' +
                           'CAMADAENCONTRADA1,  ' +
                           'CAMADAENCONTRADA2,  ' +
                           'ESPECIALLOTE,       ' +
                           'DESCONTO, '   +
                           'ATIVIDADE, '   +
                           'VALIDADEATIVIDADE, '   +
                           'ACESSOMANUTENCAO, ' +
                           'ALIMENTACAOENTRADA, ' +
                           'GRAUPROTECAO, ' +
                           'ACESSOPINTURA, ' +
                           'TIPOACESSOTRASEIRO, ' +
                           'ACESSOMANUTENCAOENTRADA, ' +
                           'INSPECAOFINAL, ' +
                           'FLAGOPERACAOTRIANGULAR, ' +
                           'FINALIDADE, ' +
                           'CODCOLCFOTRIANGULAR,' +
                           'CODCFOTRIANGULAR,' +
                           'ACESSOMANUTENCAOSAIDA, ' +
                           'DATAMETAFINALIZACAO, ' +
                           'ENTRADACAMPO, ' +
                           'SAIDACAMPO, ' +
                           'USUARIOPVAPROVADO, ' +
                           'DATAPVAPROVADO, ' +
                           'CLIENTEFINAL, ' +
                           'TENSAONOMINAL, ' +
                           'MODELODISJUNTOR, ' +
                           'DISJUNTORENTRADA, ' +
                           'LATERALPERSONALIZADA, ' +
                           'POLODISJUNTORENTRADA, ' +
                           'POLODISJUNTORALIMENTADOR, ' +
                           'TERMINALDISJUNTORENTRADA, ' +
                           'TERMINALALIMENTADORRENTRADA, ' +
                           'DATAREPROGRAMACAO, ' +
                           'CORRENTECC, ' +
                           'CORRENTENOMINAL, ' +

                           'NUMEROMOV )' +
                  '(SELECT CODCOLIGADA, '+
                          inttostr(id)+', '+
                          QuotedStr(status)  +', '+
                          'IDTIPOPEDIDO, '+
                          'dateadd(dd,0, datediff(dd,0, getDate())), '+
                          QuotedStr(FormatDateTime('YYYY-MM-DD',dtentrega)) + ',' +
                          'PRAZOENTREGA, '+
                          'CODFILIAL, '+
                          'CODCFO, '+
                          'CODCOLCFO, '+
                          'CODLOC, '+
                          'IDNAT, '+
                          'CODCPG, '+
                          'NUMPEDIDO, '+
                          'CODRPR, '+
                          'IDREVISAOORCAMENTO, '+
                          'ORCAMENTOELABORADOPOR, ' +
                          'CONTATOORCAMENTO, '+
                          'TIPOFRETE, '+
                          'CODTRA, '+
                          'HISTORICO, '''+
                          fGetUsuario+''', '+
                          'dateadd(dd,0, datediff(dd,0, getDate())), '+
                          'NULL, '+
                          'NULL, '+
                          'VALORBRUTO, '+
                          'VALORLIQUIDO, '+
                          'VALORIPI, '+
                          'VALORST, '+
                          'COMISSAO, '+
                          '''N'', '+
                          'IDMOTIVO, '+
                          'CODTMV, '+
                          'SERIE, '+
                          'STATUSORIGINAL, '+
                          'null, '+
                          'null, '+
                          'null, '+
                          'null, '+
                          'null, '+
                          'null, '+
                          'null, '+
                          'null, '+
                          'NULL, '+
                          'NULL, '+
                          'NULL, '+
                          'NULL, '+
                           QuotedStr('ADIANTAMENTO DO PEDIDO ORIGINAL ' + IntToStr(idMovOrigem)) + ', ' +
                          'PINTURAEXTINT,			' +
                          'PLACAMONTAGEM,			' +
                          'BASESOLEIRA,			' +
                          'ESPECIALPINTURAEXTINT, ' +
                          'ESPECIALPLACAMONTAGEM, ' +
                          'ESPECIALBASESOLEIRA,   ' +
                          'CAMADAMEDIATEMPO,      ' +
                          'CAMADAMEDIAABRIGADO,   ' +
                          'CAMADAMEDIA,           ' +
                          'LOTERAL7032,           ' +
                          'LOTEMUNSELLN65,        ' +
                          'LOTERAL7035,           ' +
                          'LOTELARANJAMUNSELL25,  ' +
                          'LOTEPRETORAL9011,      ' +
                          'FUNDOPRIMER,           ' +
                          'ESPECIALPINTURAEXTINT2,' +
                          'CAMADAENCONTRADA1,  ' +
                          'CAMADAENCONTRADA2,  ' +
                          'ESPECIALLOTE,       ' +
                          'DESCONTO, ' +
                          'ATIVIDADE, '   +
                          'VALIDADEATIVIDADE, '   +
                          'ACESSOMANUTENCAO, ' +
                          'ALIMENTACAOENTRADA, ' +
                          'GRAUPROTECAO, ' +
                          'ACESSOPINTURA, ' +
                           'TIPOACESSOTRASEIRO, ' +
                           'ACESSOMANUTENCAOENTRADA, ' +
                           'INSPECAOFINAL, ' +
                           'FLAGOPERACAOTRIANGULAR, ' +
                           'FINALIDADE, ' +
                           'CODCOLCFOTRIANGULAR,' +
                           'CODCFOTRIANGULAR,' +
                           'ACESSOMANUTENCAOSAIDA, ' +
                           'DATAMETAFINALIZACAO, ' +
                           'ENTRADACAMPO, ' +
                           'SAIDACAMPO, ' +
                          'USUARIOPVAPROVADO, ' +
                          'DATAPVAPROVADO, ' +
                           'CLIENTEFINAL, ' +
                           'TENSAONOMINAL, ' +
                           'MODELODISJUNTOR, ' +
                           'DISJUNTORENTRADA, ' +
                           'LATERALPERSONALIZADA, ' +
                           'POLODISJUNTORENTRADA, ' +
                           'POLODISJUNTORALIMENTADOR, ' +
                           'TERMINALDISJUNTORENTRADA, ' +
                           'TERMINALALIMENTADORRENTRADA, ' +
                           'DATAREPROGRAMACAO, ' +
                           'CORRENTECC, ' +
                           'CORRENTENOMINAL, ' +

                          QuotedStr(numeromov) +
                     ' FROM CRMMOVIMENTO (NOLOCK) ' +
                     ' WHERE IDMOV = ' + IntToStr(idmovorigem) +
                     ' AND CODCOLIGADA = '+IntToStr(fGetColigada)+') ';

    pExec(txt);

    txt := ' UPDATE CRMMOVIMENTO SET OBS = CASE ISNULL(CAST(OBS AS VARCHAR(MAX)),'''') WHEN '''' THEN ' +
            QuotedStr('ITENS ANTECIPADOS PELO PEDIDO PARCIAL nº ' + IntToStr(id)) +
            ' ELSE ' + QuotedStr('ITENS ANTECIPADOS PELO PEDIDO PARCIAL nº ' + IntToStr(id)) + ' + char(13) + ' +
            ' CAST(OBS AS VARCHAR(MAX))  END ' +
            ' WHERE CODCOLIGADA = '+IntToStr(fGetColigada)+ ' AND IDMOV = ' + IntToStr(idmovorigem);
    pExec(txt);

    CriaQuery(qAux);
    CriaQuery(qAux2);

    // Carrega o ID da Natureza
    qAux.SQL.Text := ' SELECT IDNAT FROM CRMMOVIMENTO (NOLOCK) '  +
                     ' WHERE IDMOV = ' + IntToStr(idmov) +
                     ' AND CODCOLIGADA = ' + IntToStr(fGetColigada);

    qAux.Open;
    idnat := qAux.Fields[0].AsInteger;



    for i := 0 to itens.Count -1 do
    begin
      qAux.Close;
      // caso o percentualdesconto (desconto de item) náo esteja preenchido, pegar o desconto dos acessorios
      qAux.SQL.Text := ' SELECT VALORDESCONTO,ISNULL(PERCENTUALDESCONTO, DESCONTOACESSORIOS), TAG FROM CRMITEMMOVIMENTO (NOLOCK) '  +
                       ' WHERE IDMOV = ' + IntToStr(idmovorigem) +
                       ' AND CODCOLIGADA = ' + IntToStr(fGetColigada) +
                       ' AND NSEQITEM = ' + IntToStr(itens.Items[i].NseqItem);

      qAux.Open;

      VlrDesconto  := qAux.Fields[0].AsFloat;
      PercDesconto := qAux.Fields[1].AsFloat;
      tag := qAux.Fields[2].AsString;


      qAux.Close;
      qAux.SQL.Text := ' SELECT DESCRICAO,CODUNDCONTROLE,CODTB2FAT,CODTB3FAT,PESOLIQUIDO FROM TPRD (NOLOCK) ' +
                       ' WHERE IDPRD = ' + IntToStr(itens.Items[i].IdPrd) +
                       ' AND CODCOLIGADA = ' + IntToStr(fGetColigada);

      qAux.Open;

      with qAux2 do
      begin
        Close;
        SQL.Text :=    '   SELECT ISNULL(ALIQUOTA,0) ALIQIPI FROM TTRBPRD (NOLOCK) ' +
                       '   WHERE CODTRB = ''IPI'' ' +
                       '   AND CODCOLIGADA = ' + IntToStr( fGetColigada ) +
                       '   AND IDPRD = ' + IntToStr(itens.Items[i].IdPrd);
        Open;

        AliqIPI := FieldByName('ALIQIPI').AsFloat;

        Close;
        CommandText := ' SELECT ISNULL(ALIQICMS,0) ALIQICMS, ISNULL(ALIQSUBST,0) ALIQSUBST ' +
                       ' FROM DNATUREZA (NOLOCK) ' +
                       ' WHERE CODCOLIGADA = ' + IntToStr( fGetColigada ) +
                       ' AND IDNAT = ' + IntToStr( idnat);
        Open;

        AliqICMS := FieldByName('ALIQICMS').AsFloat;
        AliqST   := FieldByName('ALIQSUBST').AsFloat;
      end;


      txt := 'INSERT INTO CRMITEMMOVIMENTO (CODCOLIGADA,' +
                     'IDMOV, '                            +
                     'NSEQITEM, '                         +
                     'IDPRD, '                            +
                     'CODUND, '                           +
                     'DESCRICAO, '                        +
                     'QUANTIDADE, '                       +
                     'VALORMANUAL,'                       +
                     'TAG,'                               +
                     'VALORUNITARIO, '                    +
                     'VALORTOTAL, '                       +
                     'DATAENTREGA, '                      +
                     'PERCENTUALDESCONTO, '               +
                     'VALORDESCONTO, '                    +
                     'BASEICMS, '                         +
                     'ALIQUOTAICMS, '                     +
                     'VALORICMS, '                        +
                     'BASEIPI, '                          +
                     'ALIQUOTAIPI, '                      +
                     'VALORIPI, '                         +
                     'BASEST, '                           +
                     'ALIQUOTAST, '                       +
                     'VALORST, '                          +
                     'CODGRUPO,'                          +
                     'CODSUBGRUPO, '                      +
                     'SELECAOPRECO, ' +
                     'VALORUNITORIGINAL '     +
                     ' ) '+
              'VALUES ( ' +
                      IntToStr(fGetColigada)                                  + ',' +
                      IntToStr(idmov)                                         + ',' +
                      IntToStr(i + 1)                                         + ',' +
                      IntToStr(itens.Items[i].IdPrd)                          + ',' +
                      QuotedStr(qAux.FieldByName('CODUNDCONTROLE').AsString)  + ',' +
                      QuotedStr(qAux.FieldByName('DESCRICAO').AsString)       + ',' +
                      FormataFloatSQL(itens.Items[i].Qtde)                    + ',' +
                      '''S'''                                                 + ',' +
                      QuotedStr(tag)                                          + ',' +
                      FormataFloatSQL(itens.Items[i].Valor)                   + ',' +
                      '0,'                                                          +
                      QuotedStr(FormatDateTime('YYYY-MM-DD',dtentrega)  )     + ',' +
                      FormataFloatSQL(PercDesconto)                           + ',' +
                      FormataFloatSQL(VlrDesconto)                            + ',' +
                      '0,'                                                          +
                      FormataFloatSQL(AliqICMS)                               + ',' +
                      '0,'                                                          +
                      '0,'                                                          +
                      FormataFloatSQL(AliqIPI)                                + ',' +
                      '0,'                                                          +
                      '0,'                                                          +
                      FormataFloatSQL(AliqST)                                 + ',' +
                      '0,'                                                          +
                      QuotedStr(qAux.FieldByName('CODTB2FAT').AsString)       + ',' +
                      QuotedStr(qAux.FieldByName('CODTB3FAT').AsString)       + ',' +
                      '''PREÇO 1'''                                                 + ',' +
                      FormataFloatSQL(itens.Items[i].ValorOrig)               + ')' ;

      pExec(txt);
    end;

    CalculaItens(idmov);
    CalculaTotalPedido(idmov);
    GravaRelacionamento(idmovorigem,idmov);

    // Remove os itens do Pedido de Origem
    RemoveItensPedido(idmovorigem,itens);

    dmPrincipal.Conn.CommitFreeAndNil(Trans);

    result := idmov;
  except
    on Exc: Exception do
      begin
        // houve erro? vamos dar um rollback na transação
        dmPrincipal.Conn.RollbackFreeAndNil(trans);
        ShowMessage('Houve um erro na transação: ' + Exc.Message);
        result := 0;
      end;
  end;
end;



{procedure CriaReposicaoEstoque(idmov,idmovorigem: Integer);
var qAux,qInsert :TSQLQuery;
    sSQL,numeromov :String;
    idmovdestino,iqtde :Integer;
begin
  CriaQuery(qAux);
  CriaQuery(qInsert);
  qAux.SQL.Text :=  ' SELECT X.IDFICHATECNICA,QTDE,F.ESTOQUE,F.ESTOQUEMINIMO,F.PONTOPEDIDO FROM ( ' +
                    ' SELECT IDFICHATECNICA,QTDE FROM CRMITMFICHATECNICA WHERE IDPRD IN (    ' +
                    ' SELECT IDPRD FROM CRMITEMMOVIMENTO WHERE IDMOV = :IDMOV                ' +
                    ' UNION ALL                                                              ' +
                    ' SELECT IDPRD FROM CRMESTRUVENDAPRODUTOS WHERE IDMOV = :IDMOV           ' +
                    ' )                                                                      ' +
                    ' UNION ALL                                                              ' +
                    ' SELECT IDFICHATECNICA,QTDE FROM CRMITMFICHATECNICA WHERE IDEXTRA IN (  ' +
                    ' SELECT ID FROM crmPedItemAcess2 WHERE IDMOV = :IDMOVORIGEM)            ' +
                    ' )X                                                                     ' +
                    ' INNER JOIN CRMFICHATECNICA F ON F.IDFICHATECNICA = X.IDFICHATECNICA    ' +
                    ' WHERE (ESTOQUE - X.QTDE) < PONTOPEDIDO AND F.ESTOQUEROTATIVO = ''S''   ';

  qAux.ParamByName('IDMOV').AsInteger := idmov;
  qAux.ParamByName('IDMOVORIGEM').AsInteger := idmovorigem;
  qAux.Open;

  idmovdestino := GeraCodigo('PVP000000', 'T');
  numeromov := Format('%6.6d',[idmovdestino]);


  sSQL :=      ' INSERT INTO CRMMOVIMENTO (CODCOLIGADA,IDMOV,STATUS,IDTIPOPEDIDO,DATAEMISSAO,PRAZOENTREGA, ' +
               ' CODFILIAL,CODLOC,IDREVISAOORCAMENTO,TIPOFRETE,USUARIOCRIACAO,                             ' +
			 			   ' DATACRIACAO,USUARIOALTERACAO,DATAALTERACAO,INTEGRADO,IDMOTIVO,                            ' +
						   ' CODTMV,SERIE,NUMEROMOV)                                                                   ' +
						   ' VALUES (:CODCOLIGADA,:IDMOV,''Reposição de Estoque'',1,:DATAEMISSAO,0,1,''001'',1,9,' +
               ' :USUARIOCRIACAO,:DATACRIACAO,:USUARIOALTERACAO,:DATAALTERACAO,''N'',23,''2.1.32'',''LBI'',:NUMEROMOV)';

  qInsert.SQL.Text := sSQL;
  qInsert.ParamByName('CODCOLIGADA').AsInteger := fGetColigada;
  qInsert.ParamByName('IDMOV').AsInteger := idmovdestino;
  qInsert.ParamByName('DATAEMISSAO').AsDateTime := Date;
  qInsert.ParamByName('USUARIOCRIACAO').AsString := fGetNomeUsuario;
  qInsert.ParamByName('USUARIOALTERACAO').AsString := fGetNomeUsuario;
  qInsert.ParamByName('DATAALTERACAO').AsDateTime := Date;
  qInsert.ParamByName('DATACRIACAO').AsDateTime := Date;
  qInsert.ParamByName('NUMEROMOV').AsString := numeromov;

  qInsert.ExecSQL();

  sSQL :=   ' INSERT INTO CRMITEMFICHAMOVIMENTO(CODCOLIGADA,IDITEM,IDFICHATECNICA,IDMOV,QTDE)  ' +
            ' VALUES (:CODCOLIGADA,:IDITEM,:IDFICHATECNICA,:IDMOV,:QTDE)                       ';

  qInsert.SQL.Clear;
  qInsert.SQL.Text := sSQL;

  while not qAux.Eof do
  begin
    if (qAux.FieldByName('ESTOQUEMINIMO').AsInteger > qAux.FieldByName('QTDE').AsInteger) then
      iQtde := qAux.FieldByName('ESTOQUEMINIMO').AsInteger
    else
      iQtde := qAux.FieldByName('QTDE').AsInteger;

    qInsert.ParamByName('CODCOLIGADA').AsInteger := fGetColigada;
    qInsert.ParamByName('IDITEM').AsInteger := GeraCodigo('IDITEM','C');
    qInsert.ParamByName('IDFICHATECNICA').AsInteger := qAux.FieldByName('IDFICHATECNICA').AsInteger;
    qInsert.ParamByName('IDMOV').AsInteger := idmovdestino;
    qInsert.ParamByName('QTDE').AsInteger := iQtde;
    qInsert.ExecSQL();

    qAux.Next;
  end;

  FreeAndNil(qAux);
  FreeAndNil(qInsert);
end;    }


function CopiaPedidoStatus(idmovorigem, idmovorigempedido: integer; status,statusOrigem:String; ultimodesmembramento: boolean; btrans :Boolean = true;
                           nummov :String = '';statuseng :String = ''): Integer;
var
  txt :string;
  idMov, idmovalt, ID,iditem,idorigem,iQtdeItens :integer;
  trans: TDBXTransaction;
  sNumMov,sEnviado,sStatusOrig :String;
  qAux :TSQLQuery;
 // fQtde :Double;

begin
  txt := '';
  sEnviado := '1';

  if (status = 'Engenharia') or (status = 'Planejamento') then
    sEnviado := '0';

  statusEng := 'Aguardando';

  if (nummov <> '') then
    sNumMov := nummov
  else
    sNumMov := Format('%6.6d',[idmovorigem]);


  try
    if btrans then
    begin
      dmPrincipal.Conn.CloseDataSets;
      trans := dmPrincipal.Conn.BeginTransaction(TDBXIsolations.ReadCommitted);
    end;

    CriaQuery(qAux);

    qAux.SQL.Text := ' SELECT STATUS FROM CRMMOVIMENTO (NOLOCK) ' +
                     ' WHERE CODCOLIGADA = ' + IntToStr(fGetColigada) +
                     ' AND IDMOV = ' + IntToStr(idmovorigem);

    qAux.Open;

    sStatusOrig := qAux.Fields[0].AsString;
    qAux.Close;

    qAux.SQL.Text := ' SELECT COUNT(IDMOV) FROM CRMITEMMOVIMENTO ' +
                     ' WHERE CODCOLIGADA = ' + IntToStr(fGetColigada) +
                     ' AND IDMOV = ' + IntToStr(idmovorigem);

    qAux.Open;

    iQtdeItens := qAux.Fields[0].AsInteger;
    qAux.Close;




    ID := GeraCodigo('PVP000000', 'T');
    idMov := id;

    txt := 'INSERT INTO CRMMOVIMENTO '+
                          '(CODCOLIGADA, '+
                           'IDMOV, '+
                           'STATUS, '+
                           'IDTIPOPEDIDO, '+
                           'DATAEMISSAO, '+
                           'DATAENTREGA, '+
                           'PRAZOENTREGA, '+
                           'CODFILIAL, '+
                           'CODCFO, '+
                           'CODCOLCFO, '+
                           'CODLOC, '+
                           'IDNAT, '+
                           'CODCPG, '+
                           'NUMPEDIDO, '+
                           'CODRPR, '+
                           'IDREVISAOORCAMENTO, '+
                           'ORCAMENTOELABORADOPOR, ' +
                           'CONTATOORCAMENTO, '+
                           'TIPOFRETE, '+
                           'CODTRA, '+
                           'HISTORICO, '+
                           'USUARIOCRIACAO, '+
                           'DATACRIACAO, '+
                           'USUARIOALTERACAO, '+
                           'DATAALTERACAO, '+
                           'VALORBRUTO, '+
                           'VALORLIQUIDO, '+
                           'VALORIPI, '+
                           'VALORST, '+
                           'COMISSAO, '+
                           'INTEGRADO, '+
                           'IDMOTIVO, '+
                           'CODTMV, '+
                           'SERIE, '+
                           'STATUSORIGINAL, '+
                           'MOTIVOBLOQUEIO, '+
                           'MOTIVODESBLOQUEIO, '+
                           'USUARIODESBLOQUEIO, '+
                           'DATADESBLOQUEIO, '+
                           'USUARIOBLOQUEIO, '+
                           'DATABLOQUEIO, '+
                           'USUARIOINTEGRACAO, '+
                           'DATAINTEGRACAO, '+
                           'IDMOVGERADO, '+
                           'NORDEMGERADO, '+
                           'USUARIOESTORNO, '+
                           'DATAESTORNO, '+
                           'OBS, '+
                           'PINTURAEXTINT,			' +
                           'PLACAMONTAGEM,			' +
                           'BASESOLEIRA,			' +
                           'ESPECIALPINTURAEXTINT, ' +
                           'ESPECIALPLACAMONTAGEM, ' +
                           'ESPECIALBASESOLEIRA,   ' +
                           'CAMADAMEDIATEMPO,      ' +
                           'CAMADAMEDIAABRIGADO,   ' +
                           'CAMADAMEDIA,           ' +
                           'LOTERAL7032,           ' +
                           'LOTEMUNSELLN65,        ' +
                           'LOTERAL7035,           ' +
                           'LOTELARANJAMUNSELL25,  ' +
                           'LOTEPRETORAL9011,      ' +
                           'FUNDOPRIMER,           ' +
                           'ESPECIALPINTURAEXTINT2,' +
                           'CAMADAENCONTRADA1,  ' +
                           'CAMADAENCONTRADA2,  ' +
                           'ESPECIALLOTE,       ' +
                           'DESCONTO, '   +
                           'ATIVIDADE, '   +
                           'VALIDADEATIVIDADE, '   +
                           'NUMEROMOV,'   +
                           'STATUSENG,'  +
                           'IDMOVSOL,    ' +
                           'ACESSOMANUTENCAO, ' +
                           'ALIMENTACAOENTRADA, ' +
                           'GRAUPROTECAO, ' +
                           'ACESSOPINTURA, ' +
                           'TIPOACESSOTRASEIRO, ' +
                           'ACESSOMANUTENCAOENTRADA, ' +
                           'INSPECAOFINAL, ' +
                           'FLAGOPERACAOTRIANGULAR, ' +
                           'FINALIDADE, ' +
                           'CODCOLCFOTRIANGULAR,' +
                           'CODCFOTRIANGULAR,' +
                           'ACESSOMANUTENCAOSAIDA, ' +
                           'DATAMETAFINALIZACAO, ' +
                           'ENTRADACAMPO, ' +
                           'SAIDACAMPO, ' +
                           'CLIENTEFINAL, ' +
                           'TENSAONOMINAL, ' +
                           'MODELODISJUNTOR, ' +
                           'DISJUNTORENTRADA, ' +
                           'LATERALPERSONALIZADA, ' +
                           'POLODISJUNTORENTRADA, ' +
                           'POLODISJUNTORALIMENTADOR, ' +
                           'TERMINALDISJUNTORENTRADA, ' +
                           'TERMINALALIMENTADORRENTRADA, ' +
                           'DATAREPROGRAMACAO, ' +
                           'CORRENTECC, ' +
                           'CORRENTENOMINAL, ' +
                           'TEMSOLICITACAO, ULTIMODESMEMBRAMENTO, IDMOVCOMPOSICAO, USUARIOPVAPROVADO, DATAPVAPROVADO )'  +
                  '(SELECT CODCOLIGADA, '+
                          INTTOSTR(ID)+', '+
                           QuotedStr(Status) + ', '+
                          'IDTIPOPEDIDO, '+
                          'dateadd(dd,0, datediff(dd,0, getDate())), '+
                          'DATAENTREGA, '+
                          'PRAZOENTREGA, '+
                          'CODFILIAL, '+
                          'CODCFO, '+
                          'CODCOLCFO, '+
                          'CODLOC, '+
                          'IDNAT, '+
                          'CODCPG, '+
                          'NUMPEDIDO, '+
                          'CODRPR, '+
                          'IDREVISAOORCAMENTO, '+
                          'ORCAMENTOELABORADOPOR, ' +
                          'CONTATOORCAMENTO, '+
                          'TIPOFRETE, '+
                          'CODTRA, '+
                          'HISTORICO, '''+
                          fGetUsuario+''', '+
                          'dateadd(dd,0, datediff(dd,0, getDate())), '+
                          'NULL, '+
                          'NULL, '+
                          'VALORBRUTO, '+
                          'VALORLIQUIDO, '+
                          'VALORIPI, '+
                          'VALORST, '+
                          'COMISSAO, '+
                          '''N'', '+
                          'IDMOTIVO, '+
                          'CODTMV, '+
                          'SERIE, '+
                          'STATUSORIGINAL, '+
                          'null, '+
                          'null, '+
                          'null, '+
                          'null, '+
                          'null, '+
                          'null, '+
                          'null, '+
                          'null, '+
                          'NULL, '+
                          'NULL, '+
                          'NULL, '+
                          'NULL, '+
                          'OBS, '+
                          'PINTURAEXTINT,			    ' +
                          'PLACAMONTAGEM,			    ' +
                          'BASESOLEIRA,			      ' +
                          'ESPECIALPINTURAEXTINT, ' +
                          'ESPECIALPLACAMONTAGEM, ' +
                          'ESPECIALBASESOLEIRA,   ' +
                          'CAMADAMEDIATEMPO,      ' +
                          'CAMADAMEDIAABRIGADO,   ' +
                          'CAMADAMEDIA,           ' +
                          'LOTERAL7032,           ' +
                          'LOTEMUNSELLN65,        ' +
                          'LOTERAL7035,           ' +
                          'LOTELARANJAMUNSELL25,  ' +
                          'LOTEPRETORAL9011,      ' +
                          'FUNDOPRIMER,           ' +
                          'ESPECIALPINTURAEXTINT2,' +
                          'CAMADAENCONTRADA1,  ' +
                          'CAMADAENCONTRADA2,  ' +
                          'ESPECIALLOTE,       ' +
                          'DESCONTO, ' +
                          'ATIVIDADE, '   +
                          'VALIDADEATIVIDADE, '   +
                           QuotedStr(sNumMov) + ',' +
                           QuotedStr(statusEng) + ',' +
                           'IDMOVSOL, ' +
                           'ACESSOMANUTENCAO, ' +
                           'ALIMENTACAOENTRADA, ' +
                           'GRAUPROTECAO, ' +
                           'ACESSOPINTURA, ' +
                           'TIPOACESSOTRASEIRO, ' +
                           'ACESSOMANUTENCAOENTRADA, ' +
                           'INSPECAOFINAL, ' +
                           'FLAGOPERACAOTRIANGULAR, ' +
                           'FINALIDADE, ' +
                           'CODCOLCFOTRIANGULAR,' +
                           'CODCFOTRIANGULAR,' +
                           'ACESSOMANUTENCAOSAIDA, ' +
                           'DATAMETAFINALIZACAO, ' +
                           'ENTRADACAMPO, ' +
                           'SAIDACAMPO, ' +
                           'CLIENTEFINAL, ' +
                           'TENSAONOMINAL, ' +
                           'MODELODISJUNTOR, ' +
                           'DISJUNTORENTRADA, ' +
                           'LATERALPERSONALIZADA, ' +
                           'POLODISJUNTORENTRADA, ' +
                           'POLODISJUNTORALIMENTADOR, ' +
                           'TERMINALDISJUNTORENTRADA, ' +
                           'TERMINALALIMENTADORRENTRADA, ' +
                           'DATAREPROGRAMACAO, ' +
                           'CORRENTECC, ' +
                           'CORRENTENOMINAL, ' +
                           'TEMSOLICITACAO, ULTIMODESMEMBRAMENTO, IDMOVCOMPOSICAO, USUARIOPVAPROVADO, DATAPVAPROVADO ' +
                     'FROM CRMMOVIMENTO '+
                     'WHERE IDMOV = '+IntToStr(idmovorigem)+' '+
                     'AND CODCOLIGADA = '+IntToStr(fGetColigada)+') SET NOCOUNT ON ';

    pExec(txt);

    txt := 'INSERT INTO CRMITEMMOVIMENTO (CODCOLIGADA, '+
                     'IDMOV, '            +
                     'NSEQITEM, '         +
                     'IDPRD, '            +
                     'CODUND, '           +
                     'DESCRICAO, '        +
                     'QUANTIDADE, '       +
                     'QTDEBAIXADA, '      +
                     'SELECAOPRECO, '     +
                     'DESCONTOACESSORIOS, ' +
                     'DESCONTOBARRAMENTOS, ' +

                     'OBSERVACAO, '       +
                     'VALORUNITARIO, '    +
                     'VALORTOTAL, '       +
                     'VALORMANUAL, '      +
                     'DATAENTREGA, '      +
                     'PERCENTUALDESCONTO,'+
                     'VALORDESCONTO, '    +
                     'DESENHO, '          +
                     'HISTORICO, '        +
                     'BASEICMS, '         +
                     'ALIQUOTAICMS, '     +
                     'VALORICMS, '        +
                     'BASEIPI, '          +
                     'ALIQUOTAIPI, '      +
                     'VALORIPI, '         +
                     'BASEST, '           +
                     'ALIQUOTAST, '       +
                     'VALORST, '          +
                     'CODSUBGRUPO, '      +
                     'VALORQUILO, '       +
                     'VALORUNITORIGINAL, '+
                     'ENVIADO, '          +
                     'obsDigitada, '      +
                     'VOLUME, '           +
                     'TAG, ' +
                     'obsOPC ) '          +
              '(SELECT A.CODCOLIGADA, '   +
                      INTTOSTR(ID)+', '   +
                     'A.NSEQITEM, '       +
                     'A.IDPRD, '          +
                     'A.CODUND, '         +
                     'A.DESCRICAO, '      +
                     'A.QUANTIDADE, '     +
                     '0,'                 +
                     'A.SELECAOPRECO, '   +
                     'A.DESCONTOACESSORIOS, ' +
                     'A.DESCONTOBARRAMENTOS, ' +

                     'A.OBSERVACAO, '     +
                     'A.VALORUNITARIO, '  +
                     'A.VALORTOTAL, '     +
                     'A.VALORMANUAL, '    +
                     'A.DATAENTREGA, '+
                     'A.PERCENTUALDESCONTO, '+
                     'A.VALORDESCONTO, '+
                     'A.DESENHO, '+
                     'A.HISTORICO, '+
                     'A.BASEICMS, '+
                     'A.ALIQUOTAICMS, '+
                     'A.VALORICMS, '+
                     'A.BASEIPI, '+
                     'A.ALIQUOTAIPI, '+
                     'A.VALORIPI, '+
                     'A.BASEST, '+
                     'A.ALIQUOTAST, '+
                     'A.VALORST, '+
                     'A.CODSUBGRUPO, '+
                     'A.VALORQUILO, '+
                     'A.VALORUNITORIGINAL, '+
                     //iif(((ultimodesmembramento) and (status <> 'Montagem')), '0,', 'CASE WHEN (A.ENVIADO = 1) THEN 0 ELSE A.ENVIADO END,') +
                     'A.ENVIADO, ' +
                     'A.obsDigitada, '+
                     ' CAST(A.NSEQITEM  AS VARCHAR(5)) + ''/'' +' + QuotedStr(IntToStr(iQtdeItens)) + ',' +
               //      ' CAST(ROW_NUMBER() OVER(ORDER BY A.NSEQITEM)  AS VARCHAR(5)) + ''/'' +' + QuotedStr(IntToStr(iQtdeItens)) + ',' +
                     'A.TAG, ' +
                     'A.obsOPC '+
                'FROM CRMITEMMOVIMENTO A, '+
                'CRMMOVIMENTO B '+
                'WHERE A.CODCOLIGADA = B.CODCOLIGADA AND A.IDMOV = B.IDMOV '+
                'AND A.IDMOV = '+IntToStr(idmovorigem)+' '+
                'AND A.CODCOLIGADA = '+IntToStr(fGetColigada)+') SET NOCOUNT ON ';

    pExec(txt);

    if sStatusOrig = 'Pedido de Venda' then
      GravaDescFichaTecnica(idmovorigem);

    with dmPrincipal.sqlAux1 do
    begin
      {
      txt := 'select id,'+
                    'codcoligada,'+
                    'idmov,'+
                    'nseqitem,'+
                    'id_crmEstruVenda,'+
                    'valor, '+
                    'valorOriginal, '+
                    'qtde '+
               'from crmPedItemAcess '+
              'where codcoligada = '+IntToStr(fGetColigada)+' '+
                'and idmov = '+IntToStr(idmovorigem)+' ';
      Close;
      CommandText := txt;
      Open;

      while not(eof) do
      begin
        id := GeraCodigo('IDPedI_EV', 'C');
        txt := 'insert into crmPedItemAcess(id, '+
                                           'id_crmEstruVenda, '+
                                           'valor, '+
                                           'valorOriginal, '+
                                           'qtde, '+
                                           'codcoligada, '+
                                           'idmov, '+
                                           'nseqitem,' +
                                           'enviado) '+
                                   'values('+inttostr(id)+', '+
                                            fieldbyname('id_crmEstruVenda').AsString+', '+
                                            StringReplace(fieldbyname('valor').AsString,',','.', [rfReplaceAll,rfIgnoreCase])+', '+
                                            StringReplace(fieldbyname('valorOriginal').AsString,',','.', [rfReplaceAll,rfIgnoreCase])+', '+
                                            StringReplace(fieldbyname('qtde').AsString,',','.', [rfReplaceAll,rfIgnoreCase])+', '+
                                            fieldbyname('codcoligada').AsString+', '+
                                            inttostr(idmov)+', '+
                                            fieldbyname('NSEQITEM').AsString+',0) ';
        //
        dmPrincipal.sqlAux2.Close;
        dmPrincipal.sqlAux2.CommandText := txt;
        dmPrincipal.sqlAux2.ExecSQL;
        //
        Next;
      end;    }

      // estrutura
      txt := 'SELECT E.CODCOLIGADA,'+
                    'E.ID, ' +
                    'E.NSEQITMMOV,'+
                    'E.CODCOLPRD,'+
                    'E.IDPRD,'+
                    'E.VALOR,'+
                    'E.VALORORIGINAL,'+
                    iif(statusOrigem = 'Pedido de Venda', ' (E.QTDE * I.QUANTIDADE) AS QTDE, ', ' E.QTDE, ')+
                    'ISNULL(E.IDORIGEM,0)IDORIGEM, '+
                    'ISNULL(E.IDPEDIDO,0)IDPEDIDO, '+
                    'I.QUANTIDADE QTDEITEM, ISNULL(A.ENVIADO, 1) ENVIADO ' +
               'FROM CRMESTRUVENDAPRODUTOS E (NOLOCK) '+
              ' INNER JOIN CRMITEMMOVIMENTO I ON E.CODCOLIGADA = I.CODCOLIGADA AND E.IDMOV = I.IDMOV AND E.NSEQITMMOV = I.NSEQITEM ' +
              ' LEFT JOIN crmPedItemAcess A ON A.codcoligada = E.CODCOLIGADA AND A.idmov = E.IDMOV AND A.nseqitem = E.NSEQITMMOV AND A.id_crmEstruVenda = E.ID ' +
              ' AND I.NSEQITEM = E.NSEQITMMOV ' +
              'WHERE E.CODCOLIGADA = '+IntToStr(fGetColigada)+
              '  AND E.IDMOV = '+IntToStr(idmovorigem);
      Close;
      CommandText := txt;
      Open;



      while not(eof) do
      begin
        id := GeraCodigo( 'IDESTRUVENDAPRODUTOS', 'C' );

       { if sStatusOrig = 'Pedido de Venda' then
          fQtde := FieldByName('QTDE').AsFloat * FieldByName('QTDEITEM').AsFloat
        else
          fQtde := FieldByName('QTDE').AsFloat;   }


        txt := ' INSERT INTO CRMESTRUVENDAPRODUTOS ( '+
                   '             CODCOLIGADA,        '+
                   '             IDMOV,              '+
                   '             NSEQITMMOV,         '+
                   '							ID,                '+
                   '							CODCOLPRD,         '+
                   '							IDPRD,             '+
                   '							VALOR,             '+
                   '              VALORORIGINAL,     '+
                   '							QTDE,              '+
                   '							IDORIGEM,          '+
                    '							IDPEDIDO)          '+
                   '			 VALUES (                  '+
                    IntToStr(FieldByName('codcoligada').AsInteger) +
                    ',' + IntToStr(idMov) +
                    ',' + IntToStr(FieldByName('NSEQITMMOV').AsInteger) +
                    ',' + IntToStr(id) +
                    ',' + IntToStr(FieldByName('CODCOLPRD').AsInteger) +
                    ',' + IntToStr(FieldByName('IDPRD').AsInteger) +
                    ','+ StringReplace(
                      StringReplace( FloatToStr(FieldByName('valor').AsFloat),
                      '.', '', [rfReplaceAll, rfIgnoreCase])
                    , ',', '.', [rfReplaceAll, rfIgnoreCase]) +
                    ','+ StringReplace(
                      StringReplace( FloatToStr(FieldByName('valorOriginal').AsFloat),
                      '.', '', [rfReplaceAll, rfIgnoreCase])
                    , ',', '.', [rfReplaceAll, rfIgnoreCase]) +
                    ',' + StringReplace(
                      StringReplace( FloatToStr(FieldByName('QTDE').AsFloat),
                      '.', '', [rfReplaceAll, rfIgnoreCase])
                    , ',', '.', [rfReplaceAll, rfIgnoreCase])  +
                      ',' + FieldByName('ID').AsString +
                      ',' + FieldByName('ID').AsString +
                    ') SET NOCOUNT ON ';

        //
        dmPrincipal.sqlAux2.Close;
        dmPrincipal.sqlAux2.CommandText := txt;
        dmPrincipal.sqlAux2.ExecSQL;
        //


        qAux.Close;
        qAux.SQL.Text := ' SELECT ID FROM CRMPEDITEMACESS (NOLOCK) WHERE IDMOV = '   +
                         IntToStr(idmovorigem) + ' AND ID_CRMESTRUVENDA = ' +
                         FieldByName('ID').AsString  +
                         ' AND NSEQITEM = ' + FieldByName('NSEQITMMOV').AsString +
                         ' AND CODCOLIGADA = '  + IntToStr(fGetColigada);

        qAux.Open;

        if qAux.IsEmpty then
          idorigem := 0
        else
          idorigem := qAux.fieldbyname('ID').AsInteger;

        iditem := GeraCodigo('IDPedI_EV', 'C');
        txt := 'insert into crmPedItemAcess(id, '+
                                           'id_crmEstruVenda, '+
                                           'valor, '+
                                           'valorOriginal, '+
                                           'qtde, '+
                                           'qtdebaixada, '+
                                           'codcoligada, '+
                                           'idmov, '+
                                           'nseqitem,' +
                                           'enviado, '+
                                           'idorigem, '+
                                           'idpedido) '+
                                   'values('+inttostr(iditem)+', '+
                                            inttostr(id)+', '+
                                            StringReplace(fieldbyname('valor').AsString,',','.', [rfReplaceAll,rfIgnoreCase])+', '+
                                            StringReplace(fieldbyname('valorOriginal').AsString,',','.', [rfReplaceAll,rfIgnoreCase])+', '+
                                            StringReplace(FieldByName('QTDE').AsString,',','.', [rfReplaceAll,rfIgnoreCase])+', ' +
                                            StringReplace(FieldByName('QTDE').AsString,',','.', [rfReplaceAll,rfIgnoreCase])+', ' +
                                            fieldbyname('codcolprd').AsString+', '+
                                            inttostr(idmov)+', '+
                                            fieldbyname('NSEQITMMOV').AsString+',' + iif(((status <> 'Montagem') and ((fieldbyname('ENVIADO').AsInteger = 1) or (ultimodesmembramento))), '0', fieldbyname('ENVIADO').AsString) + ',' +
                                            IntToStr(idorigem)  + ',' +
                                            IntToStr(idorigem)  + ') SET NOCOUNT ON';
        //
        dmPrincipal.sqlAux2.Close;
        dmPrincipal.sqlAux2.CommandText := txt;
        dmPrincipal.sqlAux2.ExecSQL;

        Next;
      end;









      idmovalt := iif(idmovorigempedido > 0,  idmovorigempedido, idmovorigem);


      txt := 'select A.id, '+
                    'A.codcoligada, '+
                    'A.idmov, '+
                    'A.nseqitem, '+
                    'A.descricao, '+
                    'A.valor, '+
                    'A.valorOriginal, '+
                    '(A.qtde * I.QUANTIDADE) AS qtde, ' +
                    'isnull(A.idprd,0)idprd, '+
                    'A.enviado, ' +
                    'A.INCLUSAOPC, I.QUANTIDADE QTDEITEM ' +
               'from crmPedItemAcess2 A '+
               ' INNER JOIN CRMITEMMOVIMENTO I ON A.CODCOLIGADA = I.CODCOLIGADA AND A.IDMOV = I.IDMOV ' +
               ' AND A.NSEQITEM = I.NSEQITEM ' +
               ' WHERE A.CODCOLIGADA = '+IntToStr(fGetColigada)+
               ' AND A.IDMOV = '+IntToStr(idmovalt);
      Close;
      CommandText := txt;
      Open;

      while not(eof) do
      begin

       { if sStatusOrig = 'Pedido de Venda' then
          fQtde := FieldByName('QTDE').AsFloat * FieldByName('QTDEITEM').AsFloat
        else
          fQtde := FieldByName('QTDE').AsFloat;     }


        id := GeraCodigo('IDPedI_EV2', 'C');


        txt := 'insert into crmPedItemAcess2(id, '+
                                            'codcoligada, '+
                                            'idmov, '+
                                            'nseqitem, '+
                                            'descricao, '+
                                            'valor, '+
                                            'valorOriginal, '+
                                            'qtde, ' +
                                            'qtdebaixada, ' +
                                            'idprd,' +
                                            'enviado, '+
                                            'idorigem, '+
                                            'INCLUSAOPC, idpedido) '+
                                    'values('+inttostr(id)+', '+
                                             fieldbyname('CODCOLIGADA').AsString+', '+
                                             inttostr(idmov)+', '+
                                             fieldbyname('NSEQITEM').AsString+', '''+
                                             fieldbyname('Descricao').AsString+''', '+
                                             StringReplace(fieldbyname('Valor').AsString,',','.', [rfReplaceAll,rfIgnoreCase])+', '+
                                             StringReplace(fieldbyname('ValorOriginal').AsString,',','.', [rfReplaceAll,rfIgnoreCase])+', '+
                                             StringReplace(FieldByName('QTDE').AsString,',','.', [rfReplaceAll,rfIgnoreCase]) +', '+
                                             StringReplace(FieldByName('QTDE').AsString,',','.', [rfReplaceAll,rfIgnoreCase]) +', '+
                                             fieldbyname('IDPRD').AsString+',' + iif(((status <> 'Montagem') and ((dmPrincipal.sqlAux1.fieldbyname('ENVIADO').AsInteger = 1) or (ultimodesmembramento))), '0', fieldbyname('ENVIADO').AsString) + ',' +
                                             fieldbyname('ID').AsString + ',' +
                                             IntToStr(fieldbyname('INCLUSAOPC').AsInteger) + ',' +
                                             fieldbyname('ID').AsString+')' ;
        dmPrincipal.sqlAux2.Close;
        dmPrincipal.sqlAux2.CommandText := txt;
        dmPrincipal.sqlAux2.ExecSQL;



        {if sStatusOrig = 'Pedido de Venda' then
        begin
          txt := ' UPDATE CRMITMFICHATECNICA SET IDEXTRA = ' +  inttostr(id)   +
                 ' WHERE IDEXTRA = ' +  fieldbyname('ID').AsString;

          dmPrincipal.sqlAux2.Close;
          dmPrincipal.sqlAux2.CommandText := txt;
          dmPrincipal.sqlAux2.ExecSQL;

          txt := ' UPDATE CRMITMFICHATECNICADESC SET IDITEM = ' +  inttostr(id)   + ',' +
                 ' IDITEMORIG =  ' +  fieldbyname('ID').AsString +
                 ' WHERE IDITEM = ' +  fieldbyname('ID').AsString +
                 ' AND TIPO = ''E'' ' ;

          dmPrincipal.sqlAux2.Close;
          dmPrincipal.sqlAux2.CommandText := txt;
          dmPrincipal.sqlAux2.ExecSQL;
        end;          }



        //
        Next;
      end;

      if (status = 'Montagem') or (status = 'Expedição') then
      begin
        txt := 'select A.id, '+
                      'A.codcoligada, '+
                      'A.idmov, '+
                      'A.nseqitem, '+
                      'A.descricao, '+
                      'A.valor, '+
                      'A.valorOriginal, '+
                      'A.qtde, ' +
                      'isnull(A.idprd,0)idprd, '+
                      'A.enviado, ' +
                      'A.INCLUSAOPC, I.QUANTIDADE QTDEITEM ' +
                 'from crmPedItemAcess2 A '+
                 ' INNER JOIN CRMITEMMOVIMENTO I ON A.CODCOLIGADA = I.CODCOLIGADA AND A.IDMOV = I.IDMOV ' +
                 ' AND A.NSEQITEM = I.NSEQITEM ' +
                 ' WHERE A.CODCOLIGADA = '+IntToStr(fGetColigada)+
                 ' AND A.IDMOV = '+IntToStr(idmovorigem);
        Close;
        CommandText := txt;
        Open;

        while not(eof) do
        begin
          txt := 'UPDATE crmPedItemAcess2 SET ENVIADO = ' + iif(FieldByName('enviado').AsInteger = 1, '1', '3') +
            ' WHERE CODCOLIGADA = 1 AND IDMOV = ' + inttostr(idmov) + ' AND nseqitem = ' + FieldByName('nseqitem').AsString +
            '   AND descricao = ' + quotedStr(FieldByName('descricao').AsString);
          dmPrincipal.sqlAux2.Close;
          dmPrincipal.sqlAux2.CommandText := txt;
          dmPrincipal.sqlAux2.ExecSQL;

          Next;
        end;
      end;

      // barramento
      txt := ' select B.codcoligada,' +
             '        B.nseqitem,' +
             '        B.descricao,' +
             '        B.valor,' +
             '        B.valorOriginal,'+
             '        B.qtde,' +
             '        B.sel, ' +
             '        I.QUANTIDADE QTDEITEM ' +
             ' FROM CRMPEDITEMACESSBARRAMENTOS (NOLOCK) B ' +
             ' INNER JOIN CRMITEMMOVIMENTO I ON B.CODCOLIGADA = I.CODCOLIGADA AND B.IDMOV = I.IDMOV ' +
             ' AND B.NSEQITEM = I.NSEQITEM ' +
             ' WHERE B.CODCOLIGADA = ' + IntToStr(fGetColigada)+' '+
             '   AND B.IDMOV = ' + IntToStr(idmovorigem)+' ';
      Close;
      CommandText := txt;
      Open;
      while not(eof) do
      begin
        { if sStatusOrig = 'Pedido de Venda' then
          fQtde := FieldByName('QTDE').AsFloat * FieldByName('QTDEITEM').AsFloat
        else
          fQtde := FieldByName('QTDE').AsFloat;  }


        id := GeraCodigo('IDPedI_BARRAMENTO', 'C');
        txt := 'insert into crmPedItemAcessBARRAMENTOS(id, '+
                                                      'codcoligada, '+
                                                      'idmov, '+
                                                      'nseqitem, '+
                                                      'descricao, '+
                                                      'valor, '+
                                                      'valorOriginal, '+
                                                      'qtde,  '+
                                                      'sel )  '+
                                              'values('+inttostr(id)+', '+
                                                       fieldbyname('CODCOLIGADA').AsString+', '+
                                                       inttostr(idmov)+', '+
                                                       fieldbyname('NSEQITEM').AsString+', '''+
                                                       fieldbyname('Descricao').AsString+''', '+
                                                       StringReplace(fieldbyname('Valor').AsString,',','.', [rfReplaceAll,rfIgnoreCase])+','+
                                                       StringReplace(fieldbyname('ValorOriginal').AsString,',','.', [rfReplaceAll,rfIgnoreCase])+','+
                                                       StringReplace(FieldByName('QTDE').AsString,',','.', [rfReplaceAll,rfIgnoreCase])+','+
                                                       IntToStr(fieldbyname('sel').AsInteger) +
                                               ') ';
        //
        dmPrincipal.sqlAux2.Close;
        dmPrincipal.sqlAux2.CommandText := txt;
        dmPrincipal.sqlAux2.ExecSQL;
        //
        Next;
      end;


      // desvios
      txt := ' select * ' +
             ' FROM CRMDESVIO (NOLOCK) ' +
             ' WHERE CODCOLIGADA = ' + IntToStr(fGetColigada)+' '+
             '   AND IDMOVPEDIDO = ' + IntToStr(idmovorigem)+' ';
      Close;
      CommandText := txt;
      Open;

      while not(eof) do
      begin
        id := GeraCodigo('IDDESVIO', 'C');

        txt := 'insert into CRMDESVIO(iddesvio, '+
                                                      'codcoligada, '+
                                                      'idmovpedido, '+
                                                      'descricao, '+
                                                      'data, '+
                                                      'codusuario )  '+
                                              'values('+inttostr(id)+', '+
                                                       fieldbyname('CODCOLIGADA').AsString+', '+
                                                       inttostr(idmov)+', '+
                                                       QuotedStr(fieldbyname('Descricao').AsString) + ', '+
                                                       QuotedStr(FormatDateTime('YYYY-MM-DD HH:NN:SS', fieldbyname('data').AsDateTime)) + ', '+
                                                       QuotedStr(fieldbyname('codusuario').AsString) +
                                               ') ';
        //
        dmPrincipal.sqlAux2.Close;
        dmPrincipal.sqlAux2.CommandText := txt;
        dmPrincipal.sqlAux2.ExecSQL;
        //
        Next;
      end;

      // info
      txt := ' select * ' +
             ' FROM CRMINFOTECNICA (NOLOCK) ' +
             ' WHERE CODCOLIGADA = ' + IntToStr(fGetColigada)+' '+
             '   AND IDMOVPEDIDO = ' + IntToStr(idmovorigem)+' ';
      Close;
      CommandText := txt;
      Open;

      while not(eof) do
      begin
        id := GeraCodigo('IDINFOTECNICA', 'C');

        txt := 'insert into CRMINFOTECNICA(idinfotecnica, '+
                                                      'codcoligada, '+
                                                      'idmovpedido, '+
                                                      'descricao, '+
                                                      'data, '+
                                                      'codusuario )  '+
                                              'values('+inttostr(id)+', '+
                                                       fieldbyname('CODCOLIGADA').AsString+', '+
                                                       inttostr(idmov)+', '+
                                                       QuotedStr(fieldbyname('Descricao').AsString) + ', '+
                                                       QuotedStr(FormatDateTime('YYYY-MM-DD HH:NN:SS', fieldbyname('data').AsDateTime)) + ', '+
                                                       QuotedStr(fieldbyname('codusuario').AsString) +
                                               ') ';
        //
        dmPrincipal.sqlAux2.Close;
        dmPrincipal.sqlAux2.CommandText := txt;
        dmPrincipal.sqlAux2.ExecSQL;
        //
        Next;
      end;

      // histórico revisão
      txt := ' select * ' +
             ' FROM CRMMOVIMENTOREVISAO (NOLOCK) ' +
             ' WHERE CODCOLIGADA = ' + IntToStr(fGetColigada)+' '+
             '   AND IDMOV = ' + IntToStr(idmovorigem)+' ';
      Close;
      CommandText := txt;
      Open;

      while not(eof) do
      begin
//        id := GeraCodigo('CRMMOVIMENTOREVISAO', 'C');

        txt := 'insert into CRMMOVIMENTOREVISAO( ' +
                                                      'CODCOLIGADA, '+
                                                      'IDMOV, '+
                                                      'REVISAO, ' +
                                                      'DESCRICAO, '+
                                                      'DATA, ' +
                                                      'USUARIO, ' +
                                                      'DATAALTERACAO, ' +
                                                      'USUARIOALTERACAO )  '+
                                              'values(' +
                                                       fieldbyname('CODCOLIGADA').AsString+', '+
                                                       inttostr(IDMOV)+', '+
                                                       fieldbyname('REVISAO').AsString + ', '+
                                                       QuotedStr(fieldbyname('DESCRICAO').AsString) + ', ' +
                                                       QuotedStr(FormatDateTime('YYYY-MM-DD HH:NN:SS', fieldbyname('DATA').AsDateTime)) + ', '+
                                                       QuotedStr(fieldbyname('USUARIO').AsString) + ', ' +
                                                       QuotedStr(FormatDateTime('YYYY-MM-DD HH:NN:SS', fieldbyname('DATAALTERACAO').AsDateTime)) + ', '+
                                                       QuotedStr(fieldbyname('USUARIOALTERACAO').AsString) +
                                               ') ';
        //
        dmPrincipal.sqlAux2.Close;
        dmPrincipal.sqlAux2.CommandText := txt;
        dmPrincipal.sqlAux2.ExecSQL;
        //
        Next;
      end;


      GravaRelacionamento(idmovorigem,idmov);

      if status = 'Engenharia' then
      begin
        txt := ' INSERT INTO CRMLOGSTATUS (CODCOLIGADA,IDMOV,STATUS,DATA,USUARIO) ' +
               ' VALUES (' + IntToStr(fGetColigada) + ',' + IntToStr(idmovorigem) +  ',' +
               ' ''Aguardando'' ' + ',' + QuotedStr(FormatDateTime('YYYY-MM-DD HH:mm:ss',now)) +  ',' +
               QuotedStr(fGetUsuario) + ')';

        dmPrincipal.sqlAux2.Close;
        dmPrincipal.sqlAux2.CommandText := txt;
        dmPrincipal.sqlAux2.ExecSQL;

      end;



      FreeAndNil(qAux);

      if btrans then
        dmPrincipal.Conn.CommitFreeAndNil(Trans);

      result := idmov;
    end;

    except
    on Exc: Exception do
      begin
        // houve erro? vamos dar um rollback na transação
        if btrans then
           dmPrincipal.Conn.RollbackFreeAndNil(trans);

        ShowMessage('Houve um erro na transação: ' + Exc.Message);
        result := 0;
      end;
  end;

end;

function CountPos(const subtext: string; Text: string): Integer;
begin
  if (Length(subtext) = 0) or (Length(Text) = 0) or (Pos(subtext, Text) = 0)
  then
    Result := 0
  else
    Result := (Length(Text) - Length(StringReplace(Text, subtext, '',
      [rfReplaceAll]))) div Length(subtext);
end;

function CopiaItensPedido(idmovorigem: integer;nummovorigem:String; status,statusOrigem:String; DtEntrega: TDateTime; itens :TListaItens;nseqitens :String = ''): Integer;
var
  txt,numeromov :String;
  sIdMovEst,sIdMovPad,sIdMovExt,sNseqItem,sStatus, sAux, sTipo, sOBS :string;
  idMov, ID,nSeqItem :integer;
  trans: TDBXTransaction;
  I,iditem,idorigem,idpedido: Integer;
  qAux :TSQLQuery;
begin
  txt := '';

  if (frmCadPedido <> Nil) and (frmCadPedido.DesmembraPedido) then
    sOBS := 'PEDIDO DESMEMBRADO DO PP ' + nummovorigem
  else
    sOBS := '';

  dmPrincipal.Conn.CloseDataSets;
  trans := dmPrincipal.Conn.BeginTransaction(TDBXIsolations.ReadCommitted);

  try
    ID := GeraCodigo('PVP000000', 'T');
    idMov := id;

    sTipo := 'P';

    if CountPos('.', nummovorigem) = 1 then
    begin
      sTipo := 'C';
      sAux :=  nummovorigem;
      numeromov :=  nummovorigem + '.' + IntToStr(GeraSequencial(idmovorigem, 'C', nummovorigem));
    end
    else if CountPos('.', nummovorigem) = 2 then
    begin
      sTipo := 'C';
      sAux := AnsiReverseString(nummovorigem);
      sAux := AnsiReverseString(Copy(sAux, 3, Length(sAux)));

      numeromov := sAux + '.' + IntToStr(GeraSequencial(idmovorigem, 'C', sAux));
    end
    else if (status = 'Engenharia') or (status = 'Planejamento') or (status = 'Corte') or
       ((status = 'Expedição') and (statusOrigem = 'Expedição')) then
      numeromov :=  nummovorigem + '.' + IntToStr(GeraSequencial(idmovorigem, 'P', ''))
    else
      numeromov := Format('%6.6d',[idmov]);



    sIdMovEst := '';
    sIdMovPad := '';
    sIdMovExt := '';
    CriaQuery(qAux);

    if itens <> nil then
    begin
      for I := 0 to itens.Count -1 do
        begin
           // Carrego os NSEQITEMS
           if (nSeqItem <> itens.Items[I].NseqItem) then
           begin
             nSeqItem := itens.Items[I].NseqItem;

             if sNseqItem = '' then
               sNseqItem := IntToStr(nSeqItem)
             else
               sNseqItem := sNseqItem + ',' + IntToStr(nSeqItem)
           end;

           // Se for Item Padrao
           if itens.Items[I].ExtPad = 'P' then
           begin
             if (sIdMovEst = '') then
             begin
               sIdMovEst := IntToStr(itens.Items[I].IdEstrutura);
               sIdMovPad := IntToStr(itens.Items[I].IdPadrao);
             end
             else
             begin
               sIdMovEst := sIdMovEst + ',' + IntToStr(itens.Items[I].IdEstrutura);
               sIdMovPad := sIdMovPad + ',' + IntToStr(itens.Items[I].Idpadrao);
             end;
           end
           else
           begin
             if (sIdMovExt = '') then
               sIdMovExt := IntToStr(itens.Items[I].IdExtra)
             else
               sIdMovExt := sIdMovExt + ',' +  IntToStr(itens.Items[I].IdExtra)
           end;
        end;
    end
    else
      sNseqItem := nseqitens;

    if (frmCadPedido <> Nil) and (frmCadPedido.DesmembraPedido) then
      sStatus := ''
    else if status = 'Corte' then
      sStatus := 'Corte'
    else
      sStatus := 'Programação';


    if (frmCadPedido <> Nil) and (frmCadPedido.MantemUsuarioOriginal = True) then
    txt := 'INSERT INTO CRMMOVIMENTO '+
                          '(CODCOLIGADA, '+
                           'IDMOV, '+
                           'STATUS, '+
                           'IDTIPOPEDIDO, '+
                           'DATAEMISSAO, '+
                           'DATAENTREGA, '+
                           'PRAZOENTREGA, '+
                           'CODFILIAL, '+
                           'CODCFO, '+
                           'CODCOLCFO, '+
                           'CODLOC, '+
                           'IDNAT, '+
                           'CODCPG, '+
                           'NUMPEDIDO, '+
                           'CODRPR, '+
                           'IDREVISAOORCAMENTO, '+
                           'ORCAMENTOELABORADOPOR, ' +
                           'CONTATOORCAMENTO, '+
                           'TIPOFRETE, '+
                           'CODTRA, '+
                           'HISTORICO, '+
                           'USUARIOCRIACAO, '+
                           'DATACRIACAO, '+
                           'USUARIOALTERACAO, '+
                           'DATAALTERACAO, '+
                           'VALORBRUTO, '+
                           'VALORLIQUIDO, '+
                           'VALORIPI, '+
                           'VALORST, '+
                           'COMISSAO, '+
                           'INTEGRADO, '+
                           'IDMOTIVO, '+
                           'CODTMV, '+
                           'SERIE, '+
                           'STATUSORIGINAL, '+
                           'MOTIVOBLOQUEIO, '+
                           'MOTIVODESBLOQUEIO, '+
                           'USUARIODESBLOQUEIO, '+
                           'DATADESBLOQUEIO, '+
                           'USUARIOBLOQUEIO, '+
                           'DATABLOQUEIO, '+
                           'USUARIOINTEGRACAO, '+
                           'DATAINTEGRACAO, '+
                           'IDMOVGERADO, '+
                           'NORDEMGERADO, '+
                           'USUARIOESTORNO, '+
                           'DATAESTORNO, '+
                           'OBS, '+
                           'PINTURAEXTINT,			' +
                           'PLACAMONTAGEM,			' +
                           'BASESOLEIRA,			' +
                           'ESPECIALPINTURAEXTINT, ' +
                           'ESPECIALPLACAMONTAGEM, ' +
                           'ESPECIALBASESOLEIRA,   ' +
                           'CAMADAMEDIATEMPO,      ' +
                           'CAMADAMEDIAABRIGADO,   ' +
                           'CAMADAMEDIA,           ' +
                           'LOTERAL7032,           ' +
                           'LOTEMUNSELLN65,        ' +
                           'LOTERAL7035,           ' +
                           'LOTELARANJAMUNSELL25,  ' +
                           'LOTEPRETORAL9011,      ' +
                           'FUNDOPRIMER,           ' +
                           'ESPECIALPINTURAEXTINT2,' +
                           'CAMADAENCONTRADA1,  ' +
                           'CAMADAENCONTRADA2,  ' +
                           'ESPECIALLOTE,       ' +
                           'DESCONTO, '   +
                           'ATIVIDADE, '   +
                           'VALIDADEATIVIDADE, '   +
                           'ACESSOMANUTENCAO, ' +
                           'ALIMENTACAOENTRADA, ' +
                           'ACESSOPINTURA, ' +
                           'GRAUPROTECAO, ' +
                           'NUMEROMOV,'    +
                           'TIPOACESSOTRASEIRO, ' +
                           'ACESSOMANUTENCAOENTRADA, ' +
                           'INSPECAOFINAL, ' +
                           'FLAGOPERACAOTRIANGULAR, ' +
                           'FINALIDADE, ' +
                           'CODCOLCFOTRIANGULAR,' +
                           'CODCFOTRIANGULAR,' +
                           'ACESSOMANUTENCAOSAIDA, ' +
                           'DATAMETAFINALIZACAO, ' +
                           'ENTRADACAMPO, ' +
                           'SAIDACAMPO, ' +
                           'CLIENTEFINAL, ' +
                           'TENSAONOMINAL, ' +
                           'MODELODISJUNTOR, ' +
                           'DISJUNTORENTRADA, ' +
                           'LATERALPERSONALIZADA, ' +
                           'POLODISJUNTORENTRADA, ' +
                           'POLODISJUNTORALIMENTADOR, ' +
                           'TERMINALDISJUNTORENTRADA, ' +
                           'TERMINALALIMENTADORRENTRADA, ' +
                           'DATAREPROGRAMACAO, ' +
                           'CORRENTECC, ' +
                           'CORRENTENOMINAL, ' +
                         'STATUSENG, USUARIOPVAPROVADO, DATAPVAPROVADO )' +
                  '(SELECT CODCOLIGADA, '+
                          INTTOSTR(ID)+', '+
                           QuotedStr(Status) + ', '+
                          'IDTIPOPEDIDO, '+
                          'dateadd(dd,0, datediff(dd,0, getDate())), '+
                          QuotedStr(FormatDateTime('YYYY-MM-DD',dtentrega)) + ',' +
                          'PRAZOENTREGA, '+
                          'CODFILIAL, '+
                          'CODCFO, '+
                          'CODCOLCFO, '+
                          'CODLOC, '+
                          'IDNAT, '+
                          'CODCPG, '+
                          'NUMPEDIDO, '+
                          'CODRPR, '+
                          'IDREVISAOORCAMENTO, '+
                          'ORCAMENTOELABORADOPOR, ' +
                          'CONTATOORCAMENTO, '+
                          'TIPOFRETE, '+
                          'CODTRA, '+
                          'HISTORICO, '+
                          'USUARIOCRIACAO, '+
                          'DATACRIACAO, '+
                          'NULL, '+
                          'NULL, '+
                          'VALORBRUTO, '+
                          'VALORLIQUIDO, '+
                          'VALORIPI, '+
                          'VALORST, '+
                          'COMISSAO, '+
                          '''N'', '+
                          'IDMOTIVO, '+
                          'CODTMV, '+
                          'SERIE, '+
                          'STATUSORIGINAL, '+
                          'null, '+
                          'null, '+
                          'null, '+
                          'null, '+
                          'null, '+
                          'null, '+
                          'null, '+
                          'null, '+
                          'NULL, '+
                          'NULL, '+
                          'NULL, '+
                          'NULL, '+
                           QuotedStr(sOBS) + ', '+
                          'PINTURAEXTINT,			' +
                          'PLACAMONTAGEM,			' +
                          'BASESOLEIRA,			' +
                          'ESPECIALPINTURAEXTINT, ' +
                          'ESPECIALPLACAMONTAGEM, ' +
                          'ESPECIALBASESOLEIRA,   ' +
                          'CAMADAMEDIATEMPO,      ' +
                          'CAMADAMEDIAABRIGADO,   ' +
                          'CAMADAMEDIA,           ' +
                          'LOTERAL7032,           ' +
                          'LOTEMUNSELLN65,        ' +
                          'LOTERAL7035,           ' +
                          'LOTELARANJAMUNSELL25,  ' +
                          'LOTEPRETORAL9011,      ' +
                          'FUNDOPRIMER,           ' +
                          'ESPECIALPINTURAEXTINT2,' +
                          'CAMADAENCONTRADA1,  ' +
                          'CAMADAENCONTRADA2,  ' +
                          'ESPECIALLOTE,       ' +
                          'DESCONTO, ' +
                          'ATIVIDADE, '   +
                          'VALIDADEATIVIDADE, '   +
                          'ACESSOMANUTENCAO, ' +
                          'ALIMENTACAOENTRADA, ' +
                          'ACESSOPINTURA, ' +
                          'GRAUPROTECAO, ' +
                           QuotedStr(numeromov) + ',' +
                           'TIPOACESSOTRASEIRO, ' +
                           'ACESSOMANUTENCAOENTRADA, ' +
                           'INSPECAOFINAL, ' +
                           'FLAGOPERACAOTRIANGULAR, ' +
                           'FINALIDADE, ' +
                           'CODCOLCFOTRIANGULAR,' +
                           'CODCFOTRIANGULAR,' +
                           'ACESSOMANUTENCAOSAIDA, ' +
                           'DATAMETAFINALIZACAO, ' +
                           'ENTRADACAMPO, ' +
                           'SAIDACAMPO, ' +
                           'CLIENTEFINAL, ' +
                           'TENSAONOMINAL, ' +
                           'MODELODISJUNTOR, ' +
                           'DISJUNTORENTRADA, ' +
                           'LATERALPERSONALIZADA, ' +
                           'POLODISJUNTORENTRADA, ' +
                           'POLODISJUNTORALIMENTADOR, ' +
                           'TERMINALDISJUNTORENTRADA, ' +
                           'TERMINALALIMENTADORRENTRADA, ' +
                           'DATAREPROGRAMACAO, ' +
                           'CORRENTECC, ' +
                           'CORRENTENOMINAL, ' +
                           QuotedStr(sStatus) + ', USUARIOPVAPROVADO, DATAPVAPROVADO ' +
                     'FROM CRMMOVIMENTO '+
                    'WHERE IDMOV = '+IntToStr(idmovorigem)+' '+
                      'AND CODCOLIGADA = '+IntToStr(fGetColigada)+') '
    else
    txt := 'INSERT INTO CRMMOVIMENTO '+
                          '(CODCOLIGADA, '+
                           'IDMOV, '+
                           'STATUS, '+
                           'IDTIPOPEDIDO, '+
                           'DATAEMISSAO, '+
                           'DATAENTREGA, '+
                           'PRAZOENTREGA, '+
                           'CODFILIAL, '+
                           'CODCFO, '+
                           'CODCOLCFO, '+
                           'CODLOC, '+
                           'IDNAT, '+
                           'CODCPG, '+
                           'NUMPEDIDO, '+
                           'CODRPR, '+
                           'IDREVISAOORCAMENTO, '+
                           'ORCAMENTOELABORADOPOR, ' +
                           'CONTATOORCAMENTO, '+
                           'TIPOFRETE, '+
                           'CODTRA, '+
                           'HISTORICO, '+
                           'USUARIOCRIACAO, '+
                           'DATACRIACAO, '+
                           'USUARIOALTERACAO, '+
                           'DATAALTERACAO, '+
                           'VALORBRUTO, '+
                           'VALORLIQUIDO, '+
                           'VALORIPI, '+
                           'VALORST, '+
                           'COMISSAO, '+
                           'INTEGRADO, '+
                           'IDMOTIVO, '+
                           'CODTMV, '+
                           'SERIE, '+
                           'STATUSORIGINAL, '+
                           'MOTIVOBLOQUEIO, '+
                           'MOTIVODESBLOQUEIO, '+
                           'USUARIODESBLOQUEIO, '+
                           'DATADESBLOQUEIO, '+
                           'USUARIOBLOQUEIO, '+
                           'DATABLOQUEIO, '+
                           'USUARIOINTEGRACAO, '+
                           'DATAINTEGRACAO, '+
                           'IDMOVGERADO, '+
                           'NORDEMGERADO, '+
                           'USUARIOESTORNO, '+
                           'DATAESTORNO, '+
                           'OBS, '+
                           'PINTURAEXTINT,			' +
                           'PLACAMONTAGEM,			' +
                           'BASESOLEIRA,			' +
                           'ESPECIALPINTURAEXTINT, ' +
                           'ESPECIALPLACAMONTAGEM, ' +
                           'ESPECIALBASESOLEIRA,   ' +
                           'CAMADAMEDIATEMPO,      ' +
                           'CAMADAMEDIAABRIGADO,   ' +
                           'CAMADAMEDIA,           ' +
                           'LOTERAL7032,           ' +
                           'LOTEMUNSELLN65,        ' +
                           'LOTERAL7035,           ' +
                           'LOTELARANJAMUNSELL25,  ' +
                           'LOTEPRETORAL9011,      ' +
                           'FUNDOPRIMER,           ' +
                           'ESPECIALPINTURAEXTINT2,' +
                           'CAMADAENCONTRADA1,  ' +
                           'CAMADAENCONTRADA2,  ' +
                           'ESPECIALLOTE,       ' +
                           'DESCONTO, '   +
                           'ATIVIDADE, '   +
                           'VALIDADEATIVIDADE, '   +
                           'ACESSOMANUTENCAO, ' +
                           'ALIMENTACAOENTRADA, ' +
                           'ACESSOPINTURA, ' +
                           'GRAUPROTECAO, ' +
                           'NUMEROMOV,'    +
                           'TIPOACESSOTRASEIRO, ' +
                           'ACESSOMANUTENCAOENTRADA, ' +
                           'INSPECAOFINAL, ' +
                           'FLAGOPERACAOTRIANGULAR, ' +
                           'FINALIDADE, ' +
                           'CODCOLCFOTRIANGULAR,' +
                           'CODCFOTRIANGULAR,' +
                           'ACESSOMANUTENCAOSAIDA, ' +
                           'DATAMETAFINALIZACAO, ' +
                           'ENTRADACAMPO, ' +
                           'SAIDACAMPO, ' +
                           'CLIENTEFINAL, ' +
                           'TENSAONOMINAL, ' +
                           'MODELODISJUNTOR, ' +
                           'DISJUNTORENTRADA, ' +
                           'LATERALPERSONALIZADA, ' +
                           'POLODISJUNTORENTRADA, ' +
                           'POLODISJUNTORALIMENTADOR, ' +
                           'TERMINALDISJUNTORENTRADA, ' +
                           'TERMINALALIMENTADORRENTRADA, ' +
                           'DATAREPROGRAMACAO, ' +
                           'CORRENTECC, ' +
                           'CORRENTENOMINAL, ' +
                         'STATUSENG, USUARIOPVAPROVADO, DATAPVAPROVADO )' +
                  '(SELECT CODCOLIGADA, '+
                          INTTOSTR(ID)+', '+
                           QuotedStr(Status) + ', '+
                          'IDTIPOPEDIDO, '+
                          'dateadd(dd,0, datediff(dd,0, getDate())), '+
                          QuotedStr(FormatDateTime('YYYY-MM-DD',dtentrega)) + ',' +
                          'PRAZOENTREGA, '+
                          'CODFILIAL, '+
                          'CODCFO, '+
                          'CODCOLCFO, '+
                          'CODLOC, '+
                          'IDNAT, '+
                          'CODCPG, '+
                          'NUMPEDIDO, '+
                          'CODRPR, '+
                          'IDREVISAOORCAMENTO, '+
                          'ORCAMENTOELABORADOPOR, ' +
                          'CONTATOORCAMENTO, '+
                          'TIPOFRETE, '+
                          'CODTRA, '+
                          'HISTORICO, '''+
                          fGetUsuario+''', '+
                          'dateadd(dd,0, datediff(dd,0, getDate())), '+
                          'NULL, '+
                          'NULL, '+
                          'VALORBRUTO, '+
                          'VALORLIQUIDO, '+
                          'VALORIPI, '+
                          'VALORST, '+
                          'COMISSAO, '+
                          '''N'', '+
                          'IDMOTIVO, '+
                          'CODTMV, '+
                          'SERIE, '+
                          'STATUSORIGINAL, '+
                          'null, '+
                          'null, '+
                          'null, '+
                          'null, '+
                          'null, '+
                          'null, '+
                          'null, '+
                          'null, '+
                          'NULL, '+
                          'NULL, '+
                          'NULL, '+
                          'NULL, '+
                           QuotedStr(sOBS) + ', '+
                          'PINTURAEXTINT,			' +
                          'PLACAMONTAGEM,			' +
                          'BASESOLEIRA,			' +
                          'ESPECIALPINTURAEXTINT, ' +
                          'ESPECIALPLACAMONTAGEM, ' +
                          'ESPECIALBASESOLEIRA,   ' +
                          'CAMADAMEDIATEMPO,      ' +
                          'CAMADAMEDIAABRIGADO,   ' +
                          'CAMADAMEDIA,           ' +
                          'LOTERAL7032,           ' +
                          'LOTEMUNSELLN65,        ' +
                          'LOTERAL7035,           ' +
                          'LOTELARANJAMUNSELL25,  ' +
                          'LOTEPRETORAL9011,      ' +
                          'FUNDOPRIMER,           ' +
                          'ESPECIALPINTURAEXTINT2,' +
                          'CAMADAENCONTRADA1,  ' +
                          'CAMADAENCONTRADA2,  ' +
                          'ESPECIALLOTE,       ' +
                          'DESCONTO, ' +
                          'ATIVIDADE, '   +
                          'VALIDADEATIVIDADE, '   +
                          'ACESSOMANUTENCAO, ' +
                          'ALIMENTACAOENTRADA, ' +
                          'ACESSOPINTURA, ' +
                          'GRAUPROTECAO, ' +
                           QuotedStr(numeromov) + ',' +
                           'TIPOACESSOTRASEIRO, ' +
                           'ACESSOMANUTENCAOENTRADA, ' +
                           'INSPECAOFINAL, ' +
                           'FLAGOPERACAOTRIANGULAR, ' +
                           'FINALIDADE, ' +
                           'CODCOLCFOTRIANGULAR,' +
                           'CODCFOTRIANGULAR,' +
                           'ACESSOMANUTENCAOSAIDA, ' +
                           'DATAMETAFINALIZACAO, ' +
                           'ENTRADACAMPO, ' +
                           'SAIDACAMPO, ' +
                           'CLIENTEFINAL, ' +
                           'TENSAONOMINAL, ' +
                           'MODELODISJUNTOR, ' +
                           'DISJUNTORENTRADA, ' +
                           'LATERALPERSONALIZADA, ' +
                           'POLODISJUNTORENTRADA, ' +
                           'POLODISJUNTORALIMENTADOR, ' +
                           'TERMINALDISJUNTORENTRADA, ' +
                           'TERMINALALIMENTADORRENTRADA, ' +
                           'DATAREPROGRAMACAO, ' +
                           'CORRENTECC, ' +
                           'CORRENTENOMINAL, ' +
                           QuotedStr(sStatus) + ', USUARIOPVAPROVADO, DATAPVAPROVADO ' +
                     'FROM CRMMOVIMENTO '+
                    'WHERE IDMOV = '+IntToStr(idmovorigem)+' '+
                      'AND CODCOLIGADA = '+IntToStr(fGetColigada)+') ';

    pExec(txt);

    txt := 'INSERT INTO CRMITEMMOVIMENTO (CODCOLIGADA, '+
                     'IDMOV, '+
                     'NSEQITEM, '+
                     'IDPRD, '+
                     'CODUND, '+
                     'DESCRICAO, '+
                     'QUANTIDADE, '+
                     'SELECAOPRECO, '+
                     'DESCONTOACESSORIOS, ' +
                     'DESCONTOBARRAMENTOS, ' +
                     'OBSERVACAO, ' +
                     'VALORUNITARIO, '+
                     'VALORTOTAL, '+
                     'VALORMANUAL, ' +
                     'DATAENTREGA, '+
                     'PERCENTUALDESCONTO, '+
                     'VALORDESCONTO, '+
                     'DESENHO, '+
                     'HISTORICO, '+
                     'BASEICMS, '+
                     'ALIQUOTAICMS, '+
                     'VALORICMS, '+
                     'BASEIPI, '+
                     'ALIQUOTAIPI, '+
                     'VALORIPI, '+
                     'BASEST, '+
                     'ALIQUOTAST, '+
                     'VALORST, '+
                     'CODSUBGRUPO, '+
                     'VALORQUILO, '+
                     'VALORUNITORIGINAL, '+
                     'obsDigitada, '+
                     'obsOPC, '  +
                     'ENVIADO, ' +
                     'TAG, ' +
                     'VOLUME ) '+
              '(SELECT A.CODCOLIGADA, '+
                      INTTOSTR(ID)+', '+
                     'A.NSEQITEM, '+
                     'A.IDPRD, '+
                     'A.CODUND, '+
                     'A.DESCRICAO, '+
                     'A.QUANTIDADE, '+
                     'A.SELECAOPRECO, '+
                     'A.DESCONTOACESSORIOS, ' +
                     'A.DESCONTOBARRAMENTOS, ' +
                     'A.OBSERVACAO, ' +
                     'A.VALORUNITARIO, '+
                     'A.VALORTOTAL, '+
                     'A.VALORMANUAL, '+
                      QuotedStr(FormatDateTime('YYYY-MM-DD',dtentrega)) + ',' +
                     'A.PERCENTUALDESCONTO, '+
                     'A.VALORDESCONTO, '+
                     'A.DESENHO, '+
                     'A.HISTORICO, '+
                     'A.BASEICMS, '+
                     'A.ALIQUOTAICMS, '+
                     'A.VALORICMS, '+
                     'A.BASEIPI, '+
                     'A.ALIQUOTAIPI, '+
                     'A.VALORIPI, '+
                     'A.BASEST, '+
                     'A.ALIQUOTAST, '+
                     'A.VALORST, '+
                     'A.CODSUBGRUPO, '+
                     'A.VALORQUILO, '+
                     'A.VALORUNITORIGINAL, '+
                     'A.obsDigitada, '+
                     'A.obsOPC, '+
                     '0,' +
                     'A.TAG, ' +
                     'A.VOLUME ' +
                'FROM CRMITEMMOVIMENTO A, '+
                'CRMMOVIMENTO B '+
                'WHERE A.CODCOLIGADA = B.CODCOLIGADA AND A.IDMOV = B.IDMOV '+
                'AND A.IDMOV = '+IntToStr(idmovorigem)+' '+
                ' AND NSEQITEM IN (' + nseqitens + ')' +
                 'AND A.CODCOLIGADA = '+IntToStr(fGetColigada)+') ';

    pExec(txt);

    if (itens <> nil) and (itens.Count > 0) then
    begin

      with dmPrincipal.sqlAux1 do
      begin

        // estrutura
        txt := 'select codcoligada,'+
                      'ID, ' +
                      'NSEQITMMOV,'+
                      'CODCOLPRD,'+
                      'IDPRD,'+
                      'valor,'+
                      'valorOriginal,'+
                      'qtde, '+
                      'COALESCE(IDPEDIDO, 0) IDPEDIDO '+
                 'from CRMESTRUVENDAPRODUTOS (NOLOCK) '+
                'where codcoligada = '+IntToStr(fGetColigada)+' '+
                  'and idmov = '+IntToStr(idmovorigem)+' ';

        if (sIdMovEst <> '') then
        begin
           txt := txt +  'and id in (' + sIdMovEst + ')';

          Close;
          CommandText := txt;
          Open;

          while not(eof) do
          begin
          id := GeraCodigo( 'IDESTRUVENDAPRODUTOS', 'C' );

            txt := ' INSERT INTO CRMESTRUVENDAPRODUTOS ( '+
                       '             CODCOLIGADA,        '+
                       '             IDMOV,              '+
                       '             NSEQITMMOV,         '+
                       '							ID,                '+
                       '							CODCOLPRD,         '+
                       '							IDPRD,             '+
                       '							VALOR,             '+
                       '              VALORORIGINAL,     '+
                       '							QTDE,              '+
                       '							IDPEDIDO,          '+
                       '							IDORIGEM)          '+
                       '			 VALUES (                  '+
                        IntToStr(FieldByName('codcoligada').AsInteger) +
                        ',' + IntToStr(idMov) +
                        ',' + IntToStr(FieldByName('NSEQITMMOV').AsInteger) +
                        ',' + IntToStr(id) +
                        ',' + IntToStr(FieldByName('CODCOLPRD').AsInteger) +
                        ',' + IntToStr(FieldByName('IDPRD').AsInteger) +
                        ','+ StringReplace(
                          StringReplace( FloatToStr(FieldByName('valor').AsFloat),
                          '.', '', [rfReplaceAll, rfIgnoreCase])
                        , ',', '.', [rfReplaceAll, rfIgnoreCase]) +
                        ','+ StringReplace(
                          StringReplace( FloatToStr(FieldByName('valorOriginal').AsFloat),
                          '.', '', [rfReplaceAll, rfIgnoreCase])
                        , ',', '.', [rfReplaceAll, rfIgnoreCase]) +
                        ',' + StringReplace(
                          StringReplace( FloatToStr(FieldByName('qtde').AsFloat),
                          '.', '', [rfReplaceAll, rfIgnoreCase])
                        , ',', '.', [rfReplaceAll, rfIgnoreCase])  +
                          ',' + FieldByName('IDPEDIDO').AsString +
                          ',' + FieldByName('ID').AsString +
                          ')';

            //
            dmPrincipal.sqlAux2.Close;
            dmPrincipal.sqlAux2.CommandText := txt;
            dmPrincipal.sqlAux2.ExecSQL;
          //

            qAux.Close;
            qAux.SQL.Text := ' SELECT ID, COALESCE(IDPEDIDO, 0) IDPEDIDO FROM CRMPEDITEMACESS (NOLOCK) WHERE IDMOV = '   +
                             IntToStr(idmovorigem) + ' AND ID_CRMESTRUVENDA = ' +
                             FieldByName('ID').AsString  +
                             ' AND NSEQITEM = ' + FieldByName('NSEQITMMOV').AsString +
                             ' AND CODCOLIGADA = '  + IntToStr(fGetColigada);

            qAux.Open;

            if qAux.IsEmpty then
            begin
              idorigem := 0;
              idpedido := 0;
            end
            else
            begin
              idorigem := qAux.FieldByName('ID').AsInteger;
              idpedido := qAux.FieldByName('IDPEDIDO').AsInteger;
            end;

            iditem := GeraCodigo('IDPedI_EV', 'C');
            txt := 'insert into crmPedItemAcess(id, '+
                                             'id_crmEstruVenda, '+
                                             'valor, '+
                                             'valorOriginal, '+
                                             'qtde, '+
                                             'codcoligada, '+
                                             'idmov, '+
                                             'nseqitem,' +
                                             'enviado, '+
                                             'idorigem, '+
                                             'idpedido) '+
                                     'values('+inttostr(iditem)+', '+
                                              inttostr(id)+', '+
                                              StringReplace(fieldbyname('valor').AsString,',','.', [rfReplaceAll,rfIgnoreCase])+', '+
                                              StringReplace(fieldbyname('valorOriginal').AsString,',','.', [rfReplaceAll,rfIgnoreCase])+', '+
                                              StringReplace(fieldbyname('qtde').AsString,',','.', [rfReplaceAll,rfIgnoreCase])+', '+
                                              fieldbyname('codcolprd').AsString+', '+
                                              inttostr(idmov)+', '+
                                              fieldbyname('NSEQITMMOV').AsString+',0,' +
                                              IntToStr(idorigem)  + ','+
                                              IntToStr(idpedido)+')';
          //
            dmPrincipal.sqlAux2.Close;
            dmPrincipal.sqlAux2.CommandText := txt;
            dmPrincipal.sqlAux2.ExecSQL;



            Next;
          end;
        end;

        txt := 'select id, '+
                      'codcoligada, '+
                      'idmov, '+
                      'nseqitem, '+
                      'descricao, '+
                      'valor, '+
                      'valorOriginal, '+
                      'qtde, '+
                      'isnull(idprd,0)idprd, '+
                      'enviado, ' +
                      'isnull(inclusaopc, '''') inclusaopc, COALESCE(idpedido, 0) idpedido  ' +
                 'from crmPedItemAcess2 (NOLOCK) '+
                'where codcoligada = '+IntToStr(fGetColigada)+' '+
                  'and idmov = '+IntToStr(idmovorigem)+' ';


        if (sIdMovExt <> '') then
        begin
          txt := txt + ' and id in (' + sIdMovExt + ')';

          Close;
          CommandText := txt;
          Open;

          while not(eof) do
          begin

            qAux.Close;
            qAux.SQL.Text := ' SELECT CODCOLIGADA,IDITMSEQ,IDFICHATECNICA,      ' +
                             ' IDPRD,QTDE,IDMOV,IDEXTRA, DATACRIACAO, USUARIOCRIACAO, DATAALTERACAO, USUARIOALTERACAO FROM CRMITMFICHATECNICA ' +
                             ' WHERE IDEXTRA = :IDEXTRA      ' +
                             ' AND CODCOLIGADA = :CODCOLIGADA                   ' ;

            qAux.ParamByName('IDEXTRA').AsInteger := fieldbyname('ID').AsInteger;
            qAux.ParamByName('CODCOLIGADA').AsInteger := fieldbyname('CODCOLIGADA').AsInteger;
            qAux.Open;



            id := GeraCodigo('IDPedI_EV2', 'C');


            txt := 'insert into crmPedItemAcess2(id, '+
                                                'codcoligada, '+
                                                'idmov, '+
                                                'nseqitem, '+
                                                'descricao, '+
                                                'valor, '+
                                                'valorOriginal, '+
                                                'qtde, '    +
                                                'idprd, '   +
                                                'enviado, '+
                                                'idorigem, '+
                                                'INCLUSAOPC, idpedido) '+
                                        'values('+inttostr(id)+', '+
                                                 fieldbyname('CODCOLIGADA').AsString+', '+
                                                 inttostr(idmov)+', '+
                                                 fieldbyname('NSEQITEM').AsString+', '''+
                                                 fieldbyname('Descricao').AsString+''', '+
                                                 StringReplace(fieldbyname('Valor').AsString,',','.', [rfReplaceAll,rfIgnoreCase])+', '+
                                                 StringReplace(fieldbyname('ValorOriginal').AsString,',','.', [rfReplaceAll,rfIgnoreCase])+', '+
                                                 StringReplace(fieldbyname('qtde').AsString,',','.', [rfReplaceAll,rfIgnoreCase])+', '+
                                                 fieldbyname('IDPRD').AsString+',0,' +
                                                 fieldbyname('ID').AsString+',' +
                                                 IntToStr(fieldbyname('INCLUSAOPC').AsInteger) + ',' +
                                                 fieldbyname('IDPEDIDO').AsString+')' ;
            //
            dmPrincipal.sqlAux2.Close;
            dmPrincipal.sqlAux2.CommandText := txt;
            dmPrincipal.sqlAux2.ExecSQL;
            //

            if not qAux.IsEmpty then
            begin
              txt := ' INSERT INTO CRMITMFICHATECNICA (CODCOLIGADA,IDITMSEQ,IDFICHATECNICA, ' +
                     ' IDPRD,QTDE,IDMOV,DATACRIACAO, USUARIOCRIACAO, DATAALTERACAO, USUARIOALTERACAO, IDEXTRA) ' +
                     ' VALUES ( ' +  fieldbyname('CODCOLIGADA').AsString + ',' + IntToStr(GeraCodigo('CRMITMFICHATECNICA', 'Z', 1)) + ', ' +
                                     qAux.FieldByName('IDFICHATECNICA').AsString + ',' +
                                     'NULL,' +
                                     StringReplace(qAux.fieldbyname('QTDE').AsString,',','.', [rfReplaceAll,rfIgnoreCase]) + ', '+
                                     qAux.FieldByName('IDMOV').AsString + ', '+

                                     QuotedStr(FormatDateTime('YYYY-MM-DD HH:NN:SS', qAux.FieldByName('DATACRIACAO').AsDateTime)) + ',' +
                                     QuotedStr(qAux.FieldByName('USUARIOCRIACAO').AsString) + ',' +
                                     QuotedStr(FormatDateTime('YYYY-MM-DD HH:NN:SS', qAux.FieldByName('DATAALTERACAO').AsDateTime)) + ',' +
                                     QuotedStr(qAux.FieldByName('USUARIOALTERACAO').AsString) + ',' +


                                     inttostr(id) + ')';

               dmPrincipal.sqlAux2.Close;
               dmPrincipal.sqlAux2.CommandText := txt;
               dmPrincipal.sqlAux2.ExecSQL;
            end;



            Next;
          end;
        end;

        // barramento
        txt := ' select codcoligada,' +
               '        nseqitem,' +
               '        descricao,' +
               '        valor,' +
               '        valorOriginal,'+
               '        qtde,' +
               '        sel ' +
               ' from crmPedItemAcessBARRAMENTOS (NOLOCK) ' +
               ' where codcoligada = ' + IntToStr(fGetColigada)+' '+
               '   and idmov = ' + IntToStr(idmovorigem)+' ';
        Close;
        CommandText := txt;
        Open;

        while not(eof) do
        begin
          id := GeraCodigo('IDPedI_BARRAMENTO', 'C');
          txt := 'insert into crmPedItemAcessBARRAMENTOS(id, '+
                                                        'codcoligada, '+
                                                        'idmov, '+
                                                        'nseqitem, '+
                                                        'descricao, '+
                                                        'valor, '+
                                                        'valorOriginal, '+
                                                        'qtde,  '+
                                                        'sel )  '+
                                                'values('+inttostr(id)+', '+
                                                         fieldbyname('CODCOLIGADA').AsString+', '+
                                                         inttostr(idmov)+', '+
                                                         fieldbyname('NSEQITEM').AsString+', '''+
                                                         fieldbyname('Descricao').AsString+''', '+
                                                         StringReplace(fieldbyname('Valor').AsString,',','.', [rfReplaceAll,rfIgnoreCase])+','+
                                                         StringReplace(fieldbyname('ValorOriginal').AsString,',','.', [rfReplaceAll,rfIgnoreCase])+','+
                                                         StringReplace(fieldbyname('qtde').AsString,',','.', [rfReplaceAll,rfIgnoreCase])+','+
                                                         IntToStr(fieldbyname('sel').AsInteger) +
                                                 ') ';
          //
          dmPrincipal.sqlAux2.Close;
          dmPrincipal.sqlAux2.CommandText := txt;
          dmPrincipal.sqlAux2.ExecSQL;
          //
          Next;
        end;

        // desvios
        txt := ' select * ' +
               ' FROM CRMDESVIO (NOLOCK) ' +
               ' WHERE CODCOLIGADA = ' + IntToStr(fGetColigada)+' '+
               '   AND IDMOVPEDIDO = ' + IntToStr(idmovorigem)+' ';
        Close;
        CommandText := txt;
        Open;

        while not(eof) do
        begin
          id := GeraCodigo('IDDESVIO', 'C');

          txt := 'insert into CRMDESVIO(iddesvio, '+
                                                        'codcoligada, '+
                                                        'idmovpedido, '+
                                                        'descricao, '+
                                                        'data, '+
                                                        'codusuario )  '+
                                                'values('+inttostr(id)+', '+
                                                         fieldbyname('CODCOLIGADA').AsString+', '+
                                                         inttostr(idmov)+', '+
                                                         QuotedStr(fieldbyname('Descricao').AsString) + ', '+
                                                         QuotedStr(FormatDateTime('YYYY-MM-DD HH:NN:SS', fieldbyname('data').AsDateTime)) + ', '+
                                                         QuotedStr(fieldbyname('codusuario').AsString) +
                                                 ') ';
          //
          dmPrincipal.sqlAux2.Close;
          dmPrincipal.sqlAux2.CommandText := txt;
          dmPrincipal.sqlAux2.ExecSQL;
          //
          Next;
        end;

      // info
      txt := ' select * ' +
             ' FROM CRMINFOTECNICA (NOLOCK) ' +
             ' WHERE CODCOLIGADA = ' + IntToStr(fGetColigada)+' '+
             '   AND IDMOVPEDIDO = ' + IntToStr(idmovorigem)+' ';
      Close;
      CommandText := txt;
      Open;

      while not(eof) do
      begin
        id := GeraCodigo('IDINFOTECNICA', 'C');

        txt := 'insert into CRMINFOTECNICA(idinfotecnica, '+
                                                      'codcoligada, '+
                                                      'idmovpedido, '+
                                                      'descricao, '+
                                                      'data, '+
                                                      'codusuario )  '+
                                              'values('+inttostr(id)+', '+
                                                       fieldbyname('CODCOLIGADA').AsString+', '+
                                                       inttostr(idmov)+', '+
                                                       QuotedStr(fieldbyname('Descricao').AsString) + ', '+
                                                       QuotedStr(FormatDateTime('YYYY-MM-DD HH:NN:SS', fieldbyname('data').AsDateTime)) + ', '+
                                                       QuotedStr(fieldbyname('codusuario').AsString) +
                                               ') ';
        //
        dmPrincipal.sqlAux2.Close;
        dmPrincipal.sqlAux2.CommandText := txt;
        dmPrincipal.sqlAux2.ExecSQL;
        //
        Next;
      end;

      // histórico revisão
      txt := ' select * ' +
             ' FROM CRMMOVIMENTOREVISAO (NOLOCK) ' +
             ' WHERE CODCOLIGADA = ' + IntToStr(fGetColigada)+' '+
             '   AND IDMOV = ' + IntToStr(idmovorigem)+' ';
      Close;
      CommandText := txt;
      Open;

      while not(eof) do
      begin
//        id := GeraCodigo('CRMMOVIMENTOREVISAO', 'C');

        txt := 'insert into CRMMOVIMENTOREVISAO( ' +
                                                      'CODCOLIGADA, '+
                                                      'IDMOV, '+
                                                      'REVISAO, ' +
                                                      'DESCRICAO, '+
                                                      'DATA, ' +
                                                      'USUARIO, ' +
                                                      'DATAALTERACAO, ' +
                                                      'USUARIOALTERACAO )  '+
                                              'values(' +
                                                       fieldbyname('CODCOLIGADA').AsString+', '+
                                                       inttostr(IDMOV)+', '+
                                                       fieldbyname('REVISAO').AsString + ', '+
                                                       QuotedStr(fieldbyname('DESCRICAO').AsString) + ', ' +
                                                       QuotedStr(FormatDateTime('YYYY-MM-DD HH:NN:SS', fieldbyname('DATA').AsDateTime)) + ', '+
                                                       QuotedStr(fieldbyname('USUARIO').AsString) + ', ' +
                                                       QuotedStr(FormatDateTime('YYYY-MM-DD HH:NN:SS', fieldbyname('DATAALTERACAO').AsDateTime)) + ', '+
                                                       QuotedStr(fieldbyname('USUARIOALTERACAO').AsString) +
                                               ') ';
        //
        dmPrincipal.sqlAux2.Close;
        dmPrincipal.sqlAux2.CommandText := txt;
        dmPrincipal.sqlAux2.ExecSQL;
        //
        Next;
      end;



      end;
    end;

      if statusOrigem = 'Planejamento' then
      begin
        qAux.Close;
        qAux.SQL.Text :=  ' SELECT MAQUINA,HORA,STATUS FROM CRMMOVMAQUINA ' +
                          ' WHERE IDMOV = :IDMOV ';

         qAux.ParamByName('IDMOV').AsInteger := idmovorigem;
         qAux.Open;

         if not(qAux.IsEmpty) and
         (Application.MessageBox('Deseja utilizar as Horas Máquinas informadas no Planejamento ?','CRM',mb_yesno + MB_ICONQUESTION) = idyes) then
         begin
             txt := ' INSERT INTO CRMMOVMAQUINA (IDMOVMAQUINA,CODCOLIGADA,IDMOV,MAQUINA,HORA,STATUS) ' +
                    ' VALUES (:IDMOVMAQUINA,:CODCOLIGADA,:IDMOV,:MAQUINA,:HORA,:STATUS) ';

             while not qAux.Eof do
             begin
               dmPrincipal.sqlAux2.CommandText := txt;
               dmPrincipal.sqlAux2.ParamByName('IDMOVMAQUINA').AsInteger := GeraCodigo('IDMOVMAQUINA','C');
               dmPrincipal.sqlAux2.ParamByName('CODCOLIGADA').AsInteger := fGetColigada;
               dmPrincipal.sqlAux2.ParamByName('IDMOV').AsInteger := idmov;
               dmPrincipal.sqlAux2.ParamByName('MAQUINA').AsString := qAux.FieldByName('MAQUINA').AsString;
               dmPrincipal.sqlAux2.ParamByName('HORA').AsTime := qAux.FieldByName('HORA').AsDateTime;
               dmPrincipal.sqlAux2.ParamByName('STATUS').AsString := qAux.FieldByName('STATUS').AsString;
               dmPrincipal.sqlAux2.ExecSQL;
               qAux.Next;
             end;
         end;
      end;

      FreeAndNil(qAux);

      GravaRelacionamento(idmovorigem,idmov);

      if (frmCadPedido <> Nil) and (frmCadPedido.DesmembraPedido) then
      begin
        txt := ' DELETE CRMESTRUVENDAPRODUTOS '+
                    'WHERE IDMOV = '+IntToStr(idmovorigem)+' '+
                    ' AND NSEQITMMOV IN (' + nseqitens + ')' +
                     'AND CODCOLIGADA = '+IntToStr(fGetColigada);

        pExec(txt);

        txt := ' DELETE crmPedItemAcess '+
                    'WHERE IDMOV = '+IntToStr(idmovorigem)+' '+
                    ' AND NSEQITEM IN (' + nseqitens + ')' +
                     'AND CODCOLIGADA = '+IntToStr(fGetColigada);

        pExec(txt);

        txt := ' DELETE crmPedItemAcess2 '+
                    'WHERE IDMOV = '+IntToStr(idmovorigem)+' '+
                    ' AND NSEQITEM IN (' + nseqitens + ')' +
                     'AND CODCOLIGADA = '+IntToStr(fGetColigada);

        pExec(txt);

        txt := ' DELETE crmPedItemAcessBARRAMENTOS '+
                    'WHERE IDMOV = '+IntToStr(idmovorigem)+' '+
                    ' AND NSEQITEM IN (' + nseqitens + ')' +
                     'AND CODCOLIGADA = '+IntToStr(fGetColigada);

        pExec(txt);

        txt := ' DELETE crmPedItemAcessBARRAMENTOS '+
                    'WHERE IDMOV = '+IntToStr(idmov)+' '+
                    ' AND NSEQITEM NOT IN (SELECT NSEQITEM FROM CRMITEMMOVIMENTO WHERE IDMOV = ' + IntToStr(idmov) + ' AND CODCOLIGADA = ' + IntToStr(fGetColigada) + ')' +
                     'AND CODCOLIGADA = '+IntToStr(fGetColigada);

        pExec(txt);

        txt := ' DELETE CRMITEMMOVIMENTO '+
                    'WHERE IDMOV = '+IntToStr(idmovorigem)+' '+
                    ' AND NSEQITEM IN (' + nseqitens + ')' +
                     'AND CODCOLIGADA = '+IntToStr(fGetColigada);

        pExec(txt);
      end;

      if (frmCadPedido <> Nil) and (frmCadPedido.DesmembraPedido) then
      begin
//        CalculaItens(idmovorigem);
        CalculaTotalPedido(idmovorigem);

//        CalculaItens(idmov);
        CalculaTotalPedido(idmov);
      end
      else
      begin
        // Atualiza o Status
        AtualizaItensPedido(idmovorigem,idmov,itens,nummovorigem,nseqitens, statusOrigem, sTipo, sAux);
      end;


      dmPrincipal.Conn.CommitFreeAndNil(Trans);
      result := idmov;

    except
    on Exc: Exception do
      begin
        // houve erro? vamos dar um rollback na transação
        dmPrincipal.Conn.RollbackFreeAndNil(trans);
        ShowMessage('Houve um erro na transação: ' + Exc.Message);
        result := 0;
      end;
  end;
end;

function VerificaItensConcluidos (idmov: Integer;nseqitem :Integer = 0; nseqsel :String = ''):Boolean;
var
  qAux,qAux2 :TSQLQuery;
  sSQL :String;


  function FoiSelecionado(): Boolean;
  begin
     Result := False;

     if (nseqsel <> '') and (nseqitem > 0) then
     begin
       sSQL :=   ' SELECT NSEQITEM FROM CRMITEMMOVIMENTO (NOLOCK) ' +
                 ' WHERE IDMOV = :IDMOV AND CODCOLIGADA = :CODCOLIGADA ' +
                 ' AND NSEQITEM IN (' + nseqsel + ')';

       qAux2.SQL.Clear;
       qAux2.SQL.Text := sSql;
       qAux2.ParamByName('IDMOV').AsInteger := idmov;
       qAux2.ParamByName('CODCOLIGADA').AsInteger := fGetColigada;
       qAux2.Open;

       while not qAux2.Eof do
       begin
        if qAux2.Fields[0].AsInteger = nseqitem then
        begin
          Result := True;
          FreeAndNil(qAux2);
          break;
        end;

        qAux2.Next;
        end;
     end;
  end;


begin
  Result := False;
  CriaQuery(qAux);
  CriaQuery(qAux2);

  if nseqitem = 0 then
  begin
     sSQL :=   ' SELECT IDMOV FROM CRMITEMMOVIMENTO (NOLOCK) ' +
               ' WHERE IDMOV = :IDMOV AND CODCOLIGADA = :CODCOLIGADA ' +
               ' AND ENVIADO = 0 ';

     qAux.SQL.Text := sSQL;
     qAux.ParamByName('IDMOV').AsInteger := idmov;
     qAux.ParamByName('CODCOLIGADA').AsInteger := fGetColigada;
     qAux.Open;

     if qAux.IsEmpty then
     begin
       Result := True;
       FreeAndNil(qAux);
       Exit;
     end
     else
     begin
       Result := False;
       FreeAndNil(qAux);
       Exit;
     end;
  end
  else
  begin
    sSQL :=          ' SELECT IDMOV FROM CRMITEMMOVIMENTO (NOLOCK) ' +
                     ' WHERE IDMOV = :IDMOV AND CODCOLIGADA = :CODCOLIGADA ' +
                     ' AND ENVIADO = 0 ' +
                     ' AND NSEQITEM = :NSEQITEM ';

    qAux.SQL.Text := sSQL;
    qAux.ParamByName('IDMOV').AsInteger := idmov;
    qAux.ParamByName('CODCOLIGADA').AsInteger := fGetColigada;
    qAux.ParamByName('NSEQITEM').AsInteger := nseqitem;

    qAux.Open;


    if not (ExisteAcessorios(idmov,nseqitem)) then
    begin
      if FoiSelecionado then
        Result := True
      else
        Result := False;

      FreeAndNil(qAux);
      Exit;
    end;
  end;

  if ExisteAcessorios(idmov,nseqitem) then
  begin
    qAux.Close;
    sSQL :=          ' SELECT IDMOV FROM CRMPEDITEMACESS (NOLOCK) ' +
                     ' WHERE IDMOV = :IDMOV AND CODCOLIGADA = :CODCOLIGADA ' +
                     ' AND ENVIADO = 0 ';

    if nseqitem > 0 then
      sSQL := sSQL + ' AND NSEQITEM = :NSEQITEM ';

    qAux.SQL.Text := sSQL;
    qAux.ParamByName('IDMOV').AsInteger := idmov;
    qAux.ParamByName('CODCOLIGADA').AsInteger := fGetColigada;

    if (nseqitem > 0) then
      qAux.ParamByName('NSEQITEM').AsInteger := nseqitem;

    qAux.Open;

    if qAux.IsEmpty then
    begin
      qAux.Close;
      sSQL :=        ' SELECT IDMOV FROM CRMPEDITEMACESS2 (NOLOCK) ' +
                     ' WHERE IDMOV = :IDMOV AND CODCOLIGADA = :CODCOLIGADA ' +
                     ' AND ENVIADO = 0 ';

      if nseqitem > 0 then
        sSQL := sSQL + ' AND NSEQITEM = :NSEQITEM ';

      qAux.SQL.Text := sSQL;
      qAux.ParamByName('IDMOV').AsInteger := idmov;
      qAux.ParamByName('CODCOLIGADA').AsInteger := fGetColigada;

      if (nseqitem > 0) then
        qAux.ParamByName('NSEQITEM').AsInteger := nseqitem;

      qAux.Open;

      if  qAux.IsEmpty then
        Result := true;
    end;
  end;
  FreeAndNil(qAux);
end;


 procedure AtualizaPedidoConcluido(idmov:Integer;idmovorigem:Integer;nummov:String;btrans :Boolean = true;StatusOrigem: String = ''; bEtapaFinalizada: Boolean = true);
 var
   txt,statuseng :String;
   id,iditem :Integer;
   trans: TDBXTransaction;
   qAux :TSQLQuery;
 begin

  if btrans then
  begin
    dmPrincipal.Conn.CloseDataSets;
    trans := dmPrincipal.Conn.BeginTransaction(TDBXIsolations.ReadCommitted);
  end;


  try
    txt := 'INSERT INTO CRMITEMMOVIMENTO (CODCOLIGADA, '+
                       'IDMOV, '+
                       'NSEQITEM, '+
                       'IDPRD, '+
                       'CODUND, '+
                       'DESCRICAO, '+
                       'QUANTIDADE, '+
                       'SELECAOPRECO, '+
                       'DESCONTOACESSORIOS, ' +
                       'DESCONTOBARRAMENTOS, ' +
                       'OBSERVACAO, ' +
                       'VALORUNITARIO, '+
                       'VALORTOTAL, '+
                       'VALORMANUAL, '+
                       'DATAENTREGA, '+
                       'PERCENTUALDESCONTO, '+
                       'VALORDESCONTO, '+
                       'DESENHO, '+
                       'HISTORICO, '+
                       'BASEICMS, '+
                       'ALIQUOTAICMS, '+
                       'VALORICMS, '+
                       'BASEIPI, '+
                       'ALIQUOTAIPI, '+
                       'VALORIPI, '+
                       'BASEST, '+
                       'ALIQUOTAST, '+
                       'VALORST, '+
                       'CODSUBGRUPO, '+
                       'VALORQUILO, '+
                       'VALORUNITORIGINAL, '+
                       'ENVIADO, ' +
                       'obsDigitada, '+
                       'obsOPC, ' +
                       'TAG, ' +
                       'VOLUME ) '+
                '(SELECT A.CODCOLIGADA, '+
                        INTTOSTR(idmov)+', '+
                       'A.NSEQITEM, '+
                       'A.IDPRD, '+
                       'A.CODUND, '+
                       'A.DESCRICAO, '+
                       'A.QUANTIDADE, '+
                       'A.SELECAOPRECO, '+
                       'A.DESCONTOACESSORIOS, ' +
                       'A.DESCONTOBARRAMENTOS, ' +
                       'A.OBSERVACAO, ' +
                       'A.VALORUNITARIO, '+
                       'A.VALORTOTAL, '+
                       'A.VALORMANUAL, '+
                       'A.DATAENTREGA, '+
                       'A.PERCENTUALDESCONTO, '+
                       'A.VALORDESCONTO, '+
                       'A.DESENHO, '+
                       'A.HISTORICO, '+
                       'A.BASEICMS, '+
                       'A.ALIQUOTAICMS, '+
                       'A.VALORICMS, '+
                       'A.BASEIPI, '+
                       'A.ALIQUOTAIPI, '+
                       'A.VALORIPI, '+
                       'A.BASEST, '+
                       'A.ALIQUOTAST, '+
                       'A.VALORST, '+
                       'A.CODSUBGRUPO, '+
                       'A.VALORQUILO, '+
                       'A.VALORUNITORIGINAL, '+
                       iif(bEtapaFinalizada, 'A.ENVIADO, ', '3,') +
                       'A.obsDigitada, '+
                       'A.obsOPC, '+
                       'A.TAG, ' +
                     'A.VOLUME ' +
                  'FROM CRMITEMMOVIMENTO A, '+
                  'CRMMOVIMENTO B '+
                  'WHERE A.CODCOLIGADA = B.CODCOLIGADA AND A.IDMOV = B.IDMOV '+
                  'AND A.IDMOV = '+IntToStr(idmovorigem)+' '+
                  'AND A.CODCOLIGADA = '+IntToStr(fGetColigada)+
                  'AND NSEQITEM NOT IN ( SELECT DISTINCT(NSEQITEM) FROM CRMITEMMOVIMENTO ' +
                  ' WHERE IDMOV = ' + IntToStr(idmov) + ' AND CODCOLIGADA = ' + IntToStr(fGetColigada)   +
                  '))';

      if (frmCadPedido = Nil) or ((frmCadPedido <> Nil) and (not frmCadPedido.DesmembraPedido))   then
        pExec(txt);

      with dmPrincipal.sqlAux1 do
      begin

        // estrutura
        txt := 'select codcoligada,'+
                      'ID, ' +
                      'NSEQITMMOV,'+
                      'CODCOLPRD,'+
                      'IDPRD,'+
                      'valor,'+
                      'valorOriginal,'+
                      'qtde, '+
                      'idpedido '+
                 'from CRMESTRUVENDAPRODUTOS '+
                 'where codcoligada = '+IntToStr(fGetColigada)+' '+
                 ' and idmov = '+IntToStr(idmovorigem)+
                 ' and  id not in (SELECT DISTINCT IDORIGEM FROM CRMESTRUVENDAPRODUTOS ' +
                 ' WHERE IDMOV = ' + IntToStr(idmov) +
                 ' AND CODCOLIGADA = ' + IntToStr(fGetColigada) + ')';
        Close;
        CommandText := txt;
        Open;

        CriaQuery(qAux);

        while not(eof) do
        begin
          id := GeraCodigo( 'IDESTRUVENDAPRODUTOS', 'C' );

          txt := ' INSERT INTO CRMESTRUVENDAPRODUTOS ( '+
                     '             CODCOLIGADA,        '+
                     '             IDMOV,              '+
                     '             NSEQITMMOV,         '+
                     '							ID,                '+
                     '							CODCOLPRD,         '+
                     '							IDPRD,             '+
                     '							VALOR,             '+
                     '              VALORORIGINAL,     '+
                     '							QTDE,              '+
                     '							IDORIGEM,          '+
                     '							IDPEDIDO)          '+
                     '			 VALUES (                  '+
                      IntToStr(FieldByName('codcoligada').AsInteger) +
                      ',' + IntToStr(idMov) +
                      ',' + IntToStr(FieldByName('NSEQITMMOV').AsInteger) +
                      ',' + IntToStr(id) +
                      ',' + IntToStr(FieldByName('CODCOLPRD').AsInteger) +
                      ',' + IntToStr(FieldByName('IDPRD').AsInteger) +
                      ','+ StringReplace(
                        StringReplace( FloatToStr(FieldByName('valor').AsFloat),
                        '.', '', [rfReplaceAll, rfIgnoreCase])
                      , ',', '.', [rfReplaceAll, rfIgnoreCase]) +
                      ','+ StringReplace(
                        StringReplace( FloatToStr(FieldByName('valorOriginal').AsFloat),
                        '.', '', [rfReplaceAll, rfIgnoreCase])
                      , ',', '.', [rfReplaceAll, rfIgnoreCase]) +
                      ',' + StringReplace(
                        StringReplace( FloatToStr(FieldByName('qtde').AsFloat),
                        '.', '', [rfReplaceAll, rfIgnoreCase])
                      , ',', '.', [rfReplaceAll, rfIgnoreCase])  +
                       ',' + FieldByName('ID').AsString +
                       ',' + FieldByName('IDPEDIDO').AsString +
                       ')';

          //
          dmPrincipal.sqlAux2.Close;
          dmPrincipal.sqlAux2.CommandText := txt;
          dmPrincipal.sqlAux2.ExecSQL;
          //

          qAux.Close;
          qAux.SQL.Text := ' SELECT ID,IDPEDIDO FROM CRMPEDITEMACESS WHERE IDMOV = '   +
                         IntToStr(idmovorigem) + ' AND ID_CRMESTRUVENDA = ' +
                         FieldByName('ID').AsString  +
                         ' AND NSEQITEM = ' + FieldByName('NSEQITMMOV').AsString +
                         ' AND CODCOLIGADA = '  + IntToStr(fGetColigada);

          qAux.Open;


          iditem := GeraCodigo('IDPedI_EV', 'C');
          txt := 'insert into crmPedItemAcess(id, '+
                                             'id_crmEstruVenda, '+
                                             'valor, '+
                                             'valorOriginal, '+
                                             'qtde, '+
                                             'codcoligada, '+
                                             'idmov, '+
                                             'nseqitem,' +
                                             'enviado, '+
                                             'idorigem, '+
                                             'idpedido ) '+
                                     'values('+inttostr(iditem)+', '+
                                              inttostr(id)+', '+
                                              StringReplace(fieldbyname('valor').AsString,',','.', [rfReplaceAll,rfIgnoreCase])+', '+
                                              StringReplace(fieldbyname('valorOriginal').AsString,',','.', [rfReplaceAll,rfIgnoreCase])+', '+
                                              StringReplace(fieldbyname('qtde').AsString,',','.', [rfReplaceAll,rfIgnoreCase])+', '+
                                              fieldbyname('codcolprd').AsString+', '+
                                              inttostr(idmov)+', '+
                                              fieldbyname('NSEQITMMOV').AsString+',1,' +
                                              qAux.fieldbyname('ID').AsString  + ','+
                                              qAux.fieldbyname('IDPEDIDO').AsString  + ')';
          //
          dmPrincipal.sqlAux2.Close;
          dmPrincipal.sqlAux2.CommandText := txt;
          dmPrincipal.sqlAux2.ExecSQL;

          Next;
        end;

        txt := 'select id, '+
                      'codcoligada, '+
                      'idmov, '+
                      'nseqitem, '+
                      'descricao, '+
                      'valor, '+
                      'valorOriginal, '+
                      'qtde, ' +
                      'isnull(idprd,0)idprd, '+
                      'enviado, ' +
                      'isnull(inclusaopc, '''') inclusaopc, ' +
                      'idpedido ' +
                 'from crmPedItemAcess2 '+
                ' where codcoligada = '+IntToStr(fGetColigada)+' '+
                ' and idmov = '+IntToStr(idmovorigem) +
                ' and  id not in (SELECT DISTINCT IDORIGEM FROM crmPedItemAcess2 ' +
                ' WHERE IDMOV = ' + IntToStr(idmov) +
                ' AND CODCOLIGADA = ' + IntToStr(fGetColigada) + ')';
        Close;
        CommandText := txt;
        Open;
        while not(eof) do
        begin
          id := GeraCodigo('IDPedI_EV2', 'C');
          txt := 'insert into crmPedItemAcess2(id, '+
                                              'codcoligada, '+
                                              'idmov, '+
                                              'nseqitem, '+
                                              'descricao, '+
                                              'valor, '+
                                              'valorOriginal, '+
                                              'qtde, ' +
                                              'idprd,' +
                                              'enviado, '+
                                              'inclusaopc, ' +
                                              'idorigem, '+
                                              'idpedido) '+
                                      'values('+inttostr(id)+', '+
                                               fieldbyname('CODCOLIGADA').AsString+', '+
                                               inttostr(idmov)+', '+
                                               fieldbyname('NSEQITEM').AsString+', '''+
                                               fieldbyname('Descricao').AsString+''', '+
                                               StringReplace(fieldbyname('Valor').AsString,',','.', [rfReplaceAll,rfIgnoreCase])+', '+
                                               StringReplace(fieldbyname('ValorOriginal').AsString,',','.', [rfReplaceAll,rfIgnoreCase])+', '+
                                               StringReplace(fieldbyname('qtde').AsString,',','.', [rfReplaceAll,rfIgnoreCase]) +', '+
                                               fieldbyname('IDPRD').AsString+',1,' +
                                               fieldbyname('INCLUSAOPC').AsString + ',' +
                                               fieldbyname('ID').AsString + ',' +
                                               fieldbyname('IDPEDIDO').AsString+')' ;
          //
          dmPrincipal.sqlAux2.Close;
          dmPrincipal.sqlAux2.CommandText := txt;
          dmPrincipal.sqlAux2.ExecSQL;
          //
          Next;
        end;

        // Atualiza pra STATUS 2

         // Atualiza pra STATUS 2
        txt := ' UPDATE CRMPEDITEMACESS SET ENVIADO = 3 WHERE ENVIADO = 1 ' +
               ' AND CODCOLIGADA = ' + IntToStr(fGetColigada) +
               ' AND IDMOV = ' + IntToStr(idmov);

        pExec(txt);

        txt := ' UPDATE CRMPEDITEMACESS2 SET ENVIADO = 3 WHERE ENVIADO = 1 ' +
               ' AND CODCOLIGADA = ' + IntToStr(fGetColigada) +
               ' AND IDMOV = ' + IntToStr(idmov);

        pExec(txt);

        txt := ' UPDATE CRMITEMMOVIMENTO SET ENVIADO = 3 WHERE ENVIADO = 1 ' +
               ' AND CODCOLIGADA = ' + IntToStr(fGetColigada) +
               ' AND IDMOV = ' + IntToStr(idmov);

        pExec(txt);




       if (StatusOrigem = 'Planejamento')  then
       begin
         txt := ' UPDATE CRMPEDITEMACESS SET ENVIADO = 1 WHERE ENVIADO = 0 ' +
                 ' AND CODCOLIGADA = ' + IntToStr(fGetColigada) +
                 ' AND IDMOV = ' + IntToStr(idmov);

          pExec(txt);

          txt := ' UPDATE CRMPEDITEMACESS2 SET ENVIADO = 1 WHERE ENVIADO = 0 ' +
                 ' AND CODCOLIGADA = ' + IntToStr(fGetColigada) +
                 ' AND IDMOV = ' + IntToStr(idmov);

         pExec(txt);

          txt := ' UPDATE CRMITEMMOVIMENTO SET ENVIADO = 1 WHERE ENVIADO = 0 ' +
                 ' AND CODCOLIGADA = ' + IntToStr(fGetColigada) +
                 ' AND IDMOV = ' + IntToStr(idmov);

          pExec(txt);
       end;


     {   if not ExisteAcessorios(idmov) then
        begin
          txt := ' UPDATE CRMITEMMOVIMENTO SET ENVIADO = 2 WHERE ENVIADO = 0 ' +
                 ' AND CODCOLIGADA = ' + IntToStr(fGetColigada) +
                 ' AND IDMOV = ' + IntToStr(idmov);

          pExec(txt);
        end
        else
        begin  }
       {   txt := ' UPDATE CRMITEMMOVIMENTO SET ENVIADO = 2 WHERE ENVIADO = 0 ' +
                 ' AND CODCOLIGADA = ' + IntToStr(fGetColigada) +
                 ' AND IDMOV = ' + IntToStr(idmov);

          pExec(txt);   }

     {     txt := ' UPDATE CRMITEMMOVIMENTO SET ENVIADO = 1 WHERE ENVIADO = 1 ' +
                 ' AND CODCOLIGADA = ' + IntToStr(fGetColigada) +
                 ' AND IDMOV = ' + IntToStr(idmov);

          pExec(txt);      }
      //  end;

          if StatusOrigem = 'Engenharia' then
            statuseng := 'Programação'
          else
            statuseng := 'Aguardando';


          // Atualiza o Status e o número do Movimento
          txt := ' UPDATE CRMMOVIMENTO SET STATUSENG = ' + QuotedStr(statuseng) +
                 iif(bEtapaFinalizada, ', NUMEROMOV = ' + QuotedStr(nummov), '') +
                 ' WHERE CODCOLIGADA = ' + IntToStr(fGetColigada) +
                 ' AND IDMOV = ' + IntToStr(idmov);

          pExec(txt);




        FreeAndNil(qAux);

        if btrans then
          dmPrincipal.Conn.CommitFreeAndNil(Trans);

    end;
    except
    on Exc: Exception do
      begin
        // houve erro? vamos dar um rollback na transação
        if btrans then
           dmPrincipal.Conn.RollbackFreeAndNil(trans);
        ShowMessage('Houve um erro na transação: ' + Exc.Message);
      end;
  end;
 end;


 function ExisteAcessorios (idmov:Integer; nseqitem :Integer = 0 ) :Boolean;
 var
   qAux,qAux2 :TSQLQuery;
 begin
   Result := False;
   CriaQuery(qAux);
   CriaQuery(qAux2);

   if nseqitem = 0 then
   begin
     qAux.SQL.Text := ' SELECT DISTINCT NSEQITEM FROM CRMITEMMOVIMENTO ' +
                      ' WHERE CODCOLIGADA = ' + IntToStr(fGetColigada)  +
                      ' AND IDMOV = ' + IntToStr(idmov) ;

     qAux.Open;

     while not qAux.Eof do
     begin
       qAux2.SQL.Text :=  ' SELECT IDMOV FROM CRMPEDITEMACESS (NOLOCK) ' +
                          ' WHERE CODCOLIGADA = ' + IntToStr(fGetColigada) +
                          ' AND IDMOV = ' + IntToStr(idmov) +
                          ' AND NSEQITEM = ' + qAux.Fields[0].AsString;

       qAux2.Open;

       if not qAux2.IsEmpty then
       begin
         Result := True;
         break;
       end
       else
       begin
         qAux2.Close;
         qAux2.SQL.Text := ' SELECT IDMOV FROM CRMPEDITEMACESS2 (NOLOCK) ' +
                          ' WHERE CODCOLIGADA = ' + IntToStr(fGetColigada) +
                          ' AND IDMOV = ' + IntToStr(idmov) +
                          ' AND NSEQITEM = ' + qAux.Fields[0].AsString;

         qAux2.Open;

         if not qAux2.IsEmpty then
         begin
           Result := True;
           break;
         end;
       end;
       qAux.Next;
     end;
   end
   else
   begin
      qAux2.SQL.Text :=  ' SELECT IDMOV FROM CRMPEDITEMACESS (NOLOCK) ' +
                         ' WHERE CODCOLIGADA = ' + IntToStr(fGetColigada) +
                         ' AND IDMOV = ' + IntToStr(idmov) +
                         ' AND NSEQITEM = ' + IntToStr(nseqitem);

       qAux2.Open;

       if not qAux2.IsEmpty then
         Result := True
       else
       begin
         qAux2.Close;
         qAux2.SQL.Text := ' SELECT IDMOV FROM CRMPEDITEMACESS2 (NOLOCK) ' +
                           ' WHERE CODCOLIGADA = ' + IntToStr(fGetColigada) +
                           ' AND IDMOV = ' + IntToStr(idmov) +
                           ' AND NSEQITEM = ' + IntToStr(nseqitem);

         qAux2.Open;

         if not qAux2.IsEmpty then
           Result := True;
       end;
   end;

   FreeAndNil(qAux);
   FreeAndNil(qAux2);
 end;

function validaexclusao(cid: String): Boolean;
var
  qAux :TSQLQuery;
  lista :TStringList;
  I,idmov,idmovorig,idmovini: Integer;
  txt,nummov,statuseng,status,statusorig :String;


  procedure Split(Delimiter: Char; Str: string; ListOfStrings: TStrings) ;
  begin
     ListOfStrings.Clear;
     ListOfStrings.Delimiter       := Delimiter;
     ListOfStrings.StrictDelimiter := True; // Requires D2006 or newer.
     ListOfStrings.DelimitedText   := Str;
  end;

  procedure RetornaItens (tipo :String);
  begin
    qAux.Close;
    // Pega o ID do movimento de Origem
    qAux.SQL.Text := ' SELECT IDMOVORIGEM FROM CRMMOVRELAC (NOLOCK) '   +
                     ' WHERE IDMOVDESTINO = ' + IntToStr(idmov) +
                     ' AND CODCOLDESTINO = ' + IntToStr(fGetColigada);

    qAux.Open;

    idmovorig := qAux.Fields[0].AsInteger;

    if ExisteAcessorios(idmov) then
    begin
      // Atualiza os itens Padroes do movimento Original
      txt :=  ' UPDATE CRMPEDITEMACESS SET ENVIADO = 0 '  +
              ' WHERE ID IN ( SELECT IDORIGEM FROM CRMPEDITEMACESS (NOLOCK) ' +
              ' WHERE CODCOLIGADA = ' + IntToStr(fGetColigada) +
              ' AND IDMOV = ' + IntToStr(idmov) ;

      // Verifica se é parcial ou concluído
      if tipo = 'P' then
        txt := txt + ' AND ENVIADO <> 3 )'
      else
        txt := txt + ' AND ENVIADO = 0 )';

      pExec(txt);

      // Atualiza os itens Extras do movimento Original
      txt :=  ' UPDATE CRMPEDITEMACESS2 SET ENVIADO = 0 '  +
              ' WHERE ID IN ( SELECT IDORIGEM FROM CRMPEDITEMACESS2 (NOLOCK) ' +
              ' WHERE CODCOLIGADA = ' + IntToStr(fGetColigada) +
              ' AND IDMOV = ' + IntToStr(idmov) ;

      // Verifica se é parcial ou concluído
      if tipo = 'P' then
        txt := txt + ' AND ENVIADO <> 3 )'
      else
        txt := txt + ' AND ENVIADO = 0 )';  //2

      pExec(txt);


      qAux.close;
      // Atualiza os itens do Movimento Original
      qAux.SQL.Text := ' SELECT DISTINCT(NSEQITEM) FROM CRMITEMMOVIMENTO (NOLOCK) ' +
                       ' WHERE IDMOV = ' + IntToStr(idmovorig) +
                       ' AND CODCOLIGADA = ' + IntToStr(fGetColigada);

      qAux.Open;

      while not qAux.Eof do
      begin
        if not VerificaItensConcluidos(idmovorig,qAux.Fields[0].AsInteger) then
        begin
          txt := ' UPDATE CRMITEMMOVIMENTO SET ENVIADO = 0 ' +
                 ' WHERE IDMOV = ' + IntToStr(idmovorig) +
                 ' AND CODCOLIGADA = ' + IntToStr(fGetColigada) +
                 ' AND NSEQITEM = ' +  qAux.Fields[0].AsString;

          pExec(txt);
        end;
        qAux.Next;
      end;
    end
    else
    begin
      txt :=   ' UPDATE CRMITEMMOVIMENTO SET ENVIADO = 0 ' +
               ' WHERE IDMOV = ' + IntToStr(idmovorig) +
               ' AND CODCOLIGADA = ' + IntToStr(fGetColigada) +
               ' AND NSEQITEM IN ( SELECT DISTINCT NSEQITEM FROM CRMITEMMOVIMENTO ' +
               ' WHERE CODCOLIGADA = ' + IntToStr(fGetColigada) +
               ' AND IDMOV = ' + IntToStr(idmov);

      if tipo = 'P' then
        txt := txt + ')'
      else
        txt := txt + ' AND (ENVIADO = 0 OR ENVIADO = 3))';   //2

       pExec(txt);
    end;

    if VerificaMovAberto(idmovorig) then
      statuseng := 'Aguardando'
    else
      statuseng := 'Executando';

    txt := ' UPDATE CRMMOVIMENTO SET STATUSENG = ' + QuotedStr(statuseng) +
           ' WHERE IDMOV = ' + IntToStr(idmovorig) +
           ' AND CODCOLIGADA = ' + IntToStr(fGetColigada) ;

    pExec(txt);
  end;


begin
  lista := TStringList.Create;
  Split(',',cid,lista);
  CriaQuery(qAux);
  Result := True;


  for I := 0 to lista.Count-1 do
  begin
    idmov := StrToInt(lista.Strings[i]);


    txt :=       ' SELECT M.STATUS,M2.STATUS,M.STATUSENG,R.IDMOVORIGEM,M.NUMEROMOV ' +
                 ' FROM CRMMOVIMENTO M (NOLOCK) '  +
                 ' LEFT JOIN CRMMOVRELAC R ON R.IDMOVDESTINO = M.IDMOV ' +
                 ' AND R.CODCOLDESTINO = M.CODCOLIGADA ' +
                 ' LEFT JOIN CRMMOVIMENTO M2 ON M2.IDMOV = R.IDMOVORIGEM ' +
                 ' AND M2.CODCOLIGADA = R.CODCOLORIGEM ' +
                 ' WHERE M.CODCOLIGADA = ' + IntToStr(fGetColigada) +
                 ' AND M.IDMOV = '+ IntToStr(idmov);

    qAux.SQL.Text := txt;
    qAux.Open;

    status := qAux.Fields[0].AsString;
    statusorig := qAux.Fields[1].AsString;
    statuseng := qAux.Fields[2].AsString;
    idmovorig := qAux.Fields[3].AsInteger;
    nummov := qAux.Fields[4].AsString;
    idmovini := RetornaPedidoOriginal(nummov);


    if (status = 'Pedido de Venda') and (statuseng <> '') then
    begin
      Application.MessageBox('Não é Possível Excluir um Pedido com Status do Processo Iniciado','CRM', mb_ok + MB_ICONWARNING);
      FreeAndNil(qAux);
      Result := False;
      Exit;
    end;


    if status = 'Planejamento' then
    begin
      if statuseng = 'Concluído' then
      begin
        Application.MessageBox('Não é Possível Excluir um Planejamento já Concluído','CRM', mb_ok + MB_ICONWARNING);
        FreeAndNil(qAux);
        Result := False;
        Exit;
      end;

      if statuseng = 'Executando' then
      begin
        AtualizaEstoqueFicha(idmov,idmovini,0,true);
      end;


      // Verifica se é movimento de Planejamento Pendente
    {  txt :=     ' SELECT NUMEROMOV FROM CRMMOVIMENTO (NOLOCK) '  +
                 ' WHERE CODCOLIGADA = ' + IntToStr(fGetColigada) +
                 ' AND IDMOV = '+ IntToStr(idmov) +
                 ' AND STATUSENG IS NULL ';

      qAux.SQL.Text := txt;
      qAux.Open;  }

      // Se existir verifica se tem o concluído.
      if Pos('.',nummov) >  0 then
      begin
        txt :=  ' SELECT IDMOV FROM CRMMOVIMENTO (NOLOCK) ' +
                ' WHERE NUMEROMOV = ' + QuotedStr(Copy(nummov,0,Pos('.',nummov)-1)) +
                ' AND STATUS = ''Planejamento'' ' +
                ' AND CODCOLIGADA = ' + IntToStr(fGetColigada);

        qAux.Close;
        qAux.SQL.Text := txt;

        qAux.Open;

        // Se não existir o concluído entao retorna os itens para o original
        if qAux.IsEmpty then
        begin
           RetornaItens('P');
           Result := True;
        end
        else
        begin
          Application.MessageBox('Existe um Planejamento Final Referente ao Parcial Selecionado. Exclua Primeiro este Movimento!!','CRM',mb_ok + mb_iconwarning);
          Result := False;
        end;
      end
      else
      // Verifica se é movimento de Planejamento Concluído
      begin
        if statuseng <> 'Concluído' then
        begin
          if statusorig = 'Pedido de Venda' then
          begin
             txt :=  ' UPDATE CRMMOVIMENTO SET STATUSENG = null ' +
                     //' DATAFECHAMENTO = null ' +
                     ' WHERE IDMOV = ' + IntToStr(idmovorig) +
                     ' AND CODCOLIGADA = ' + IntToStr(fGetColigada) ;

             pExec(txt);
          end
          else
            RetornaItens('C');

          Result := True;
        end;
      end;
    end
    else
    if status = 'Montagem' then
    begin
        if statuseng = 'Concluído' then
        begin
          Application.MessageBox('Não é Possível Excluir uma Montagem já Concluída','CRM', mb_ok + MB_ICONWARNING);
          FreeAndNil(qAux);
          Result := False;
          Exit;
        end;

      if statusorig = 'Pedido de Venda' then
      begin
        txt := ' UPDATE CRMMOVIMENTO SET STATUSENG = null ' +
             //  ' DATAFECHAMENTO = null ' +
               ' WHERE IDMOV = (SELECT IDMOVORIGEM FROM CRMMOVRELAC ' +
               ' WHERE IDMOVDESTINO = ' + IntToStr(idmov) +
               ' AND CODCOLORIGEM = ' + IntToStr(fGetColigada) +
               ') AND CODCOLIGADA = ' + IntToStr(fGetColigada) ;

         pExec(txt);
      end
      else
      begin
         txt := ' UPDATE CRMMOVIMENTO SET STATUSENG = ''Aguardando'' '  +
                ' WHERE IDMOV = ' + IntToStr(idmovorig) +
                ' AND STATUS = ' + QuotedStr(statusorig) + ' AND CODCOLIGADA = ' + IntToStr(fGetColigada);

         pExec(txt);
      end;
    end
    else
    if status = 'Expedição' then
    begin
      if statusorig = 'Pedido de Venda' then
      begin
        txt := ' UPDATE CRMMOVIMENTO SET STATUSENG = null ' +
             //  ' DATAFECHAMENTO = null ' +
               ' WHERE IDMOV = (SELECT IDMOVORIGEM FROM CRMMOVRELAC ' +
               ' WHERE IDMOVDESTINO = ' + IntToStr(idmov) +
               ' AND CODCOLORIGEM = ' + IntToStr(fGetColigada) +
               ') AND CODCOLIGADA = ' + IntToStr(fGetColigada) ;

         pExec(txt);
      end
      else
      begin
        txt := 'SELECT IDMOVCOMPOSICAO ' +
               ' FROM CRMMOVIMENTO ' +
               ' WHERE CODCOLIGADA = 1 AND IDMOV = ' + IntToStr(idmovorig);
        with dmPrincipal do
        begin
          sqlAux3.Close;
          sqlAux3.CommandText := txt;
          sqlAux3.Open;

          txt := ' UPDATE CRMMOVIMENTO SET STATUSENG = ''Aguardando'' '  +
                 ' WHERE IDMOV IN ( ' + sqlAux3.FieldByName('IDMOVCOMPOSICAO').AsString  + ' ) ' +
                 ' AND STATUS = ' + QuotedStr(statusorig) + ' AND CODCOLIGADA = ' + IntToStr(fGetColigada);
          pExec(txt);
        end;
      end;
    end
    else
    if status = 'Corte' then
    begin
        if statuseng = 'Concluído' then
        begin
          Application.MessageBox('Não é Possível Excluir um Corte já Concluído','CRM', mb_ok + MB_ICONWARNING);
          FreeAndNil(qAux);
          Result := False;
          Exit;
        end;

        RetornaItens('P');

        qAux.Close;
        qAux.SQL.Text := ' SELECT IDMOVORIGEM FROM CRMMOVRELAC (NOLOCK) ' +
                         ' WHERE IDMOVDESTINO  = ' + IntToStr(idmov) +
                         ' AND CODCOLDESTINO  =  ' + IntToStr(fGetColigada);

         qAux.Open;

         txt := ' UPDATE CRMMOVIMENTO SET STATUSENG = ''Executando'' '  +
                ' WHERE IDMOV = ' + qAux.FieldByName('IDMOVORIGEM').AsString +
                ' AND STATUS = ''Planejamento'' AND CODCOLIGADA = ' + IntToStr(fGetColigada);

         pExec(txt);
     end
    else
    if status = 'Engenharia' then
    begin
      qAux.Close;
      qAux.SQL.Text := ' SELECT IDMOVDESTINO FROM CRMMOVRELAC (NOLOCK) ' +
                       ' WHERE IDMOVORIGEM  = ' + IntToStr(idmov) +
                       ' AND CODCOLORIGEM  =  ' + IntToStr(fGetColigada);

      qAux.Open;

      if not qAux.IsEmpty then
      begin
        Application.MessageBox('Não é Possível Excluir o Movimento de Engenharia já Concluído.','CRM',mb_ok + MB_ICONWARNING);
        Result := False;
      end
      else
      begin
        txt := ' UPDATE CRMMOVIMENTO SET STATUSENG = null ' +
              // ' DATAFECHAMENTO = null ' +
               ' WHERE IDMOV = (SELECT IDMOVORIGEM FROM CRMMOVRELAC ' +
               ' WHERE IDMOVDESTINO = ' + IntToStr(idmov) +
               ' AND CODCOLORIGEM = ' + IntToStr(fGetColigada) +
               ') AND CODCOLIGADA = ' + IntToStr(fGetColigada);
        pExec(txt);

        txt := ' DELETE CRMMOVIMENTOCOMPOSICAO WHERE CODCOLIGADA = 1 AND IDMOV = ' + IntToStr(idmovorig);
        pExec(txt);
      end;
    end;

    if statusorig = 'Engenharia' then
    begin
        txt :=  ' SELECT 1 FROM CRMMOVIMENTO (NOLOCK) ' +
                ' WHERE NUMEROMOV = ' + QuotedStr(Copy(nummov, 1, 6)) +
                ' AND STATUS = ''Planejamento'' ' +
                ' AND CODCOLIGADA = ' + IntToStr(fGetColigada);

        qAux.Close;
        qAux.SQL.Text := txt;
        qAux.Open;

        if qAux.RecordCount = 0 then
        begin
          txt := ' DELETE CRMMOVIMENTOCOMPOSICAO WHERE CODCOLIGADA = 1 AND IDMOV = ' + IntToStr(RetornaPedidoOriginal(Copy(nummov, 1, 6)));
          pExec(txt);
        end;
    end;


  end;
  FreeAndNil(qAux);
end;


function VerificaMovAberto(idmov :Integer):Boolean;
var
  qAux :TSQLQuery;
  sSQL :String;
begin
  Result := False;
  CriaQuery(qAux);

  if ExisteAcessorios(idmov) then
  begin

    sSQL :=          ' SELECT IDMOV FROM CRMPEDITEMACESS (NOLOCK) ' +
                     ' WHERE IDMOV = :IDMOV AND CODCOLIGADA = :CODCOLIGADA ' +
                     ' AND ENVIADO = 1 ';


    qAux.SQL.Text := sSQL;
    qAux.ParamByName('IDMOV').AsInteger := idmov;
    qAux.ParamByName('CODCOLIGADA').AsInteger := fGetColigada;

    qAux.Open;

    if qAux.IsEmpty then
    begin
      qAux.Close;
      sSQL :=        ' SELECT IDMOV FROM CRMPEDITEMACESS2 (NOLOCK) ' +
                     ' WHERE IDMOV = :IDMOV AND CODCOLIGADA = :CODCOLIGADA ' +
                     ' AND ENVIADO = 1 ';


      qAux.SQL.Text := sSQL;
      qAux.ParamByName('IDMOV').AsInteger := idmov;
      qAux.ParamByName('CODCOLIGADA').AsInteger := fGetColigada;

      qAux.Open;

      if  qAux.IsEmpty then
        Result := true;
    end;
  end
  else
  begin
    sSQL :=          ' SELECT IDMOV FROM CRMITEMMOVIMENTO (NOLOCK) ' +
                     ' WHERE IDMOV = :IDMOV AND CODCOLIGADA = :CODCOLIGADA ' +
                     ' AND ENVIADO = 1 ';

    qAux.SQL.Text := sSQL;
    qAux.ParamByName('IDMOV').AsInteger := idmov;
    qAux.ParamByName('CODCOLIGADA').AsInteger := fGetColigada;


    qAux.Open;

    if qAux.IsEmpty then
      Result := True;
  end;

  FreeAndNil(qAux);
end;


function ItemDesmembrado (idmov :Integer; idseq :Integer):Boolean;
var
  qAux :TSQLQuery;
  sSQL :String;
  idmovdest,idestruvenda,iditem :Integer;
begin
  Result := False;
  CriaQuery(qAux);

  // PEGA O ID DESTINO
  sSQl := ' SELECT IDMOVDESTINO FROM CRMMOVRELAC (NOLOCK) WHERE IDMOVORIGEM = '  + IntToStr(idmov);
  qAux.SQL.Text := sSQL;
  qAux.Open;

  if qAux.IsEmpty then
  begin
    result := false;
    FreeAndNil(qAux);
    Exit;
  end;

  idmovdest := qAux.Fields[0].AsInteger;

  // VERIFICA SE O ITEM JÁ FOI DESMEMBRADO
  qAux.Close;
  sSQL := ' SELECT ENVIADO FROM CRMITEMMOVIMENTO(NOLOCK) WHERE IDMOV = ' + IntToStr(idmovdest) +
          ' AND NSEQITEM = ' + IntToStr(idseq);

  qAux.SQL.Text := sSQL;
  qAux.Open;

  if qAux.Fields[0].Value = 1 then
  begin
    result := true;
    FreeAndNil(qAux);
    Exit;
  end;


  // VERIFICA O ITEM PADRAO DA ESTRUTURA
  qAux.Close;
  sSQL := ' SELECT ID_CRMESTRUVENDA FROM CRMPEDITEMACESS(NOLOCK) WHERE IDMOV = ' + IntToStr(idmov) +
          ' AND NSEQITEM = ' + IntToStr(idseq);

  qAux.SQL.Text := sSQL;
  qAux.Open;

  if not qAux.IsEmpty then
  begin
    idestruvenda := qAux.Fields[0].AsInteger;
    qAux.Close;
    sSQL := ' SELECT I.ENVIADO FROM CRMESTRUVENDAPRODUTOS (NOLOCK) E               ' +
            ' INNER JOIN crmPedItemAcess (NOLOCK) I ON I.id_crmEstruVenda = E.ID   ' +
				    ' WHERE E.IDORIGEM = ' + IntToStr(idestruvenda) ;

    qAux.SQL.Text := sSQL;
    qAux.Open;

    if qAux.Fields[0].Value = 1 then
    begin
      result := true;
      FreeAndNil(qAux);
      Exit;
    end;
  end;

  // VERIFICA O ITEM EXTRA
  qAux.Close;
  sSQL := ' SELECT ID FROM CRMPEDITEMACESS2(NOLOCK) WHERE IDMOV = ' + IntToStr(idmov) +
          ' AND NSEQITEM = ' + IntToStr(idseq);

  qAux.SQL.Text := sSQL;
  qAux.Open;

  if not qAux.IsEmpty then
  begin
    iditem := qAux.Fields[0].AsInteger;
    qAux.Close;
    sSQL := ' SELECT ENVIADO FROM CRMPEDITEMACESS2 (NOLOCK) ' +
				    ' WHERE IDORIGEM = ' + IntToStr(iditem) ;

    qAux.SQL.Text := sSQL;
    qAux.Open;

    if qAux.Fields[0].Value = 1 then
    begin
      result := true;
      FreeAndNil(qAux);
      Exit;
    end;
  end;

  FreeAndNil(qAux);
End;

function RetornaPedidoOriginal(NumMov: String): Integer;
var
  sNumMov :String;
  qAux :TSQLQuery;
begin
  if Pos('.',NumMov) > 0 then
    sNumMov := Copy(NumMov,0,Pos('.',NumMov) - 1)
  else
    sNumMov := NumMov;

  CriaQuery(qAux);
  qAux.SQL.Text := ' SELECT IDMOV FROM CRMMOVIMENTO (NOLOCK) WHERE NUMEROMOV = ' +
                   QuotedStr(sNumMov) + ' AND CODCOLIGADA = ' + IntToStr(fGetColigada) +
                   ' AND STATUS = ''Pedido de Venda'' ';

  qAux.Open;

  if qAux.IsEmpty then
    Result := 0
  else
    Result := qAux.Fields[0].AsInteger;

  FreeAndNil(qAux);
end;

procedure BaixaEstoque(Qtde,IdFicha:Integer);
var qEstoque: TSQLQuery;
begin
  SQLExecute(' UPDATE CRMFICHATECNICA SET ESTOQUE = ESTOQUE - ' + IntToStr(Qtde)  +
             ' WHERE IDFICHATECNICA = ' + IntToStr(IdFicha));

  CriaQuery(qEstoque);
  qEstoque.Close;
  qEstoque.SQL.Clear;
  qEstoque.SQL.Text := ' SELECT ESTOQUE FROM CRMFICHATECNICA (NOLOCK) ' +
                    ' WHERE IDFICHATECNICA = ' + IntToStr(IdFicha);
  qEstoque.Open;

  if qEstoque.FieldByName('ESTOQUE').AsFloat <= 0 then
    SQLExecute(' UPDATE CRMFICHATECNICA SET ESTOQUEMANUAL = ''N'' '  +
               ' WHERE IDFICHATECNICA = ' + IntToStr(IdFicha));

  FreeAndNil(qEstoque);
end;

function ExisteFicha(idmov: Integer):Boolean;
var qAux,qAux2,qAux3 :TSQLQuery;
    iQtdeItem :Integer;
    numeromov: string;
begin
  result := false;
  CriaQuery(qAux);

  //itens do pedido
  qAux.SQL.Text :=  ' SELECT IDFICHATECNICA,ESTOQUE,ESTOQUEMINIMO,PONTOPEDIDO,(QTDE * QTDEITEM)/TOTAL SALDO, IDPRD FROM  (     ' +
						        ' SELECT I.IDFICHATECNICA,F.DESCRICAO, SUM(I.QTDE)QTDE,SUM(V.QUANTIDADE) QTDEITEM,COUNT(*) TOTAL,   ' +
                    ' F.ESTOQUE,F.ESTOQUEMINIMO,F.PONTOPEDIDO, I.IDPRD FROM CRMITMFICHATECNICA I                                 ' +
                    ' INNER JOIN CRMFICHATECNICA F ON F.IDFICHATECNICA = I.IDFICHATECNICA AND ((F.ESTOQUEROTATIVO = ''S'') OR (F.ESTOQUEMANUAL = ''S'')) ' +
                    ' INNER JOIN CRMITEMMOVIMENTO V ON V.IDPRD = I.IDPRD AND V.IDMOV = :IDMOV AND V.ENVIADO IN (0, 2)                    ' +
						        ' GROUP BY I.IDFICHATECNICA,F.DESCRICAO,ESTOQUE,ESTOQUEMINIMO,PONTOPEDIDO, I.IDPRD             ' +
						        ' )X                                                                                         ' ;

  qAux.ParamByName('IDMOV').AsInteger := idmov;
  qAux.Open;

  while not qAux.Eof do
  begin
    result := true;

    if ((qAux.FieldByName('ESTOQUE').Value - qAux.FieldByName('SALDO').Value) <= qAux.FieldByName('PONTOPEDIDO').Value) then
    begin
//      result := false;
//      exit;
    end;

    qAux.Next;
  end;

  //Acessórios Padroes
  qAux.SQL.Text :=  ' SELECT IDFICHATECNICA,ESTOQUE,ESTOQUEMINIMO,PONTOPEDIDO,(QTDE * QTDEITEM)/TOTAL SALDO FROM  (          ' +
						        ' SELECT I.IDFICHATECNICA,F.DESCRICAO, SUM(I.QTDE)QTDE,SUM(V.QTDE) QTDEITEM,COUNT(*) TOTAL,  ' +
                    ' F.ESTOQUE,F.ESTOQUEMINIMO,F.PONTOPEDIDO FROM CRMITMFICHATECNICA I                          ' +
                    ' INNER JOIN CRMFICHATECNICA F ON F.IDFICHATECNICA = I.IDFICHATECNICA                        ' +
                    ' INNER JOIN CRMESTRUVENDAPRODUTOS V ON V.IDPRD = I.IDPRD AND V.IDMOV = :IDMOV               ' +
                    ' INNER JOIN CRMITEMMOVIMENTO C ON C.CODCOLIGADA = V.CODCOLIGADA AND C.IDMOV = V.IDMOV AND C.NSEQITEM = V.NSEQITMMOV AND C.ENVIADO IN (0,2) ' +
                    '       WHERE I.IDPRD IN                                                                     ' +
                    '        ( SELECT IDPRD FROM CRMESTRUVENDAPRODUTOS I                                         ' +
                    '       INNER JOIN CRMPEDITEMACESS A ON A.ID_CRMESTRUVENDA = I.ID                            ' +
                    '       WHERE I.IDMOV = :IDMOV                                                               ' +
                    '       AND A.ENVIADO IN (0,2)                                                               ' +
                    '       AND ((F.ESTOQUEROTATIVO = ''S'') OR (F.ESTOQUEMANUAL = ''S'')))                                                       ' +
						        ' GROUP BY I.IDFICHATECNICA,F.DESCRICAO,ESTOQUE,ESTOQUEMINIMO,PONTOPEDIDO                    ' +
						        ' )X                                                                                         ' ;

  qAux.ParamByName('IDMOV').AsInteger := idmov;
  qAux.Open;

  while not qAux.Eof do
  begin
    result := true;

    if ((qAux.FieldByName('ESTOQUE').Value - qAux.FieldByName('SALDO').Value) <= qAux.FieldByName('PONTOPEDIDO').Value) then
    begin
//      result := false;
//      exit;
    end;

    qAux.Next;
  end;

  //Acessórios Extras
  qAux.Close;
  qAux.SQL.Text := 'SELECT NUMEROMOV FROM CRMMOVIMENTO WHERE IDMOV = ' + IntToStr(idmov);
  qAux.Open;
  numeromov := qAux.FieldByName('NUMEROMOV').AsString;

  qAux.Close;
  qAux.SQL.Text :=
      '  SELECT I.IDFICHATECNICA,SUM(I.QTDE*Z.qtde) as QTDITEM,F.ESTOQUE,F.ESTOQUEMINIMO,F.PONTOPEDIDO ' +
      '  FROM CRMITMFICHATECNICA (NOLOCK) I ' +
      '	    INNER JOIN CRMFICHATECNICA (NOLOCK) F ON F.IDFICHATECNICA = I.IDFICHATECNICA AND F.CODCOLIGADA = I.CODCOLIGADA AND ((F.ESTOQUEROTATIVO = ''S'') OR (F.ESTOQUEMANUAL = ''S'')) ' +
      '	    INNER JOIN crmPedItemAcess2 (NOLOCK) Z ON Z.IDMOV = ' + IntToStr(idmov) + ' AND Z.ENVIADO IN (0,2) ' +
      '	    LEFT JOIN CRMITMFICHATECNICADESC (NOLOCK) D ON D.CODCOLIGADA = I.CODCOLIGADA AND D.IDFICHATECNICA = I.IDFICHATECNICA AND D.IDMOV = ' + IntToStr(RetornaPedidoOriginal(numeromov)) + ' AND D.TIPO = ''E'' AND D.IDITEM = Z.IDPEDIDO ' +
      '  WHERE I.CODCOLIGADA = 1 ' +
      '    AND COALESCE(Z.INCLUSAOPC, '''') <> ''2'' ' +
      '     AND  ((I.IDPRD = Z.IDPRD) OR (IDEXTRA = Z.IDPEDIDO)) AND ((D.IDITMSEQ IS NOT NULL) OR (D.IDITMSEQ IS NULL AND D.INCLUSAOPC IS NOT NULL)) ' +
      '  GROUP BY I.IDFICHATECNICA,F.ESTOQUE,F.ESTOQUEMINIMO,F.PONTOPEDIDO ' +

      ' UNION ' +

      '  SELECT I.IDFICHATECNICA,SUM(I.QTDE*Z.qtde) as QTDITEM,F.ESTOQUE,F.ESTOQUEMINIMO,F.PONTOPEDIDO ' +
      '  FROM CRMITMFICHATECNICA (NOLOCK) I ' +
      '	    INNER JOIN CRMFICHATECNICA (NOLOCK) F ON F.IDFICHATECNICA = I.IDFICHATECNICA AND F.CODCOLIGADA = I.CODCOLIGADA AND ((F.ESTOQUEROTATIVO = ''S'') OR (F.ESTOQUEMANUAL = ''S'')) ' +
      '	    INNER JOIN crmPedItemAcess2 (NOLOCK) Z ON Z.IDMOV = ' + IntToStr(idmov) + ' AND Z.ENVIADO IN (0,2) ' +
      '	    LEFT JOIN CRMITMFICHATECNICADESC (NOLOCK) D ON D.CODCOLIGADA = I.CODCOLIGADA AND D.IDFICHATECNICA = I.IDFICHATECNICA AND D.IDMOV = ' + IntToStr(RetornaPedidoOriginal(numeromov)) + ' AND D.TIPO = ''E'' AND D.IDITEM = Z.IDPEDIDO ' +
      '  WHERE I.CODCOLIGADA = 1 ' +
      '    AND COALESCE(Z.INCLUSAOPC, '''') = ''2'' ' +
      '   AND (IDEXTRA = Z.IDPEDIDO) AND ((D.IDITMSEQ IS NOT NULL) OR (D.IDITMSEQ IS NULL AND D.INCLUSAOPC IS NOT NULL)) ' +
      '  GROUP BY I.IDFICHATECNICA,F.ESTOQUE,F.ESTOQUEMINIMO,F.PONTOPEDIDO ';
  qAux.Open;

  while not qAux.Eof do
  begin
    result := true;

    if ((qAux.FieldByName('ESTOQUE').Value - qAux.FieldByName('QTDITEM').Value) <= qAux.FieldByName('PONTOPEDIDO').Value) then
    begin
//      result := false;
//      exit;
    end;

    qAux.Next;
  end;

  FreeAndNil(qAux);
end;

function ExisteEstoqueFicha(idmov: Integer):Boolean;
var qAux,qAux2,qAux3 :TSQLQuery;
    iQtdeItem :Integer;
    numeromov: string;

    Item, Padrao, Extra: Boolean;
begin
  result := true;
  CriaQuery(qAux);

  //itens do pedido
  qAux.SQL.Text :=  ' SELECT IDFICHATECNICA,ESTOQUE,ESTOQUEMINIMO,PONTOPEDIDO,(QTDE * QTDEITEM)/TOTAL SALDO FROM  (     ' +
						        ' SELECT I.IDFICHATECNICA,F.DESCRICAO, SUM(I.QTDE)QTDE,SUM(V.QUANTIDADE) QTDEITEM,COUNT(*) TOTAL,   ' +
                    ' F.ESTOQUE,F.ESTOQUEMINIMO,F.PONTOPEDIDO FROM CRMITMFICHATECNICA I                                 ' +
                    ' INNER JOIN CRMFICHATECNICA F ON F.IDFICHATECNICA = I.IDFICHATECNICA AND ((F.ESTOQUEROTATIVO = ''S'') OR (F.ESTOQUEMANUAL = ''S'')) ' +
                    ' INNER JOIN CRMITEMMOVIMENTO V ON V.IDPRD = I.IDPRD AND V.IDMOV = :IDMOV                    ' +
						        ' GROUP BY I.IDFICHATECNICA,F.DESCRICAO,ESTOQUE,ESTOQUEMINIMO,PONTOPEDIDO                    ' +
						        ' )X                                                                                         ' ;

  qAux.ParamByName('IDMOV').AsInteger := idmov;
  qAux.Open;

  if qAux.Eof then
    Item := false;

  while not qAux.Eof do
  begin
    if ((qAux.FieldByName('ESTOQUE').Value - qAux.FieldByName('SALDO').Value) <= qAux.FieldByName('PONTOPEDIDO').Value) then
    begin
      result := false;
//      exit;
    end;

    qAux.Next;
  end;

  //Acessórios Padroes
  qAux.SQL.Text :=  ' SELECT IDFICHATECNICA,ESTOQUE,ESTOQUEMINIMO,PONTOPEDIDO,(QTDE * QTDEITEM)/TOTAL SALDO FROM  (          ' +
						        ' SELECT I.IDFICHATECNICA,F.DESCRICAO, SUM(I.QTDE)QTDE,SUM(V.QTDE) QTDEITEM,COUNT(*) TOTAL,  ' +
                    ' F.ESTOQUE,F.ESTOQUEMINIMO,F.PONTOPEDIDO FROM CRMITMFICHATECNICA I                          ' +
                    ' INNER JOIN CRMFICHATECNICA F ON F.IDFICHATECNICA = I.IDFICHATECNICA                        ' +
                    ' INNER JOIN CRMESTRUVENDAPRODUTOS V ON V.IDPRD = I.IDPRD AND V.IDMOV = :IDMOV               ' +
                    ' INNER JOIN CRMITEMMOVIMENTO C ON C.CODCOLIGADA = V.CODCOLIGADA AND C.IDMOV = V.IDMOV AND C.NSEQITEM = V.NSEQITMMOV AND C.ENVIADO IN (0,2) ' +
                    '       WHERE I.IDPRD IN                                                                     ' +
                    '        ( SELECT IDPRD FROM CRMESTRUVENDAPRODUTOS I                                         ' +
                    '       INNER JOIN CRMPEDITEMACESS A ON A.ID_CRMESTRUVENDA = I.ID                            ' +
                    '       WHERE I.IDMOV = :IDMOV                                                               ' +
                    '       AND A.ENVIADO IN (0,2)                                                               ' +
                    '       AND ((F.ESTOQUEROTATIVO = ''S'') OR (F.ESTOQUEMANUAL = ''S'')))                                                       ' +
						        ' GROUP BY I.IDFICHATECNICA,F.DESCRICAO,ESTOQUE,ESTOQUEMINIMO,PONTOPEDIDO                    ' +
						        ' )X                                                                                         ' ;

  qAux.ParamByName('IDMOV').AsInteger := idmov;
  qAux.Open;

  if qAux.Eof then
    Padrao := false;

  while not qAux.Eof do
  begin
    if ((qAux.FieldByName('ESTOQUE').Value - qAux.FieldByName('SALDO').Value) <= qAux.FieldByName('PONTOPEDIDO').Value) then
    begin
      result := false;
//      exit;
    end;

    qAux.Next;
  end;

  //Acessórios Extras
  qAux.Close;
  qAux.SQL.Text := 'SELECT NUMEROMOV FROM CRMMOVIMENTO WHERE IDMOV = ' + IntToStr(idmov);
  qAux.Open;
  numeromov := qAux.FieldByName('NUMEROMOV').AsString;

  qAux.Close;
  qAux.SQL.Text :=
      '  SELECT I.IDFICHATECNICA,SUM(I.QTDE*Z.qtde) as QTDITEM,F.ESTOQUE,F.ESTOQUEMINIMO,F.PONTOPEDIDO ' +
      '  FROM CRMITMFICHATECNICA (NOLOCK) I ' +
      '	    INNER JOIN CRMFICHATECNICA (NOLOCK) F ON F.IDFICHATECNICA = I.IDFICHATECNICA AND F.CODCOLIGADA = I.CODCOLIGADA AND ((F.ESTOQUEROTATIVO = ''S'') OR (F.ESTOQUEMANUAL = ''S'')) ' +
      '	    INNER JOIN crmPedItemAcess2 (NOLOCK) Z ON Z.IDMOV = ' + IntToStr(idmov) + ' AND Z.ENVIADO IN (0,2) ' +
      '	    LEFT JOIN CRMITMFICHATECNICADESC (NOLOCK) D ON D.CODCOLIGADA = I.CODCOLIGADA AND D.IDFICHATECNICA = I.IDFICHATECNICA AND D.IDMOV = ' + IntToStr(RetornaPedidoOriginal(numeromov)) + ' AND D.TIPO = ''E'' AND D.IDITEM = Z.IDPEDIDO ' +
      '  WHERE I.CODCOLIGADA = 1 ' +
      '    AND COALESCE(Z.INCLUSAOPC, '''') <> ''2'' ' +
      '     AND  ((I.IDPRD = Z.IDPRD) OR (IDEXTRA = Z.IDPEDIDO)) AND ((D.IDITMSEQ IS NOT NULL) OR (D.IDITMSEQ IS NULL AND D.INCLUSAOPC IS NOT NULL)) ' +
      '  GROUP BY I.IDFICHATECNICA,F.ESTOQUE,F.ESTOQUEMINIMO,F.PONTOPEDIDO ' +

      ' UNION ' +

      '  SELECT I.IDFICHATECNICA,SUM(I.QTDE*Z.qtde) as QTDITEM,F.ESTOQUE,F.ESTOQUEMINIMO,F.PONTOPEDIDO ' +
      '  FROM CRMITMFICHATECNICA (NOLOCK) I ' +
      '	    INNER JOIN CRMFICHATECNICA (NOLOCK) F ON F.IDFICHATECNICA = I.IDFICHATECNICA AND F.CODCOLIGADA = I.CODCOLIGADA AND ((F.ESTOQUEROTATIVO = ''S'') OR (F.ESTOQUEMANUAL = ''S'')) ' +
      '	    INNER JOIN crmPedItemAcess2 (NOLOCK) Z ON Z.IDMOV = ' + IntToStr(idmov) + ' AND Z.ENVIADO IN (0,2) ' +
      '	    LEFT JOIN CRMITMFICHATECNICADESC (NOLOCK) D ON D.CODCOLIGADA = I.CODCOLIGADA AND D.IDFICHATECNICA = I.IDFICHATECNICA AND D.IDMOV = ' + IntToStr(RetornaPedidoOriginal(numeromov)) + ' AND D.TIPO = ''E'' AND D.IDITEM = Z.IDPEDIDO ' +
      '  WHERE I.CODCOLIGADA = 1 ' +
      '    AND COALESCE(Z.INCLUSAOPC, '''') = ''2'' ' +
      '   AND (IDEXTRA = Z.IDPEDIDO) AND ((D.IDITMSEQ IS NOT NULL) OR (D.IDITMSEQ IS NULL AND D.INCLUSAOPC IS NOT NULL)) ' +
      '  GROUP BY I.IDFICHATECNICA,F.ESTOQUE,F.ESTOQUEMINIMO,F.PONTOPEDIDO ';
  qAux.Open;

  if qAux.Eof then
    Extra := false;

  while not qAux.Eof do
  begin
    if ((qAux.FieldByName('ESTOQUE').Value - qAux.FieldByName('QTDITEM').Value) <= qAux.FieldByName('PONTOPEDIDO').Value) then
    begin
      result := false;
//      exit;
    end;

    qAux.Next;
  end;

  if (Item = False) and (Padrao = False) and (Extra = False) then
    Result := False
  else
    Result := True;

  FreeAndNil(qAux);
end;

procedure BaixaEstoqueFicha(idficha,qtde:Integer);
var
  sSQL :String;
  qAux, qEstoque :TSQLQuery;
begin
  CriaQuery(qAux);
  sSQL := ' UPDATE CRMFICHATECNICA SET ESTOQUE =  (ESTOQUE - :QTDE)  '  +
//  sSQL := ' UPDATE CRMFICHATECNICA SET ESTOQUE = CASE WHEN (ESTOQUE - :QTDE) < 0 THEN 0 ELSE (ESTOQUE - :QTDE) END '  +
          ' WHERE IDFICHATECNICA = :IDFICHA ';

  qAux.SQL.Text := sSQL;
  qAux.ParamByName('QTDE').AsInteger := qtde;
  qAux.ParamByName('IDFICHA').AsInteger := idficha;
  qAux.ExecSQL();

  CriaQuery(qEstoque);
  qEstoque.Close;
  qEstoque.SQL.Clear;
  qEstoque.SQL.Text := ' SELECT ESTOQUE FROM CRMFICHATECNICA (NOLOCK) ' +
                    ' WHERE IDFICHATECNICA = ' + IntToStr(idficha);
  qEstoque.Open;

  if qEstoque.FieldByName('ESTOQUE').AsFloat <= 0 then
    SQLExecute(' UPDATE CRMFICHATECNICA SET ESTOQUEMANUAL = ''N'' '  +
               ' WHERE IDFICHATECNICA = ' + IntToStr(idficha));

  FreeAndNil(qEstoque);

  FreeAndNil(qAux);
end;

procedure RetornaEstoqueFicha(idficha,qtde:Integer);
var
  sSQL :String;
  qAux, qEstoque :TSQLQuery;
begin
  CriaQuery(qAux);
  sSQL := ' UPDATE CRMFICHATECNICA SET ESTOQUE = ESTOQUE + :QTDE '  +
          ' WHERE IDFICHATECNICA = :IDFICHA ';

  qAux.SQL.Text := sSQL;
  qAux.ParamByName('QTDE').AsInteger := qtde;
  qAux.ParamByName('IDFICHA').AsInteger := idficha;
  qAux.ExecSQL();

  CriaQuery(qEstoque);
  qEstoque.Close;
  qEstoque.SQL.Clear;
  qEstoque.SQL.Text := ' SELECT ESTOQUE FROM CRMFICHATECNICA (NOLOCK) ' +
                    ' WHERE IDFICHATECNICA = ' + IntToStr(idficha);
  qEstoque.Open;

  if qEstoque.FieldByName('ESTOQUE').AsFloat <= 0 then
    SQLExecute(' UPDATE CRMFICHATECNICA SET ESTOQUEMANUAL = ''N'' '  +
               ' WHERE IDFICHATECNICA = ' + IntToStr(idficha));

  FreeAndNil(qEstoque);

  FreeAndNil(qAux);
end;


procedure AtualizaEstoqueFicha(idmov,idmovorig:Integer;nseqitem :Integer = 0 ;bEstorno :boolean = false);
var
  qAux,qAux2,qAux3 :TSQLQuery;
  iQtdeitem :Integer;
  numeromov: string;
begin
  CriaQuery(qAux);
  CriaQuery(qAux2);
  CriaQuery(qAux3);
  // Verifica as Fichas Tecnicas dos Itens Principais
  qAux.SQL.Text := ' SELECT * FROM CRMITEMMOVIMENTO (NOLOCK) WHERE IDMOV = ' + IntToStr(idmov) + ' AND ENVIADO IN (0,2) ' ;

  if (nseqitem > 0) then
     qAux.SQL.Text := qAux.SQL.Text  + ' AND NSEQITEM = ' + IntToStr(nseqitem);


  qAux.Open;

  while not qAux.eof do
  begin
     iQtdeItem := qAux.fieldbyname('QUANTIDADE').AsInteger;

     qAux2.SQL.Text := ' SELECT I.IDFICHATECNICA,I.QTDE,F.ESTOQUE,F.ESTOQUEMINIMO,F.PONTOPEDIDO FROM CRMITMFICHATECNICA (NOLOCK) I ' +
                       ' INNER JOIN CRMFICHATECNICA (NOLOCK) F ON F.IDFICHATECNICA = I.IDFICHATECNICA    ' +
                       ' WHERE IDPRD = ' + qAux.FieldByName('IDPRD').AsString  +
                       ' AND ((F.ESTOQUEROTATIVO = ''S'') OR (F.ESTOQUEMANUAL = ''S'')) ';
     qAux2.Open;

     while not qAux2.eof do
     begin
       if bEstorno then
         RetornaEstoqueFicha(qAux2.FieldByName('IDFICHATECNICA').AsInteger,qAux2.FieldByName('QTDE').AsInteger * iQtdeitem)
       else
         BaixaEstoqueFicha(qAux2.FieldByName('IDFICHATECNICA').AsInteger,qAux2.FieldByName('QTDE').AsInteger * iQtdeitem);

       qAux2.Next;
     end;



    { // Verifica as Fichas dos Acessorios
      qAux2.Close;
      qAux2.SQL.Clear;

      qAux2.SQL.Text :=  ' SELECT IDPRD,QTDE FROM CRMESTRUVENDAPRODUTOS (NOLOCK) ' +
                         ' WHERE IDMOV = ' + qAux.FieldByName('IDMOV').AsString +
                         ' AND NSEQITMMOV = ' + qAux.FieldByName('NSEQITEM').AsString;

      qAux2.Open;

      while not qAux2.eof do
      begin
         qAux3.SQL.Text :=  ' SELECT I.IDFICHATECNICA,I.QTDE,F.ESTOQUE,F.ESTOQUEMINIMO,F.PONTOPEDIDO FROM CRMITMFICHATECNICA (NOLOCK) I  ' +
                           ' INNER JOIN CRMFICHATECNICA (NOLOCK) F ON F.IDFICHATECNICA = I.IDFICHATECNICA    ' +
                           ' WHERE IDPRD = ' + qAux2.FieldByName('IDPRD').AsString +
                           ' AND F.ESTOQUEROTATIVO = ''S'' ';
         qAux3.Open;



         while not qAux3.eof do
         begin
           iQtdeItem := qAux2.fieldbyname('QTDE').AsInteger * qAux3.fieldbyname('QTDE').AsInteger;
           if bEstorno then
             RetornaEstoqueFicha(qAux3.FieldByName('IDFICHATECNICA').AsInteger, iQtdeitem)
           else
             BaixaEstoqueFicha(qAux3.FieldByName('IDFICHATECNICA').AsInteger,iQtdeitem);

           qAux3.Next;
         end;

         qAux2.Next;
      end;


      // Verifica as Fichas dos Acessorios Extras Exclusivos
      qAux2.Close;
      qAux2.SQL.Clear;

      if bEstorno then
        qAux2.SQL.Text := ' SELECT ID,QTDE FROM crmPedItemAcess2 (NOLOCK) ' +
                          ' WHERE IDMOV = ' + IntToStr(idmov) +
                          ' AND NSEQITEM = ' + qAux.FieldByName('NSEQITEM').AsString
      else
        qAux2.SQL.Text := ' SELECT ID,QTDE FROM crmPedItemAcess2 (NOLOCK) ' +
                          ' WHERE IDMOV = ' + IntToStr(idmovorig) +
                          ' AND NSEQITEM = ' + qAux.FieldByName('NSEQITEM').AsString;

      qAux2.Open;

      while not qAux2.eof do
      begin
         qAux3.SQL.Text :=  ' SELECT I.IDFICHATECNICA,I.QTDE,F.ESTOQUE,F.ESTOQUEMINIMO,F.PONTOPEDIDO FROM CRMITMFICHATECNICA (NOLOCK) I  ' +
                            ' INNER JOIN CRMFICHATECNICA (NOLOCK) F ON F.IDFICHATECNICA = I.IDFICHATECNICA    ' +
                            ' WHERE IDEXTRA = ' + qAux2.FieldByName('ID').AsString +
                            ' AND F.ESTOQUEROTATIVO = ''S'' ';
         qAux3.Open;



         while not qAux3.eof do
         begin
           iQtdeItem := qAux2.fieldbyname('QTDE').AsInteger * qAux3.fieldbyname('QTDE').AsInteger;
           if bEstorno then
             RetornaEstoqueFicha(qAux3.FieldByName('IDFICHATECNICA').AsInteger, iQtdeitem)
           else
             BaixaEstoqueFicha(qAux3.FieldByName('IDFICHATECNICA').AsInteger,iQtdeitem);

           qAux3.Next;
         end;

         qAux2.Next;
      end;


      // Verifica as Fichas dos Acessorios Extras Produto
      qAux2.Close;
      qAux2.SQL.Clear;

      qAux2.SQL.Text :=      ' SELECT IDPRD,QTDE FROM crmPedItemAcess2 (NOLOCK) ' +
                             ' WHERE IDMOV = ' + qAux.FieldByName('IDMOV').AsString +
                             ' AND NSEQITEM = ' + qAux.FieldByName('NSEQITEM').AsString;

      qAux2.Open;

      while not qAux2.eof do
      begin
         qAux3.SQL.Text :=  ' SELECT I.IDFICHATECNICA,I.QTDE,F.ESTOQUE,F.ESTOQUEMINIMO,F.PONTOPEDIDO FROM CRMITMFICHATECNICA (NOLOCK) I  ' +
                           ' INNER JOIN CRMFICHATECNICA (NOLOCK) F ON F.IDFICHATECNICA = I.IDFICHATECNICA    ' +
                           ' WHERE IDPRD = ' + qAux2.FieldByName('IDPRD').AsString +
                           ' AND F.ESTOQUEROTATIVO = ''S'' ';
         qAux3.Open;



         while not qAux3.eof do
         begin
           iQtdeItem := qAux2.fieldbyname('QTDE').AsInteger * qAux3.fieldbyname('QTDE').AsInteger;
           if bEstorno then
             RetornaEstoqueFicha(qAux3.FieldByName('IDFICHATECNICA').AsInteger, iQtdeitem)
           else
             BaixaEstoqueFicha(qAux3.FieldByName('IDFICHATECNICA').AsInteger,iQtdeitem);

           qAux3.Next;
         end;

         qAux2.Next;
      end;    }


      qAux3.SQL.Text :=  ' SELECT I.IDFICHATECNICA,SUM(I.QTDE*Z.QTDE) AS QTDITEM,F.ESTOQUE,F.ESTOQUEMINIMO,F.PONTOPEDIDO ' +
        ' FROM CRMESTRUVENDAPRODUTOS  (NOLOCK) Z  ' +
        ' INNER JOIN CRMITMFICHATECNICA I (NOLOCK) ON Z.IDPRD = I.IDPRD  AND Z.IDMOV = ' + qAux.FieldByName('IDMOV').AsString +
        ' INNER JOIN crmPedItemAcess A ON A.codcoligada = Z.CODCOLIGADA AND A.idmov = Z.IDMOV AND A.nseqitem = Z.NSEQITMMOV AND A.id_crmEstruVenda = Z.ID AND A.ENVIADO IN (0,2) AND NSEQITEM = ' + qAux.FieldByName('NSEQITEM').AsString +
        ' INNER JOIN CRMITEMMOVIMENTO C ON C.CODCOLIGADA = Z.CODCOLIGADA AND C.IDMOV = Z.IDMOV AND C.NSEQITEM = Z.NSEQITMMOV AND C.ENVIADO IN (0,2) ' +
        ' INNER JOIN CRMFICHATECNICA (NOLOCK) F ON F.IDFICHATECNICA = I.IDFICHATECNICA ' +
        ' WHERE ' +
        '  ((F.ESTOQUEROTATIVO = ''S'') OR (F.ESTOQUEMANUAL = ''S'')) ' +
        ' GROUP BY I.IDFICHATECNICA,F.ESTOQUE,F.ESTOQUEMINIMO,F.PONTOPEDIDO ';
      qAux3.Open;

      while not qAux3.eof do
      begin
        iQtdeItem := qAux3.fieldbyname('QTDITEM').AsInteger;
        if bEstorno then
          RetornaEstoqueFicha(qAux3.FieldByName('IDFICHATECNICA').AsInteger, iQtdeitem)
        else
          BaixaEstoqueFicha(qAux3.FieldByName('IDFICHATECNICA').AsInteger,iQtdeitem);

        qAux3.Next;
      end;


      qAux3.Close;
      qAux3.SQL.Text := 'SELECT NUMEROMOV FROM CRMMOVIMENTO (NOLOCK) WHERE IDMOV = ' + qAux.FieldByName('IDMOV').AsString;
      qAux3.Open;
      numeromov := qAux3.FieldByName('NUMEROMOV').AsString;
      qAux3.Close;

      // Verifica as Fichas dos Acessorios Extras
      qAux3.SQL.Text :=
        'SELECT I.IDFICHATECNICA,SUM(I.QTDE*Z.qtde) as QTDE,F.ESTOQUE,F.ESTOQUEMINIMO,F.PONTOPEDIDO ' +
        'FROM CRMITMFICHATECNICA (NOLOCK) I ' +
        '	INNER JOIN CRMFICHATECNICA (NOLOCK) F ON F.IDFICHATECNICA = I.IDFICHATECNICA AND F.CODCOLIGADA = I.CODCOLIGADA AND ((F.ESTOQUEROTATIVO = ''S'') OR (F.ESTOQUEMANUAL = ''S'')) ' +
        '	INNER JOIN crmPedItemAcess2 (NOLOCK) Z ON Z.IDMOV = ' + qAux.FieldByName('IDMOV').AsString + ' AND Z.ENVIADO IN (0,2) AND NSEQITEM = ' + qAux.FieldByName('NSEQITEM').AsString +
        '	LEFT JOIN CRMITMFICHATECNICADESC (NOLOCK) D ON D.CODCOLIGADA = I.CODCOLIGADA AND D.IDFICHATECNICA = I.IDFICHATECNICA AND D.IDMOV = ' + IntToStr(RetornaPedidoOriginal(numeromov)) + ' AND D.TIPO = ''E'' AND D.IDITEM = Z.IDPEDIDO ' +
        'WHERE I.CODCOLIGADA = 1 ' +
        ' AND COALESCE(Z.INCLUSAOPC, '''') <> ''2'' ' +
//        '	AND ((I.IDPRD = Z.IDPRD) OR (IDEXTRA = Z.IDPEDIDO))  AND (F.UTILIZAITEMEXTRA = 1 OR I.INCLUSAOMANUAL = 1) ' +
        '     AND  ((I.IDPRD = Z.IDPRD) OR (IDEXTRA = Z.IDPEDIDO)) AND ((D.IDITMSEQ IS NOT NULL) OR (D.IDITMSEQ IS NULL AND D.INCLUSAOPC IS NOT NULL)) ' + {*********ADICIONADO 19/02/19 ************}
        'GROUP BY I.IDFICHATECNICA,F.ESTOQUE,F.ESTOQUEMINIMO,F.PONTOPEDIDO ';
      qAux3.Open;

      while not qAux3.eof do
      begin
        iQtdeItem := qAux3.fieldbyname('QTDE').AsInteger;
        if bEstorno then
          RetornaEstoqueFicha(qAux3.FieldByName('IDFICHATECNICA').AsInteger, iQtdeitem)
        else
          BaixaEstoqueFicha(qAux3.FieldByName('IDFICHATECNICA').AsInteger, iQtdeitem);

        qAux3.Next;
      end;


      // Verifica as Fichas dos Acessorios Extras
      qAux3.SQL.Text :=
        'SELECT I.IDFICHATECNICA,SUM(I.QTDE*Z.qtde) as QTDE,F.ESTOQUE,F.ESTOQUEMINIMO,F.PONTOPEDIDO ' +
        'FROM CRMITMFICHATECNICA (NOLOCK) I ' +
        '	INNER JOIN CRMFICHATECNICA (NOLOCK) F ON F.IDFICHATECNICA = I.IDFICHATECNICA AND F.CODCOLIGADA = I.CODCOLIGADA AND ((F.ESTOQUEROTATIVO = ''S'') OR (F.ESTOQUEMANUAL = ''S'')) ' +
        '	INNER JOIN crmPedItemAcess2 (NOLOCK) Z ON Z.IDMOV = ' + qAux.FieldByName('IDMOV').AsString + ' AND Z.ENVIADO IN (0,2) AND NSEQITEM = ' + qAux.FieldByName('NSEQITEM').AsString +
        '	LEFT JOIN CRMITMFICHATECNICADESC (NOLOCK) D ON D.CODCOLIGADA = I.CODCOLIGADA AND D.IDFICHATECNICA = I.IDFICHATECNICA AND D.IDMOV = ' + IntToStr(RetornaPedidoOriginal(numeromov)) + ' AND D.TIPO = ''E'' AND D.IDITEM = Z.IDPEDIDO ' +
        'WHERE I.CODCOLIGADA = 1 ' +
        ' AND COALESCE(Z.INCLUSAOPC, '''') = ''2'' ' +
        '   AND (IDEXTRA = Z.IDPEDIDO) AND ((D.IDITMSEQ IS NOT NULL) OR (D.IDITMSEQ IS NULL AND D.INCLUSAOPC IS NOT NULL)) ' + {*********ADICIONADO 19/02/19 ************}
//        '	AND ((I.IDPRD = Z.IDPRD) OR (IDEXTRA = Z.IDPEDIDO))  AND (F.UTILIZAITEMEXTRA = 1 OR I.INCLUSAOMANUAL = 1) ' +
        'GROUP BY I.IDFICHATECNICA,F.ESTOQUE,F.ESTOQUEMINIMO,F.PONTOPEDIDO ';
      qAux3.Open;

      while not qAux3.eof do
      begin
        iQtdeItem := qAux3.fieldbyname('QTDE').AsInteger;
        if bEstorno then
          RetornaEstoqueFicha(qAux3.FieldByName('IDFICHATECNICA').AsInteger, iQtdeitem)
        else
          BaixaEstoqueFicha(qAux3.FieldByName('IDFICHATECNICA').AsInteger, iQtdeitem);

        qAux3.Next;
      end;

      qAux.Next;
  end;

  FreeAndNil(qAux);
  FreeAndNil(qAux2);

end;

{ TItem }


procedure TItem.setExtPad(const value: String);
begin
  Fextpad := value;
end;

procedure TItem.setIdpadrao(const value: Integer);
begin
  Fidpadrao := value;
end;

procedure TItem.setIdprd(const value: Integer);
begin
   Fidprd := value;
end;

procedure TItem.setNseqitem(const value: Integer);
begin
  Fnseqitem := value;
end;

procedure TItem.setPercDesc(const value: Double);
begin
  Fpercdesc := value;
end;

procedure TItem.setIdestrutura(const value: Integer);
begin
  Fidestrutura := value;
end;

procedure TItem.setIdextra(const value: Integer);
begin
  Fidextra := value;
end;

procedure TItem.setQtde(const value: Double);
begin
  Fqtde := value;
end;

procedure TItem.setValor(const value: Double);
begin
  Fvalor := value;
end;

procedure TItem.setValorDesc(const value: Double);
begin
  Fvalordesc := value;
end;

procedure TItem.setValorOrig(const value: Double);
begin
  Fvalororig := value;
end;

end.

