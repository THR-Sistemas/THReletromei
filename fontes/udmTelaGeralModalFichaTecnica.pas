unit udmTelaGeralModalFichaTecnica;

interface

uses
  System.SysUtils, System.Classes, Data.FMTBcd, Data.DB, Datasnap.DBClient,
  Datasnap.Provider, Data.SqlExpr,Dialogs,Forms,Windows;

type
  TdmTelaGeralModalFichaTecnica = class(TDataModule)
    sqlItem: TSQLDataSet;
    dspItem: TDataSetProvider;
    cdsItem: TClientDataSet;
    dsItem: TDataSource;
    sqlItemDESCRICAO: TStringField;
    sqlItemACABAMENTO: TStringField;
    sqlItemCHAPA: TFMTBCDField;
    sqlItemDESENHO: TStringField;
    sqlItemDIMENSAO: TStringField;
    sqlItemQTDE: TFMTBCDField;
    cdsItemDESCRICAO: TStringField;
    cdsItemACABAMENTO: TStringField;
    cdsItemCHAPA: TFMTBCDField;
    cdsItemDESENHO: TStringField;
    cdsItemDIMENSAO: TStringField;
    cdsItemQTDE: TFMTBCDField;
    sqlFicha: TSQLDataSet;
    dspFicha: TDataSetProvider;
    cdsFicha: TClientDataSet;
    dsFicha: TDataSource;
    sqlItemCODCOLIGADA: TSmallintField;
    sqlItemIDFICHATECNICA: TIntegerField;
    sqlItemIDPRD: TIntegerField;
    sqlItemIDMOV: TIntegerField;
    sqlItemIDEXTRA: TIntegerField;
    cdsItemCODCOLIGADA: TSmallintField;
    cdsItemIDFICHATECNICA: TIntegerField;
    cdsItemIDPRD: TIntegerField;
    cdsItemIDMOV: TIntegerField;
    cdsItemIDEXTRA: TIntegerField;
    sqlFichaCODCOLIGADA: TSmallintField;
    sqlFichaIDFICHATECNICA: TIntegerField;
    sqlFichaDESCRICAO: TStringField;
    sqlFichaACABAMENTO: TStringField;
    sqlFichaCHAPA: TFMTBCDField;
    sqlFichaDESENHO: TStringField;
    sqlFichaDIMENSAO: TStringField;
    cdsFichaCODCOLIGADA: TSmallintField;
    cdsFichaIDFICHATECNICA: TIntegerField;
    cdsFichaDESCRICAO: TStringField;
    cdsFichaACABAMENTO: TStringField;
    cdsFichaCHAPA: TFMTBCDField;
    cdsFichaDESENHO: TStringField;
    cdsFichaDIMENSAO: TStringField;
    cdsFichaQTDE: TFloatField;
    sqlItemIDITMSEQ: TIntegerField;
    cdsItemIDITMSEQ: TIntegerField;
    cdsItemQTDETOTAL: TFloatField;
    sqlDesc: TSQLDataSet;
    dspDesc: TDataSetProvider;
    cdsDesc: TClientDataSet;
    dsDesc: TDataSource;
    sqlDescDESCRICAO: TStringField;
    cdsDescDESCRICAO: TStringField;
    sqlDescCODCOLIGADA: TSmallintField;
    sqlDescIDFICHATECNICA: TIntegerField;
    sqlDescIDMOV: TIntegerField;
    sqlDescTIPO: TStringField;
    sqlDescIDITEM: TIntegerField;
    cdsDescCODCOLIGADA: TSmallintField;
    cdsDescIDFICHATECNICA: TIntegerField;
    cdsDescIDMOV: TIntegerField;
    cdsDescTIPO: TStringField;
    cdsDescIDITEM: TIntegerField;
    sqlDescIDITEMORIG: TIntegerField;
    cdsDescIDITEMORIG: TIntegerField;
    sqlDescACABAMENTO: TStringField;
    sqlDescCHAPA: TFMTBCDField;
    sqlDescDESENHO: TStringField;
    sqlDescDIMENSAO: TStringField;
    cdsDescACABAMENTO: TStringField;
    cdsDescCHAPA: TFMTBCDField;
    cdsDescDESENHO: TStringField;
    cdsDescDIMENSAO: TStringField;
    sqlFichaPERMITEMULTIPLO: TIntegerField;
    cdsFichaPERMITEMULTIPLO: TIntegerField;
    sqlItemPERMITEMULTIPLO: TIntegerField;
    cdsItemPERMITEMULTIPLO: TIntegerField;
    sqlFichaUTILIZAITEMEXTRA: TIntegerField;
    cdsFichaUTILIZAITEMEXTRA: TIntegerField;
    sqlItemESTOQUE: TIntegerField;
    cdsItemESTOQUE: TIntegerField;
    sqlItemESTOQUEROTATIVO: TStringField;
    cdsItemESTOQUEROTATIVO: TStringField;
    sqlFichaESTOQUE: TIntegerField;
    sqlFichaESTOQUEMINIMO: TIntegerField;
    sqlFichaESTOQUEROTATIVO: TStringField;
    cdsFichaESTOQUE: TIntegerField;
    cdsFichaESTOQUEMINIMO: TIntegerField;
    cdsFichaESTOQUEROTATIVO: TStringField;
    sqlItemINCLUSAOMANUAL: TIntegerField;
    cdsItemINCLUSAOMANUAL: TIntegerField;
    sqlItemDATACRIACAO: TSQLTimeStampField;
    sqlItemUSUARIOCRIACAO: TStringField;
    sqlItemDATAALTERACAO: TSQLTimeStampField;
    sqlItemUSUARIOALTERACAO: TStringField;
    cdsItemDATACRIACAO: TSQLTimeStampField;
    cdsItemUSUARIOCRIACAO: TStringField;
    cdsItemDATAALTERACAO: TSQLTimeStampField;
    cdsItemUSUARIOALTERACAO: TStringField;
    sqlDescINCLUSAOPC: TSmallintField;
    cdsDescINCLUSAOPC: TSmallintField;
    sqlDescIDITMSEQ: TIntegerField;
    cdsDescIDITMSEQ: TIntegerField;
    cdsFichaMATERIAL: TStringField;
    sqlItemMATERIAL: TStringField;
    sqlItemPROCESSO: TStringField;
    cdsItemMATERIAL: TStringField;
    cdsItemPROCESSO: TStringField;
    sqlFichaMATERIAL: TStringField;
    sqlFichaPROCESSO: TStringField;
    cdsFichaPROCESSO: TStringField;
    sqlFichaPadrao: TSQLDataSet;
    sqlFichaExtra: TSQLDataSet;
    sqlAux: TSQLDataSet;
    sqlDescQTDE: TFMTBCDField;
    cdsDescQTDE: TFMTBCDField;
    sqlDescESTOQUE: TIntegerField;
    cdsDescESTOQUE: TIntegerField;
    procedure DataModuleCreate(Sender: TObject);
    procedure cdsFichaNewRecord(DataSet: TDataSet);
    procedure dsFichaStateChange(Sender: TObject);
    procedure cdsItemNewRecord(DataSet: TDataSet);
    procedure cdsItemAfterPost(DataSet: TDataSet);
    procedure cdsItemCalcFields(DataSet: TDataSet);
    procedure cdsFichaBeforePost(DataSet: TDataSet);
    procedure cdsDescNewRecord(DataSet: TDataSet);
    procedure cdsDescAfterPost(DataSet: TDataSet);
    procedure cdsItemBeforePost(DataSet: TDataSet);
  private
    { Private declarations }
  public
    sSQLFicha, sSQLItem, sSQLItemNovo, sSQLItemNovoLegado, sSQLItemPC, sSQLItemConcluido, sSQLItemExtruVenda, sTipo {, sSQLItemExtra, sSQLItemPCExtra} :String;
    idmov, iIdItem : Integer;
    bALterouQTDE : Boolean;
  end;

