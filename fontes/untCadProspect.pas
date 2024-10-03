unit untCadProspect;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, untBaseCad, JvExControls, JvLabel,
  dxGDIPlusClasses, JvXPCore, JvXPButtons, Vcl.StdCtrls, Vcl.ComCtrls,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinPumpkin, dxSkinSeven,
  dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver,
  dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinXmas2008Blue, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox, Vcl.DBCtrls, cxGroupBox, cxRadioGroup,
  Vcl.Mask, JvExStdCtrls, JvCombobox, JvDBCombobox, JvDBLookup, cxStyles,
  dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage, Data.DB,
  cxDBData, cxGridLevel, cxGridCustomTableView, cxGridTableView,SqlExpr,
  cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid, cxDBEdit,
  cxImageComboBox, dxSkinMetropolis, dxSkinMetropolisDark,
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, cxNavigator;

type
  TfrmCadProspect = class(TfrmBaseCad)
    PCIdent: TPageControl;
    Identificação: TTabSheet;
    TabAtendimento: TTabSheet;
    PcDadosIdent: TPageControl;
    TabDados: TTabSheet;
    TabEndereco: TTabSheet;
    TabAdicionais: TTabSheet;
    TabHistoricos: TTabSheet;
    GroupBox1: TGroupBox;
    DbEdtId: TDBEdit;
    Label6: TLabel;
    DBCbAtivo: TDBCheckBox;
    GroupBox2: TGroupBox;
    Label3: TLabel;
    Label4: TLabel;
    DBEdit1: TDBEdit;
    DBEdit2: TDBEdit;
    Label5: TLabel;
    Label7: TLabel;
    GroupBox3: TGroupBox;
    DBEdtNome: TDBEdit;
    DBEdtNomeFantasia: TDBEdit;
    Label8: TLabel;
    Label9: TLabel;
    GroupBox4: TGroupBox;
    DBEdit5: TDBEdit;
    DBEdit6: TDBEdit;
    DBEdit7: TDBEdit;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    DBLcbCodCli: TcxDBLookupComboBox;
    DBLcbNomeCli: TcxDBLookupComboBox;
    DBRgTipo: TcxDBRadioGroup;
    DBRGPessoa: TcxDBRadioGroup;
    GroupBox5: TGroupBox;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    Label17: TLabel;
    Label18: TLabel;
    Label19: TLabel;
    DBEdit8: TDBEdit;
    DBEdit9: TDBEdit;
    DBEdit10: TDBEdit;
    DBEdit11: TDBEdit;
    DBEdit12: TDBEdit;
    lcbEtd: TJvDBComboBox;
    GBInativo: TGroupBox;
    Label24: TLabel;
    DBMemo1: TDBMemo;
    cxDBLookupComboBox3: TcxDBLookupComboBox;
    Resultados: TGroupBox;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    Panel3: TPanel;
    btnEditCont: TJvXPButton;
    btnAddCont: TJvXPButton;
    btdExcluiCont: TJvXPButton;
    GroupBox6: TGroupBox;
    Label20: TLabel;
    Label21: TLabel;
    Label22: TLabel;
    Label23: TLabel;
    DBEdit13: TDBEdit;
    cxDBLookupComboBox4: TcxDBLookupComboBox;
    cxDBLookupComboBox5: TcxDBLookupComboBox;
    cxDBLookupComboBox6: TcxDBLookupComboBox;
    cxDBLookupComboBox7: TcxDBLookupComboBox;
    GroupBox7: TGroupBox;
    cxGrid2: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridLevel1: TcxGridLevel;
    GroupBox8: TGroupBox;
    cxGrid3: TcxGrid;
    cxGridDBTableView2: TcxGridDBTableView;
    cxGridLevel2: TcxGridLevel;
    gbatendimento: TGroupBox;
    cxGrid4: TcxGrid;
    cxGridDBTableView3: TcxGridDBTableView;
    cxGridLevel3: TcxGridLevel;
    Panel4: TPanel;
    btnEditAtend: TJvXPButton;
    btnAddAtend: TJvXPButton;
    btnExcluiAtend: TJvXPButton;
    cxGrid1DBTableView1NSEQ: TcxGridDBColumn;
    cxGrid1DBTableView1NOME: TcxGridDBColumn;
    cxGrid1DBTableView1FONE: TcxGridDBColumn;
    cxGrid1DBTableView1FAX: TcxGridDBColumn;
    cxGrid1DBTableView1EMAIL: TcxGridDBColumn;
    cxGrid1DBTableView1RAMAL: TcxGridDBColumn;
    cxGrid1DBTableView1FUNCAO: TcxGridDBColumn;
    cxGrid1DBTableView1RUA: TcxGridDBColumn;
    cxGrid1DBTableView1NUMERO: TcxGridDBColumn;
    cxGrid1DBTableView1BAIRRO: TcxGridDBColumn;
    cxGrid1DBTableView1COMPLEMENTO: TcxGridDBColumn;
    cxGrid1DBTableView1CIDADE: TcxGridDBColumn;
    cxGrid1DBTableView1UF: TcxGridDBColumn;
    cxGrid1DBTableView1CEP: TcxGridDBColumn;
    cxGrid1DBTableView1OBS: TcxGridDBColumn;
    cxGridDBTableView2IDREPASSE: TcxGridDBColumn;
    cxGridDBTableView2DESCRICAO: TcxGridDBColumn;
    cxGridDBTableView2RESPONSAVEL: TcxGridDBColumn;
    cxGridDBTableView2DATA: TcxGridDBColumn;
    cxGridDBTableView2ORIGEM: TcxGridDBColumn;
    cxGridDBTableView2DESTINO: TcxGridDBColumn;
    cxGridDBTableView2COMENTARIO: TcxGridDBColumn;
    cxGridDBTableView1IDREAGENDA: TcxGridDBColumn;
    cxGridDBTableView1DESCRICAO: TcxGridDBColumn;
    cxGridDBTableView1RESPONSAVEL: TcxGridDBColumn;
    cxGridDBTableView1DATA: TcxGridDBColumn;
    cxGridDBTableView1DATAORIGEM: TcxGridDBColumn;
    cxGridDBTableView1DATADESTINO: TcxGridDBColumn;
    cxGridDBTableView1COMENTARIO: TcxGridDBColumn;
    cxGridDBTableView3IDATENDIMENTO: TcxGridDBColumn;
    cxGridDBTableView3DATAAGENDAMENTO: TcxGridDBColumn;
    cxGridDBTableView3OPERADOR: TcxGridDBColumn;
    cxGridDBTableView3TIPOACAO: TcxGridDBColumn;
    cxGridDBTableView3DATAHORAINI: TcxGridDBColumn;
    cxGridDBTableView3DATAHORAFIN: TcxGridDBColumn;
    cxGridDBTableView3RESULTCLI: TcxGridDBColumn;
    cxGridDBTableView3MOTIVO: TcxGridDBColumn;
    cxGridDBTableView3SCRIPTTM: TcxGridDBColumn;
    cxGridDBTableView3SITUACAO: TcxGridDBColumn;
    btAltColunaAtend: TJvXPButton;
    JvXPButton1: TJvXPButton;
    Panel6: TPanel;
    Label25: TLabel;
    Label26: TLabel;
    Label27: TLabel;
    Label28: TLabel;
    dbDataCriacao: TDBEdit;
    dbUsuarioCriacao: TDBEdit;
    dbDataAlteracao: TDBEdit;
    dbUsuarioAlteracao: TDBEdit;
    Label29: TLabel;
    Label30: TLabel;
    DBEdit3: TDBEdit;
    btnAnalisarCli: TJvXPButton;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure lcbEtdChange(Sender: TObject);
    procedure DBRgTipoClick(Sender: TObject);
    procedure DBRGPessoaPropertiesEditValueChanged(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure btnAddContClick(Sender: TObject);
    procedure btnEditContClick(Sender: TObject);
    procedure btdExcluiContClick(Sender: TObject);
    procedure btnAddAtendClick(Sender: TObject);
    procedure btnEditAtendClick(Sender: TObject);
    procedure btnExcluiAtendClick(Sender: TObject);
    procedure cxGridDBTableView3CellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure cxGrid1DBTableView1CellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure btAltColunaAtendClick(Sender: TObject);
    procedure JvXPButton1Click(Sender: TObject);
    procedure DBCbAtivoClick(Sender: TObject);
    procedure btnAnalisarCliClick(Sender: TObject);
    procedure DBLcbCodCliExit(Sender: TObject);
  private
    { Private declarations }
    procedure pAbreFormContato;
    procedure pAbreFormAtendimento;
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
    procedure CarregaDadosCliente;
  end;

var
  frmCadProspect: TfrmCadProspect;

implementation

{$R *.dfm}

uses udmProspect, untPrincipal, untFuncoes,untCadContatos,untCadAtendimento,
  untColunasGrid, udmPrincipal, untTelaGeralModalLimiteCredito, uDmTelaGeralModalLimiteCredito;

procedure TfrmCadProspect.btAltColunaAtendClick(Sender: TObject);
begin
  inherited;
   Application.CreateForm(TfrmColunasGrid, frmColunasGrid);
   frmColunasGrid.grid := cxGridDBTableView3;
   frmColunasGrid.ShowModal;
end;

procedure TfrmCadProspect.btdExcluiContClick(Sender: TObject);
begin
  inherited;
  with dmProspect.cdsContato do
   if (FieldByName('NSEQ').AsInteger > 0) then
   begin
     Delete;
     if (ApplyUpdates(0) > 0) then
       raise Exception.Create('Erro ao excluir registro');
   end;
end;

procedure TfrmCadProspect.btnAddContClick(Sender: TObject);
begin
  inherited;
  if dmProspect.cdsContato.State = dsBrowse then
     dmProspect.cdsContato.Append;
  pAbreFormContato;
end;

procedure TfrmCadProspect.btnAnalisarCliClick(Sender: TObject);
begin
  inherited;

  Application.CreateForm(TfrmTelaGeralModalLimiteCredito, frmTelaGeralModalLimiteCredito);
  frmTelaGeralModalLimiteCredito.codcolcfo := 1;
  frmTelaGeralModalLimiteCredito.codcfo := DBLcbCodCli.Text;
  frmTelaGeralModalLimiteCredito.flag := 1;
  frmTelaGeralModalLimiteCredito.ShowModal;



  //frmTelaGeralModalLimiteCredito.LcbCodCliente.EditValue := DBLcbCodCli.Text;
  //frmTelaGeralModalLimiteCredito.ShowModal;
end;

procedure TfrmCadProspect.btnEditContClick(Sender: TObject);
begin
  inherited;
  pAbreFormContato;
end;

procedure TfrmCadProspect.CarregaDadosCliente;
begin
  With DMProspect do
  begin
    if cdsProspect.State in [dsInsert,dsEdit] then
    begin
      SdsCliente.Locate('CODCFO',cdsProspectCODCFO.AsString,[]);
      cdsProspectNOME.AsString := sdsCliente.FieldByName('NOME').AsString;
      cdsProspectNOMEFANTASIA.AsString := sdsCliente.FieldByName('NOMEFANTASIA').AsString;
      cdsProspectPESSOA.AsString := sdsCliente.FieldByName('PESSOAFISOUJUR').AsString;
      cdsProspectCPFCNPJ.AsString := sdsCliente.FieldByName('CGCCFO').AsString;
      cdsProspectINSCRESTADUAL.AsString := sdsCliente.FieldByName('INSCRESTADUAL').AsString;
      cdsProspectFONE.AsString := sdsCliente.FieldByName('TELEFONE').AsString;
      cdsProspectFAX.AsString := sdsCliente.FieldByName('FAX').AsString;
      cdsProspectEMAIL.AsString := sdsCliente.FieldByName('EMAIL').AsString;
      cdsProspectRUA.AsString := sdsCliente.FieldByName('RUA').AsString;
      cdsProspectNUMERO.AsString :=sdsCliente.FieldByName('NUMERO').AsString;
      cdsProspectBAIRRO.AsString := sdsCliente.FieldByName('BAIRRO').AsString;
      cdsProspectCOMPLEMENTO.AsString := sdsCliente.FieldByName('COMPLEMENTO').AsString;
      cdsProspectUF.AsString := sdsCliente.FieldByName('CODETD').AsString;
      sdsCidade.Close;
      sdsCidade.dataset.Params[0].AsString := sdsCliente.FieldByName('CODETD').AsString;
      if Trim(sdsCliente.FieldByName('CODETD').AsString) <> '' then
        sdsCidade.Open;
      cdsProspectCIDADE.AsString := AnsiUpperCase(sdsCliente.FieldByName('CIDADE').AsString);
      cdsProspectCEP.AsString := sdsCliente.FieldByName('CEP').AsString;
    end;
  end;
end;

procedure TfrmCadProspect.cxGrid1DBTableView1CellDblClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
begin
  inherited;
  btnEditContClick(nil);
end;

procedure TfrmCadProspect.cxGridDBTableView3CellDblClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
begin
  inherited;
  btnEditAtendClick(nil);
end;

procedure TfrmCadProspect.DBCbAtivoClick(Sender: TObject);
begin
  inherited;
  GBInativo.Enabled := not DBCbAtivo.Checked;
end;

procedure TfrmCadProspect.DBLcbCodCliExit(Sender: TObject);
var
  qAux :TSQLQuery;
begin
  inherited;
  if DbLcbCodCli.Text = '' then
  begin
    With DMProspect do
    begin
      if cdsProspect.State in [dsInsert,dsEdit] then
      begin
      cdsProspectNOME.Value := '';
      cdsProspectNOMEFANTASIA.Value := '';
      cdsProspectPESSOA.Value := 'F';
      cdsProspectCPFCNPJ.Value := '';
      cdsProspectINSCRESTADUAL.Value := '';
      cdsProspectFONE.Value := '';
      cdsProspectFAX.Value := '';
      cdsProspectEMAIL.Value := '';
      cdsProspectRUA.Value := '';
      cdsProspectNUMERO.Value := '';
      cdsProspectBAIRRO.Value := '';
      cdsProspectCOMPLEMENTO.Value := '';
      cdsProspectCIDADE.Value := '';
      cdsProspectUF.Value := '';
      lcbEtdChange(nil);
      cdsProspectCEP.Value := '';
      end;
    end;
  end
  else
  begin
    CriaQuery(qAux);
    qAux.SQL.Add('SELECT CODUSUARIO FROM CRMPROSPECT WHERE CODCFO = :CODCFO ' );
    qAux.SQL.Add(' AND CODCOLIGADA = :CODCOLIGADA AND IDPROSPECT <> :IDPROSPECT ');
    qAux.Params[0].AsString := DBLcbCodCli.Text;
    qAux.Params[1].AsInteger := fGetColigada;
    qAUx.Params[2].AsInteger := dmProspect.cdsProspectIDPROSPECT.AsInteger;
    qAux.Open;

    if not qAux.IsEmpty then
    begin
      Application.MessageBox(PWideChar('Este Cliente já foi incluido pelo Usuário ' + qAux.Fields[0].AsString + ' Verifique!'),'CRM',MB_OK+ MB_ICONWARNING);
      DBLcbCodCli.SetFocus;
      qAux.Close;
      FreeAndNil(qAux);
      Exit;
    end;
    qAux.Close;
    FreeAndNil(qAux);

    if Application.MessageBox('Aviso: Deseja carregar os dados do Cliente ?','CRMi', mb_YesNo + MB_ICONQUESTION )= idYes then
      CarregaDadosCliente;
  end;

end;

procedure TfrmCadProspect.DBRGPessoaPropertiesEditValueChanged(Sender: TObject);
begin
  inherited;
  dmProspect.cdsAtendimento.DisableControls;
  if DBRGPessoa.ItemIndex = 0 then
    DMProspect.cdsProspectCPFCNPJ.EditMask := '999\.999\.999\-99;1;_'
  else
    DMProspect.cdsProspectCPFCNPJ.EditMask := '99\.999\.999\/9999\-99;1;_';


  if dmProspect.cdsProspect.State in ([dsEdit, dsInsert]) then
    dmProspect.cdsProspectCPFCNPJ.Value := '';
   dmProspect.cdsAtendimento.EnableControls;
end;

procedure TfrmCadProspect.DBRgTipoClick(Sender: TObject);
begin
  inherited;
  DBLcbCodCli.Enabled := DBRGTipo.ItemIndex = 1;
  DBLcbNomeCli.Enabled := DBRGTipo.ItemIndex = 1;
  btnAnalisarCli.Enabled := DBRGTipo.ItemIndex = 1;

  if (DBRGTipo.ItemIndex = 0) and (DbLcbCodCli.Text <> '') then
    DbLcbCodCli.Clear;

  if (DBRGTipo.ItemIndex = 0) then
  begin
    DbLcbCodCli.Tag := 0;
    DbLcbCodCli.Style.Color := clWindow;
  end
  else
  if DBRGTipo.ItemIndex = 1 then
  begin
    DbLcbCodCli.Tag := 1;
    DbLcbCodCli.Style.Color := clInfoBk;
    DBLcbNomeCli.Style.Color := clInfoBk;

    dmProspect.SdsCliente.Close;
    dmProspect.SdsCliente.DataSet.Params[0].Value := fGetColigada;
    dmProspect.SdsCliente.Open;
  end;
end;

procedure TfrmCadProspect.FormActivate(Sender: TObject);
begin
  inherited;
  if (PCIdent.ActivePageIndex = 0) and (PCDadosIdent.ActivePageIndex = 0) then
  begin
    DBEdtNome.SetFocus;
    DBRGPessoaPropertiesEditValueChanged(nil);
  end;
  GBInativo.Enabled := not DBCbAtivo.Checked;
end;

procedure TfrmCadProspect.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  frmCadProspect := nil;
end;

procedure TfrmCadProspect.FormCreate(Sender: TObject);
begin
  inherited;
  cdsPad := DmProspect.cdsProspect;
end;

procedure TfrmCadProspect.FormShow(Sender: TObject);
begin
  inherited;
  pRegistros;
  DBRgTipoClick(nil);
  CarregarGrid(cxGridDBTableView3,self.Name);
  TabAtendimento.TabVisible := DMProspect.cdsProspect.State <> dsInsert;
end;

function TfrmCadProspect.fValidaCampos: boolean;
  var
  erro :string;
begin
  result := true;
  erro := '';
  if (DbEdtNome.Text = '') then
    erro := erro + 'Informar o Nome;'+#13;

  if (erro <> '') then
  begin
    MessageDlg(Erro+'Corrija os erros acima e tente novamente.', mtInformation, [mbOK], 0);
    result := false;
  end;
end;

procedure TfrmCadProspect.JvXPButton1Click(Sender: TObject);
begin
  inherited;
  SalvarGrid(cxGridDBTableView3,self.Name);
end;

procedure TfrmCadProspect.btnEditAtendClick(Sender: TObject);
begin
  inherited;
  if (DmProspect.cdsAtendimento.RecNo <= 0) then
    Exit;
  pAbreFormAtendimento;
end;

procedure TfrmCadProspect.btnAddAtendClick(Sender: TObject);
begin
  inherited;
  dmProspect.VerificaData;
   if dmProspect.cdsAtendimento.State = dsBrowse then
     dmProspect.cdsAtendimento.Append;
  pAbreFormAtendimento;
end;

procedure TfrmCadProspect.btnExcluiAtendClick(Sender: TObject);
begin
  inherited;
   if Application.MessageBox('Deseja Realmente excluir este Atendimento ?','CRM',MB_yesno + MB_ICONQUESTION) = idyes then
   begin
     with dmProspect.cdsAtendimento do
     if (FieldByName('IDATENDIMENTO').AsInteger > 0) then
     begin
       Delete;
       if (ApplyUpdates(0) > 0) then
         raise Exception.Create('Erro ao excluir registro')
       else
          dmProspect.RetornaDataAgendamento;
     end;
   end;
end;

procedure TfrmCadProspect.lcbEtdChange(Sender: TObject);
begin
  inherited;
  DMProspect.cdsProspectCIDADE.Value := '';
  DmProspect.SdsCidade.Close;
  DmProspect.SdsCidade.DataSet.Params[0].Value := lcbEtd.Text;

  if Trim(lcbEtd.Text) <> '' then
    DmProspect.SdsCidade.Open;
end;

procedure TfrmCadProspect.pAbreFormAtendimento;
begin
  pAbreCadastro(TfrmCadAtendimento,frmCadAtendimento);
end;

procedure TfrmCadProspect.pAbreFormContato;
begin
   pAbreCadastro(TfrmCadContatos,frmCadContatos);
end;

procedure TfrmCadProspect.pCancelar;
begin
  inherited;
  with dmProspect.cdsProspect do
    if (State in [dsInsert, dsEdit]) then
    begin
      Cancel;
      RevertRecord;
    end;
end;

procedure TfrmCadProspect.pEditar;
begin
  inherited;
  with dmProspect.cdsProspect do
    if (FieldByName('IDProspect').AsInteger > 0) then
      Edit;
end;

procedure TfrmCadProspect.pExcluir;
begin
  inherited;
  with dmProspect.cdsProspect do
    if (FieldByName('IDProspect').AsInteger > 0) then
    begin
      Delete;
      if (ApplyUpdates(0) > 0) then
        raise Exception.Create('Erro ao excluir registro');
    end;
end;

Function TfrmCadProspect.pGravar:Boolean;
begin
  inherited;
  result := false;
  with dmProspect.cdsProspect do
  begin
    dmPRospect.cdsAtendimento.DisableControls;
    if state in [dsInsert,dsEdit] then
    begin
      Post;
      if (ApplyUpdates(0) > 0) then
        raise Exception.Create('Erro ao incluir registro');
    end;
    result := true;
    dmProspect.cdsAtendimento.EnableControls;
  end;
end;

procedure TfrmCadProspect.pNovo;
begin
  inherited;
  with dmProspect.cdsProspect do
    if (State in [dsBrowse]) then
      Append
    else if (State in [dsInsert, dsEdit]) then
      raise Exception.Create('Erro salve o registro antes')
    else
      raise Exception.Create('Erro ao criar registro');
end;

procedure TfrmCadProspect.pRefresh;
var
  chv :Integer;
begin
  inherited;
  with dmProspect.cdsProspect do
  begin
    dmProspect.cdsAtendimento.DisableControls;
    chv := FieldByName('IDProspect').AsInteger;
    Close;
    Params[0].Value := fGetColigada;
    Open;
    Locate('IDProspect', chv, []);
    dmProspect.cdsAtendimento.EnableControls;
  end;
end;

procedure TfrmCadProspect.pSetaDireitos;
begin
  inherited;
  btnAdicionar.Enabled := frmprincipal.A070102.Enabled;
  btnEditar.Enabled := frmprincipal.A070103.Enabled;
  dmProspect.dsProspect.AutoEdit := frmprincipal.A070103.Enabled;
  btnExcluir.Enabled := frmprincipal.A070104.Enabled;
  gbatendimento.Enabled := frmprincipal.A070103.Enabled;
  btnConfirmar.Enabled := frmprincipal.A070101.Enabled;
end;
end.
