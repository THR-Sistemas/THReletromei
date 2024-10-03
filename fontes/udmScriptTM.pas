unit udmScriptTM;

interface

uses
  System.SysUtils, System.Classes, Data.FMTBcd, Data.DB, Datasnap.Provider,
  Data.SqlExpr, Datasnap.DBClient;

type
  TdmScriptTM = class(TDataModule)
    DsScriptTM: TDataSource;
    cdsScriptTM: TClientDataSet;
    sqlScriptTM: TSQLDataSet;
    dspScriptTM: TDataSetProvider;
    sqlScriptTMIDSCRIPTTM: TIntegerField;
    sqlScriptTMCODCOLIGADA: TIntegerField;
    sqlScriptTMTITULO: TStringField;
    cdsScriptTMIDSCRIPTTM: TIntegerField;
    cdsScriptTMCODCOLIGADA: TIntegerField;
    cdsScriptTMTITULO: TStringField;
    sqlScriptTMDESCRICAO: TMemoField;
    cdsScriptTMDESCRICAO: TMemoField;
    procedure cdsScriptTMBeforePost(DataSet: TDataSet);
    procedure cdsScriptTMNewRecord(DataSet: TDataSet);
    procedure DsScriptTMStateChange(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmScriptTM: TdmScriptTM;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses untFuncoes,untCadScriptTM;

{$R *.dfm}

procedure TDMScriptTM.cdsScriptTMBeforePost(DataSet: TDataSet);
begin
   if (cdsScriptTM.FieldByName('IDScriptTM').IsNull) then
    cdsScriptTM.FieldByName('IDScriptTM').AsInteger := GeraCodigo('IDScriptTM','C');
end;

procedure TDMScriptTM.cdsScriptTMNewRecord(DataSet: TDataSet);
begin
   cdsScriptTM.FieldByName('CODCOLIGADA').AsInteger := fGetColigada;
end;

procedure TDMScriptTM.DsScriptTMStateChange(Sender: TObject);
begin
  if dsScriptTM.State = dsEdit then
    if (frmCadScriptTM <> nil) then
      frmCadScriptTM.PageControl1.ActivePageIndex := 1;
end;

end.
