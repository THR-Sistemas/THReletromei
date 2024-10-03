unit untCadAtendimento;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, untBaseCad, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore,
  dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, cxStyles, dxSkinscxPCPainter,
  cxCustomData, cxFilter, cxData, cxDataStorage, Data.DB, cxDBData, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxGridCustomView, cxGrid, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  Vcl.StdCtrls, Vcl.DBCtrls, JvExStdCtrls, JvRichEdit, JvDBRichEdit,
  Vcl.ExtCtrls, JvNetscapeSplitter, cxTextEdit, cxMaskEdit, cxDropDownEdit,
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, JvExMask, JvToolEdit,
  JvDBControls, Vcl.Mask, JvExControls, JvLabel, dxGDIPlusClasses, JvXPCore,
  JvXPButtons, Vcl.ComCtrls, dxSkinMetropolis, dxSkinMetropolisDark,
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, cxNavigator;

type
  TfrmCadAtendimento = class(TfrmBaseCad)
    PgPrincipal: TPageControl;
    TabAtendimento: TTabSheet;
    Panel3: TPanel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    DBEdtOperador: TDBEdit;
    DBEdtInicio: TDBEdit;
    DBEdtFim: TDBEdit;
    cbxSemContCli: TDBCheckBox;
    DataAgenda: TJvDBDateEdit;
    LcbTipoAcao: TcxDBLookupComboBox;
    LcbRetornoCli: TcxDBLookupComboBox;
    DbLcbMotFaltCont: TcxDBLookupComboBox;
    Panel4: TPanel;
    JvNetscapeSplitter2: TJvNetscapeSplitter;
    Panel5: TPanel;
    JvNetscapeSplitter1: TJvNetscapeSplitter;
    Panel7: TPanel;
    GroupBox1: TGroupBox;
    DBRichDiscussao: TJvDBRichEdit;
    Panel6: TPanel;
    GroupBox2: TGroupBox;
    DBMemoScriptTM: TDBMemo;
    Panel8: TPanel;
    PnlStatus: TPanel;
    DBSituacao: TDBText;
    Panel9: TPanel;
    GroupBox3: TGroupBox;
    MemoConversa: TMemo;
    Panel10: TPanel;
    BtIniciar: TJvXPButton;
    BtParar: TJvXPButton;
    TabComp: TTabSheet;
    gbCadastro: TGroupBox;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    dbDataCriacao: TDBEdit;
    dbUsuarioCriacao: TDBEdit;
    dbDataAlteracao: TDBEdit;
    dbUsuarioAlteracao: TDBEdit;
    GroupBox4: TGroupBox;
    DBMemo1: TDBMemo;
    PnlContatos: TJvCaptionPanel;
    Panel11: TPanel;
    btnSairContatos: TJvXPButton;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1DBTableView1NOME: TcxGridDBColumn;
    cxGrid1DBTableView1FONE: TcxGridDBColumn;
    cxGrid1DBTableView1EMAIL: TcxGridDBColumn;
    cxGrid1Level1: TcxGridLevel;
    btFinalizar: TJvXPButton;
    Label14: TLabel;
    Label15: TLabel;
    procedure BtPararClick(Sender: TObject);
    procedure DBRichDiscussaoEnter(Sender: TObject);
    procedure DBRichDiscussaoChange(Sender: TObject);
    procedure cbxSemContCliClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cxDBLookupComboBox1Enter(Sender: TObject);
    procedure BtIniciarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnSairContatosClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure btFinalizarClick(Sender: TObject);
    procedure LcbTipoAcaoPropertiesCloseUp(Sender: TObject);
    procedure LcbRetornoCliEnter(Sender: TObject);
    procedure DataAgendaExit(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure pNovo; override;
    procedure pEditar; override;
    procedure pExcluir; override;
    procedure pRefresh; override;
    //--
    Function fValidaCampos :boolean; override;
    Function pGravar:Boolean; override;
    procedure pCancelar; override;
    procedure pSetaDireitos; override;
  end;

var
  frmCadAtendimento: TfrmCadAtendimento;

implementation

{$R *.dfm}

uses udmProspect,untFuncoes,untCadProspect,untPrincipal,untVisaoProspect;

procedure TfrmCadAtendimento.btFinalizarClick(Sender: TObject);
begin
  inherited;
  if Application.MessageBox('Confirma a Finalização deste Atendimento ?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
  begin
    DmProspect.cdsAtendimento.Edit;
    DmProspect.cdsAtendimentoSITUACAO.Value := 'F';
    DmProspect.cdsAtendimentoABERTO.Value := 0;
    btnConfirmarClick(nil);
  end;
end;

procedure TfrmCadAtendimento.BtIniciarClick(Sender: TObject);
begin
  inherited;
  MemoConversa.Color := clWindow;
  MemoConversa.ReadOnly := False;

 // if DmProspect.cdsAtendimento.State = dsInsert then
 //   btSalvarClick(nil);

  if not(DmProspect.cdsAtendimento.State in [dsInsert,dsEdit]) then
   DmProspect.cdsAtendimento.Edit;

  if (DmProspect.cdsAtendimentoSITUACAO.Value = 'G') and (DBRichDiscussao.Text <> '')  then
     DBRichDiscussao.Lines.Add('');

  if Trim(DBRichDiscussao.Text) = '' then
  begin
    DBRichDiscussao.SelAttributes.Size := 8;
    DBRichDiscussao.SelAttributes.Color := clBlue;
    DBRichDiscussao.SelAttributes.Style := [fsBold,fsUnderline];
    DBRichDiscussao.Lines.Add( fGetNomeUsuario + ', ' + FormatDateTime('dd-mm-yyyy "" hh:mm:ss', Now) + '.Comentário de Agendamento');
  end
  else
  begin
   DBRichDiscussao.Lines.Add('');
   DBRichDiscussao.SelAttributes.Color := clBlue;
   DBRichDiscussao.SelAttributes.Style := [fsBold,fsUnderline];
   DBRichDiscussao.Lines.Add( fGetNomeUsuario + ', ' + FormatDateTime('dd-mm-yyyy "" hh:mm:ss', Now) + ':');
  end;

  DmProspect.cdsAtendimentoDATAHORAINI.AsDateTime := Now;

  BTParar.Enabled := True;
  BTIniciar.Enabled := False;
  MemoConversa.SetFocus;
end;

procedure TfrmCadAtendimento.btnConfirmarClick(Sender: TObject);
var
  chv :Integer;
begin
  if BtParar.Enabled then
    BtPararClick(nil);
  inherited;
  dmProspect.cdsAtendimento.DisableControls;
  chv := dmProspect.cdsAtendimentoIDATENDIMENTO.Value;
  frmVisaoProspect.pRefresh;
  dmProspect.cdsAtendimento.Locate('IDATENDIMENTO',chv,[]);
  dmProspect.cdsAtendimento.EnableControls;
end;

procedure TfrmCadAtendimento.btnSairContatosClick(Sender: TObject);
begin
  inherited;
  PnlContatos.Visible := False;
end;

procedure TfrmCadAtendimento.BtPararClick(Sender: TObject);
begin
  inherited;
  DBRichDiscussao.SelAttributes.Size := 10;
  DBRichDiscussao.SelAttributes.Color := clBlack;
  DBRichDiscussao.SelAttributes.Style := [];
  DBRichDiscussao.Lines.Add(MemoConversa.Text);
  DBRichDiscussao.Lines.Add('');
  DBRichDiscussao.SelAttributes.Size := 8;
  DBRichDiscussao.SelAttributes.Color := clRed;
  DBRichDiscussao.SelAttributes.Style := [fsBold,fsUnderline];
  DBRichDiscussao.Lines.Add( fGetNomeUsuario + ', ' + FormatDateTime('dd-mm-yyyy  "" hh:mm:ss', Now) + '.');
  DmProspect.cdsAtendimentoDATAHORAFIN.AsDateTime := Now;
  MemoConversa.Color := clBtnFace;
  MemoConversa.ReadOnly := True;
  BTParar.Enabled := False;
  BTIniciar.Enabled := True;
  MemoConversa.Clear;
  DmProspect.cdsAtendimentoSITUACAO.Value := 'A';
end;

procedure TfrmCadAtendimento.cbxSemContCliClick(Sender: TObject);
begin
  inherited;
  DbLcbMotFaltCont.Enabled := cbxSemContCli.Checked;
end;

procedure TfrmCadAtendimento.cxDBLookupComboBox1Enter(Sender: TObject);
begin
  inherited;
  With dmProspect do
  begin
    sdsRetornoCli.Close;
    sdsRetornoCli.DataSet.ParamByName('IDTIPOACAO').Value := sdsTipoAcao.FieldByName('IDTIPOACAO').Value;
    sdsRetornoCli.DataSet.ParamByName('CODCOLIGADA').Value := fGetColigada;
    sdsRetornoCli.Open;
  end;
end;

procedure TfrmCadAtendimento.DataAgendaExit(Sender: TObject);
begin
  inherited;
   if DataAgenda.Date < Date  then
   begin
    Application.MessageBox('A Data de Agendamento não pode ser menor que a Data Atual.','CRMI',MB_OK + MB_ICONWARNING);
    DataAgenda.Date := Date;
   end;
end;

procedure TfrmCadAtendimento.DBRichDiscussaoChange(Sender: TObject);
begin
  inherited;
  SendMessage(DBRichDiscussao.Handle, WM_VSCROLL, SB_PAGEDOWN, 0);
end;

procedure TfrmCadAtendimento.DBRichDiscussaoEnter(Sender: TObject);
begin
  inherited;
  MemoConversa.SetFocus;
end;


procedure TfrmCadAtendimento.FormActivate(Sender: TObject);
begin
  inherited;
   BtFinalizar.Visible :=DmProspect.cdsAtendimentoSITUACAO.Value = 'A';
 //  TabAtendimento.Enabled :=DmProspect.cdsAtendimentoSITUACAO.Value <> 'F';
 //  TabComp.Enabled :=DmProspect.cdsAtendimentoSITUACAO.Value <> 'F';
end;

procedure TfrmCadAtendimento.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  if dmProspect.cdsAtendimento.State in [dsInsert,dsEdit] then
   if Application.MessageBox('Deseja Salvar as Alterações ?','CRM',mb_yesno + MB_ICONQUESTION) = idyes then
     dmprospect.cdsAtendimento.Post
   else
     dmProspect.cdsAtendimento.Cancel;

  frmCadAtendimento := nil;
end;

procedure TfrmCadAtendimento.FormCreate(Sender: TObject);
begin
  inherited;
  cdsPad := DmProspect.cdsAtendimento;
end;

procedure TfrmCadAtendimento.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if Key = VK_F2 then
  begin
    PnlContatos.top := 103;
    PnlContatos.Left := 315;

    if PnlContatos.Visible then
      PnlContatos.Visible := False
    else
      PnlContatos.Visible := True;
  end;
end;

procedure TfrmCadAtendimento.FormShow(Sender: TObject);
begin
  inherited;
  frmCadAtendimento.Caption := 'CRM - Cadastro de Atendimento - ' + dmProspect.cdsProspectNOME.AsString;
  pRegistros;
  DmProspect.sdsRetornoCli.Close;
  DmProspect.sdsRetornoCli.Dataset.ParamByName('CODCOLIGADA').Value := fGetColigada;
  DmProspect.sdsRetornoCli.Dataset.ParamByName('IDTIPOACAO').Value := DmProspect.cdsAtendimentoIDTIPOACAO.Value;
  DmProspect.sdsRetornoCli.Open;
  dmProspect.CarregaContatos;
  DataAgenda.Enabled := DmProspect.cdsAtendimento.State = dsInsert;
end;

function TfrmCadAtendimento.fValidaCampos: boolean;
 var
  erro :string;
begin
  result := true;
  erro := '';
  if not (DataAgenda.Date > 0) then
    erro := erro + 'Informar a Data de Agendamento;'+#13;

  if (erro <> '') then
  begin
    MessageDlg(Erro+'Corrija os erros acima e tente novamente.', mtInformation, [mbOK], 0);
    result := false;
  end;
end;

procedure TfrmCadAtendimento.LcbRetornoCliEnter(Sender: TObject);
begin
  inherited;
  with dmProspect do
  begin
    sdsRetornoCli.Close;
    sdsRetornoCli.DataSet.ParamByName('IDTIPOACAO').Value := cdsAtendimentoIDTIPOACAO.Value;
    sdsRetornoCli.DataSet.ParamByName('CODCOLIGADA').Value := fGetColigada;
    sdsRetornoCli.Open;
  end;
end;

procedure TfrmCadAtendimento.LcbTipoAcaoPropertiesCloseUp(Sender: TObject);
begin
  inherited;
  with dmProspect do
  begin
    if sdsTipoAcao.fieldbyname('IDTIPOACAO').Value > 0 then
    begin
      sdsRetornoCli.Close;
      sdsRetornoCli.DataSet.ParamByName('IDTIPOACAO').Value := cdsAtendimentoIDTIPOACAO.Value;
      sdsRetornoCli.DataSet.ParamByName('CODCOLIGADA').Value := fGetColigada;
      sdsRetornoCli.Open;

      if not (cdsAtendimento.State in [dsInsert,dsEdit]) then
        cdsAtendimento.Edit;

      if sdsTipoAcao.FieldByName('SCRIPT').Value <> '' then
        cdsAtendimentoSCRIPTTM.Value := sdsTipoAcao.FieldByName('SCRIPT').Value
      else
        cdsAtendimentoSCRIPTTM.Value := '';
    end;
  end;
end;

procedure TfrmCadAtendimento.pCancelar;
begin
  inherited;
  with dmProspect.cdsAtendimento do
    if (State in [dsInsert, dsEdit]) then
    begin
      Cancel;
      RevertRecord;
    end;
end;

procedure TfrmCadAtendimento.pEditar;
begin
  inherited;
  with dmProspect.cdsAtendimento do
    if (FieldByName('IDAtendimento').AsInteger > 0) then
      Edit;
end;

procedure TfrmCadAtendimento.pExcluir;
begin
  inherited;
  with dmProspect.cdsAtendimento do
    if (FieldByName('IDAtendimento').AsInteger > 0) then
    begin
      Delete;
      if (ApplyUpdates(0) > 0) then
        raise Exception.Create('Erro ao excluir registro');
    end;
end;

Function TfrmCadAtendimento.pGravar:Boolean;
var
  chv :Integer;
begin
  inherited;
  result := false;
  with dmProspect.cdsAtendimento do
  begin
    if state in [dsInsert,dsEdit]  then
    begin
      Post;
      chv := FieldByName('IDAtendimento').AsInteger;
      DisableControls;

      With dmProspect do
      begin
        if  (cdsAtendimentoDATAAGENDAMENTO.AsDateTime <> cdsProspectDATAULTAGEND.AsDateTime) and (cdsAtendimentoSITUACAO.AsString = 'G') then
        begin
         if not (cdsProspect.State in [dsInsert,dsEdit]) then
           cdsProspect.Edit;
           cdsProspectDATAULTAGEND.Value := cdsAtendimentoDATAAGENDAMENTO.Value;
        end;
      end;

      if Assigned(frmCadProspect) then
        frmCadProspect.btnConfirmarClick(nil)
      else
        dmProspect.cdsProspect.ApplyUpdates(0);

    //  if (ApplyUpdates(0) > 0) then
    //    raise Exception.Create('Erro ao incluir registro');
      Locate('IDAtendimento', chv, []);
      EnableControls;
    end;
    result := true;
  end;
end;

procedure TfrmCadAtendimento.pNovo;
begin
   dmProspect.VerificaData;
  inherited;
  with dmProspect.cdsAtendimento do
    if (State in [dsBrowse]) then
      Append
    else if (State in [dsInsert, dsEdit]) then
      raise Exception.Create('Erro salve o registro antes')
    else
      raise Exception.Create('Erro ao criar registro');
end;

procedure TfrmCadAtendimento.pRefresh;
var
  chv :Integer;
begin
  inherited;
  with dmProspect.cdsAtendimento do
  begin
    chv := FieldByName('IDAtendimento').AsInteger;
    Close;
    dmprospect.sqlAtendimento.Params[0].Value := fGetColigada;
    Open;
    Locate('IDAtendimento', chv, []);
  end;
end;


procedure TfrmCadAtendimento.pSetaDireitos;
begin
  inherited;
  btnAdicionar.Enabled := frmprincipal.A070102.Enabled;
  btnEditar.Enabled := frmprincipal.A070103.Enabled;
  dmProspect.dsProspect.AutoEdit := frmprincipal.A070103.Enabled;
  btnExcluir.Enabled := frmprincipal.A070104.Enabled;
  btnConfirmar.Enabled := frmprincipal.A070101.Enabled;
end;

end.