var
  dmTelaGeralModalFichaTecnica: TdmTelaGeralModalFichaTecnica;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses untFuncoes,untTelaGeralModalFichaTecnica;

{$R *.dfm}

procedure TdmTelaGeralModalFichaTecnica.cdsDescAfterPost(DataSet: TDataSet);
begin
  cdsDesc.ApplyUpdates(0);
end;

procedure TdmTelaGeralModalFichaTecnica.cdsDescNewRecord(DataSet: TDataSet);
begin
  cdsDescCODCOLIGADA.AsInteger := fGetColigada;
end;

procedure TdmTelaGeralModalFichaTecnica.cdsFichaBeforePost(DataSet: TDataSet);
var
  qAux :TSQLQuery;
begin
//  cdsItem.Edit;
//  cdsItemDATAALTERACAO.AsDateTime := now;
//  cdsItemUSUARIOALTERACAO.AsString := fGetUsuario;
//  cdsItem.Post;

  CriaQuery(qAux);
  qAux.SQL.Text :=  ' SELECT DESENHO FROM CRMFICHATECNICA (NOLOCK) ' +
                    ' WHERE DESENHO = ' + QuotedStr(cdsFichaDESENHO.AsString) +
                    ' AND IDFICHATECNICA <> ' + cdsFichaIDFICHATECNICA.AsString +
                    ' AND CODCOLIGADA = ' + IntToStr(fGetColigada);

  qAux.Open;

  if not qAux.IsEmpty then
  begin
    Application.MessageBox('Desenho já cadastrado.Verifique!!','CRM',mb_ok + mb_iconwarning);
    Abort;
  end;

  FreeAndNil(qAux);
