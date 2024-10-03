unit untCadUsuarios;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, untBaseCad, JvExControls, JvLabel, dxGDIPlusClasses, JvXPCore,
  JvXPButtons, StdCtrls, ComCtrls, ExtCtrls, DBCtrls, Mask, cxGraphics,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit,
  dxSkinsCore,dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  cxTextEdit, cxMaskEdit, cxDropDownEdit,
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, cxStyles,
  dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage, Data.DB,
  cxDBData, cxCheckBox, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView, cxGrid,
  JvExStdCtrls, JvCombobox, JvDBCombobox, JvDBCheckBox, dxSkinBlack, dxSkinBlue,
  dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxSkinOffice2013White, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinValentine, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinXmas2008Blue, cxNavigator;

type
  TfrmCadUsuarios = class(TfrmBaseCad)
    btnRedifinirSenha: TJvXPButton;
    PageControl2: TPageControl;
    TabSheet1: TTabSheet;
    dbCodigo: TDBEdit;
    Label3: TLabel;
    dbDescricao: TDBEdit;
    Label4: TLabel;
    meSenha1: TMaskEdit;
    meSenha2: TMaskEdit;
    dbSenha: TDBEdit;
    Label5: TLabel;
    Label6: TLabel;
    dbEmail: TDBEdit;
    Label7: TLabel;
    GroupBox1: TGroupBox;
    Label8: TLabel;
    Label9: TLabel;
    JvDBComboBox1: TJvDBComboBox;
    JvDBComboBox2: TJvDBComboBox;
    DBCheckBox1: TDBCheckBox;
    JvDBCheckBox1: TJvDBCheckBox;
    TabRegiao: TTabSheet;
    GroupBox5: TGroupBox;
    Panel6: TPanel;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1DBTableView1SEL: TcxGridDBColumn;
    cxGrid1DBTableView1CODIGO: TcxGridDBColumn;
    cxGrid1DBTableView1DESCRICAO: TcxGridDBColumn;
    JvDBCheckBox2: TJvDBCheckBox;
    JvDBCheckBox3: TJvDBCheckBox;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure btnAdicionarClick(Sender: TObject);
    procedure btnRedifinirSenhaClick(Sender: TObject);
    procedure cxGrid1DBTableView1SELPropertiesEditValueChanged(Sender: TObject);
    procedure cxGrid1DBTableView1SELPropertiesChange(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure pSetaDireitos; override;
    //
    procedure pNovo; override;
    procedure pEditar; override;
    procedure pExcluir; override;
    procedure pRefresh; override;
    //--
    Function fValidaCampos :boolean; override;
    Function pGravar:Boolean; override;
    procedure pCancelar; override;
  end;

var
  frmCadUsuarios: TfrmCadUsuarios;

implementation

uses udmUsuarios,untPrincipal, untTrocaSenha,untFuncoes, udmPrincipal,
  Data.SqlExpr;

{$R *.dfm}

{ TfrmCadUsuarios }

procedure TfrmCadUsuarios.btnAdicionarClick(Sender: TObject);
begin
  inherited;
  meSenha1.Clear;
  meSenha2.Clear;
  dbCodigo.SetFocus;
end;

procedure TfrmCadUsuarios.btnRedifinirSenhaClick(Sender: TObject);
begin
  inherited;

  Application.CreateForm(TfrmTrocaSenha, frmTrocaSenha);
  frmTrocaSenha.userName := dmUsuarios.cdsUsu.FieldByName('NOME').AsString;
  frmTrocaSenha.userPass := dmUsuarios.cdsUsu.FieldByName('CODUSUARIO').AsString;
  frmTrocaSenha.userID   := dmUsuarios.cdsUsu.FieldByName('CODUSUARIO').AsString;
  frmTrocaSenha.Caption := 'Redefinir a Senha';
  frmTrocaSenha.ShowModal;
end;

procedure TfrmCadUsuarios.cxGrid1DBTableView1SELPropertiesChange(
  Sender: TObject);
begin
  inherited;
  dmUsuarios.cdsRegiaoUsu.Post;
end;

procedure TfrmCadUsuarios.cxGrid1DBTableView1SELPropertiesEditValueChanged(
  Sender: TObject);

var idregiao,idusuario :Integer;

begin
  inherited;

  

end;

procedure TfrmCadUsuarios.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  frmCadUsuarios := nil;
end;

procedure TfrmCadUsuarios.FormCreate(Sender: TObject);
begin
  inherited;
  cdsPad := dmUsuarios.cdsUsu;
end;

procedure TfrmCadUsuarios.FormShow(Sender: TObject);
begin
  inherited;
  meSenha2.Clear;
  mesenha1.Enabled := (dbCodigo.Text = '');
  mesenha2.Enabled := (dbCodigo.Text = '');
  pRegistros;

  dbCodigo.SetFocus;
end;

function TfrmCadUsuarios.fValidaCampos: boolean;
var
  erro :string;
begin
  result := true;

  erro := '';

  if (dbCodigo.Text = '') then
    erro := erro + 'Informar o Usuário de login;'+#13;

  if (dbDescricao.Text = '') then
    erro := erro + 'Informar o Nome;'+#13;

  if dmUsuarios.cdsUsu.State = dsInsert then
  begin
    if (meSenha1.Text = '') then
      erro := erro + 'Informar a Senha de login;'+#13;
    if (meSenha2.Text = '') then
      erro := erro + 'Redigitar a Senha de login;'+#13;
    if (meSenha1.Text <> meSenha2.Text) then
      erro := erro + 'Senhas não conferem;'+#13;
  end;

  if (erro <> '') then
  begin
    MessageDlg(Erro+'Corrija os erros acima e tente novamente.', mtInformation, [mbOK], 0);
    result := false;
  end;
end;

procedure TfrmCadUsuarios.pCancelar;
begin
  inherited;
  with dmUsuarios.cdsUsu do
    if (State in [dsInsert, dsEdit]) then
    begin
      Cancel;
      RevertRecord;
    end;
end;

procedure TfrmCadUsuarios.pEditar;
begin
  inherited;
  with dmUsuarios.cdsUsu do
    if (FieldByName('CODUSUARIO').AsString <> '') then
      Edit;
end;

procedure TfrmCadUsuarios.pExcluir;
var
  txt :string;
begin
  inherited;
  with dmUsuarios.cdsUsu do
  begin
    Try
      with dmPrincipal.sqlAux1 do
      begin
        Close;
        CommandText := ' SELECT CODUSUARIO FROM CRMACESSO WHERE CODCOLIGADA = ' + IntToStr(fGetColigada) +
                       ' AND CODUSUARIO = ' + QuotedStr( dmUsuarios.cdsUsu.FieldByName('CODUSUARIO').AsString );
        Open;

        if not IsEmpty then
        begin
          Close;
          MessageDlg('Aviso: Relacionamento Identificado !', mtWarning, [mbOK], 0);
          exit;
        end;
      end;

      txt := ' DELETE FROM CRMUSUARIO ' +
             '  WHERE CODUSUARIO = ' + QuotedStr(dmUsuarios.cdsUsuCODUSUARIO.AsString);
      pExec(txt);

      btnAtualizarClick(Nil);
    Except
    End;
  end;
end;

Function TfrmCadUsuarios.pGravar:Boolean;
begin
  inherited;
  result := false;
  with dmUsuarios.cdsUsu do
  begin
    Post;
    if (ApplyUpdates(0) > 0) then
      raise Exception.Create('Erro ao incluir registro');
    result := true;
  end;
end;

procedure TfrmCadUsuarios.pNovo;
begin
  inherited;
  with dmUsuarios.cdsUsu do
    if (State in [dsBrowse]) then
      Append
    else if (State in [dsInsert, dsEdit]) then
      raise Exception.Create('Erro salve o registro antes')
    else //if State in [dsInactive] then
      raise Exception.Create('Erro ao criar registro');
end;

procedure TfrmCadUsuarios.pRefresh;
var
  chv :String;
begin
  inherited;
  with dmUsuarios.cdsUsu do
  begin
    chv := FieldByName('CODUSUARIO').AsString;
    Close;
    Open;
    Locate('CODUSUARIO', chv, []);
  end;
end;

procedure TfrmCadUsuarios.pSetaDireitos;
begin
  inherited;
  btnAdicionar.Enabled := frmprincipal.A020301.Enabled;
  btnEditar.Enabled := frmprincipal.A020304.Enabled;
  dmUsuarios.dtsUsu.AutoEdit := frmprincipal.A020304.Enabled;
  btnExcluir.Enabled := frmprincipal.A020303.Enabled;
  btnConfirmar.Enabled := frmprincipal.A020302.Enabled;
  btnAtualizar.Enabled := frmprincipal.A020305.Enabled;
  btnRedifinirSenha.Enabled := frmprincipal.A020307.Enabled;
end;

end.
