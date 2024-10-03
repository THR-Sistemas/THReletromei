unit udmPerfil;

interface

uses
  SysUtils, Classes, FMTBcd, DB, SqlExpr, DBClient, Provider;

type
  TdmPerfil = class(TDataModule)
    cdsAcoes: TClientDataSet;
    cdsAcoesIndex: TIntegerField;
    cdsAcoesTexto: TStringField;
    cdsAcoescodigo: TStringField;
    dspPerfil: TDataSetProvider;
    cdsPerfil: TClientDataSet;
    sqlPerfil: TSQLDataSet;
    dtsPerfil: TDataSource;
    cdsPerfilCODPERFIL: TStringField;
    cdsPerfilCODCOLIGADA: TIntegerField;
    cdsPerfilNOME: TStringField;
    cdsPerfilAPLICACAO: TStringField;
    sqlPerfilCODPERFIL: TStringField;
    sqlPerfilCODCOLIGADA: TIntegerField;
    sqlPerfilNOME: TStringField;
    sqlPerfilAPLICACAO: TStringField;
    sqlPerfilMENUS: TStringField;
    cdsPerfilMENUS: TStringField;
    procedure dtsPerfilStateChange(Sender: TObject);
    procedure cdsPerfilNewRecord(DataSet: TDataSet);
    procedure cdsPerfilAfterScroll(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmPerfil: TdmPerfil;

implementation

uses untCadPerfil, untFuncoes;

{$R *.dfm}

procedure TdmPerfil.cdsPerfilAfterScroll(DataSet: TDataSet);
begin
  if (frmCadPerfil <> nil) then
    frmCadPerfil.pPopulaTree;
end;

procedure TdmPerfil.cdsPerfilNewRecord(DataSet: TDataSet);
begin
  cdsPerfil.FieldByName('CODCOLIGADA').AsInteger := fGetColigada;
  cdsPerfil.FieldByName('APLICACAO').AsString := 'R';
end;

procedure TdmPerfil.dtsPerfilStateChange(Sender: TObject);
begin
  if dtsPerfil.State = dsEdit then
    if (frmCadPerfil <> nil) then
      frmCadPerfil.PageControl1.ActivePageIndex := 1;
end;

end.
