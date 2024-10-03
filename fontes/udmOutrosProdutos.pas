unit udmOutrosProdutos;

interface

uses
  System.SysUtils, System.Classes, Data.FMTBcd, Data.DB, Datasnap.DBClient,
  Datasnap.Provider, Data.SqlExpr;

type
  TdmOutrosProdutos = class(TDataModule)
    dspProduto: TDataSetProvider;
    cdsProduto: TClientDataSet;
    dtsProduto: TDataSource;
    sqlProduto: TSQLQuery;
    cdsProdutoIDPRD: TIntegerField;
    cdsProdutoCODCOLIGADA: TSmallintField;
    cdsProdutoVALOR: TFMTBCDField;
    cdsProdutoCODIGOPRD: TStringField;
    cdsProdutoNUMNOFABRIC: TStringField;
    cdsProdutoDESPRD: TStringField;
    cdsProdutoNOMEFANTASIA: TStringField;
    cdsProdutoCODIGOAUXILIAR: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmOutrosProdutos: TdmOutrosProdutos;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

end.
