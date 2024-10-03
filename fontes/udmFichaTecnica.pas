unit udmFichaTecnica;

interface

uses
  System.SysUtils, System.Classes, Data.FMTBcd, Data.DB, Datasnap.DBClient,
  Datasnap.Provider, Data.SqlExpr,Forms,Windows;

type
  TdmFichaTecnica = class(TDataModule)
    sqlFicha: TSQLDataSet;
    dspFicha: TDataSetProvider;
    cdsFicha: TClientDataSet;
    dsFicha: TDataSource;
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
    sqlFichaPERMITEMULTIPLO: TIntegerField;
    cdsFichaPERMITEMULTIPLO: TIntegerField;
    sqlFichaUTILIZAITEMEXTRA: TIntegerField;
    cdsFichaUTILIZAITEMEXTRA: TIntegerField;
    sqlFichaESTOQUE: TIntegerField;
    cdsFichaESTOQUE: TIntegerField;
    sqlFichaESTOQUEMINIMO: TIntegerField;
    sqlFichaESTOQUEROTATIVO: TStringField;
    cdsFichaESTOQUEMINIMO: TIntegerField;
    cdsFichaESTOQUEROTATIVO: TStringField;
    sqlFichaESTOQUEMANUAL: TStringField;
    cdsFichaESTOQUEMANUAL: TStringField;
    sqlFichaPONTOPEDIDO: TIntegerField;
    cdsFichaPONTOPEDIDO: TIntegerField;
    sqlFichaITEMCOMUM: TSmallintField;
    cdsFichaITEMCOMUM: TSmallintField;
    sqlFichaINJECAOBORRACHA: TIntegerField;
    cdsFichaINJECAOBORRACHA: TIntegerField;
    sqlFichaTecnicaLote: TSQLDataSet;
    sqlFichaTecnicaLoteCODCOLIGADA: TIntegerField;
    sqlFichaTecnicaLoteIDCRMFICHATECNICALOTE: TIntegerField;
    sqlFichaTecnicaLoteNOME: TStringField;
    sqlFichaTecnicaLoteDESCRICAO: TMemoField;
    sqlFichaTecnicaLoteDATACRIACAO: TSQLTimeStampField;
    sqlFichaTecnicaLoteUSUARIOCRIACAO: TStringField;
    sqlFichaTecnicaLoteDATAALTERACAO: TSQLTimeStampField;
    sqlFichaTecnicaLoteUSUARIOALTERACAO: TStringField;
    dspFichaTecnicaLote: TDataSetProvider;
    cdsFichaTecnicaLote: TClientDataSet;
    cdsFichaTecnicaLoteCODCOLIGADA: TIntegerField;
    cdsFichaTecnicaLoteIDCRMFICHATECNICALOTE: TIntegerField;
    cdsFichaTecnicaLoteNOME: TStringField;
    cdsFichaTecnicaLoteDESCRICAO: TMemoField;
    cdsFichaTecnicaLoteUSUARIOCRIACAO: TStringField;
    cdsFichaTecnicaLoteUSUARIOALTERACAO: TStringField;
    cdsFichaTecnicaLoteDATACRIACAO: TSQLTimeStampField;
    cdsFichaTecnicaLoteDATAALTERACAO: TSQLTimeStampField;
    dtsFichaTecnicaLote: TDataSource;
    sqlFichaMATERIAL: TStringField;
    sqlFichaPROCESSO: TStringField;
    cdsFichaMATERIAL: TStringField;
    cdsFichaPROCESSO: TStringField;
    procedure dsFichaStateChange(Sender: TObject);
    procedure cdsFichaNewRecord(DataSet: TDataSet);
    procedure cdsFichaBeforePost(DataSet: TDataSet);
    procedure dspFichaGetTableName(Sender: TObject; DataSet: TDataSet;
      var TableName: string);
    procedure cdsFichaAfterScroll(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmFichaTecnica: TdmFichaTecnica;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses udmPrincipal, untCadFichaTecnica,untFuncoes, udmFichaTecnicaLote;

{$R *.dfm}

procedure TdmFichaTecnica.cdsFichaAfterScroll(DataSet: TDataSet);
begin

  cdsFichaTecnicaLote.Close;
  sqlFichaTecnicaLote.Params[0].AsInteger := dmFichaTecnica.cdsFichaCODCOLIGADA.AsInteger;
  sqlFichaTecnicaLote.Params[1].AsInteger := dmFichaTecnica.cdsFichaCODCOLIGADA.AsInteger;
  sqlFichaTecnicaLote.Params[2].AsInteger := dmFichaTecnica.cdsFichaIDFICHATECNICA.AsInteger;
  cdsFichaTecnicaLote.Open;

  with dmFichaTecnicaLote do
  begin
    cdsFichaTecnicaLote.Close;
    sqlFichaTecnicaLote.Params[0].AsInteger := dmFichaTecnica.cdsFichaCODCOLIGADA.AsInteger;
    cdsFichaTecnicaLote.Open;

    cdsFichaTecnicaLote2.Close;
    sqlFichaTecnicaLote2.Params[0].AsInteger := dmFichaTecnica.cdsFichaCODCOLIGADA.AsInteger;
    sqlFichaTecnicaLote2.Params[1].AsInteger := dmFichaTecnica.cdsFichaCODCOLIGADA.AsInteger;
    sqlFichaTecnicaLote2.Params[2].AsInteger := dmFichaTecnica.cdsFichaIDFICHATECNICA.AsInteger;
    cdsFichaTecnicaLote2.Open;
  end;
end;

procedure TdmFichaTecnica.cdsFichaBeforePost(DataSet: TDataSet);
var
  qAux :TSQLQuery;
begin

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

procedure TdmFichaTecnica.cdsFichaNewRecord(DataSet: TDataSet);
begin
  cdsFichaCODCOLIGADA.AsInteger := fgetColigada;
  cdsFichaIDFICHATECNICA.AsInteger := GeraCodigo('IDFICHATECNICA','C');
  cdsFichaPERMITEMULTIPLO.AsInteger := 1;
  cdsFichaUTILIZAITEMEXTRA.AsInteger := 1;
  cdsFichaESTOQUEROTATIVO.AsString := 'N';
  cdsFichaESTOQUEMANUAL.AsString := 'N';
  cdsFichaESTOQUE.AsInteger := 0;
  cdsFichaESTOQUEMINIMO.AsInteger := 0;

end;

procedure TdmFichaTecnica.dsFichaStateChange(Sender: TObject);
begin
  if dsFicha.State = dsEdit then
    if (frmCadFichaTecnica <> nil) then
      frmCadFichaTecnica.PageControl1.ActivePageIndex := 1;
end;

procedure TdmFichaTecnica.dspFichaGetTableName(Sender: TObject;
  DataSet: TDataSet; var TableName: string);
begin
  TableName := 'CRMFICHATECNICA';
end;

end.
