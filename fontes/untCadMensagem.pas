unit untCadMensagem;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, untBaseCad, JvExControls, JvLabel,
  dxGDIPlusClasses, JvXPCore, JvXPButtons, Vcl.StdCtrls, Vcl.ComCtrls,
  Vcl.ExtCtrls, Vcl.DBCtrls, Vcl.Mask;

type
  TfrmCadMensagem = class(TfrmBaseCad)
    RxLabel3: TLabel;
    dbCodigo: TDBEdit;
    dbDescricao: TDBEdit;
    RxLabel1: TLabel;
    Label3: TLabel;
    dbDescricaoLonga: TDBMemo;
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
  frmCadMensagem: TfrmCadMensagem;

implementation

{$R *.dfm}

uses udmMensagem, untFuncoes, untPrincipal, Data.DB;

{ TfrmCadMensagem }

procedure TfrmCadMensagem.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  frmCadMensagem := nil;
end;

procedure TfrmCadMensagem.FormCreate(Sender: TObject);
begin
  inherited;
  cdsPad := dmMensagem.cdsMensagem;
end;

procedure TfrmCadMensagem.FormShow(Sender: TObject);
begin
  inherited;
  pRegistros;

end;

function TfrmCadMensagem.fValidaCampos: boolean;
var
  Erro: string;
begin
  result := true;
  Erro := '';
  if dbCodigo.Text = '' then
    Erro := Erro + 'Código' + #13;
  if dbDescricao.Text = '' then
    Erro := Erro + 'Descrição' + #13;

  if Trim(Erro) <> '' then
  begin
    Application.MessageBox(PChar('Atenção, campos obrigatórios:' + #13 + #13 + Erro), 'CRMi', MB_ICONWARNING);
    result := False;
  end;

end;

procedure TfrmCadMensagem.pCancelar;
begin
  inherited;
  with dmMensagem.cdsMensagem do
    if (State in [dsInsert, dsEdit]) then
    begin
      Cancel;
      RevertRecord;
    end;
end;

procedure TfrmCadMensagem.pEditar;
begin
  inherited;
  with dmMensagem.cdsMensagem do
    if (FieldByName('CODMEN').AsString <> '') then
      Edit;
end;

procedure TfrmCadMensagem.pExcluir;
var
  txt :string;
begin
  inherited;
  with dmMensagem do
  begin
    Try
      txt := ' DELETE FROM CRMMENSAGEM ' +
             '  WHERE ((CODCOLIGADA = ' + inttostr(fGetColigada)+') OR (CODCOLIGADA = 0)) '+
             '    AND CODMEN = ' + QuotedStr(cdsMensagemCODMEN.AsString);
      pExec(txt);

      btnAtualizarClick(Nil);
    Except
    End;
  end;
end;

function TfrmCadMensagem.pGravar: boolean;
begin
  result := false;
  with dmMensagem do
  begin
    cdsMensagem.Post;
    if (cdsMensagem.ApplyUpdates(0) > 0) then
      raise Exception.Create('Erro ao incluir registro');
    result := true;
  end;
end;

procedure TfrmCadMensagem.pNovo;
begin
  inherited;
  with dmMensagem.cdsMensagem do
  if (State in [dsBrowse]) then
     Append
  else if (State in [dsInsert, dsEdit]) then
    raise Exception.Create('Erro salve o registro antes')
  else // if State in [dsInactive] then
    raise Exception.Create('Erro ao criar registro');
end;

procedure TfrmCadMensagem.pRefresh;
var
  chv: String;
begin
  inherited;

  with dmMensagem.cdsMensagem do
  begin
    chv := FieldByName('CODMEN').AsString;
    Close;
    Open;
    Locate('CODMEN', chv, []);
  end;
end;

procedure TfrmCadMensagem.pSetaDireitos;
begin
  inherited;
  btnAdicionar.Enabled := frmPrincipal.A060101.Enabled;
  btnEditar.Enabled := frmPrincipal.A060103.Enabled;
  dmMensagem.dtsMensagem.AutoEdit := frmPrincipal.A060103.Enabled;
  btnExcluir.Enabled := frmPrincipal.A060104.Enabled;
  btnAtualizar.Enabled := frmPrincipal.A060105.Enabled;
end;

end.