end;

procedure TdmTelaGeralModalFichaTecnica.cdsFichaNewRecord(DataSet: TDataSet);
begin
  cdsFicha.FieldByName('CODCOLIGADA').AsInteger :=  fGetColigada;
  cdsFicha.FieldByName('IDFICHATECNICA').AsInteger := GeraCodigo('IDFICHATECNICA','C');
  cdsFichaPERMITEMULTIPLO.AsInteger := 1;
  cdsFichaUTILIZAITEMEXTRA.AsInteger := 1;
  cdsFichaESTOQUEROTATIVO.AsString := 'N';
  cdsFichaESTOQUE.AsInteger := 0;
  cdsFichaESTOQUEMINIMO.AsInteger := 0;
end;

procedure TdmTelaGeralModalFichaTecnica.cdsItemAfterPost(DataSet: TDataSet);
begin
  cdsItem.ApplyUpdates(0);
  if bALterouQTDE then
  begin
    if SQLExecuteExiste('SELECT D.IDFICHATECNICA FROM CRMITMFICHATECNICADESC D ' +
                        ' LEFT JOIN CRMFICHATECNICA F ON D.CODCOLIGADA = F.CODCOLIGADA AND D.IDFICHATECNICA = F.IDFICHATECNICA ' +
                        ' WHERE D.CODCOLIGADA = '  + IntToStr(cdsItemCODCOLIGADA.AsInteger) +
                        ' AND D.IDFICHATECNICA = ' + IntToStr(cdsItemIDFICHATECNICA.AsInteger) +
                        ' AND D.IDITEM = '         + IntToStr(iIdItem) +
                        ' AND D.IDMOV = '          + IntToStr(idmov) +
                        ' AND D.TIPO = '           + QuotedStr(sTipo))
    then
    begin
      SQLExecute(' UPDATE CRMITMFICHATECNICADESC SET QTDE = ' + FormataFloatSQL(cdsItemQTDE.AsFloat) +
                 ' WHERE CODCOLIGADA = ' + IntToStr(cdsItemCODCOLIGADA.AsInteger) +
                 ' AND IDFICHATECNICA = ' + IntToStr(cdsItemIDFICHATECNICA.AsInteger) +
                 ' AND IDITEM = ' + IntToStr(iIdItem) +
                 ' AND IDMOV = ' + IntToStr(idmov) +
                 ' AND TIPO = ' + QuotedStr(sTipo)
                 );

    end
    else
    begin

      SQLExecute(' INSERT INTO CRMITMFICHATECNICADESC (CODCOLIGADA, IDFICHATECNICA, IDMOV, TIPO, IDITEM, DESCRICAO, ACABAMENTO, CHAPA, DESENHO, DIMENSAO, INCLUSAOPC, IDITMSEQ, QTDE) VALUES ( '
      + IntToStr(dmTelaGeralModalFichaTecnica.cdsItemCODCOLIGADA.AsInteger) + ', '
      + IntToStr(dmTelaGeralModalFichaTecnica.cdsItemIDFICHATECNICA.AsInteger) + ', '
      + IntToStr(idmov) + ', '
      + QuotedStr(sTipo) + ', '
      + IntToStr(iIdItem) + ', '
      + QuotedStr(dmTelaGeralModalFichaTecnica.cdsItemDESCRICAO.AsString) + ', '
      + QuotedStr(dmTelaGeralModalFichaTecnica.cdsItemACABAMENTO.AsString) + ', '
      + FormataFloatSQL(dmTelaGeralModalFichaTecnica.cdsItemCHAPA.AsFloat) + ', '
      + QuotedStr(dmTelaGeralModalFichaTecnica.cdsItemDESENHO.AsString) + ', '
      + QuotedStr(dmTelaGeralModalFichaTecnica.cdsItemDIMENSAO.AsString) + ', '
      + IntToStr(1) + ', '
      + IntToStr(dmTelaGeralModalFichaTecnica.cdsItemIDITMSEQ.AsInteger) + ', '
      + FormataFloatSQL(dmTelaGeralModalFichaTecnica.cdsItemQTDE.AsFloat) + ')');

    end;

  end;
