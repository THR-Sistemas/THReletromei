unit udmMotivo;

interface

uses
  System.SysUtils, System.Classes, Data.FMTBcd, Datasnap.Provider, Data.DB,
  Datasnap.DBClient, Data.SqlExpr,StrUtils;

type
  TDmMotivo = class(TDataModule)
    sqlMotivo: TSQLDataSet;
    cdsMotivo: TClientDataSet;
    DsMotivo: TDataSource;
    dspMotivo: TDataSetProvider;
    sqlMotivoIDMOTIVO: TIntegerField;
    sqlMotivoCODCOLIGADA: TIntegerField;
    sqlMotivoTIPOMOTIVO: TStringField;
    sqlMotivoDESCRICAO: TStringField;
    cdsMotivoIDMOTIVO: TIntegerField;
    cdsMotivoCODCOLIGADA: TIntegerField;
    cdsMotivoTIPOMOTIVO: TStringField;
    cdsMotivoDESCRICAO: TStringField;
    procedure cdsMotivoBeforePost(DataSet: TDataSet);
    procedure DsMotivoStateChange(Sender: TObject);
    procedure cdsMotivoNewRecord(DataSet: TDataSet);
    procedure cdsMotivoTIPOMOTIVOGetText(Sender: TField; var Text: string;
      DisplayText: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DmMotivo: TDmMotivo;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses udmPrincipal,untCadMotivo,untFuncoes;

{$R *.dfm}

procedure TDmMotivo.cdsMotivoBeforePost(DataSet: TDataSet);
begin
  if (cdsMotivo.FieldByName('IDMOTIVO').IsNull) then
    cdsMotivo.FieldByName('IDMOTIVO').AsInteger := GeraCodigo('IDMOTIVO','AT');
end;

procedure TDmMotivo.cdsMotivoNewRecord(DataSet: TDataSet);
begin
  cdsMotivo.FieldByName('CODCOLIGADA').AsInteger := fGetColigada;
end;

procedure TDmMotivo.cdsMotivoTIPOMOTIVOGetText(Sender: TField; var Text: string;
  DisplayText: Boolean);
begin
 Text := '';
    case AnsiIndexText(Sender.AsString, ['FC','RP','RG','IN']) of
      0 : Text := 'FALTA DE CONTATO';
      1 : Text := 'REPASSE';
      2 : Text := 'REAGENAMENTO';
      3 : Text := 'INATIVIDADE';
    end;
end;

procedure TDmMotivo.DsMotivoStateChange(Sender: TObject);
begin
   if dsMotivo.State = dsEdit then
     if frmCadMotivo <> nil then
      frmCadMotivo.PageControl1.ActivePageIndex := 1;
end;

end.
