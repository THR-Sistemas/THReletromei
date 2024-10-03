unit udmPainelPlanejamento;

interface

uses
  System.SysUtils, System.Classes, Data.FMTBcd, Data.DB, Datasnap.Provider,
  Datasnap.DBClient, Data.SqlExpr;

type
  TdmPainelPlanejamento = class(TDataModule)
    sqlMov: TSQLDataSet;
    cdsMov: TClientDataSet;
    dspMov: TDataSetProvider;
    dsMov: TDataSource;
    sqlMovIDMOV: TIntegerField;
    sqlMovNUMEROMOV: TStringField;
    sqlMovCLIENTE: TStringField;
    sqlMovDATAENTREGA: TSQLTimeStampField;
    sqlMovT200: TStringField;
    sqlMovT3000: TStringField;
    sqlMovLASER: TStringField;
    cdsMovIDMOV: TIntegerField;
    cdsMovNUMEROMOV: TStringField;
    cdsMovCLIENTE: TStringField;
    cdsMovDATAENTREGA: TSQLTimeStampField;
    cdsMovT200: TStringField;
    cdsMovT3000: TStringField;
    cdsMovLASER: TStringField;
    sqlGeral: TSQLDataSet;
    cdsGeral: TClientDataSet;
    dspGeral: TDataSetProvider;
    dsGeral: TDataSource;
    sqlGeralMAQUINA: TStringField;
    cdsGeralMAQUINA: TStringField;
    sqlGeralHORA2: TTimeField;
    cdsGeralHORA: TTimeField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmPainelPlanejamento: TdmPainelPlanejamento;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

end.
