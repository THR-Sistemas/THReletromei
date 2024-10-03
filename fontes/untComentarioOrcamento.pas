unit untComentarioOrcamento;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, untBase, Vcl.ComCtrls, Vcl.ExtCtrls,
  dxGDIPlusClasses, JvExControls, JvXPCore, JvXPButtons, Vcl.StdCtrls,
  Vcl.DBCtrls;

type
  TfrmComentarioOrcamento = class(TfrmBase)
    Panel1: TPanel;
    btSair: TJvXPButton;
    Panel2: TPanel;
    memComentario: TDBMemo;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure btSairClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmComentarioOrcamento: TfrmComentarioOrcamento;

implementation

{$R *.dfm}

uses udmOrcamento;

procedure TfrmComentarioOrcamento.btSairClick(Sender: TObject);
begin
  inherited;
  Close;
end;


procedure TfrmComentarioOrcamento.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  frmComentarioOrcamento := nil;
end;

procedure TfrmComentarioOrcamento.FormShow(Sender: TObject);
begin
  inherited;
  Left := Mouse.CursorPos.X;
  Top  := Mouse.CursorPos.Y;
  memComentario.ReadOnly := not (dmOrcamento.cdsOrcamentoINTEGRADO.Value = 'N');
end;

end.

