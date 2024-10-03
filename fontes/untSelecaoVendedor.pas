unit untSelecaoVendedor;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, dxGDIPlusClasses, JvExControls,
  JvXPCore, JvXPButtons, Vcl.ExtCtrls, Data.FMTBcd, Data.DB, Datasnap.DBClient,
  Datasnap.Provider, Data.SqlExpr, Vcl.StdCtrls, Vcl.DBCtrls;

type
  TfrmSelecaoVendedor = class(TForm)
    Panel1: TPanel;
    pnlEdicao: TPanel;
    btnSalvar: TJvXPButton;
    btnCancelar: TJvXPButton;
    pnlInclusao: TPanel;
    DBLookupComboBox1: TDBLookupComboBox;
    Label1: TLabel;
    sqlVendedor: TSQLQuery;
    dspVendedor: TDataSetProvider;
    cdsVendedor: TClientDataSet;
    dsVendedor: TDataSource;
    sqlVendedorCODUSUARIO: TStringField;
    cdsVendedorCODUSUARIO: TStringField;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnSalvarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmSelecaoVendedor: TfrmSelecaoVendedor;

implementation

{$R *.dfm}

uses udmPrincipal, untVisaoOrcamento;

procedure TfrmSelecaoVendedor.btnCancelarClick(Sender: TObject);
begin
  frmVisaoOrcamento.Vendedor := '';
  Close;
end;

procedure TfrmSelecaoVendedor.btnSalvarClick(Sender: TObject);
begin
  frmVisaoOrcamento.Vendedor := DBLookupComboBox1.Text;
  Close;
end;

procedure TfrmSelecaoVendedor.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  frmSelecaoVendedor := nil;
end;

procedure TfrmSelecaoVendedor.FormCreate(Sender: TObject);
begin
  cdsVendedor.Close;
  cdsVendedor.Open;
end;

end.
