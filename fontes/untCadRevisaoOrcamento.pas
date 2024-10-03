unit untCadRevisaoOrcamento;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, untBaseCad, JvExControls, JvLabel,
  dxGDIPlusClasses, JvXPCore, JvXPButtons, Vcl.StdCtrls, Vcl.ComCtrls,
  Vcl.ExtCtrls, Vcl.Mask, Vcl.DBCtrls, Data.DB;

type
  TfrmCadRevisaoOrcamento = class(TfrmBaseCad)
    RxLabel3: TLabel;
    dbCodigo: TDBEdit;
    dbDescricao: TDBEdit;
    RxLabel1: TLabel;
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
  frmCadRevisaoOrcamento: TfrmCadRevisaoOrcamento;

implementation

{$R *.dfm}

uses udmRevisaoOrcamento, untFuncoes, untPrincipal;

{ TfrmCadRevisaoOrcamento }

procedure TfrmCadRevisaoOrcamento.btnAdicionarClick(Sender: TObject);
begin
  inherited;
  dbDescricao.SetFocus;
end;

procedure TfrmCadRevisaoOrcamento.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  frmCadRevisaoOrcamento := nil;
end;

procedure TfrmCadRevisaoOrcamento.FormCreate(Sender: TObject);
begin
  inherited;
  cdsPad := dmRevisaoOrcamento.cdsRevisaoOrcamento;
end;

procedure TfrmCadRevisaoOrcamento.FormShow(Sender: TObject);
begin
  inherited;
  pRegistros;
  dbDescricao.SetFocus;
end;

function TfrmCadRevisaoOrcamento.fValidaCampos: boolean;
var
  erro: String;
begin
  result := true;
  IF dbDescricao.Text = '' then
    erro := erro + 'Descrição' + #13;

  if Trim(Erro) <> '' then
  begin
    Application.MessageBox(PChar('Atenção, campo obrigatório:' + #13 + #13 + Erro), 'CRMi', MB_ICONWARNING);
    result := false;
  end;
end;

procedure TfrmCadRevisaoOrcamento.pCancelar;
begin
  inherited;
  with dmRevisaoOrcamento.cdsRevisaoOrcamento do
    if (State in [dsInsert, dsEdit]) then
    begin
      Cancel;
      RevertRecord;
    end;
end;

procedure TfrmCadRevisaoOrcamento.pEditar;
begin
  inherited;
  with dmRevisaoOrcamento.cdsRevisaoOrcamento do
    if (FieldByName('IDREVISAOORCAMENTO').AsInteger > 0) then
      Edit;
end;

procedure TfrmCadRevisaoOrcamento.pExcluir;
var
  txt :string;
begin
  inherited;
  with dmRevisaoOrcamento do
  begin
    Try
      txt := ' DELETE FROM CRMREVISAOORCAMENTO ' +
             '  WHERE ((CODCOLIGADA = ' + inttostr(fGetColigada)+') OR (CODCOLIGADA = 0)) '+
             '    AND IDREVISAOORCAMENTO = ' + IntToStr(cdsRevisaoOrcamentoIDREVISAOORCAMENTO.AsInteger);
      pExec(txt);

      btnAtualizarClick(Nil);
    Except
    End;
  end;
end;

function TfrmCadRevisaoOrcamento.pGravar: boolean;
begin
  result := false;
  with dmRevisaoOrcamento do
  begin
    cdsRevisaoOrcamento.Post;
    if (cdsRevisaoOrcamento.ApplyUpdates(0) > 0) then
      raise Exception.Create('Erro ao incluir registro');
    result := true;
  end;
end;

procedure TfrmCadRevisaoOrcamento.pNovo;
begin
  inherited;
  with dmRevisaoOrcamento.cdsRevisaoOrcamento do
  if (State in [dsBrowse]) then
     Append
  else if (State in [dsInsert, dsEdit]) then
    raise Exception.Create('Erro salve o registro antes')
  else // if State in [dsInactive] then
    raise Exception.Create('Erro ao criar registro');
end;

procedure TfrmCadRevisaoOrcamento.pRefresh;
var
  chv: integer;
begin
  inherited;

  with dmRevisaoOrcamento.cdsRevisaoOrcamento do
  begin
    chv := FieldByName('IDREVISAOORCAMENTO').AsInteger;
    Close;
    Open;
    Locate('IDREVISAOORCAMENTO', chv, []);
  end;
end;

procedure TfrmCadRevisaoOrcamento.pSetaDireitos;
begin
  inherited;
  btnAdicionar.Enabled := frmPrincipal.A060301.Enabled;
  btnEditar.Enabled := frmPrincipal.A060303.Enabled;
  dmRevisaoOrcamento.dtsRevisaoOrcamento.AutoEdit := frmPrincipal.A060303.Enabled;
  btnExcluir.Enabled := frmPrincipal.A060304.Enabled;
  btnAtualizar.Enabled := frmPrincipal.A060305.Enabled;
end;

end.
