unit udmRepresentante;

interface

uses
  System.SysUtils, System.Classes, Data.FMTBcd, Datasnap.Provider, Data.DB,
  Datasnap.DBClient, Data.SqlExpr;

type
  TDMRepresentante = class(TDataModule)
    sqlRepresentante: TSQLDataSet;
    cdsRepresentante: TClientDataSet;
    DsRepresentante: TDataSource;
    dspRepresentante: TDataSetProvider;
    sqlRepresentanteIDREPRESENTANTE: TIntegerField;
    sqlRepresentanteCODCOLIGADA: TIntegerField;
    sqlRepresentanteDESCRICAO: TStringField;
    cdsRepresentanteIDREPRESENTANTE: TIntegerField;
    cdsRepresentanteCODCOLIGADA: TIntegerField;
    cdsRepresentanteDESCRICAO: TStringField;
    procedure cdsRepresentanteNewRecord(DataSet: TDataSet);
    procedure cdsRepresentanteBeforePost(DataSet: TDataSet);
    procedure DsRepresentanteStateChange(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMRepresentante: TDMRepresentante;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses untCadRepresentante,untFuncoes;

{$R *.dfm}

procedure TDMRepresentante.cdsRepresentanteBeforePost(DataSet: TDataSet);
begin
   if (cdsRepresentante.FieldByName('IDRepresentante').IsNull) then
    cdsRepresentante.FieldByName('IDRepresentante').AsInteger := GeraCodigo('IDRepresentante','C');
end;

procedure TDMRepresentante.cdsRepresentanteNewRecord(DataSet: TDataSet);
begin
   cdsRepresentante.FieldByName('CODCOLIGADA').AsInteger := fGetColigada;
end;

procedure TDMRepresentante.DsRepresentanteStateChange(Sender: TObject);
begin
  if dsRepresentante.State = dsEdit then
    if (frmCadRepresentante <> nil) then
      frmCadRepresentante.PageControl1.ActivePageIndex := 1;
end;

end.
