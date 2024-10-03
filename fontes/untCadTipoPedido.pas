unit untCadTipoPedido;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, untBaseCad, JvExControls, JvLabel,
  dxGDIPlusClasses, JvXPCore, JvXPButtons, Vcl.StdCtrls, Vcl.ComCtrls,
  Vcl.ExtCtrls, Vcl.Mask, Vcl.DBCtrls, Data.DB;

type
  TfrmCadTipoPedido = class(TfrmBaseCad)
    RxLabel3: TLabel;
    dbCodigo: TDBEdit;
    RxLabel1: TLabel;
    dbDescricao: TDBEdit;
    procedure btnAdicionarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure pSetaDireitos; override;
    procedure pNovo; override;
    procedure pEditar; override;
    procedure pExcluir; override;
    procedure pRefresh; override;
    function fValidaCampos: boolean; override;
    function pGravar: boolean; override;
    procedure pCancelar; override;
  end;

var
  frmCadTipoPedido: TfrmCadTipoPedido;

implementation

{$R *.dfm}

uses udmTipoPedido, untFuncoes, untPrincipal;

{ TfrmCadTipoPedido }

procedure TfrmCadTipoPedido.btnAdicionarClick(Sender: TObject);
begin
  inherited;
  dbDescricao.SetFocus;
end;

procedure TfrmCadTipoPedido.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  frmCadTipoPedido := nil;
end;

procedure TfrmCadTipoPedido.FormCreate(Sender: TObject);
begin
  inherited;
  cdsPad := dmTipoPedido.cdsTipoPedido;
end;

procedure TfrmCadTipoPedido.FormShow(Sender: TObject);
begin
  inherited;
  pRegistros;
  dbDescricao.SetFocus;
end;

function TfrmCadTipoPedido.fValidaCampos: boolean;
var
  erro: String;
begin
  result := true;
  erro := '';

  IF dbDescricao.Text = '' then
    erro := erro + 'Descrição' + #13;

  if Trim(erro) <> '' then
  begin
    Application.MessageBox(PChar('Atenção, campo(s) obrigatório(s):' + #13 + #13 + Erro), 'CRMi', MB_ICONWARNING);
    result := False;
  end
end;

procedure TfrmCadTipoPedido.pCancelar;
begin
  inherited;
  with dmTipoPedido.cdsTipoPedido do
    if (State in [dsInsert, dsEdit]) then
    begin
      Cancel;
      RevertRecord;
    end;
end;

procedure TfrmCadTipoPedido.pEditar;
begin
  inherited;
  with dmTipoPedido.cdsTipoPedido do
    if (FieldByName('IDTIPOPEDIDO').AsInteger > 0) then
      Edit;
end;

procedure TfrmCadTipoPedido.pExcluir;
var
  txt :string;
begin
  inherited;
  with dmTipoPedido do
  begin
    Try
      txt := ' DELETE FROM CRMTIPOPEDIDO ' +
             '  WHERE ((CODCOLIGADA = ' + inttostr(fGetColigada)+') OR (CODCOLIGADA = 0)) '+
             '    AND IDTIPOPEDIDO = ' + IntToStr(cdsTipoPedidoIDTIPOPEDIDO.AsInteger);
      pExec(txt);

      btnAtualizarClick(Nil);
    Except
    End;

  end;
end;

function TfrmCadTipoPedido.pGravar: boolean;
begin
  result := false;
  with dmTipoPedido do
  begin
    // pGrardarDireitos;
    cdsTipoPedido.Post;
    if (cdsTipoPedido.ApplyUpdates(0) > 0) then
      raise Exception.Create('Erro ao incluir registro');
    result := true;
  end;
end;

procedure TfrmCadTipoPedido.pNovo;
begin
  inherited;
  with dmTipoPedido.cdsTipoPedido do
  if (State in [dsBrowse]) then
     Append
  else if (State in [dsInsert, dsEdit]) then
    raise Exception.Create('Erro salve o registro antes')
  else // if State in [dsInactive] then
    raise Exception.Create('Erro ao criar registro');
end;

procedure TfrmCadTipoPedido.pRefresh;
var
  chv: integer;
begin
  inherited;

  with dmTipoPedido.cdsTipoPedido do
  begin
    chv := FieldByName('IDTIPOPEDIDO').AsInteger;
    Close;
    Open;
    Locate('IDTIPOPEDIDO', chv, []);
  end;
end;

procedure TfrmCadTipoPedido.pSetaDireitos;
begin
  inherited;
  btnAdicionar.Enabled := frmPrincipal.A060201.Enabled;
  btnEditar.Enabled := frmPrincipal.A060203.Enabled;
  dmTipoPedido.dtsTipoPedido.AutoEdit := frmPrincipal.A060203.Enabled;
  btnExcluir.Enabled := frmPrincipal.A060204.Enabled;
  btnAtualizar.Enabled := frmPrincipal.A060205.Enabled;
end;

end.
