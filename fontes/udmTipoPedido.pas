unit udmTipoPedido;

interface

uses
  System.SysUtils, System.Classes, Data.FMTBcd, Data.DB, Datasnap.DBClient,
  Datasnap.Provider, Data.SqlExpr;

type
  TdmTipoPedido = class(TDataModule)
    sqlTipoPedido: TSQLDataSet;
    dspTipoPedido: TDataSetProvider;
    cdsTipoPedido: TClientDataSet;
    dtsTipoPedido: TDataSource;
    sqlTipoPedidoCODCOLIGADA: TSmallintField;
    sqlTipoPedidoIDTIPOPEDIDO: TIntegerField;
    sqlTipoPedidoDESCRICAO: TStringField;
    cdsTipoPedidoCODCOLIGADA: TSmallintField;
    cdsTipoPedidoIDTIPOPEDIDO: TIntegerField;
    cdsTipoPedidoDESCRICAO: TStringField;
    procedure cdsTipoPedidoAfterApplyUpdates(Sender: TObject;
      var OwnerData: OleVariant);
    procedure cdsTipoPedidoAfterInsert(DataSet: TDataSet);
    procedure cdsTipoPedidoBeforePost(DataSet: TDataSet);
    procedure dtsTipoPedidoStateChange(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmTipoPedido: TdmTipoPedido;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses untCadTipoPedido, untFuncoes;

{$R *.dfm}

procedure TdmTipoPedido.cdsTipoPedidoAfterApplyUpdates(Sender: TObject;
  var OwnerData: OleVariant);
begin
  if frmCadTipoPedido <> NIl then
    frmCadTipoPedido.pRefresh;
end;

procedure TdmTipoPedido.cdsTipoPedidoAfterInsert(DataSet: TDataSet);
begin
  cdsTipoPedidoCODCOLIGADA.AsInteger := fGetColigada;
end;

procedure TdmTipoPedido.cdsTipoPedidoBeforePost(DataSet: TDataSet);
begin
  if cdsTipoPedidoIDTIPOPEDIDO.IsNull then
    cdsTipoPedidoIDTIPOPedido.AsInteger := GeraCodigo('IDTIPOPEDIDO', 'C' );
end;

procedure TdmTipoPedido.dtsTipoPedidoStateChange(Sender: TObject);
begin
  if dtsTipoPedido.State = dsEdit then
    if (frmCadTipoPedido <> nil) then
      frmCadTipoPedido.PageControl1.ActivePageIndex := 1;
end;

end.