end;

procedure TdmTelaGeralModalFichaTecnica.cdsItemBeforePost(DataSet: TDataSet);
begin
  cdsItemDATAALTERACAO.AsDateTime := now;
  cdsItemUSUARIOALTERACAO.AsString := fGetUsuario;
end;

procedure TdmTelaGeralModalFichaTecnica.cdsItemCalcFields(DataSet: TDataSet);
begin
   if (frmTelaGeralModalFichaTecnica <> nil) and (frmTelaGeralModalFichaTecnica.fQtde > 0) then
   begin
     if (cdsItemPERMITEMULTIPLO.AsInteger = 1) then
       cdsItemQTDETOTAL.AsFloat := cdsItemQTDE.AsFloat * frmTelaGeralModalFichaTecnica.fQtde
     else
       cdsItemQTDETOTAL.AsFloat := cdsItemQTDE.AsFloat;
   end;
end;

procedure TdmTelaGeralModalFichaTecnica.cdsItemNewRecord(DataSet: TDataSet);
begin
  cdsItemCODCOLIGADA.AsInteger := fGetColigada;
  cdsItemDATACRIACAO.AsDateTime := now;
  cdsItemUSUARIOCRIACAO.AsString := fGetUsuario;
  cdsItemIDITMSEQ.AsInteger := GeraCodigo('CRMITMFICHATECNICA', 'Z', 1);
end;

