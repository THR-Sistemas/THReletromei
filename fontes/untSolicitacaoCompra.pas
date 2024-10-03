unit untSolicitacaoCompra;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, untBaseConfirmacao, dxGDIPlusClasses,
  JvExControls, JvXPCore, JvXPButtons, Vcl.StdCtrls, Vcl.ComCtrls, Vcl.ExtCtrls,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  dxSkinsCore, dxSkinBlack, dxSkinOffice2013White, dxSkinTheAsphaltWorld,
  dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit,
  cxNavigator, Data.DB, cxDBData, cxImageComboBox, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxGridCustomView, cxGrid, Vcl.DBCtrls, Vcl.Mask, JvExMask, JvToolEdit,
  JvDBControls,SQLExpr,DBXCommon, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, cxContainer, cxTextEdit, cxMemo,
  cxDBEdit;

type
  TfrmSolicitacaoCompra = class(TfrmBaseConfirmacao)
    Panel1: TPanel;
    pnlProdutos: TPanel;
    Label3: TLabel;
    Label5: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    dbQuantidade: TDBEdit;
    db_PRECO1: TDBEdit;
    dbVlTotal: TDBEdit;
    dbe_CODIGOAUXILIAR: TDBEdit;
    dbe_NOMEFANTASIA: TDBEdit;
    dbe_CODUNDCONTROLE: TDBEdit;
    Panel4: TPanel;
    btNovoItem: TJvXPButton;
    btExcluiItem: TJvXPButton;
    btSalvarItem: TJvXPButton;
    btCancelarItem: TJvXPButton;
    Panel3: TPanel;
    Label11: TLabel;
    dbe_CODCFO: TDBEdit;
    dbeCliente_NOME: TDBEdit;
    DBEdit1: TDBEdit;
    Label20: TLabel;
    Label19: TLabel;
    dbe_CGCCFO: TDBEdit;
    GroupBox1: TGroupBox;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1DBTableView1DESCRICAO: TcxGridDBColumn;
    cxGrid1DBTableView1CODUND: TcxGridDBColumn;
    cxGrid1DBTableView1QUANTIDADE: TcxGridDBColumn;
    cxGrid1DBTableView1VALORUNITARIO: TcxGridDBColumn;
    cxGrid1DBTableView1VALORTOTAL: TcxGridDBColumn;
    cxGrid1DBTableView1DATAENTREGA : TcxGridDBColumn;
    cxGrid1DBTableView1CODIGOPRD: TcxGridDBColumn;
    cxGrid1DBTableView1NOMEFANTASIA: TcxGridDBColumn;
    cxGrid1DBTableView1CODIGOAUXILIAR: TcxGridDBColumn;
    cxGrid1Level1: TcxGridLevel;
    DBE_CODIGOPRD: TDBEdit;
    Label1: TLabel;
    JvXPButton1: TJvXPButton;
    pnlCarregar: TPanel;
    btCarregar: TJvXPButton;
    JvXPButton3: TJvXPButton;
    edtMov: TEdit;
    Label4: TLabel;
    Label6: TLabel;
    cxDBMemo1: TcxDBMemo;
    procedure dbe_CODIGOAUXILIARExit(Sender: TObject);
    procedure dbQuantidadeExit(Sender: TObject);
    procedure btCancelarItemClick(Sender: TObject);
    procedure btSalvarItemClick(Sender: TObject);
    procedure btNovoItemClick(Sender: TObject);
    procedure btExcluiItemClick(Sender: TObject);
    procedure cxGrid1DBTableView1DblClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure JvXPButton1Click(Sender: TObject);
    procedure JvXPButton3Click(Sender: TObject);
    procedure btCarregarClick(Sender: TObject);
  private
    { Private declarations }
    procedure CalculaTotal;
    function fValidaCampos: boolean;
    procedure GeraSolicitacao;
    procedure CarregaItensComerciais;
  public
    { Public declarations }
    Function fAcaoOk:boolean; override;
    Function fAcaoCancelar:boolean; override;
  end;

var
  frmSolicitacaoCompra: TfrmSolicitacaoCompra;

implementation

uses untFuncoes,udmPedido,udmPrincipal,untCadPedido2;

{$R *.dfm}

procedure TfrmSolicitacaoCompra.btSalvarItemClick(Sender: TObject);
begin
  inherited;

  if fValidaCampos then
  begin
    if dmPedido.cdsItmSolCompra.State in [dsInsert,dsEdit] then
      dmPedido.cdsItmSolCompra.Post;

    pnlProdutos.Visible := False;
  end;
end;

procedure TfrmSolicitacaoCompra.CalculaTotal;
begin
  if not (dmPedido.cdsItmSolCompra.State in [dsInsert,dsEdit]) then
    dmPedido.cdsItmSolCompra.Edit;

  if (dmPedido.cdsItmSolCompraQUANTIDADE.Value > 0) then
  dmPedido.cdsItmSolCompraVALORTOTAL.Value := dmPedido.cdsItmSolCompraQUANTIDADE.Value *
                                                  dmPedido.cdsItmSolCompraVALORUNITARIO.Value
  else
    dmPedido.cdsItmSolCompraVALORTOTAL.AsFloat := 0;
