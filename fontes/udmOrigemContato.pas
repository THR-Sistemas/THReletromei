unit udmOrigemContato;

interface

uses
  System.SysUtils, System.Classes, Data.FMTBcd, Data.DB, Datasnap.Provider,
  Datasnap.DBClient, Data.SqlExpr;

type
  TdmOrigemContato = class(TDataModule)
    sqlOrigemContato: TSQLDataSet;
    cdsOrigemContato: TClientDataSet;
    DsOrigemContato: TDataSource;
    dspOrigemContato: TDataSetProvider;
    sqlOrigemContatoIDORIGEMCONTATO: TIntegerField;
    sqlOrigemContatoCODCOLIGADA: TIntegerField;
    sqlOrigemContatoDESCRICAO: TStringField;
    cdsOrigemContatoIDORIGEMCONTATO: TIntegerField;
    cdsOrigemContatoCODCOLIGADA: TIntegerField;
    cdsOrigemContatoDESCRICAO: TStringField;
    procedure cdsOrigemContatoBeforePost(DataSet: TDataSet);
    procedure cdsOrigemContatoNewRecord(DataSet: TDataSet);
    procedure DsOrigemContatoStateChange(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmOrigemContato: TdmOrigemContato;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses untCadOrigemContato,untFuncoes;

{$R *.dfm}

procedure TDMOrigemContato.cdsOrigemContatoBeforePost(DataSet: TDataSet);
begin
   if (cdsOrigemContato.FieldByName('IDOrigemContato').IsNull) then
    cdsOrigemContato.FieldByName('IDOrigemContato').AsInteger := GeraCodigo('IDOrigemContato','C');
end;

procedure TDMOrigemContato.cdsOrigemContatoNewRecord(DataSet: TDataSet);
begin
   cdsOrigemContato.FieldByName('CODCOLIGADA').AsInteger := fGetColigada;
end;

procedure TDMOrigemContato.DsOrigemContatoStateChange(Sender: TObject);
begin
  if dsOrigemContato.State = dsEdit then
    if (frmCadOrigemContato <> nil) then
      frmCadOrigemContato.PageControl1.ActivePageIndex := 1;
end;


end.
