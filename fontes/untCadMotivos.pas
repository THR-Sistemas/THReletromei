unit untCadMotivos;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, untBaseCad, JvExControls, JvLabel,
  dxGDIPlusClasses, JvXPCore, JvXPButtons, Vcl.StdCtrls, Vcl.ComCtrls,
  Vcl.ExtCtrls, JvExStdCtrls, JvCombobox, JvDBCombobox, Vcl.Mask, Vcl.DBCtrls,
  Data.DB;

type
  TfrmCadMotivos = class(TfrmBaseCad)
    RxLabel3: TLabel;
    dbCodigo: TDBEdit;
    dbDescricao: TDBEdit;
    RxLabel1: TLabel;
    Label3: TLabel;
    JvDBComboBox1: TJvDBComboBox;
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
  frmCadMotivos: TfrmCadMotivos;

implementation

{$R *.dfm}

uses udmMotivos, untFuncoes, untPrincipal;

{ TfrmCadMotivos }

procedure TfrmCadMotivos.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  frmCadMotivos := nil;
end;

procedure TfrmCadMotivos.FormCreate(Sender: TObject);
begin
  inherited;
  cdsPad := dmMotivos.cdsMotivos;
end;

procedure TfrmCadMotivos.FormShow(Sender: TObject);
begin
  inherited;
  pRegistros;
  dbDescricao.SetFocus;
end;

function TfrmCadMotivos.fValidaCampos: boolean;
var
  erro: string;
begin
  result := true;
  erro := '';

  if Trim(dbDescricao.Text) = '' then
    erro := erro + 'Descrição' + #13;

  if Trim(Erro) <> '' then
  begin
    Application.MessageBox(PChar('Atenção, campo obrigatório:' + #13 + #13 + Erro), 'CRMi', MB_ICONWARNING);
    result := False;
  end;

end;

procedure TfrmCadMotivos.pCancelar;
begin
  inherited;
  with dmMotivos.cdsMotivos do
    if (State in [dsInsert, dsEdit]) then
    begin
      Cancel;
      RevertRecord;
    end;
end;

procedure TfrmCadMotivos.pEditar;
begin
  inherited;
  with dmMotivos.cdsMotivos do
    if (FieldByName('IDMOTIVO').AsInteger > 0) then
      Edit;
end;

procedure TfrmCadMotivos.pExcluir;
var
  txt :string;
begin
  inherited;
  with dmMotivos do
  begin
    Try
      txt := ' DELETE FROM CRMMOTIVOS ' +
             '  WHERE ((CODCOLIGADA = ' + inttostr(fGetColigada)+') OR (CODCOLIGADA = 0)) '+
             '    AND IDMOTIVO = ' + IntToStr(cdsMotivosIDMOTIVO.AsInteger);
      pExec(txt);

      btnAtualizarClick(Nil);
    Except
    End;

  end;
end;

function TfrmCadMotivos.pGravar: boolean;
begin
  result := false;
  with dmMotivos do
  begin
    cdsMotivos.Post;
    if (cdsMotivos.ApplyUpdates(0) > 0) then
      raise Exception.Create('Erro ao incluir registro');
    result := true;
  end;
end;

procedure TfrmCadMotivos.pNovo;
begin
  inherited;
  with dmMotivos.cdsMotivos do
  if (State in [dsBrowse]) then
     Append
  else if (State in [dsInsert, dsEdit]) then
    raise Exception.Create('Erro salve o registro antes')
  else // if State in [dsInactive] then
    raise Exception.Create('Erro ao criar registro');
end;

procedure TfrmCadMotivos.pRefresh;
var
  chv: integer;
begin
  inherited;

  with dmMotivos.cdsMotivos do
  begin
    chv := FieldByName('IDMOTIVO').AsInteger;
    Close;
    Open;
    Locate('IDMOTIVO', chv, []);
  end;
end;

procedure TfrmCadMotivos.pSetaDireitos;
begin
  inherited;
  btnAdicionar.Enabled := frmPrincipal.A060901.Enabled;
  btnEditar.Enabled := frmPrincipal.A060903.Enabled;
  dmMotivos.dtsMotivos.AutoEdit := frmPrincipal.A060903.Enabled;
  btnExcluir.Enabled := frmPrincipal.A060904.Enabled;
  btnAtualizar.Enabled := frmPrincipal.A060905.Enabled;
end;

end.
