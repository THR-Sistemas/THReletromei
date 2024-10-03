unit untComentarioPedido;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, untBase, Vcl.ComCtrls, Vcl.ExtCtrls,
  dxGDIPlusClasses, JvExControls, JvXPCore, JvXPButtons, Vcl.StdCtrls,
  Vcl.DBCtrls;

type
  TfrmComentarioPedido = class(TfrmBase)
    Panel1: TPanel;
    Panel2: TPanel;
    btSair: TJvXPButton;
    memComentario: TDBMemo;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btSairClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmComentarioPedido: TfrmComentarioPedido;

implementation

{$R *.dfm}

uses udmPedido;

procedure TfrmComentarioPedido.btSairClick(Sender: TObject);
begin
  inherited;
  Close;
end;

procedure TfrmComentarioPedido.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  frmComentarioPedido := nil;
end;

procedure TfrmComentarioPedido.FormShow(Sender: TObject);
begin
  inherited;
  Left := Mouse.CursorPos.X;
  Top  := Mouse.CursorPos.Y;
  memComentario.ReadOnly := not (dmPedido.cdsPedidoINTEGRADO.Value = 'N');
end;

end.