end;

procedure TfrmSolicitacaoCompra.CarregaItensComerciais;
var
  qAux :TSQLQuery;
  iSeq :Integer;
  sSQL:String;

  procedure IncluiItemSolicitacao;
  begin
     while not qAux.eof do
     begin
       with dmPedido do
       begin
         cdsItmSolCompra.Append;
         cdsItmSolCompraNSEQITEM.AsInteger       :=  iSeq;
         cdsItmSolCompraIDPRD.AsInteger          :=  qAux.FieldByName('IDPRDITEM').AsInteger;
         cdsItmSolCompraCODIGOPRD.AsString       :=  qAux.FieldByName('CODIGOPRD').AsString;
         cdsItmSolCompraDESCRICAO.AsString       :=  qAux.FieldByName('DESCRICAO').AsString;
         cdsItmSolCompraCODIGOAUXILIAR.AsString  :=  qAux.FieldByName('CODIGOAUXILIAR').AsString;
         cdsItmSolCompraNOMEFANTASIA.AsString    :=  qAux.FieldByName('NOMEFANTASIA').AsString;
         cdsItmSolCompraCODUND.AsString          :=  qAux.FieldByName('CODUND').AsString;
         cdsItmSolCompraQUANTIDADE.AsFloat       :=  qAux.FieldByName('QTDE').AsFloat;
         cdsItmSolCompraVALORUNITARIO.AsFloat    :=  qAux.FieldByName('VALORUNITARIO').AsFloat;
         cdsItmSolCompraVALORTOTAL.AsFloat       :=  qAux.FieldByName('VALORUNITARIO').AsFloat * qAux.FieldByName('QTDE').AsFloat;
         cdsItmSolCompraCODGRUPO.AsString        :=  qAux.FieldByName('CODTB2FAT').AsString;
         cdsItmSolCompraCODSUBGRUPO.AsString     :=  qAux.FieldByName('CODTB3FAT').AsString;

         if Trim(cdsItmSolCompraHISTORICO.AsString) = '' then
           cdsItmSolCompraHISTORICO.AsString       :=  qAux.FieldByName('OBS').AsString;

         cdsItmSolCompra.AfterPost := nil;
         cdsItmSolCompra.Post;
         cdsItmSolCompra.AfterPost := cdsItmSolCompraAfterPost;
       end;
       qAux.Next;
       iSeq := iSeq + 1;
     end;
  end;





