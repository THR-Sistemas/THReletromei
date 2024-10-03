unit udmTelaGeralModalBloqueioPedido;

interface

uses
  System.SysUtils, System.Classes, Data.FMTBcd, Data.DB, Datasnap.DBClient,
  Datasnap.Provider, Data.SqlExpr;

type
  TdmTelaGeralModalBloqueioPedido = class(TDataModule)
    sqlMotivoBloqueio: TSQLDataSet;
    dspMotivoBloqueio: TDataSetProvider;
    cdsMotivoBloqueio: TClientDataSet;
    dtsMotivoBloqueio: TDataSource;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmTelaGeralModalBloqueioPedido: TdmTelaGeralModalBloqueioPedido;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

end.
