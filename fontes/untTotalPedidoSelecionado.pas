unit untTotalPedidoSelecionado;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, untBase, Vcl.ComCtrls, Vcl.ExtCtrls,
  Vcl.StdCtrls, JvExStdCtrls, JvEdit, JvValidateEdit, dxGDIPlusClasses,
  JvExControls, JvXPCore, JvXPButtons;

type
  TfrmTotalPedidoSelecionado = class(TfrmBase)
    Panel1: TPanel;
    Panel2: TPanel;
    Label2: TLabel;
    Label1: TLabel;
    edtTotalSelecionado: TJvValidateEdit;
    edtTotalBruto: TJvValidateEdit;
    btnSair: TJvXPButton;
    procedure btnSairClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    constructor Create(TotalSelecionado: integer; TotalBruto: Extended); overload;
  end;

var
  frmTotalPedidoSelecionado: TfrmTotalPedidoSelecionado;

implementation

{$R *.dfm}

procedure TfrmTotalPedidoSelecionado.btnSairClick(Sender: TObject);
begin
  inherited;
  Close;
end;

constructor TfrmTotalPedidoSelecionado.Create(TotalSelecionado: integer;
  TotalBruto: Extended);
begin
  inherited Create(nil);
  edtTotalSelecionado.Text := IntToStr(TotalSelecionado);
  edtTotalBruto.Text := FloatToStr(TotalBruto);
end;

end.