begin
   CriaQuery(qAux);

   sSQL :=     ' SELECT  CODCOLIGADA,IDPRDITEM,SUM(QTDE)QTDE,OBS,                                                  ' +
               ' CODIGOAUXILIAR,NOMEFANTASIA,CODIGOPRD,DESCRICAO,CODUND,                                           ' +
               ' CODTB2FAT,CODTB3FAT,PESOLIQUIDO,VALORUNITARIO                                                     ' +
               '                                                                                                   ' +
               ' FROM (                                                                                            ' +
               '                                                                                                   ' +
               ' SELECT I.CODCOLIGADA,IDITENSCOM,I.IDPRD,I.IDPRDITEM,SUM(I.QTDE * A.QTDE) QTDE,OBS,                ' +
               ' CODIGOAUXILIAR,NOMEFANTASIA,CODIGOPRD,TPRD.DESCRICAO,CODUNDCONTROLE CODUND,                       ' +
               ' CODTB2FAT,CODTB3FAT,TPRD.PESOLIQUIDO,PRECO1 VALORUNITARIO FROM CRMITENSCOMERCIAIS I (NOLOCK)      ' +
               ' INNER JOIN TPRD (NOLOCK)  ON TPRD.IDPRD = I.IDPRDITEM AND TPRD.CODCOLIGADA = I.CODCOLIGADA        ' +
               ' INNER JOIN CRMESTRUVENDAPRODUTOS A (NOLOCK)  ON A.IDMOV = :IDMOV AND A.IDPRD = I.IDPRD            ' +
               ' AND A.CODCOLIGADA = I.CODCOLIGADA WHERE I.CODCOLIGADA = :CODCOLIGADA                              ' +
               ' GROUP BY I.CODCOLIGADA,IDITENSCOM,I.IDPRD,IDPRDITEM,OBS,CODIGOAUXILIAR,NOMEFANTASIA,CODIGOPRD,    ' +
               ' DESCRICAO,CODUNDCONTROLE,CODTB2FAT,CODTB3FAT,PESOLIQUIDO,PRECO1                                   ' +
               '                                                                                                   ' +
               ' UNION ALL                                                                                         ' +
               '                                                                                                   ' +
               ' SELECT I.CODCOLIGADA,IDITENSCOM,I.IDPRD,I.IDPRDITEM,SUM(I.QTDE * A.QTDE) QTDE,OBS,                ' +
               ' CODIGOAUXILIAR,NOMEFANTASIA,CODIGOPRD,TPRD.DESCRICAO,CODUNDCONTROLE CODUND,                       ' +
               ' CODTB2FAT,CODTB3FAT,TPRD.PESOLIQUIDO,PRECO1 VALORUNITARIO FROM CRMITENSCOMERCIAIS I (NOLOCK)      ' +
               ' INNER JOIN TPRD (NOLOCK)  ON TPRD.IDPRD = I.IDPRDITEM AND TPRD.CODCOLIGADA = I.CODCOLIGADA        ' +
               ' INNER JOIN CRMPEDITEMACESS2 A (NOLOCK)  ON A.IDMOV = :IDMOV AND A.IDPRD = I.IDPRD                 ' +
               ' AND A.CODCOLIGADA = I.CODCOLIGADA WHERE I.CODCOLIGADA = :CODCOLIGADA                              ' +
               ' GROUP BY I.CODCOLIGADA,IDITENSCOM,I.IDPRD,IDPRDITEM,OBS,CODIGOAUXILIAR,NOMEFANTASIA,CODIGOPRD,    ' +
               ' TPRD.DESCRICAO,CODUNDCONTROLE,CODTB2FAT,CODTB3FAT,PESOLIQUIDO,PRECO1                              ' +
               '                                                                                                   ' +
               ' UNION ALL                                                                                         ' +
               '                                                                                                   ' +
               ' SELECT I.CODCOLIGADA,IDITENSCOM,I.IDPRD,I.IDPRDITEM,SUM(I.QTDE * A.QUANTIDADE) QTDE,OBS,          ' +
               ' CODIGOAUXILIAR,NOMEFANTASIA,CODIGOPRD,TPRD.DESCRICAO,CODUNDCONTROLE CODUND,                       ' +
               ' CODTB2FAT,CODTB3FAT,TPRD.PESOLIQUIDO,PRECO1 VALORUNITARIO FROM CRMITENSCOMERCIAIS I (NOLOCK)      ' +
               ' INNER JOIN TPRD (NOLOCK)  ON TPRD.IDPRD = I.IDPRDITEM AND TPRD.CODCOLIGADA = I.CODCOLIGADA        ' +
               ' INNER JOIN CRMITEMMOVIMENTO A (NOLOCK)  ON A.IDMOV = :IDMOV AND A.IDPRD = I.IDPRD                 ' +
               ' AND A.CODCOLIGADA = I.CODCOLIGADA WHERE I.CODCOLIGADA = :CODCOLIGADA                              ' +
               ' GROUP BY I.CODCOLIGADA,IDITENSCOM,I.IDPRD,IDPRDITEM,OBS,CODIGOAUXILIAR,NOMEFANTASIA,CODIGOPRD,    ' +
               ' TPRD.DESCRICAO,CODUNDCONTROLE,CODTB2FAT,CODTB3FAT,TPRD.PESOLIQUIDO,PRECO1                         ' +
               '                                                                                                   ' +
               ' )X                                                                                                ' +
               '                                                                                                   ' +
               ' GROUP BY X.CODCOLIGADA,X.IDPRDITEM,X.CODIGOAUXILIAR,X.OBS,                                        ' +
               '  X.NOMEFANTASIA,X.CODIGOPRD,X.DESCRICAO,X.CODUND,CODTB2FAT,CODTB3FAT,PESOLIQUIDO,X.VALORUNITARIO  ' ;

   iSeq := 0;
   dmPedido.cdsItmSolCompra.EmptyDataSet;
   dmPedido.cdsItmSolCompra.Close;
   dmPedido.cdsItmSolCompra.Open;

   qAux.SQL.Text := sSQL;
   qAux.ParamByName('IDMOV').AsInteger := dmPedido.cdsPedidoIDMOV.AsInteger;
   qAux.ParamByName('CODCOLIGADA').AsInteger := fGetColigada;

   qAux.Open;

   if not qAux.IsEmpty then
     IncluiItemSolicitacao;

   pnlCarregar.Visible := False;
   FreeAndNil(qAux);
end;

procedure TfrmSolicitacaoCompra.cxGrid1DBTableView1DblClick(Sender: TObject);
begin
  inherited;
  pnlProdutos.Visible := True;
end;

