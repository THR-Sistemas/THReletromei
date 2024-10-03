unit untTelaGeralModalIntegracao;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, untBaseTelaGeralModal, dxGDIPlusClasses,
  JvExControls, JvXPCore, JvXPButtons, Vcl.ExtCtrls, Vcl.ComCtrls;

type
  TfrmTelaGeralModalIntegracao = class(TfrmBaseTelaGeralModal)
    btnAnalise: TJvXPButton;
    procedure FormShow(Sender: TObject);
    procedure btnAnaliseClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btOKClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmTelaGeralModalIntegracao: TfrmTelaGeralModalIntegracao;

implementation

{$R *.dfm}

uses udmTelaGeralModalIntegracao, untPrincipal, untTelaGeralModalLimiteCredito,
  untVisaoPedido;

procedure TfrmTelaGeralModalIntegracao.btOKClick(Sender: TObject);
begin
  inherited;
  Self.Close;
  if frmVisaoPedido <> nil then
     frmVisaoPedido.NPedido := 'OK';
end;

procedure TfrmTelaGeralModalIntegracao.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  FreeAndNil(dmTelaGeralModalIntegracao);
  frmTelaGeralModalIntegracao := nil;
end;

procedure TfrmTelaGeralModalIntegracao.FormCreate(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TdmTelaGeralModalIntegracao, dmTelaGeralModalIntegracao);
end;

procedure TfrmTelaGeralModalIntegracao.FormShow(Sender: TObject);
begin
  inherited;
  btAtualizar.Visible := false;
  btAplicar.Visible := false;
  btPesquisar.Visible := false;
end;

procedure TfrmTelaGeralModalIntegracao.btnAnaliseClick(Sender: TObject);
begin
  inherited;
  with dmTelaGeralModalIntegracao do
  begin

    if frmPrincipal.Fora = 1 then
    begin

      frmPrincipal.Fora := 0;
      Application.CreateForm(TfrmTelaGeralModalLimiteCredito, frmTelaGeralModalLimiteCredito);
      frmTelaGeralModalLimiteCredito.codcolcfo := cdsClienteCODCOLIGADA.Value;
      frmTelaGeralModalLimiteCredito.codcfo := cdsClienteCODCFO.Value;
      frmTelaGeralModalLimiteCredito.cgc := cdsClienteCGCCFO.Value;
      frmTelaGeralModalLimiteCredito.tipoCliente := cdsClientePESSOAFISOUJUR.Value;
      frmTelaGeralModalLimiteCredito.flag := 1;
      frmTelaGeralModalLimiteCredito.ShowModal;

    end;

  end;
end;

end.