procedure TdmTelaGeralModalFichaTecnica.DataModuleCreate(Sender: TObject);
begin
  sSQLFicha := ' SELECT * FROM CRMFICHATECNICA WHERE CODCOLIGADA = :CODCOLIGADA --1=1 ';

  sSQLItemPC := ' SELECT I.IDITMSEQ, I.CODCOLIGADA, I.IDFICHATECNICA, I.IDPRD, I.IDMOV, I.IDEXTRA, D.INCLUSAOPC,' +
                ' F.PERMITEMULTIPLO,F.UTILIZAITEMEXTRA,I.INCLUSAOMANUAL,                                        ' +
                ' CASE WHEN D.MATERIAL IS NULL THEN D.MATERIAL ELSE F.MATERIAL END AS MATERIAL,                 ' +
                ' CASE WHEN D.PROCESSO IS NULL THEN D.PROCESSO ELSE F.PROCESSO END AS PROCESSO,                 ' +
                ' CASE WHEN D.DESCRICAO IS NULL THEN F.DESCRICAO ELSE D.DESCRICAO END DESCRICAO,                ' +
                ' CASE WHEN D.ACABAMENTO IS NULL THEN F.ACABAMENTO ELSE D.ACABAMENTO END ACABAMENTO ,           ' +
                ' CASE WHEN D.CHAPA IS NULL THEN F.CHAPA ELSE D.CHAPA END CHAPA,                                ' +
                ' CASE WHEN D.DESENHO IS NULL THEN F.DESENHO ELSE D.DESENHO END DESENHO,                        ' +
                ' CASE WHEN D.DIMENSAO IS NULL THEN F.DIMENSAO ELSE D.DIMENSAO END DIMENSAO,F.ESTOQUE,F.ESTOQUEROTATIVO,I.QTDE,' +
                ' I.DATACRIACAO,I.USUARIOCRIACAO,I.DATAALTERACAO,I.USUARIOALTERACAO                                            ' +
                ' FROM CRMITMFICHATECNICA I                                                                                    ' +
                ' INNER JOIN CRMFICHATECNICA F ON F.IDFICHATECNICA = I.IDFICHATECNICA AND F.CODCOLIGADA = I.CODCOLIGADA        ' +
                ' LEFT JOIN CRMITMFICHATECNICADESC D ON D.CODCOLIGADA = I.CODCOLIGADA AND D.IDFICHATECNICA = I.IDFICHATECNICA  ' +
                ' AND D.IDMOV = :IDMOV AND D.TIPO = :TIPO AND D.IDITEM = :IDITEM                                               ' +
                ' WHERE I.CODCOLIGADA = :CODCOLIGADA ' ;


  sSQLItem := ' SELECT I.IDITMSEQ,I.CODCOLIGADA,I.IDFICHATECNICA,I.IDPRD,I.IDMOV,I.IDEXTRA, D.INCLUSAOPC,' +
              ' F.PERMITEMULTIPLO,F.UTILIZAITEMEXTRA,I.INCLUSAOMANUAL,                                   ' +
              ' CASE WHEN D.MATERIAL IS NULL THEN D.MATERIAL ELSE F.MATERIAL END AS MATERIAL,            ' +
              ' CASE WHEN D.PROCESSO IS NULL THEN D.PROCESSO ELSE F.PROCESSO END AS PROCESSO,            ' +
              ' CASE WHEN D.DESCRICAO IS NULL THEN F.DESCRICAO ELSE D.DESCRICAO END DESCRICAO,           ' +
              ' CASE WHEN D.ACABAMENTO IS NULL THEN F.ACABAMENTO ELSE D.ACABAMENTO END ACABAMENTO ,      ' +
              ' CASE WHEN D.CHAPA IS NULL THEN F.CHAPA ELSE D.CHAPA END CHAPA,                           ' +
              ' CASE WHEN D.DESENHO IS NULL THEN F.DESENHO ELSE D.DESENHO END DESENHO,                   ' +
              ' CASE WHEN D.DIMENSAO IS NULL THEN F.DIMENSAO ELSE D.DIMENSAO END DIMENSAO,F.ESTOQUE,F.ESTOQUEROTATIVO,I.QTDE,' +
              ' I.DATACRIACAO,I.USUARIOCRIACAO,I.DATAALTERACAO,I.USUARIOALTERACAO                                            ' +
              ' FROM CRMITMFICHATECNICA I                                                                                    ' +
              ' INNER JOIN CRMFICHATECNICA F ON F.IDFICHATECNICA = I.IDFICHATECNICA AND F.CODCOLIGADA = I.CODCOLIGADA        ' +
              ' LEFT JOIN CRMITMFICHATECNICADESC D ON D.CODCOLIGADA = I.CODCOLIGADA AND D.IDFICHATECNICA = I.IDFICHATECNICA  ' +
              ' AND D.IDMOV = :IDMOV AND D.TIPO = :TIPO AND D.IDITEM = :IDITEM                                               ' +
              ' WHERE I.CODCOLIGADA = :CODCOLIGADA ';

  sSQLItemConcluido :=  ' SELECT D.IDITMSEQ,D.CODCOLIGADA,D.IDFICHATECNICA,' +
                        ' NULL IDPRD,D.IDMOV, NULL IDEXTRA, D.INCLUSAOPC,  ' +
                        ' F.PERMITEMULTIPLO,F.UTILIZAITEMEXTRA,            ' +
                        ' NULL INCLUSAOMANUAL,                             ' +
                        ' D.MATERIAL,                                      ' +
                        ' D.PROCESSO,                                      ' +
                        ' D.DESCRICAO,                                     ' +
                        ' D.ACABAMENTO,                                    ' +
                        ' D.CHAPA,                                         ' +
                        ' D.DESENHO,                                       ' +
                        ' D.DIMENSAO,F.ESTOQUE,F.ESTOQUEROTATIVO,D.QTDE,   ' +
                        ' CASE WHEN GETDATE()-GETDATE() <> 0 THEN GETDATE()-GETDATE()  ELSE NULL END  DATACRIACAO,  ' +
                        ' ''''  USUARIOCRIACAO,                                                                     ' +
                        ' CASE WHEN GETDATE()-GETDATE() <> 0 THEN GETDATE()-GETDATE()  ELSE NULL END  DATAALTERACAO,' +
                        ' '''' USUARIOALTERACAO  ' +
                        ' FROM CRMITMFICHATECNICADESC D ' +
                        ' LEFT JOIN CRMFICHATECNICA F ON D.CODCOLIGADA = F.CODCOLIGADA AND D.IDFICHATECNICA = F.IDFICHATECNICA ' +
                        ' WHERE D.IDMOV = :IDMOV AND D.TIPO = :TIPO AND D.IDITEM = :IDITEM ' +
                        ' AND D.CODCOLIGADA = :CODCOLIGADA ';

  sSQLItemExtruVenda := ' SELECT D.IDITMSEQ,D.CODCOLIGADA,D.IDFICHATECNICA, ' +
                        ' NULL IDPRD,D.IDMOV, NULL IDEXTRA, D.INCLUSAOPC,   ' +
                        ' F.PERMITEMULTIPLO,F.UTILIZAITEMEXTRA,             ' +
                        ' NULL INCLUSAOMANUAL,                              ' +
                        ' D.MATERIAL,                                       ' +
                        ' D.PROCESSO,                                       ' +
                        ' D.DESCRICAO,                                      ' +
                        ' D.ACABAMENTO,                                     ' +
                        ' D.CHAPA,                                          ' +
                        ' D.DESENHO,                                        ' +
                        ' D.DIMENSAO,F.ESTOQUE,F.ESTOQUEROTATIVO,D.QTDE,    ' +
                        ' CASE WHEN GETDATE()-GETDATE() <> 0 THEN GETDATE()-GETDATE()  ELSE NULL END  DATACRIACAO,  ' +
                        ' ''''  USUARIOCRIACAO,                                                                     ' +
                        ' CASE WHEN GETDATE()-GETDATE() <> 0 THEN GETDATE()-GETDATE()  ELSE NULL END  DATAALTERACAO,' +
                        ' '''' USUARIOALTERACAO  ' +
                        ' FROM CRMITMFICHATECNICADESC D ' +
                        ' LEFT JOIN CRMFICHATECNICA F ON D.CODCOLIGADA = F.CODCOLIGADA AND D.IDFICHATECNICA = F.IDFICHATECNICA ' +
                        ' WHERE D.IDMOV = :IDMOV AND D.TIPO = :TIPO ' +
                        ' AND D.IDITEM IN (select MAX(ID) from CRMESTRUVENDAPRODUTOS where IDMOV = :IDMOV AND IDPRD = :IDPRD ) ' +
                        ' AND D.CODCOLIGADA = :CODCOLIGADA ';

    //>>>>  EXECUTAR ESSA SELECT QUANDO DATACRIACAO DO PP NO STATUS ENGENHARIA FOR MAIOR OU IGUAL a 04/05/2022 OU SE FOR OS SEGUINTES PP's ESPECIFICOS 092948 094490 096350 096409 098000 096413
    sSQLItemNovo := ' SELECT I.IDITMSEQ,I.CODCOLIGADA,I.IDFICHATECNICA,I.IDPRD,I.IDMOV,I.IDEXTRA, D.INCLUSAOPC, ' +
                    '  F.PERMITEMULTIPLO,F.UTILIZAITEMEXTRA,I.INCLUSAOMANUAL, ' +
                    '  CASE WHEN D.MATERIAL IS NULL THEN D.MATERIAL ELSE F.MATERIAL END AS MATERIAL, ' +
                    '  CASE WHEN D.PROCESSO IS NULL THEN D.PROCESSO ELSE F.PROCESSO END AS PROCESSO, ' +
                    '  CASE WHEN D.DESCRICAO IS NULL THEN F.DESCRICAO ELSE D.DESCRICAO END DESCRICAO, ' +
                    '  CASE WHEN D.ACABAMENTO IS NULL THEN F.ACABAMENTO ELSE D.ACABAMENTO END ACABAMENTO , ' +
                    '  CASE WHEN D.CHAPA IS NULL THEN F.CHAPA ELSE D.CHAPA END CHAPA, ' +
                    '  CASE WHEN D.DESENHO IS NULL THEN F.DESENHO ELSE D.DESENHO END DESENHO, ' +
                    '  CASE WHEN D.DIMENSAO IS NULL THEN F.DIMENSAO ELSE D.DIMENSAO END DIMENSAO, ' +
                    '  F.ESTOQUE,F.ESTOQUEROTATIVO,I.QTDE, ' +
                    '  I.DATACRIACAO,I.USUARIOCRIACAO,I.DATAALTERACAO,I.USUARIOALTERACAO ' +
                    ' FROM CRMITMFICHATECNICA I ' +
                    ' INNER JOIN CRMFICHATECNICA F ON F.IDFICHATECNICA = I.IDFICHATECNICA AND F.CODCOLIGADA = I.CODCOLIGADA ' +
                    ' LEFT JOIN CRMITMFICHATECNICADESC D ON D.CODCOLIGADA = I.CODCOLIGADA AND D.IDFICHATECNICA = I.IDFICHATECNICA ' +
                    ' AND D.IDMOV = :IDMOV AND D.TIPO = :TIPO AND D.IDITEM = :IDITEM ' +
                    ' WHERE I.CODCOLIGADA = :CODCOLIGADA ';

    //>>>> NO RESTO EXECUTAR ESSA
    sSQLItemNovoLegado := ' SELECT I.IDITMSEQ,I.CODCOLIGADA,I.IDFICHATECNICA,I.IDPRD,I.IDMOV,I.IDEXTRA, D.INCLUSAOPC, ' +
                          ' F.PERMITEMULTIPLO,F.UTILIZAITEMEXTRA,I.INCLUSAOMANUAL, ' +
                          ' CASE WHEN D.MATERIAL IS NULL THEN D.MATERIAL ELSE F.MATERIAL END AS MATERIAL, ' +
                          ' CASE WHEN D.PROCESSO IS NULL THEN D.PROCESSO ELSE F.PROCESSO END AS PROCESSO, ' +
                          ' CASE WHEN D.DESCRICAO IS NULL THEN F.DESCRICAO ELSE D.DESCRICAO END DESCRICAO, ' +
                          ' CASE WHEN D.ACABAMENTO IS NULL THEN F.ACABAMENTO ELSE D.ACABAMENTO END ACABAMENTO , ' +
                          ' CASE WHEN D.CHAPA IS NULL THEN F.CHAPA ELSE D.CHAPA END CHAPA, ' +
                          ' CASE WHEN D.DESENHO IS NULL THEN F.DESENHO ELSE D.DESENHO END DESENHO, ' +
                          ' CASE WHEN D.DIMENSAO IS NULL THEN F.DIMENSAO ELSE D.DIMENSAO END DIMENSAO,F.ESTOQUE,F.ESTOQUEROTATIVO,I.QTDE, ' +
                          ' I.DATACRIACAO,I.USUARIOCRIACAO,I.DATAALTERACAO,I.USUARIOALTERACAO ' +
                          ' FROM CRMITMFICHATECNICA_LEGADO I ' +
                          ' INNER JOIN CRMFICHATECNICA_LEGADO F ON F.IDFICHATECNICA = I.IDFICHATECNICA AND F.CODCOLIGADA = I.CODCOLIGADA ' +
                          ' LEFT JOIN CRMITMFICHATECNICADESC_LEGADO D ON D.CODCOLIGADA = I.CODCOLIGADA AND D.IDFICHATECNICA = I.IDFICHATECNICA ' +
                          ' AND D.IDMOV = :IDMOV AND D.TIPO = :TIPO AND D.IDITEM = :IDITEM ' +
                          ' WHERE I.CODCOLIGADA = :CODCOLIGADA ';


 { sSQLItemPCExtra := ' SELECT I.IDITMSEQ,I.CODCOLIGADA,I.IDFICHATECNICA,I.IDPRD,I.IDMOV,I.IDEXTRA, D.INCLUSAOPC,                         ' +
              ' F.PERMITEMULTIPLO,F.UTILIZAITEMEXTRA,I.INCLUSAOMANUAL,                                                            ' +
              ' CASE WHEN D.DESCRICAO IS NULL THEN F.DESCRICAO ELSE D.DESCRICAO END DESCRICAO,                                    ' +
              ' CASE WHEN D.ACABAMENTO IS NULL THEN F.ACABAMENTO ELSE D.ACABAMENTO END ACABAMENTO ,                               ' +
              ' CASE WHEN D.CHAPA IS NULL THEN F.CHAPA ELSE D.CHAPA END CHAPA,                                                    ' +
              ' CASE WHEN D.DESENHO IS NULL THEN F.DESENHO ELSE D.DESENHO END DESENHO,                                            ' +
              ' CASE WHEN D.DIMENSAO IS NULL THEN F.DIMENSAO ELSE D.DIMENSAO END DIMENSAO,F.ESTOQUE,F.ESTOQUEROTATIVO,QTDE,       ' +
              ' I.DATACRIACAO,I.USUARIOCRIACAO,I.DATAALTERACAO,I.USUARIOALTERACAO                                                 ' +
              ' FROM CRMITMFICHATECNICA I                                                                                         ' +
              ' INNER JOIN CRMFICHATECNICA F ON F.IDFICHATECNICA = I.IDFICHATECNICA AND F.CODCOLIGADA = I.CODCOLIGADA             ' +
              ' LEFT JOIN CRMITMFICHATECNICADESC D ON D.CODCOLIGADA = I.CODCOLIGADA AND D.IDFICHATECNICA = I.IDFICHATECNICA       ' +
              ' AND D.IDMOV = :IDMOV AND D.TIPO = :TIPO AND D.IDITEM = :IDITEM                                                    ' +
            //  ' LEFT JOIN CRMITMFICHATECNICADESC D ON D.CODCOLIGADA = I.CODCOLIGADA AND D.IDITMSEQ = I.IDITMSEQ AND D.TIPO = :TIPO AND D.IDMOV = :IDMOV ' +
              ' WHERE I.CODCOLIGADA = :CODCOLIGADA                                                                                ' ;


  sSQLItemExtra := ' SELECT I.IDITMSEQ,I.CODCOLIGADA,I.IDFICHATECNICA,I.IDPRD,I.IDMOV,I.IDEXTRA, D.INCLUSAOPC,                         ' +
              ' F.PERMITEMULTIPLO,F.UTILIZAITEMEXTRA,I.INCLUSAOMANUAL,                                                            ' +
              ' CASE WHEN D.DESCRICAO IS NULL THEN F.DESCRICAO ELSE D.DESCRICAO END DESCRICAO,                                    ' +
              ' CASE WHEN D.ACABAMENTO IS NULL THEN F.ACABAMENTO ELSE D.ACABAMENTO END ACABAMENTO ,                               ' +
              ' CASE WHEN D.CHAPA IS NULL THEN F.CHAPA ELSE D.CHAPA END CHAPA,                                                    ' +
              ' CASE WHEN D.DESENHO IS NULL THEN F.DESENHO ELSE D.DESENHO END DESENHO,                                            ' +
              ' CASE WHEN D.DIMENSAO IS NULL THEN F.DIMENSAO ELSE D.DIMENSAO END DIMENSAO,F.ESTOQUE,F.ESTOQUEROTATIVO,QTDE,       ' +
              ' I.DATACRIACAO,I.USUARIOCRIACAO,I.DATAALTERACAO,I.USUARIOALTERACAO                                                 ' +
              ' FROM CRMITMFICHATECNICA I                                                                                         ' +
              ' INNER JOIN CRMFICHATECNICA F ON F.IDFICHATECNICA = I.IDFICHATECNICA AND F.CODCOLIGADA = I.CODCOLIGADA             ' +
              ' LEFT JOIN CRMITMFICHATECNICADESC D ON D.CODCOLIGADA = I.CODCOLIGADA AND D.IDFICHATECNICA = I.IDFICHATECNICA       ' +
              ' AND D.IDMOV = :IDMOV AND D.TIPO = :TIPO AND D.IDITEM = :IDITEM                                                    ' +
             // ' LEFT JOIN CRMITMFICHATECNICADESC D ON D.CODCOLIGADA = I.CODCOLIGADA AND D.IDITMSEQ = I.IDITMSEQ AND D.TIPO = :TIPO AND D.IDMOV = :IDMOV ' +
              ' WHERE I.CODCOLIGADA = :CODCOLIGADA                                                                                ' ;         }

  cdsDesc.Close;
  cdsDesc.Open;
  iIdItem := 0;
  idmov := 0;
  sTipo := '';
  bALterouQTDE := false;