procedure TfrmSolicitacaoCompra.dbe_CODIGOAUXILIARExit(Sender: TObject);
begin
  inherited;
  if TDBEdit(Sender).Modified then
  begin
    Pesquisa(dmPedido.cdsItmSolCompra, 'TPRD', 'IDPRD', ['CODIGOAUXILIAR','NOMEFANTASIA','CODIGOPRD','DESCRICAO', 'CODUND', 'CODGRUPO', 'CODSUBGRUPO','IDPRD', 'PESOLIQUIDO','VALORUNITARIO'],
                                      ['CODIGOAUXILIAR', 'NOMEFANTASIA','CODIGOPRD','DESCRICAO','CODUNDCONTROLE','CODTB2FAT','CODTB3FAT', 'IDPRD', 'PESOLIQUIDO','PRECO1'],
//                                      ['Código Auxiliar','Nome Fantasia','Código Produto', 'Descrição', 'Unidade', 'Grupo', 'Sub-Grupo', 'ID', 'Peso','Vlr.Unit'], ' AND INATIVO <> 1 AND CODIGOPRD NOT LIKE ''01%'' ', Sender, false, true);
                                      ['Código Auxiliar','Nome Fantasia','Código Produto', 'Descrição', 'Unidade', 'Grupo', 'Sub-Grupo', 'ID', 'Peso','Vlr.Unit'], ' AND INATIVO <> 1 AND ((CODIGOPRD LIKE ''02%'') OR (CODIGOPRD LIKE ''03%'') OR (CODIGOPRD LIKE ''06%'')) ', Sender, false, true);
  end;

  with dmPrincipal.sqlAux1 do
  begin
    Close;
    CommandText := ' SELECT ISNULL(ALIQUOTA,0) ALIQIPI FROM TTRBPRD ' +
                   ' WHERE CODTRB = ''IPI'' ' +
                   '   AND CODCOLIGADA = ' + IntToStr( fGetColigada ) +
                   '   AND IDPRD = ' + IntToStr(dmPedido.cdsItmSolCompraIDPRD.AsInteger);
    Open;

    dmPedido.cdsItmSolCompraALIQUOTAIPI.AsFloat := FieldByName('ALIQIPI').AsFloat;

    Close;
    CommandText := ' SELECT ISNULL(ALIQICMS,0) ALIQICMS, ISNULL(ALIQSUBST,0) ALIQSUBST ' +
                   ' FROM DNATUREZA ' +
                   ' WHERE CODCOLIGADA = ' + IntToStr( fGetColigada ) +
                   '   AND IDNAT = ' + IntToStr( dmPedido.cdsPedidoIDNAT.AsInteger);
    Open;

    dmPedido.cdsItmSolCompraALIQUOTAICMS.AsFloat := FieldByName('ALIQICMS').AsFloat;
    dmPedido.cdsItmSolCompraALIQUOTAST.Value := FieldByName('ALIQSUBST').AsFloat;
  end;


  CalculaTotal;

  dbe_CODIGOAUXILIAR.Modified := false;
  dbe_NOMEFANTASIA.Modified := false;
end;

procedure TfrmSolicitacaoCompra.dbQuantidadeExit(Sender: TObject);
begin
  inherited;
  CalculaTotal;
end;

function TfrmSolicitacaoCompra.fAcaoCancelar: boolean;
begin
  if Application.MessageBox('Tem certeza que deseja cancelar as alterações?','CRM',MB_YESNO + MB_ICONQUESTION) = idyes then
    result := true;
end;

function TfrmSolicitacaoCompra.fAcaoOk: boolean;
begin
  if dmPedido.cdsItmSolCompra.State in [dsInsert,dsEdit] then
    dmPedido.cdsItmSolCompra.Cancel;

  if dmPedido.cdsItmSolCompra.IsEmpty then
  begin
    Application.MessageBox('Inclua pelo menos 1 item para gerar a solicitação.','CRM',MB_OK + MB_ICONWARNING);
    result := false;
    Exit;
  end;

  if Application.MessageBox('Confirma a inclusão da Solicitação de Compras ?','CRM',MB_YESNO + MB_ICONQUESTION) = idyes then
  begin
    GeraSolicitacao;

    if (frmCadPedido2 <> nil) then
      frmCadPedido2.TabMovSolShow(nil);


    result := true;
  end;

end;

procedure TfrmSolicitacaoCompra.FormShow(Sender: TObject);
begin
  inherited;
  dmPedido.cdsItmSolCompra.EmptyDataSet;
  dmPedido.cdsItmSolCompra.close;
  dmPedido.cdsItmSolCompra.open;

  CarregaItensComerciais;
end;

procedure TfrmSolicitacaoCompra.btNovoItemClick(Sender: TObject);
begin
  inherited;
  if dmPedido.cdsItmSolCompra.State in [dsInsert,dsEdit] then
    dmPedido.cdsItmSolCompra.Cancel;

  dmPedido.cdsItmSolCompra.Append;
  pnlProdutos.Visible := True;
  pnlCarregar.Visible := False;
  dbe_NOMEFANTASIA.SetFocus;
end;

procedure TfrmSolicitacaoCompra.btCarregarClick(Sender: TObject);
var
  qAux,qItens :TSQLQuery;
  fQtde :Double;
