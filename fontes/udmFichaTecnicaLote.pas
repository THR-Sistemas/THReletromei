unit udmFichaTecnicaLote;

interface

uses
  System.SysUtils, System.Classes, Data.FMTBcd, Data.DB, Datasnap.DBClient,
  Datasnap.Provider, Data.SqlExpr;

type
  TdmFichaTecnicaLote = class(TDataModule)
    sqlFichaTecnicaLote: TSQLDataSet;
    dspFichaTecnicaLote: TDataSetProvider;
    cdsFichaTecnicaLote: TClientDataSet;
    dtsFichaTecnicaLote: TDataSource;
    sqlFichaTecnicaLoteCODCOLIGADA: TIntegerField;
    sqlFichaTecnicaLoteIDCRMFICHATECNICALOTE: TIntegerField;
    sqlFichaTecnicaLoteNOME: TStringField;
    sqlFichaTecnicaLoteDESCRICAO: TMemoField;
    sqlFichaTecnicaLoteDATACRIACAO: TSQLTimeStampField;
    sqlFichaTecnicaLoteUSUARIOCRIACAO: TStringField;
    sqlFichaTecnicaLoteDATAALTERACAO: TSQLTimeStampField;
    sqlFichaTecnicaLoteUSUARIOALTERACAO: TStringField;
    cdsFichaTecnicaLoteCODCOLIGADA: TIntegerField;
    cdsFichaTecnicaLoteIDCRMFICHATECNICALOTE: TIntegerField;
    cdsFichaTecnicaLoteNOME: TStringField;
    cdsFichaTecnicaLoteDESCRICAO: TMemoField;
    cdsFichaTecnicaLoteUSUARIOCRIACAO: TStringField;
    cdsFichaTecnicaLoteUSUARIOALTERACAO: TStringField;
    cdsFichaTecnicaLoteDATACRIACAO: TSQLTimeStampField;
    cdsFichaTecnicaLoteDATAALTERACAO: TSQLTimeStampField;
    sqlFicha: TSQLDataSet;
    sqlFichaCODCOLIGADA: TSmallintField;
    sqlFichaIDFICHATECNICA: TIntegerField;
    sqlFichaDESCRICAO: TStringField;
    sqlFichaACABAMENTO: TStringField;
    sqlFichaCHAPA: TFMTBCDField;
    sqlFichaDESENHO: TStringField;
    sqlFichaDIMENSAO: TStringField;
    sqlFichaPERMITEMULTIPLO: TIntegerField;
    sqlFichaUTILIZAITEMEXTRA: TIntegerField;
    sqlFichaESTOQUE: TIntegerField;
    sqlFichaESTOQUEMINIMO: TIntegerField;
    sqlFichaESTOQUEROTATIVO: TStringField;
    sqlFichaESTOQUEMANUAL: TStringField;
    sqlFichaPONTOPEDIDO: TIntegerField;
    sqlFichaITEMCOMUM: TSmallintField;
    sqlFichaINJECAOBORRACHA: TIntegerField;
    cdsFicha: TClientDataSet;
    cdsFichaCODCOLIGADA: TSmallintField;
    cdsFichaIDFICHATECNICA: TIntegerField;
    cdsFichaDESCRICAO: TStringField;
    cdsFichaACABAMENTO: TStringField;
    cdsFichaCHAPA: TFMTBCDField;
    cdsFichaDESENHO: TStringField;
    cdsFichaDIMENSAO: TStringField;
    cdsFichaPERMITEMULTIPLO: TIntegerField;
    cdsFichaUTILIZAITEMEXTRA: TIntegerField;
    cdsFichaESTOQUE: TIntegerField;
    cdsFichaESTOQUEMINIMO: TIntegerField;
    cdsFichaESTOQUEROTATIVO: TStringField;
    cdsFichaESTOQUEMANUAL: TStringField;
    cdsFichaPONTOPEDIDO: TIntegerField;
    cdsFichaITEMCOMUM: TSmallintField;
    cdsFichaINJECAOBORRACHA: TIntegerField;
    dsFicha: TDataSource;
    dspFicha: TDataSetProvider;
    sqlFichaTecnicaLote2: TSQLDataSet;
    IntegerField1: TIntegerField;
    IntegerField2: TIntegerField;
    StringField1: TStringField;
    MemoField1: TMemoField;
    SQLTimeStampField1: TSQLTimeStampField;
    StringField2: TStringField;
    SQLTimeStampField2: TSQLTimeStampField;
    StringField3: TStringField;
    dspFichaTecnicaLote2: TDataSetProvider;
    cdsFichaTecnicaLote2: TClientDataSet;
    IntegerField3: TIntegerField;
    IntegerField4: TIntegerField;
    StringField4: TStringField;
    MemoField2: TMemoField;
    StringField5: TStringField;
    StringField6: TStringField;
    SQLTimeStampField3: TSQLTimeStampField;
    SQLTimeStampField4: TSQLTimeStampField;
    dtsFichaTecnicaLote2: TDataSource;
    procedure cdsFichaTecnicaLoteAfterPost(DataSet: TDataSet);
    procedure cdsFichaTecnicaLoteBeforeApplyUpdates(Sender: TObject;
      var OwnerData: OleVariant);
    procedure dtsFichaTecnicaLoteStateChange(Sender: TObject);
    procedure cdsFichaTecnicaLoteBeforePost(DataSet: TDataSet);
    procedure cdsFichaTecnicaLoteAfterScroll(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmFichaTecnicaLote: TdmFichaTecnicaLote;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses udmPrincipal,untCadFichaTecnicaLote, untFuncoes;

{$R *.dfm}

procedure TdmFichaTecnicaLote.cdsFichaTecnicaLoteAfterPost(DataSet: TDataSet);
begin
  cdsFichaTecnicaLote.ApplyUpdates(0);
end;

procedure TdmFichaTecnicaLote.cdsFichaTecnicaLoteAfterScroll(DataSet: TDataSet);
begin
  cdsFicha.Close;
  sqlFicha.Params[0].AsInteger := cdsFichaTecnicaLoteIDCRMFICHATECNICALOTE.AsInteger;
  sqlFicha.Params[1].AsInteger := cdsFichaTecnicaLoteCODCOLIGADA.AsInteger;
  sqlFicha.Params[2].AsInteger := cdsFichaTecnicaLoteCODCOLIGADA.AsInteger;
  cdsFicha.Open;
end;

procedure TdmFichaTecnicaLote.cdsFichaTecnicaLoteBeforeApplyUpdates(Sender: TObject;
  var OwnerData: OleVariant);
begin
  dmPrincipal.Conn.CloseDataSets;
end;

procedure TdmFichaTecnicaLote.cdsFichaTecnicaLoteBeforePost(DataSet: TDataSet);
begin
  cdsFichaTecnicaLoteDATAALTERACAO.AsDateTime := Now;
  cdsFichaTecnicaLoteUSUARIOALTERACAO.AsString := fGetUsuario;
end;

procedure TdmFichaTecnicaLote.dtsFichaTecnicaLoteStateChange(Sender: TObject);
begin
  if frmCadFichaTecnicaLote <> nil then
  begin
    frmCadFichaTecnicaLote.TabFollowUp.TabVisible := dtsFichaTecnicaLote.State = dsBrowse;
    frmCadFichaTecnicaLote.TabDados.TabVisible := dtsFichaTecnicaLote.State in [dsInsert,dsEdit];
    frmCadFichaTecnicaLote.pnlInclusao.Visible := not (dmFichaTecnicaLote.cdsFichaTecnicaLote.State in [dsEdit,dsInsert]);
    frmCadFichaTecnicaLote.pnlEdicao.Visible := (dmFichaTecnicaLote.cdsFichaTecnicaLote.State in [dsEdit,dsInsert]);
  end;
end;

end.
