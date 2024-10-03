unit untBaseTelaGeralModal;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, untBase, Vcl.ComCtrls, Vcl.ExtCtrls,
  dxGDIPlusClasses, JvExControls, JvXPCore, JvXPButtons;

type
  TfrmBaseTelaGeralModal = class(TfrmBase)
    pnlBotoes: TPanel;
    pnlPrincipal: TPanel;
    btOK: TJvXPButton;
    btSair: TJvXPButton;
    btAtualizar: TJvXPButton;
    btAplicar: TJvXPButton;
    btPesquisar: TJvXPButton;
    procedure btSairClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmBaseTelaGeralModal: TfrmBaseTelaGeralModal;

implementation

{$R *.dfm}

procedure TfrmBaseTelaGeralModal.btSairClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

end.