begin
  inherited;
  CriaQuery(qAux);
  CriaQuery(qItens);

  qAux.SQL.Text := ' SELECT S.IDMOVSOL FROM CRMMOVSOLICITACAO S ' +
                   ' INNER JOIN CRMMOVIMENTO M ON M.IDMOV = S.IDMOV ' +
                   ' AND M.CODCOLIGADA = S.CODCOLIGADA ' +
                   ' WHERE M.NUMEROMOV  = :NUMEROMOV  '  +
                   ' AND S.CODCOLIGADA = :CODCOLIGADA '  ;

  qAux.ParamByName('NUMEROMOV').AsString := edtMov.Text;
  qAux.ParamByName('CODCOLIGADA').AsInteger := fGetColigada;
  qAux.Open;

  if qAux.IsEmpty then
    Application.MessageBox('Não existe Solicitação de Compras criada pra este Movimento','CRM',mb_ok + MB_ICONWARNING)
  else
  begin
    While not qAux.eof do
    begin
      if Application.MessageBox('Confirma o carregamento dos itens da solicitacao informada ? ',
                                'CRM',mb_yesno + MB_ICONQUESTION) = idyes then
      begin
        qItens.SQL.Text := ' SELECT NSEQITMMOV,I.IDPRD,CODUND,QUANTIDADEORIGINAL,  ' +
                           ' QUANTIDADE,PRECOUNITARIO,VALORTOTALITEM,I.CODTB2FAT, ' +
                           ' I.CODTB3FAT,TPRD.CODIGOPRD,TPRD.NOMEFANTASIA, ' +
                           ' TPRD.DESCRICAO,TPRD.CODIGOAUXILIAR            ' +
                           ' FROM TITMMOV I                                ' +
                           ' INNER JOIN TPRD ON TPRD.IDPRD = I.IDPRD       ' +
                           ' AND TPRD.CODCOLIGADA = I.CODCOLIGADA          ' +
                           ' WHERE IDMOV = :IDMOV                          ' +
                           ' AND I.CODCOLIGADA = :CODCOLIGADA              ' ;

        qItens.ParamByName('IDMOV').AsInteger := qAux.FieldByName('IDMOVSOL').AsInteger;
        qItens.ParamByName('CODCOLIGADA').AsInteger := fGetColigada;

        qItens.Open;

        if not qItens.IsEmpty then
        begin
          dmPedido.cdsItmSolCompra.EmptyDataSet;
          dmPedido.cdsItmSolCompra.Close;
          dmPedido.cdsItmSolCompra.Open;

          while not qItens.eof do
          begin
            with dmPedido do
            begin
              fQtde := 0;

              if (qItens.FieldByName('QUANTIDADE').AsFloat > 0) then
                fQtde := qItens.FieldByName('QUANTIDADE').AsFloat
              else
                fQtde := qItens.FieldByName('QUANTIDADEORIGINAL').AsFloat;

              if fQtde > 0 then
              begin
                cdsItmSolCompra.Append;
                cdsItmSolCompraNSEQITEM.AsInteger       :=  qItens.FieldByName('NSEQITMMOV').AsInteger;
                cdsItmSolCompraIDPRD.AsInteger          :=  qItens.FieldByName('IDPRD').AsInteger;
                cdsItmSolCompraCODIGOPRD.AsString       :=  qItens.FieldByName('CODIGOPRD').AsString;
                cdsItmSolCompraDESCRICAO.AsString       :=  qItens.FieldByName('DESCRICAO').AsString;
                cdsItmSolCompraCODIGOAUXILIAR.AsString  :=  qItens.FieldByName('CODIGOAUXILIAR').AsString;
                cdsItmSolCompraNOMEFANTASIA.AsString    :=  qItens.FieldByName('NOMEFANTASIA').AsString;
                cdsItmSolCompraCODUND.AsString          :=  qItens.FieldByName('CODUND').AsString;
                cdsItmSolCompraQUANTIDADE.AsFloat       :=  qItens.FieldByName('QUANTIDADEORIGINAL').AsFloat;
                cdsItmSolCompraVALORUNITARIO.AsFloat    :=  qItens.FieldByName('PRECOUNITARIO').AsFloat;
                cdsItmSolCompraVALORTOTAL.AsFloat       :=  qItens.FieldByName('VALORTOTALITEM').AsFloat;
                cdsItmSolCompraCODGRUPO.AsString        :=  qItens.FieldByName('CODTB2FAT').AsString;
                cdsItmSolCompraCODSUBGRUPO.AsString     :=  qItens.FieldByName('CODTB3FAT').AsString;
                cdsItmSolCompra.Post;
              end;

              qItens.Next;
            end;
          end;
          pnlCarregar.Visible := False;
        end
      end;
      qAux.Next;
    end;
  end;

  FreeAndNil(qAux);
  FreeAndNil(qItens);
end;

procedure TfrmSolicitacaoCompra.btExcluiItemClick(Sender: TObject);
begin
  inherited;
  if dmPedido.cdsItmSolCompra.state in [dsInsert,dsEdit] then
  begin
    btCancelarItemClick(nil);
    Exit;
  end;

  if not (dmPedido.cdsItmSolCompra.IsEmpty)then
  begin
    dmpedido.cdsItmSolCompra.Delete;
  end;

end;

procedure TfrmSolicitacaoCompra.btCancelarItemClick(Sender: TObject);
begin
  inherited;
  if dmPedido.cdsItmSolCompra.State in [dsInsert,dsEdit] then
    dmPedido.cdsItmSolCompra.Cancel;

  pnlProdutos.Visible := False;
end;

function TfrmSolicitacaoCompra.fValidaCampos: boolean;
var
  erro: string;
