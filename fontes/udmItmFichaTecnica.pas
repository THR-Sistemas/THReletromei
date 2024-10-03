unit udmItmFichaTecnica;

interface

uses
  System.SysUtils, System.Classes, Data.FMTBcd, Data.DB, Datasnap.DBClient,
  Datasnap.Provider, Data.SqlExpr;

type
  TdmItmFichaTecnica = class(TDataModule)
    sqlFichas: TSQLDataSet;
    dspFicha: TDataSetProvider;
    cdsFicha: TClientDataSet;
    dsFichas: TDataSource;
    sqlFichasDESCRICAO: TStringField;
    sqlFichasACABAMENTO: TStringField;
    sqlFichasCHAPA: TFMTBCDField;
    sqlFichasDESENHO: TStringField;
    sqlFichasDIMENSAO: TStringField;
    sqlFichasQTDE: TFMTBCDField;
    cdsFichaDESCRICAO: TStringField;
    cdsFichaACABAMENTO: TStringField;
    cdsFichaCHAPA: TFMTBCDField;
    cdsFichaDESENHO: TStringField;
    cdsFichaDIMENSAO: TStringField;
    cdsFichaQTDE: TFMTBCDField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmItmFichaTecnica: TdmItmFichaTecnica;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

end.
