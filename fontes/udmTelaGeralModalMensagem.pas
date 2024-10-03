unit udmTelaGeralModalMensagem;

interface

uses
  System.SysUtils, System.Classes, Data.FMTBcd, Data.DB, Datasnap.DBClient,
  Datasnap.Provider, Data.SqlExpr;

type
  TdmTelaGeralModalMensagem = class(TDataModule)
    sqlMensagem: TSQLDataSet;
    dspMensagem: TDataSetProvider;
    cdsMensagem: TClientDataSet;
    dtsMensagem: TDataSource;
    cdsMensagemCODCOLIGADA: TSmallintField;
    cdsMensagemCODMEN: TStringField;
    cdsMensagemDESCRICAO: TStringField;
    cdsMensagemDESCRICAOMEMO: TMemoField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmTelaGeralModalMensagem: TdmTelaGeralModalMensagem;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

end.