begin
  result := true;
  erro := '';

 // if Trim(dbe_CODIGOAUXILIAR.Text) = '' then
 //   erro := erro + 'Produto' + #13;

  if Trim(dbe_NOMEFANTASIA.Text) = '' then
    erro := erro + 'Descrição do Produto' + #13;

  if not (dmPedido.cdsItmSolCompraQUANTIDADE.Value > 0)  then
    erro := erro + 'Quantidade' + #13;

  if Trim(Erro) <> '' then
  begin
    Application.MessageBox(PChar('Atenção, campo obrigatório:' + #13 + #13 + Erro), 'CRMi', MB_ICONWARNING);
    result := False;
  end;
end;




procedure TfrmSolicitacaoCompra.GeraSolicitacao;
var
  qAux :TSQLQuery;
  idmov,seq,idmovorig :Integer;
  numeronf,movPedido,serie,codtmv,obs,nummov : String;
  valorbruto :Double;
  data :TDateTime;

  trans: TDBXTransaction;
begin

    try
      trans := dmPrincipal.Conn.BeginTransaction(TDBXIsolations.ReadCommitted);

      CriaQuery(qAux);
      qAux.Close;
      qAux.CommandText := ' SELECT ISNULL(MAX(VALAUTOINC),0) + 1 ULTIMO ' +
                             ' FROM GAUTOINC ' +
                             ' WHERE CODCOLIGADA = ' + IntToStr( dmPedido.cdsPedido.FieldByName('CODCOLIGADA').AsInteger ) +
                             '   AND CODAUTOINC = ''IDMOV'' AND ' +
                             '       CODSISTEMA = ''T'' ';
      qAux.Open;

      idmov := qAux.FieldByName('ULTIMO').AsInteger;

      qAux.Close;
      qAux.CommandText := ' UPDATE GAUTOINC SET VALAUTOINC = ' + IntToStr( idmov ) +
                             ' WHERE CODCOLIGADA = ' + IntToStr( dmPedido.cdsPedido.FieldByName('CODCOLIGADA').AsInteger ) +
                             '       AND CODAUTOINC = ''IDMOV'' AND ' +
                             '       CODSISTEMA = ''T'' ';
      qAux.ExecSQL;

      //numeronf := ZerosEsq(movPedido,6);
      movPedido  :=  dmPedido.cdsPedido.FieldByName( 'IDMOV' ).AsString;
      data       := dmPedido.cdsPedido.FieldByName( 'DATAENTREGA' ).AsDateTime ;
      serie      := 'SOL';
      codtmv     := '1.1.01';
      numeronf   := RetornaNumMov(codtmv,serie,dmPedido.cdsPedido.FieldByName( 'CODFILIAL' ).AsString);
      valorbruto := dmPedido.cdsItmSolCompraTOTALGERAL.Value;
      obs := dmPedido.cdsPedidoNUMEROMOV.AsString + ' - ' + dmPedido.cdsPedidoNOMECLIENTE.AsString;

      InsertMov('TMOV',
                         'CODCOLIGADA;IDMOV;CODFILIAL;NUMEROMOV;SERIE;CODTMV;TIPO;STATUS;DATAEMISSAO;NORDEM;CODCPG;VALORBRUTO;' +
                         'VALORLIQUIDO;FRETECIFOUFOB;CODTRA;CODUSUARIO;DATAENTREGA;USUARIOCRIACAO;DATACRIACAO;DATAMOVIMENTO;' +
                         'INTEGRAAPLICACAO;IDNAT;VALOROUTROS;CODRPR;DATASAIDA;CODLOC;' +
                         'MOVIMPRESSO;CODLOCDESTINO;DOCIMPRESSO;FATIMPRESSA;CODMOEVALORLIQUIDO;CODFILIALDESTINO;CODCOLCXA;CODCOLCFOAUX;' +
                         'USARATEIOVALORFIN;DATALANCAMENTO;HORARIOEMISSAO;INTEGRADOAUTOMACAO;VALORSEGURO;PERCENTUALDESC;CODCFOAUX;' +
                         'STATUSEXPORTCONT;HORULTIMAALTERACAO;INDUSOOBJ;INTEGRADOBONUM;VALORBRUTOINTERNO;RECIBONFESTATUS;CAMPOLIVRE1;observacao;'+
                         'dataextra1;ESPECIE;QUANTIDADE;PESOLIQUIDO;PESOBRUTO;RECCREATEDBY; RECCREATEDON' ,
                         VarArrayOf( [  dmPedido.cdsPedido.FieldByName( 'CODCOLIGADA' ).AsInteger, idmov,
                                        dmPedido.cdsPedido.FieldByName( 'CODFILIAL' ).AsString,
                                        numeronf,
                                        serie,codtmv, 'A', 'A',
                                        FormatDateTime('MM/DD/YYYY', trunc(now)), dmPedido.cdsPedido.FieldByName( 'NUMPEDIDO' ).AsString,
                                        dmPedido.cdsPedido.FieldByName( 'CODCPG' ).AsString,
                                        StringReplace(StringReplace(FloatToStr(valorbruto), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                        StringReplace(StringReplace(FloatToStr(valorbruto), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                        dmPedido.cdsPedido.FieldByName( 'TIPOFRETE' ).AsInteger, dmPedido.cdsPedido.FieldByName( 'CODTRA' ).AsString,
                                        fGetUsuario, FormatDateTime('MM/DD/YYYY', trunc(data)), fGetUsuario, FormatDateTime('YYYY-MM-DD', Trunc(Now)),
                                        FormatDateTime('MM/DD/YYYY', trunc(now)), 'T',
                                        dmPedido.cdsPedido.FieldByName( 'IDNAT' ).Value,
                                        StringReplace(StringReplace(FloatToStr(valorbruto), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                        dmPedido.cdsPedido.FieldByName( 'CODRPR' ).Value, FormatDateTime('MM/DD/YYYY', trunc(data)), dmPedido.cdsPedido.FieldByName( 'CODLOC' ).AsString,
                                        0, dmPedido.cdsPedido.FieldByName( 'CODLOC' ).AsString, 0, 0, 'R$', dmPedido.cdsPedido.FieldByName( 'CODFILIAL' ).AsString, dmPedido.cdsPedido.FieldByName( 'CODCOLIGADA' ).AsInteger, 0, 0,
                                        FormatDateTime('MM/DD/YYYY', trunc(now)), FormatDateTime('MM/DD/YYYY', trunc(now)), 0, 0, 0, dmPedido.cdsPedido.FieldByName( 'CODCFO' ).AsString, 0, FormatDateTime('MM/DD/YYYY', trunc(now)),
                                        0, 0,
                                        StringReplace(StringReplace(FloatToStr(valorbruto), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                        0, movPedido,
                                        copy( obs,0,60),
                                        FormatDateTime('MM/DD/YYYY', trunc(NOW)),dmPedido.cdsPedidoEMBALAGEM.AsString,
                                        dmPedido.cdsPedidoVOLUME.AsInteger,0, 0, fGetUsuario, FormatDateTime('YYYY-MM-DD HH:NN:SS', now)
                                     ] ) );

      InsertMov('TMOVHISTORICO', 'CODCOLIGADA;IDMOV;HISTORICOLONGO', VarArrayOf( [ dmPedido.cdsPedido.FieldByName( 'CODCOLIGADA' ).AsInteger, idmov, dmPedido.cdsPedido.FieldByName( 'HISTORICO' ).Value] ));

      InsertMov('TMOVFISCAL', 'CODCOLIGADA;IDMOV;CONTRIBUINTECREDENCIADO', VarArrayOf( [ dmPedido.cdsPedido.FieldByName( 'CODCOLIGADA' ).AsInteger, idmov, 1 ] ));


      With dmPedido.cdsItmSolCompra do
      begin
        DisableControls;
        First;

        seq := 1;

        while not dmPedido.cdsItmSolCompra.Eof do
        begin
          if (dmPedido.cdsItmSolCompraIDPRD.AsInteger > 0) then
          begin
            InsertMov('TITMMOV',
                                    'CODCOLIGADA;IDMOV;NSEQITMMOV;NUMEROSEQUENCIAL;IDPRD;QUANTIDADE;QUANTIDADEORIGINAL;PRECOUNITARIO;CODUND;VALORTOTALITEM;CODRPR;COMISSAOREPRES;' +
                                    'PRECOTABELA;DATAEMISSAO;CODFILIAL;PRECOEDITADO;QTDEVOLUMEUNITARIO;CST;RATEIOFRETE;RATEIOSEGURO;' +
                                    'RATEIODESC;RATEIODESP;RATEIOEXTRA1;RATEIOEXTRA2;VALSERVICONFE;VALORLIQUIDO;FLAGREFATURAMENTO;QUANTIDADEARECEBER;CODTB2FAT;CODTB3FAT' ,
                                    VarArrayOf( [ FieldByName('CODCOLIGADA').AsInteger, idmov, seq, seq, FieldByName('IDPRD').AsInteger,
                                                  StringReplace(StringReplace(FloatToStr(FieldByName('QUANTIDADE').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                                  StringReplace(StringReplace(FloatToStr(FieldByName('QUANTIDADE').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                                  StringReplace(StringReplace(FloatToStr(FieldByName('VALORUNITARIO').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                                  FieldByName('CODUND').AsString,
                                                  StringReplace(StringReplace(FloatToStr(FieldByName('VALORTOTAL').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                                  dmPedido.cdsPedido.FieldByName( 'CODRPR' ).Value,
                                                  StringReplace(StringReplace(FloatToStr(dmPedido.cdsPedido.FieldByName( 'COMISSAO' ).AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                                  0, FormatDateTime('MM/DD/YYYY', trunc(now)), dmPedido.cdsPedido.FieldByName( 'CODFILIAL' ).AsString, 1, 1, '000', 0, 0, 0, 0, 0, 0, 0,
                                                  StringReplace(StringReplace(FloatToStr(FieldByName('VALORTOTAL').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                                  0,
                                                  StringReplace(StringReplace(FloatToStr(FieldByName('QUANTIDADE').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                                  FieldByName('CODGRUPO').AsString,FieldByName('CODSUBGRUPO').AsString
                                                  ] ) );

            InsertMov('TITMMOVHISTORICO', 'CODCOLIGADA;IDMOV;NSEQITMMOV;HISTORICOLONGO', VarArrayOf( [ FieldByName('CODCOLIGADA').AsInteger, idmov, seq, FieldByName('HISTORICO').Value ] ));

            InsertMov('TTRBMOV', 'CODCOLIGADA;IDMOV;NSEQITMMOV;CODTRB;BASEDECALCULO;BASEDECALCULOCALCULADA;ALIQUOTA;EDITADO;VALOR',
                                  VarArrayOf( [ FieldByName('CODCOLIGADA').AsInteger, idmov, seq, 'IPI',
                                                StringReplace(StringReplace(FloatToStr(FieldByName('VALORTOTAL').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                                StringReplace(StringReplace(FloatToStr(FieldByName('VALORTOTAL').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                                StringReplace(StringReplace(FloatToStr(FieldByName('ALIQUOTAIPI').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                                0,
                                                StringReplace(StringReplace(FloatToStr(FieldByName('VALORIPI').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase])
                                                ] )  );

            InsertMov('TTRBMOV', 'CODCOLIGADA;IDMOV;NSEQITMMOV;CODTRB;BASEDECALCULO;BASEDECALCULOCALCULADA;ALIQUOTA;EDITADO;VALOR',
                                  VarArrayOf( [ FieldByName('CODCOLIGADA').AsInteger, idmov, seq, 'ICMS',
                                                StringReplace(StringReplace(FloatToStr(FieldByName('VALORTOTAL').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                                StringReplace(StringReplace(FloatToStr(FieldByName('VALORTOTAL').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                                StringReplace(StringReplace(FloatToStr(FieldByName('ALIQUOTAICMS').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                                0,
                                                StringReplace(StringReplace(FloatToStr(FieldByName('VALORICMS').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase])
                                                ] )  );

            InsertMov('TTRBMOV', 'CODCOLIGADA;IDMOV;NSEQITMMOV;CODTRB;BASEDECALCULO;BASEDECALCULOCALCULADA;ALIQUOTA;EDITADO;VALOR',
                                  VarArrayOf( [ FieldByName('CODCOLIGADA').AsInteger, idmov, seq, 'ICM-ST',
                                                StringReplace(StringReplace(FloatToStr(FieldByName('VALORTOTAL').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                                StringReplace(StringReplace(FloatToStr(FieldByName('VALORTOTAL').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                                StringReplace(StringReplace(FloatToStr(FieldByName('ALIQUOTAST').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                                0,
                                                StringReplace(StringReplace(FloatToStr(FieldByName('VALORST').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase])
                                                ] )  );
          end;

          Next;

          seq := seq + 1;
        end;

        First;
        EnableControls;


        if Pos('.',dmPedido.cdsPedido.FieldByName('NUMEROMOV').AsString) > 0 then
          nummov := Copy(dmPedido.cdsPedido.FieldByName('NUMEROMOV').AsString,0,Pos('.',dmPedido.cdsPedido.FieldByName('NUMEROMOV').AsString) - 1)
        else
          nummov := dmPedido.cdsPedido.FieldByName('NUMEROMOV').AsString;

        qAux.Close;
        qAux.CommandText :=  ' UPDATE CRMMOVIMENTO SET TEMSOLICITACAO = 1 '  +
                             ' WHERE CODCOLIGADA = ' + IntToStr( dmPedido.cdsPedido.FieldByName('CODCOLIGADA').AsInteger ) +
                             ' AND NUMEROMOV = ' + QuotedStr(nummov) +
                             ' AND STATUS = ''Pedido de Venda'' ';
        qAux.ExecSQL;

        // Pega o IDMOV inicial do Pedido de Venda


        idmovorig := dmPedido.RetornaPedidoOriginal(dmPedido.cdsPedidoNUMEROMOV.AsString);

        qAux.Close;
        qAux.CommandText :=  ' INSERT INTO CRMMOVSOLICITACAO (CODCOLIGADA,IDMOV,IDMOVSOL,DATACRIACAO,USUARIOCRIACAO, DATAALTERACAO, USUARIOALTERACAO)  ' +
                             ' VALUES ( ' +  dmPedido.cdsPedidoCODCOLIGADA.AsString + ',' +
                              IntToStr(idmovorig) + ',' + IntToStr(idmov) + ',' +
                              QuotedStr(FormatDateTime('MM/DD/YYYY', trunc(now))) + ',' +
                              QuotedStr(fGetUsuario) +  ',' +
                              QuotedStr(FormatDateTime('MM/DD/YYYY HH:NN:SS', (now))) + ',' +
                              QuotedStr(fGetUsuario) + ')';

        qAux.ExecSQL;

        dmPrincipal.Conn.CommitFreeAndNil(trans);

        Application.MessageBox(PChar('Solicitaçao de compra ' + IntToStr(idmov) + ' gerada com sucesso !!'),'CRM',MB_OK + MB_ICONINFORMATION);



        dmPedido.cdsPedido.Edit;
        dmPedido.cdsPedidoTEMSOLICITACAO.AsInteger := 1;
        dmPedido.cdsPedido.Post;
        dmPedido.cdsPedido.ApplyUpdates(0);

      end;

    Except
      on E: Exception do
      begin
        dmPrincipal.Conn.RollbackFreeAndNil(trans);
        Application.MessageBox(PChar('Erro na geração da solicitação de compra.' + E.Message),'CRM',MB_OK + MB_ICONINFORMATION);
      end;
    end;
end;

procedure TfrmSolicitacaoCompra.JvXPButton1Click(Sender: TObject);
begin
  inherited;
  pnlCarregar.Visible := not pnlCarregar.Visible;

  if edtMov.Visible then
    edtMov.Clear;
end;

procedure TfrmSolicitacaoCompra.JvXPButton3Click(Sender: TObject);
begin
  inherited;
  pnlCarregar.Visible := False;
end;

end.