end;

procedure TdmTelaGeralModalFichaTecnica.dsFichaStateChange(Sender: TObject);
begin
  if frmTelaGeralModalFichaTecnica <> nil then
  begin
    frmTelaGeralModalFichaTecnica.btnSalvar.Visible := dsFicha.State in [dsInsert,dsEdit];
    frmTelaGeralModalFichaTecnica.btnCancelar.Visible := dsFicha.State in [dsInsert,dsEdit];

    frmTelaGeralModalFichaTecnica.lblQtde.Visible := (not(dsFicha.State in [dsInsert,dsEdit])) and
                                                     (frmTelaGeralModalFichaTecnica.pnlNovo.Visible);

    frmTelaGeralModalFichaTecnica.lblQtdeTotal.Visible := (not(dsFicha.State in [dsInsert,dsEdit])) and
                                                          (frmTelaGeralModalFichaTecnica.pnlNovo.Visible);

    frmTelaGeralModalFichaTecnica.dbQtde.Visible := (not(dsFicha.State in [dsInsert,dsEdit])) and
                                                    (frmTelaGeralModalFichaTecnica.pnlNovo.Visible);

    frmTelaGeralModalFichaTecnica.dbQtdeTotal.Visible := (not(dsFicha.State in [dsInsert,dsEdit])) and
                                                         (frmTelaGeralModalFichaTecnica.pnlNovo.Visible);

    frmTelaGeralModalFichaTecnica.btnNovo.Visible := not (dsFicha.State in [dsInsert,dsEdit]);
    frmTelaGeralModalFichaTecnica.btnEditar.Visible := not (dsFicha.State in [dsInsert,dsEdit]);
  end;
end;

end.
