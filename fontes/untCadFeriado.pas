unit untCadFeriado;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, untBaseCad, JvExControls, JvLabel,
  dxGDIPlusClasses, JvXPCore, JvXPButtons, Vcl.StdCtrls, Vcl.ComCtrls,
  Vcl.ExtCtrls, Vcl.Mask, Vcl.DBCtrls, Data.DB, JvExMask, JvToolEdit,
  JvDBControls;

type
  TfrmCadFeriado = class(TfrmBaseCad)
    RxLabel3: TLabel;
    RxLabel1: TLabel;
    dbDescricao: TDBEdit;
    cbMultiplo: TDBCheckBox;
    dtData: TJvDBDateEdit;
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
  frmCadFeriado: TfrmCadFeriado;

implementation

{$R *.dfm}

uses untFuncoes, untPrincipal, udmFeriado;

{ TfrmCadFeriado }

procedure TfrmCadFeriado.btnAdicionarClick(Sender: TObject);
begin
  inherited;
  dbDescricao.SetFocus;
end;

procedure TfrmCadFeriado.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  frmCadFeriado := nil;
end;

procedure TfrmCadFeriado.FormCreate(Sender: TObject);
begin
  inherited;
  cdsPad := dmFeriado.cdsFeriado;
end;

procedure TfrmCadFeriado.FormShow(Sender: TObject);
begin
  inherited;
  pRegistros;
  dbDescricao.SetFocus;
end;

function feriadoJaCadastrado: Boolean;
var qtdFeriados: Integer;
begin
  qtdFeriados := StrToInt(SQLExecuteRetornoString('SELECT COUNT(*) QTD FROM CRMFERIADO WHERE ((DATA = ' + QuotedStr(FormatDateTime('YYYY-MM-DD', dmFeriado.cdsFeriadoDATA.AsDateTime)) + ') OR (FORMAT(DATA, ''dd-MM'') = ' + QuotedStr(FormatDateTime('DD-MM', dmFeriado.cdsFeriadoDATA.AsDateTime)) + ' AND FLAGANUAL = 1))', 'QTD'));

  result := qtdFeriados <> 0;
end;

function TfrmCadFeriado.fValidaCampos: boolean;
var
  erro: String;
begin
  result := true;
  erro := '';

  IF dtData.Text = '' then
    erro := erro + 'Data' + #13;

  IF dbDescricao.Text = '' then
    erro := erro + 'Nome' + #13;

  if Trim(erro) <> '' then
  begin
    Application.MessageBox(PChar('Atenção, campo(s) obrigatório(s):' + #13 + #13 + Erro), 'CRMi', MB_ICONWARNING);
    result := False;
  end
  else
  begin
    if ((dmFeriado.cdsFeriado.State = dsInsert) and (feriadoJaCadastrado)) then
    begin
       Application.MessageBox(PChar('Atenção, feriado já cadastrado!'), 'CRMi', MB_ICONWARNING);
       result := False;
    end;
  end;
end;

procedure TfrmCadFeriado.pCancelar;
begin
  inherited;
  with dmFeriado.cdsFeriado do
    if (State in [dsInsert, dsEdit]) then
    begin
      Cancel;
      RevertRecord;
    end;
end;

procedure TfrmCadFeriado.pEditar;
begin
  inherited;
  with dmFeriado.cdsFeriado do
    if (FieldByName('DATA').AsString <> '') then
      Edit;
end;

procedure TfrmCadFeriado.pExcluir;
var
  txt :string;
begin
  inherited;
  with dmFeriado do
  begin
    Try
      txt := ' DELETE FROM CRMFERIADO ' +
             '  WHERE ((CODCOLIGADA = ' + inttostr(fGetColigada)+') OR (CODCOLIGADA = 0)) '+
             '    AND DATA = ' + QuotedStr(cdsFeriadoDATA.AsString);
      pExec(txt);

      btnAtualizarClick(Nil);
    Except
    End;

  end;
end;

function TfrmCadFeriado.pGravar: boolean;
begin
  result := false;
  with dmFeriado do
  begin
    // pGrardarDireitos;
    cdsFeriado.Post;
    if (cdsFeriado.ApplyUpdates(0) > 0) then
      raise Exception.Create('Erro ao incluir registro');
    result := true;
  end;
end;

procedure TfrmCadFeriado.pNovo;
begin
  inherited;
  with dmFeriado.cdsFeriado do
  if (State in [dsBrowse]) then
     Append
  else if (State in [dsInsert, dsEdit]) then
    raise Exception.Create('Erro salve o registro antes')
  else // if State in [dsInactive] then
    raise Exception.Create('Erro ao criar registro');
end;

procedure TfrmCadFeriado.pRefresh;
var
  chv: String;
begin
  inherited;

  with dmFeriado.cdsFeriado do
  begin
    chv := FieldByName('DATA').AsString;
    Close;
    Open;
    Locate('DATA', chv, []);
  end;
end;

procedure TfrmCadFeriado.pSetaDireitos;
begin
  inherited;
  btnAdicionar.Enabled := frmPrincipal.A061701.Enabled;
  btnEditar.Enabled := frmPrincipal.A061703.Enabled;
  dmFeriado.dsFeriado.AutoEdit := frmPrincipal.A061703.Enabled;
  btnExcluir.Enabled := frmPrincipal.A061704.Enabled;
  btnAtualizar.Enabled := frmPrincipal.A061705.Enabled;
end;

end.
