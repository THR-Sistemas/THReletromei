unit udmRegiao;

interface

uses
  System.SysUtils, System.Classes, Data.FMTBcd, Data.DB, Datasnap.DBClient,
  Datasnap.Provider, Data.SqlExpr;

type
  TdmRegiao = class(TDataModule)
    dspRegiao: TDataSetProvider;
    dtsRegiao: TDataSource;
    dspMunicipio: TDataSetProvider;
    dsMunicipio: TDataSource;
    cdsMunicipio: TClientDataSet;
    sqlMunicipio: TSQLDataSet;
    sqlMunicipioIDREGIAO: TIntegerField;
    sqlMunicipioCODMUNICIPIO: TStringField;
    cdsMunicipioIDREGIAO: TIntegerField;
    cdsMunicipioCODMUNICIPIO: TStringField;
    sqlMunicipioNOMEMUNICIPIO: TStringField;
    cdsMunicipioNOMEMUNICIPIO: TStringField;
    sqlMunicipioCODETDMUNICIPIO: TStringField;
    cdsMunicipioCODETDMUNICIPIO: TStringField;
    cdsRegiao: TClientDataSet;
    cdsRegiaoIDREGIAO: TIntegerField;
    cdsRegiaoCODREGIAO: TStringField;
    cdsRegiaoDESCRICAO: TStringField;
    sqlRegiao: TSQLDataSet;
    sqlRegiaoIDREGIAO: TIntegerField;
    sqlRegiaoCODREGIAO: TStringField;
    sqlRegiaoDESCRICAO: TStringField;
    procedure cdsRegiaoBeforePost(DataSet: TDataSet);
    procedure dtsRegiaoStateChange(Sender: TObject);
    procedure cdsRegiaoAfterScroll(DataSet: TDataSet);
    procedure cdsMunicipioBeforePost(DataSet: TDataSet);
    procedure cdsMunicipioAfterPost(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmRegiao: TdmRegiao;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

uses untFuncoes,untCadRegiao,udmPrincipal;

procedure TdmRegiao.cdsMunicipioAfterPost(DataSet: TDataSet);
begin
  cdsMunicipio.ApplyUpdates(0);
end;

procedure TdmRegiao.cdsMunicipioBeforePost(DataSet: TDataSet);
begin
  if cdsMunicipioIDREGIAO.IsNull then
    cdsMunicipioIDREGIAO.AsInteger := cdsRegiaoIDREGIAO.AsInteger;
end;

procedure TdmRegiao.cdsRegiaoAfterScroll(DataSet: TDataSet);
begin
  cdsMunicipio.close;
  sqlMunicipio.Params[0].Value := cdsRegiaoIDREGIAO.AsInteger;
  cdsMunicipio.Open;
end;

procedure TdmRegiao.cdsRegiaoBeforePost(DataSet: TDataSet);
begin
  if cdsRegiaoIDREGIAO.IsNull then
    cdsRegiaoIDREGIAO.AsInteger := GeraCodigo( 'IDREGIAO', 'C' );
end;

procedure TdmRegiao.dtsRegiaoStateChange(Sender: TObject);
begin
  if dtsRegiao.State = dsEdit then
    if (frmCadRegiao <> nil) then
      frmCadRegiao.PageControl1.ActivePageIndex := 1;
end;

end.
