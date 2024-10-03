unit untCadItemPedido;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, untBaseCad, JvExControls, JvLabel,
  dxGDIPlusClasses, JvXPCore, JvXPButtons, Vcl.StdCtrls, Vcl.ComCtrls,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxStyles, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, dxSkinscxPCPainter, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData,
  cxCheckBox, Vcl.DBCtrls, JvExStdCtrls, JvEdit, JvValidateEdit, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxGridCustomView, cxGrid, JvExExtCtrls, JvNetscapeSplitter, JvExMask,
  JvToolEdit, JvDBControls, Vcl.Mask, JvDBLookup, Vcl.ToolWin, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, JvAnimatedImage,
  JvGIFCtrl, Vcl.Menus, System.StrUtils, cxContainer, cxTextEdit, cxDBEdit,
  cxMemo;

type
  TfrmCadItemPedido = class(TfrmBaseCad)
    PageControl2: TPageControl;
    tsIdentificacao: TTabSheet;
    gbCampos: TGroupBox;
    Label3: TLabel;
    Label5: TLabel;
    Label4: TLabel;
    Label7: TLabel;
    Label10: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label11: TLabel;
    Label33: TLabel;
    Label22: TLabel;
    Label6: TLabel;
    Label12: TLabel;
    Label34: TLabel;
    Label35: TLabel;
    lblDesconto: TLabel;
    dbDescricao: TDBEdit;
    dbDataEntrega: TJvDBDateEdit;
    dbQuantidade: TDBEdit;
    chkValorManual: TDBCheckBox;
    dbSelecao: TDBComboBox;
    dbPrecoUnitario: TDBEdit;
    dbVlTotal: TDBEdit;
    dbDesenho: TDBEdit;
    dbMedida: TDBEdit;
    dbValorQuilo: TDBEdit;
    dbDesconto: TDBEdit;
    dbValorDesconto: TDBEdit;
    DBEdit1: TDBEdit;
    txtVlrTotalDesc: TEdit;
    tbsAcess: TTabSheet;
    JvNetscapeSplitter1: TJvNetscapeSplitter;
    Panel3: TPanel;
    Label23: TLabel;
    cxGrid1: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridLevel1: TcxGridLevel;
    Panel5: TPanel;
    Panel6: TPanel;
    Label24: TLabel;
    cxGrid2: TcxGrid;
    cxGridDBTableView2: TcxGridDBTableView;
    cxGridDBTableView2ID: TcxGridDBColumn;
    cxGridDBTableView2Descricao: TcxGridDBColumn;
    cxGridDBTableView2Valor: TcxGridDBColumn;
    cxGridDBTableView2qtde: TcxGridDBColumn;
    cxGridLevel2: TcxGridLevel;
    tsBarramento: TTabSheet;
    TabSheet3: TTabSheet;
    Panel11: TPanel;
    JvNetscapeSplitter3: TJvNetscapeSplitter;
    JvNetscapeSplitter4: TJvNetscapeSplitter;
    pnlObsDigitada: TPanel;
    JvLabel3: TJvLabel;
    memObsDigitada: TDBMemo;
    pnlHistorico: TPanel;
    JvLabel4: TJvLabel;
    memHist: TDBMemo;
    Panel12: TPanel;
    JvLabel6: TJvLabel;
    memObsOPCs: TDBMemo;
    tsTributos: TTabSheet;
    GroupBox1: TGroupBox;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    dbBaseICMS: TDBEdit;
    dbAliquotaICMS: TDBEdit;
    dbValorICMS: TDBEdit;
    GroupBox2: TGroupBox;
    Label16: TLabel;
    Label17: TLabel;
    Label18: TLabel;
    dbBaseIPI: TDBEdit;
    dbAliquotaIPI: TDBEdit;
    dbValorIPI: TDBEdit;
    GroupBox3: TGroupBox;
    Label19: TLabel;
    Label20: TLabel;
    Label21: TLabel;
    dbBaseST: TDBEdit;
    dbAliquotaST: TDBEdit;
    dbValorST: TDBEdit;
    TabSheet4: TTabSheet;
    Label39: TLabel;
    Label40: TLabel;
    dbe_CODIGOAUXILIAR: TDBEdit;
    dbe_NOMEFANTASIA: TDBEdit;
    dbe_CODUNDCONTROLE: TDBEdit;
    dbe_CODTB2FAT: TDBEdit;
    dbeTB2_DESCRICAO: TDBEdit;
    dbe_CODTB3FAT: TDBEdit;
    dbeTB3_DESCRICAO: TDBEdit;
    pnlTopHistorico: TPanel;
    btnMensagem: TJvXPButton;
    cxGridDBTableView2TOTAL: TcxGridDBColumn;
    cxGridDBTableView2SEL: TcxGridDBColumn;
    Panel14: TPanel;
    Label25: TLabel;
    Label28: TLabel;
    Label29: TLabel;
    Label30: TLabel;
    cxGridDBTableView1CODCOLIGADA: TcxGridDBColumn;
    cxGridDBTableView1IDMOV: TcxGridDBColumn;
    cxGridDBTableView1NSEQITMMOV: TcxGridDBColumn;
    cxGridDBTableView1ID: TcxGridDBColumn;
    cxGridDBTableView1CODCOLPRD: TcxGridDBColumn;
    cxGridDBTableView1IDPRD: TcxGridDBColumn;
    cxGridDBTableView1VALOR: TcxGridDBColumn;
    cxGridDBTableView1QTDE: TcxGridDBColumn;
    cxGridDBTableView1VALORORIGINAL: TcxGridDBColumn;
    cxGridDBTableView1IDORIGEM: TcxGridDBColumn;
    cxGridDBTableView1IDPEDIDO: TcxGridDBColumn;
    cxGridDBTableView1NOMEFANTASIA: TcxGridDBColumn;
    cxGridDBTableView1TOTALITEM: TcxGridDBColumn;
    popItens: TPopupMenu;
    NovoItem1: TMenuItem;
    ExcluirItem1: TMenuItem;
    EditarItem1: TMenuItem;
    N1: TMenuItem;
    SelecionarItem1: TMenuItem;
    N2: TMenuItem;
    ImportarEstrutura1: TMenuItem;
    DefinirEstruturacomoPadro1: TMenuItem;
    cxDBTextEdit3: TcxDBTextEdit;
    cxDBTextEdit1: TcxDBTextEdit;
    Label26: TLabel;
    cxTextEdit2: TcxTextEdit;
    cxDBTextEdit2: TcxDBTextEdit;
    cxGrid3: TcxGrid;
    cxGridDBTableView3: TcxGridDBTableView;
    cxGridDBTableView3descricao: TcxGridDBColumn;
    cxGridDBTableView3valor: TcxGridDBColumn;
    cxGridDBTableView3qtde: TcxGridDBColumn;
    cxGridDBTableView3TOTAL: TcxGridDBColumn;
    cxGridLevel3: TcxGridLevel;
    Label27: TLabel;
    Panel4: TPanel;
    Panel7: TPanel;
    Label31: TLabel;
    Label32: TLabel;
    Label37: TLabel;
    Label38: TLabel;
    cxDBTextEdit4: TcxDBTextEdit;
    cxTextEdit1: TcxTextEdit;
    cxDBTextEdit6: TcxDBTextEdit;
    Panel8: TPanel;
    DBMemo1: TDBMemo;
    Label36: TLabel;
    Label41: TLabel;
    DBMemo2: TDBMemo;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure dbe_CODIGOAUXILIARExit(Sender: TObject);
    procedure btnAdicionarClick(Sender: TObject);
    procedure dbSelecaoClick(Sender: TObject);
    procedure dbVlTotalChange(Sender: TObject);
    procedure btnMensagemClick(Sender: TObject);
    procedure tbsAcessShow(Sender: TObject);
    procedure SelecionarItem1Click(Sender: TObject);
    procedure ImportarEstrutura1Click(Sender: TObject);
    procedure DefinirEstruturacomoPadro1Click(Sender: TObject);
    procedure NovoItem1Click(Sender: TObject);
    procedure EditarItem1Click(Sender: TObject);
    procedure ExcluirItem1Click(Sender: TObject);
    procedure popItensPopup(Sender: TObject);
    procedure cxDBTextEdit3PropertiesChange(Sender: TObject);
    procedure chkValorManualClick(Sender: TObject);
    procedure cxDBTextEdit4PropertiesChange(Sender: TObject);
    procedure tsBarramentoShow(Sender: TObject);
    procedure dbSelecaoChange(Sender: TObject);
    procedure dbSelecaoExit(Sender: TObject);
    procedure cxDBTextEdit2Exit(Sender: TObject);
    procedure cxDBTextEdit6Exit(Sender: TObject);
    procedure dbDescontoExit(Sender: TObject);
    procedure chkValorManualExit(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure btnEditarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure VerificaOrcamentoRestrito;
  private
    { Private declarations }
    procedure CalculaTotaisAcessorios;
    procedure CalculaTotaisBarramentos;
    procedure ImportarEstrutura(exibir_msg_vazio, verificar_todos_componentes: boolean);

  public
    { Public declarations }
  //  EmMontagem, AlteradoPad, AlteradoExt :Boolean;
   // bBARRAMENTO, bAlteracao: Boolean;
    procedure pSetaDireitos; override;
    procedure pNovo; override;
    procedure pEditar; override;
    procedure pExcluir; override;
    procedure pRefresh; override;
    procedure pCancelar; override;
    function fValidaCampos: boolean; override;
    function pGravar: boolean; override;
    procedure BloqueiaCampos;
  end;

var
  frmCadItemPedido: TfrmCadItemPedido;

implementation

{$R *.dfm}

uses untFuncoes, untPrincipal, udmPrincipal, untCopiaPedido, udmPedido,
  untTelaGeralModalMensagem, untOutrosProdutos, untCadPedido, System.Variants,
  untCadItemSubPedido;

{ TfrmCadItemPedido }

procedure TfrmCadItemPedido.BloqueiaCampos;
begin
  DBMemo1.Enabled := dmPedido.cdsPedidoSTATUSENG.AsString <> 'Concluído';
  DBMemo2.Enabled := dmPedido.cdsPedidoSTATUSENG.AsString <> 'Concluído';
  NovoItem1.Enabled := dmPedido.cdsPedidoSTATUSENG.AsString <> 'Concluído';
  EditarItem1.Enabled := dmPedido.cdsPedidoSTATUSENG.AsString <> 'Concluído';
  ExcluirItem1.Enabled := dmPedido.cdsPedidoSTATUSENG.AsString <> 'Concluído';
  SelecionarItem1.Enabled := dmPedido.cdsPedidoSTATUSENG.AsString <> 'Concluído';
//  cxDBTextEdit2.Enabled := dmPedido.cdsPedidoSTATUSENG.AsString <> 'Concluído';
//  cxDBTextEdit6.Enabled := dmPedido.cdsPedidoSTATUSENG.AsString <> 'Concluído';
end;

procedure TfrmCadItemPedido.btnAdicionarClick(Sender: TObject);
begin
  if dmPedido.BloqueioEdicao then
  begin
    Application.MessageBox('Movimento em edição por outro usuário!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  inherited;
  PageControl2.TabIndex := 0;
  dbe_CODIGOAUXILIAR.SetFocus;
  chkValorManual.Checked := false;

  if not frmPrincipal.A061507.Enabled then
    dbSelecao.Enabled := chkValorManual.Checked;
end;

procedure TfrmCadItemPedido.btnEditarClick(Sender: TObject);
begin
  if dmPedido.BloqueioEdicao then
  begin
    Application.MessageBox('Movimento em edição por outro usuário!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  inherited;
end;

procedure TfrmCadItemPedido.btnExcluirClick(Sender: TObject);
begin
  if dmPedido.BloqueioEdicao then
  begin
    Application.MessageBox('Movimento em edição por outro usuário!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;
  inherited;
end;

procedure TfrmCadItemPedido.btnMensagemClick(Sender: TObject);
begin
  if dmPedido.BloqueioEdicao then
  begin
    Application.MessageBox('Movimento em edição por outro usuário!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  inherited;
  Application.CreateForm( TfrmTelaGeralModalMensagem, frmTelaGeralModalMensagem );
  frmTelaGeralModalMensagem.tipo := 2;
  frmTelaGeralModalMensagem.ShowModal;
end;

procedure TfrmCadItemPedido.dbDescontoExit(Sender: TObject);
begin
  if dmPedido.BloqueioEdicao then
  begin
    Application.MessageBox('Movimento em edição por outro usuário!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  inherited;
  if dmPedido.cdsItemPedido.State = dsBrowse then
    dmPedido.cdsItemPedido.Edit;

  dmPedido.CalculaDescontos;;
  dmPedido.CalculaTotalItem;
end;

procedure TfrmCadItemPedido.dbe_CODIGOAUXILIARExit(Sender: TObject);
//var item_alterado: boolean;
begin
  inherited;
 // item_alterado := dmPedido.cdsItemPedidoIDPRD.AsInteger <> 0;

  if TDBEdit(Sender).Modified then
  begin
    Pesquisa(dmPedido.cdsItemPedido, 'TPRD', 'IDPRD', ['CODIGOAUXILIAR','NOMEFANTASIA','DESCRICAO','CODIGOPRD', 'CODUND', 'CODGRUPO', 'CODSUBGRUPO','IDPRD', 'PESOLIQUIDO'],['CODIGOAUXILIAR', 'NOMEFANTASIA','DESCRICAO','NUMNOFABRIC','CODUNDCONTROLE','CODTB2FAT','CODTB3FAT', 'IDPRD', 'PESOLIQUIDO'],['Código Auxiliar','Nome Fantasia', 'Descrição', 'Código Fabricante', 'Unidade', 'Grupo', 'Sub-Grupo', 'ID', 'Peso'], ' AND COALESCE(INATIVO, 0) = 0 ', Sender, false, true);

    if (dmPedido.cdsItemPedidoIDPRD.AsInteger <> 0) then //and (MessageDlg('Aviso: EXISTEM ACESSÓRIOS E/OU BARRAMENTOS LANÇADOS. DESEJA MANTÊ-LOS?', mtConfirmation, [mbYes,mbNo], 0) = mrNo) then
      ImportarEstrutura(false, true);

    dmPedido.CalculaTotalGeral;
  end;

  dbe_CODIGOAUXILIAR.Modified := false;
  dbe_NOMEFANTASIA.Modified := false;
end;

procedure TfrmCadItemPedido.dbSelecaoChange(Sender: TObject);
begin
  inherited;
  dmPedido.CalculaTotalItem;
end;

procedure TfrmCadItemPedido.dbSelecaoClick(Sender: TObject);
begin
  inherited;
  with dmPrincipal.sqlAux2, dmPedido do
  begin
    Close;
    CommandText := ' SELECT ISNULL(PRECO1,0) PRECO1, ISNULL(PRECO2,0) PRECO2, ISNULL(PRECO3,0) PRECO3, ISNULL(PRECO4,0) PRECO4, ISNULL(PRECO5,0) PRECO5 FROM TPRD ' +
                   ' WHERE CODCOLIGADA = ' + IntToStr( fGetColigada ) +
                   '   AND IDPRD = ' + IntToStr( dmPedido.cdsItemPedidoIDPRD.AsInteger );
    Open;

    if dbSelecao.ItemIndex = 0 then
      cdsItemPedidoVALORUNITORIGINAL.AsFloat := FieldByName('PRECO1').AsFloat
    else if dbSelecao.ItemIndex = 1 then
      cdsItemPedidoVALORUNITORIGINAL.AsFloat := FieldByName('PRECO2').AsFloat
    else if dbSelecao.ItemIndex = 2 then
      cdsItemPedidoVALORUNITORIGINAL.AsFloat := FieldByName('PRECO3').AsFloat
    else if dbSelecao.ItemIndex = 3 then
      cdsItemPedidoVALORUNITORIGINAL.AsFloat := FieldByName('PRECO4').AsFloat
    else if dbSelecao.ItemIndex = 4 then
      cdsItemPedidoVALORUNITORIGINAL.AsFloat := FieldByName('PRECO5').AsFloat;

    dmPedido.CalculaTotalItem;
  end;
end;

procedure TfrmCadItemPedido.dbSelecaoExit(Sender: TObject);
begin
  inherited;
  dmPedido.CalculaTotalItem;
end;

procedure TfrmCadItemPedido.dbVlTotalChange(Sender: TObject);
begin
  inherited;
  with dmPedido do
  begin
    if cdsBarramentos.State in [dsInsert, dsEdit] then
    begin
      if (cdsPedidoDESCONTO.Value > 0) then
        txtVlrTotalDesc.Text := FormatFloat('###,###,##0.00', cdsItemPedidoVALORTOTAL.AsFloat * (cdsPedidoDESCONTO.AsFloat / 100))
      else
        txtVlrTotalDesc.Text := FormatFloat('###,###,##0.00', cdsItemPedidoVALORTOTAL.AsFloat);
    end
    else
      txtVlrTotalDesc.Text := FormatFloat('###,###,##0.00', cdsItemPedidoVALORTOTAL.AsFloat);
  end;
end;

procedure TfrmCadItemPedido.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  if frmCadItemPedido <> nil then
    frmCadItemPedido := nil;
end;

procedure TfrmCadItemPedido.FormCreate(Sender: TObject);
begin
  inherited;
  PageControl2.TabIndex := 0;
  cdsPad := dmPedido.cdsItemPedido;
end;

procedure TfrmCadItemPedido.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if (key=#13) and (not DBMemo1.Focused) then
  begin
    SelectNext(ActiveControl, true, true);
    key:=#0;
  end;
end;

procedure TfrmCadItemPedido.FormShow(Sender: TObject);
var sSql: string;
begin
  inherited;
  pRegistros;

  gbCampos.Enabled :=  (dmPedido.cdsPedidoINTEGRADO.Value = 'N') and (dmPedido.cdsPedidoSTATUSENG.Value <> 'Concluído') ;
  btnAdicionar.Enabled :=  (dmPedido.cdsPedidoINTEGRADO.Value = 'N') and (dmPedido.cdsPedidoSTATUSENG.Value <> 'Concluído') ;
  btnEditar.Enabled :=  (dmPedido.cdsPedidoINTEGRADO.Value = 'N') and (dmPedido.cdsPedidoSTATUSENG.Value <> 'Concluído') ;
  btnExcluir.Enabled :=  (dmPedido.cdsPedidoINTEGRADO.Value = 'N') and (dmPedido.cdsPedidoSTATUSENG.Value <> 'Concluído') ;

  cxGridDBTableView1QTDE.Options.Editing := (dmPedido.cdsPedidoINTEGRADO.Value = 'N') and (dmPedido.cdsPedidoSTATUSENG.Value <> 'Concluído') ;
  cxGridDBTableView3qtde.Options.Editing := (dmPedido.cdsPedidoINTEGRADO.Value = 'N') and (dmPedido.cdsPedidoSTATUSENG.Value <> 'Concluído') ;

  if not ((dmPedido.cdsPedidoINTEGRADO.Value = 'N') and (dmPedido.cdsPedidoSTATUSENG.Value <> 'Concluído')) then
  begin
    cxGrid1.PopupMenu := nil;
    cxGrid3.PopupMenu := nil;
  end;

  if dmPedido.cdsPedidoSTATUS.AsString = 'Pedido de Venda' then
  begin
    with dmPrincipal do
    begin
      sqlAux2.Close;
      sSql := 'SELECT Z.ENVIADO ' +
        ' FROM CRMMOVIMENTO (NOLOCK) ' +
        '	INNER JOIN CRMITEMMOVIMENTO Z (NOLOCK) ON Z.CODCOLIGADA = CRMMOVIMENTO.CODCOLIGADA AND Z.IDMOV = CRMMOVIMENTO.IDMOV AND Z.NSEQITEM = ' + dmPedido.cdsItemPedidoNSEQITEM.AsString +
        'WHERE CRMMOVIMENTO.CODCOLIGADA = ' + dmPedido.cdsPedidoCODCOLIGADA.AsString + ' AND NUMEROMOV LIKE ' + quotedStr(dmPedido.cdsPedidoNUMEROMOV.AsString + '%') +
        '  AND STATUS = ''Engenharia''';
      sqlAux2.CommandText := sSql;
      sqlAux2.Open;

      if sqlAux2.FieldByName('ENVIADO').AsInteger <> 0 then
        cxGrid2.PopupMenu := nil;
    end;
  end;

  if gbCampos.Enabled and dbe_CODIGOAUXILIAR.CanFocus then
    dbe_CODIGOAUXILIAR.SetFocus;

  if (dmPedido.cdsPedidoDESCONTO.Value > 0) then
  begin
    lblDesconto.Visible := true;
    lblDesconto.Caption := 'Desconto Geral de: ' + dmPedido.cdsPedidoDESCONTO.AsString + '%';
  end;

  if (dmPedido.cdsItemPedido.State = dsinsert) then
  begin
    chkValorManual.Checked := false;
    dmPedido.cdsItemPedidovalormanual.AsString := 'N';
  end;

  if not frmPrincipal.A061507.Enabled then
    dbSelecao.Enabled := chkValorManual.Checked;

  dmPedido.cdsExtraValor.DisplayFormat := '###,###,##0.00';
  dmPedido.cdsExtraValorOriginal.DisplayFormat := '###,###,##0.00';

  JvNetscapeSplitter3.InitiateAction;

  dbDesconto.Enabled := chkValorManual.Checked;

  BloqueiaCampos;

  VerificaOrcamentoRestrito;
end;

function TfrmCadItemPedido.fValidaCampos: boolean;
var
  erro: string;
begin
  result := true;
  erro := '';

  if dbe_NOMEFANTASIA.Text = ''  then
    erro := erro + 'Produto' + #13;
  //if dbDataEntrega.Date = 0   then
  //  erro := erro + 'Data Entrega' + #13;
  if dbQuantidade.Text = ''  then
    Erro := Erro + 'Quantidade' + #13;
  if dbPrecoUnitario.Text = '' then
    Erro := Erro + 'Preço Unitário' + #13;
  if dmPedido.cdsItemPedidoVALORTOTAL.AsFloat <= 0 then
    Erro := Erro + chr(10)+'Valor Total deve ser maior que zero.'+ #13;

  if Trim(Erro) <> '' then
  begin
    Application.MessageBox(PChar('Atenção, campos obrigatórios:' + #13 + #13 + Erro), 'CRMi', MB_ICONWARNING);
    result := false;
  end;
end;

procedure TfrmCadItemPedido.popItensPopup(Sender: TObject);
begin
  inherited;
  case AnsiIndexStr(popItens.PopupComponent.Name, ['cxGrid1', 'cxGrid2', 'cxGrid3']) of
    0: begin
      N2.Visible := true;
      ImportarEstrutura1.Visible := true;
      DefinirEstruturacomoPadro1.Visible := true;

      NovoItem1.Visible := false;
      EditarItem1.Visible := false;
    end;
    1: begin
      N2.Visible := false;
      ImportarEstrutura1.Visible := false;
      DefinirEstruturacomoPadro1.Visible := false;

      NovoItem1.Visible := true;
      EditarItem1.Visible := true;
    end;
    2: begin
      N2.Visible := false;
      ImportarEstrutura1.Visible := false;
      DefinirEstruturacomoPadro1.Visible := false;

      NovoItem1.Visible := false;
      EditarItem1.Visible := false;
    end;
  end;
end;

procedure TfrmCadItemPedido.NovoItem1Click(Sender: TObject);
var iTipo: Integer;
begin
  if dmPedido.BloqueioEdicao then
  begin
    Application.MessageBox('Movimento em edição por outro usuário!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  inherited;
  case AnsiIndexStr(popItens.PopupComponent.Name, ['cxGrid1', 'cxGrid2', 'cxGrid3']) of
    0: begin
      dmPedido.cdsCRMESTRUVENDAPRODUTOS.Append;
      iTipo := 0;
    end;
    1: begin
      dmPedido.cdsExtra.Append;
      iTipo := 1;
    end;
    2: begin
      dmPedido.cdsBarramentos.Append;
      iTipo := 2;
    end;
  end;

  frmCadItemSubPedido := TfrmCadItemSubPedido.Create(Application, iTipo);
  frmCadItemSubPedido.ShowModal;
  frmCadItemSubPedido := nil;
end;

procedure TfrmCadItemPedido.EditarItem1Click(Sender: TObject);
var iTipo: Integer;
begin
  if dmPedido.BloqueioEdicao then
  begin
    Application.MessageBox('Movimento em edição por outro usuário!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  inherited;
  case AnsiIndexStr(popItens.PopupComponent.Name, ['cxGrid1', 'cxGrid2', 'cxGrid3'])  of
    0: begin
      dmPedido.cdsCRMESTRUVENDAPRODUTOS.Edit;
      iTipo := 0;
    end;
    1: begin
      dmPedido.cdsExtra.Edit;
      iTipo := 1;
    end;
    2: begin
      dmPedido.cdsBarramentos.Edit;
      iTipo := 2;
    end;
  end;

  frmCadItemSubPedido := TfrmCadItemSubPedido.Create(Application, iTipo);
  frmCadItemSubPedido.ShowModal;
  frmCadItemSubPedido := nil;

  if dmPedido.cdsItemPedido.State = dsBrowse then
    dmPedido.cdsItemPedido.Edit;
  dmPedido.CalculaTotalItem;
end;

procedure TfrmCadItemPedido.ExcluirItem1Click(Sender: TObject);
begin
  if dmPedido.BloqueioEdicao then
  begin
    Application.MessageBox('Movimento em edição por outro usuário!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  inherited;
  if dmPedido.cdsItemPedido.State = dsBrowse then
    dmPedido.cdsItemPedido.Edit;

  case AnsiIndexStr(popItens.PopupComponent.Name, ['cxGrid1', 'cxGrid2', 'cxGrid3'])  of
    0: begin
      dmPedido.cdsCRMESTRUVENDAPRODUTOS.Delete;
    end;
    1: begin
      dmPedido.cdsExtra.Delete;
    end;
    2: begin
      dmPedido.cdsBarramentos.Delete;
    end;
  end;
end;

procedure TfrmCadItemPedido.SelecionarItem1Click(Sender: TObject);
var iTipo: Integer;
begin
  if dmPedido.BloqueioEdicao then
  begin
    Application.MessageBox('Movimento em edição por outro usuário!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  inherited;
  case AnsiIndexStr(popItens.PopupComponent.Name, ['cxGrid1', 'cxGrid2', 'cxGrid3'])  of
    0: begin
      iTipo := 0;
    end;
    1: begin
      iTipo := 1;
    end;
    2: begin
      iTipo := 2;
    end;
  end;

  frmOutrosProdutos := TfrmOutrosProdutos.Create(Application, iTipo);
  frmOutrosProdutos.ShowModal;
  frmOutrosProdutos := nil;
end;

procedure TfrmCadItemPedido.ImportarEstrutura(exibir_msg_vazio, verificar_todos_componentes: boolean);
begin
  with dmPedido do
  begin
    if verificar_todos_componentes then
    begin
      if (((cdsCRMESTRUVENDAPRODUTOS.RecordCount > 0) or (cdsExtra.RecordCount > 0) or (cdsBarramentos.RecordCount > 0)) and (MessageDlg('Aviso: EXISTEM ACESSÓRIOS E/OU BARRAMENTOS LANÇADOS. DESEJA MANTÊ-LOS?', mtConfirmation, [mbYes,mbNo], 0) = mrNo)) then
      begin
        cdsCRMESTRUVENDAPRODUTOS.First;
        while cdsCRMESTRUVENDAPRODUTOS.RecordCount > 0 do
        begin
          cdsCRMESTRUVENDAPRODUTOS.Delete;
          cdsCRMESTRUVENDAPRODUTOS.Next;
        end;

        cdsExtra.First;
        while cdsExtra.RecordCount > 0 do
        begin
          cdsExtra.Delete;
          cdsExtra.Next;
        end;

        cdsBarramentos.First;
        while cdsBarramentos.RecordCount > 0 do
        begin
          cdsBarramentos.Delete;
          cdsBarramentos.Next;
        end;
      end;
    end;

    qryPrdAcessorios.Close;
    qryPrdAcessorios.ParamByName('CODCOLIGADA').AsInteger := fGetColigada;
    qryPrdAcessorios.ParamByName('IDPRD').AsInteger := dmPedido.cdsItemPedidoIDPRD.AsInteger;
    qryPrdAcessorios.Open;

    if not dmPedido.qryPrdAcessorios.IsEmpty then
    begin
      while not dmPedido.qryPrdAcessorios.Eof do
      begin
        dmPedido.cdsCRMESTRUVENDAPRODUTOS.Append;
        dmPedido.cdsCRMESTRUVENDAPRODUTOSCODCOLPRD.AsInteger := dmPedido.qryPrdAcessoriosCODCOLPRD.AsInteger;
        dmPedido.cdsCRMESTRUVENDAPRODUTOSIDPRD.AsInteger := dmPedido.qryPrdAcessoriosIDPRD.AsInteger;
        dmPedido.cdsCRMESTRUVENDAPRODUTOSNOMEFANTASIA.AsString := dmPedido.qryPrdAcessoriosDESCRICAO.AsString;
        dmPedido.cdsCRMESTRUVENDAPRODUTOSVALOR.AsFloat := dmPedido.qryPrdAcessoriosVALOR.AsFloat;
        dmPedido.cdsCRMESTRUVENDAPRODUTOSVALORORIGINAL.AsFloat := dmPedido.qryPrdAcessoriosVALOR.AsFloat;
        dmPedido.cdsCRMESTRUVENDAPRODUTOSQTDE.AsFloat := dmPedido.qryPrdAcessoriosQTDE.AsFloat;
        dmPedido.cdsCRMESTRUVENDAPRODUTOS.Post;
        dmPedido.qryPrdAcessorios.Next;
      end;
    end
    else if exibir_msg_vazio then
      Application.MessageBox('Não existe estrutura padrão para o produto selecionado!','CRMi', MB_ICONWARNING);
  end;
end;

procedure TfrmCadItemPedido.ImportarEstrutura1Click(Sender: TObject);
begin
  if dmPedido.BloqueioEdicao then
  begin
    Application.MessageBox('Movimento em edição por outro usuário!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  inherited;
  ImportarEstrutura(true, false);
end;

procedure TfrmCadItemPedido.DefinirEstruturacomoPadro1Click(Sender: TObject);
begin
  if dmPedido.BloqueioEdicao then
  begin
    Application.MessageBox('Movimento em edição por outro usuário!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  inherited;
  if dmPedido.cdsCRMESTRUVENDAPRODUTOS.RecordCount = 0 then
  begin
    ShowMessage('Náo existe uma estrutura definida!');
    exit;
  end;

  if MessageDlg('Aviso: DESEJA SALVAR ESSA COMPOSIÇÃO COMO PADRÃO?', mtConfirmation, [mbYes,mbNo], 0) = mrNo then
    exit;

  //primeiro limpamos a estutura atual do produto.
  with dmPrincipal.sqlAux1 do
  begin
    Close;
    CommandText := ' DELETE FROM CRMESTRUVENDA '+
                   ' WHERE CODCOLIGADA ='+ IntToStr(fGetColigada) +
                   ' AND IDPRD ='+ dmPedido.cdsItemPedidoIDPRD.AsString ;
    ExecSQL;

    //depois inserimos a estrutura criada.
    dmPedido.cdsCRMESTRUVENDAPRODUTOS.First;
    while not dmPedido.cdsCRMESTRUVENDAPRODUTOS.Eof do
    begin
      Close;
      CommandText := ' INSERT INTO CRMESTRUVENDA (ID,             '+
                     '                            IDPRD,          '+
                     '                            CODCOLIGADA,    '+
                     '                            VALOR,          '+
                     '                            QTDE,           '+
                     '                            CODCOLPRD,      '+
                     '                            IDPRDVINCULADO) '+
                     ' VALUES ( '+ IntToStr(GeraCodigo( 'IDEstruVenda', 'C' )) +
                     ', '+ dmPedido.cdsItemPedidoIDPRD.AsString                +
                     ', '+ IntToStr(fGetColigada)                              +
                     ', '+ StringReplace( StringReplace(dmPedido.cdsCRMESTRUVENDAPRODUTOSVALORORIGINAL.AsString, '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase])                  +
                     ', '+ StringReplace( StringReplace(dmPedido.cdsCRMESTRUVENDAPRODUTOSQTDE.AsString, '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase])                  +
                     ', '+ IntToStr(fGetColigada)                              +
                     ', '+ dmPedido.cdsCRMESTRUVENDAPRODUTOSIDPRD.AsString     +
                     ')';
      ExecSQL;
      dmPedido.cdsCRMESTRUVENDAPRODUTOS.Next;
    end;
  end;

  ShowMessage('Estrutura salva com sucesso!');
end;

procedure TfrmCadItemPedido.pCancelar;
begin
  inherited;
  with dmPedido do
  begin
    cdsExtra.Cancel;
    cdsExtra.RevertRecord;

    cdsCRMESTRUVENDAPRODUTOS.Cancel;
    cdsCRMESTRUVENDAPRODUTOS.RevertRecord;

    cdsBarramentos.Cancel;
    cdsBarramentos.RevertRecord;

    cdsItemPedido.Cancel;
    cdsItemPedido.RevertRecord;
  end;
end;

procedure TfrmCadItemPedido.pEditar;
begin
  if dmPedido.BloqueioEdicao then
  begin
    Application.MessageBox('Movimento em edição por outro usuário!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  inherited;
  dmPedido.cdsItemPedido.Edit;
end;

procedure TfrmCadItemPedido.pExcluir;
begin
  inherited;
  with dmPedido.cdsItemPedido do
    Delete;
end;

function TfrmCadItemPedido.pGravar: boolean;
begin
  result := false;
  with dmPedido do
  begin
    if cdsExtra.State <> dsBrowse then
      cdsExtra.Post;
    if cdsCRMESTRUVENDAPRODUTOS.State <> dsBrowse then
      cdsCRMESTRUVENDAPRODUTOS.Post;
    if cdsBarramentos.State <> dsBrowse then
      cdsBarramentos.Post;

    if cdsItemPedido.State <> dsBrowse then
      cdsItemPedido.Post;
  end;
  result := true;
end;

procedure TfrmCadItemPedido.pNovo;
begin
  inherited;
  dmPedido.cdsItemPedido.Append;
end;

procedure TfrmCadItemPedido.pRefresh;
begin
end;

procedure TfrmCadItemPedido.pSetaDireitos;
var
  bstatus :Boolean;
begin
  inherited;
  bStatus := (dmPedido.cdsPedidoSTATUS.AsString = 'Engenharia') or
             (dmPedido.cdsPedidoSTATUS.AsString = 'Planejamento') or
             (dmPedido.cdsPedidoSTATUS.AsString = 'Expedição');

  btnAdicionar.Enabled := frmPrincipal.A060401.Enabled and not(bStatus);
  btnConfirmar.Enabled := frmPrincipal.A060402.Enabled;
  btnEditar.Enabled := frmPrincipal.A060403.Enabled and not(bStatus);
  dmPedido.dtsPedido.AutoEdit := frmPrincipal.A060403.Enabled and not(bStatus);
  btnExcluir.Enabled := frmPrincipal.A060404.Enabled and not(bStatus);
  btnAtualizar.Enabled := frmPrincipal.A060405.Enabled;
end;

procedure TfrmCadItemPedido.CalculaTotaisAcessorios;
var valor: double;
begin
  valor := dmPedido.CalculaTotaisAcessorios;
  cxTextEdit2.Text := FormatFloat('R$ ###,###,##0.00', valor);

  //if dmPedido.cdsItemPedido.State = dsBrowse then
  //  dmPedido.cdsItemPedido.Edit;
  //dmPedido.CalculaTotalItem;
end;

procedure TfrmCadItemPedido.CalculaTotaisBarramentos;
var valor: double;
begin
  valor := dmPedido.CalculaTotaisBarramentos;
  cxTextEdit1.Text := FormatFloat('R$ ###,###,##0.00', valor);

  //if dmPedido.cdsItemPedido.State = dsBrowse then
  //  dmPedido.cdsItemPedido.Edit;
  //dmPedido.CalculaTotalItem;
end;

procedure TfrmCadItemPedido.chkValorManualClick(Sender: TObject);
begin
  inherited;
  if not frmPrincipal.A061507.Enabled then
    dbSelecao.Enabled := chkValorManual.Checked;

  dbDesconto.Enabled := chkValorManual.Checked;

  if not chkValorManual.Checked then
    if dmPedido.cdsItemPedido.State <> dsBrowse then
      dmPedido.cdsItemPedidoPERCENTUALDESCONTO.AsFloat := 0;

//  dmPedido.CalculaTotalItem;
end;

procedure TfrmCadItemPedido.chkValorManualExit(Sender: TObject);
begin
  inherited;
  cxDBTextEdit2Exit(Nil);
end;

procedure TfrmCadItemPedido.cxDBTextEdit2Exit(Sender: TObject);
begin
  if dmPedido.BloqueioEdicao then
  begin
    Application.MessageBox('Movimento em edição por outro usuário!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  inherited;
  if dmPedido.cdsItemPedido.State = dsBrowse then
    dmPedido.cdsItemPedido.Edit;

  dmPedido.CalculaTotalItem;
end;

procedure TfrmCadItemPedido.cxDBTextEdit3PropertiesChange(Sender: TObject);
begin
  inherited;
  CalculaTotaisAcessorios;
end;

procedure TfrmCadItemPedido.tbsAcessShow(Sender: TObject);
begin
  inherited;
  CalculaTotaisAcessorios;
end;

procedure TfrmCadItemPedido.tsBarramentoShow(Sender: TObject);
begin
  inherited;
  CalculaTotaisBarramentos;
end;

procedure TfrmCadItemPedido.VerificaOrcamentoRestrito;
begin
  if frmCadPedido.IsOrcamento then
  begin
    if frmPrincipal.A061507.Enabled then
    begin
      dbe_CODIGOAUXILIAR.Enabled := False;
      dbe_NOMEFANTASIA.Enabled := False;
      dbe_CODUNDCONTROLE.Enabled := False;
      dbDescricao.Enabled := False;
      dbQuantidade.Enabled := False;
      chkValorManual.Enabled := False;
      dbSelecao.Enabled := False;
      dbPrecoUnitario.Enabled := False;
      dbVlTotal.Enabled := False;
      DBEdit1.Enabled := False;
      dbDesconto.Enabled := True;
      dbDataEntrega.Enabled := False;
      dbDesenho.Enabled := False;
      dbMedida.Enabled := False;
  //    dbValorDesconto.Enabled := False;
      dbValorQuilo.Enabled := False;
  //    txtVlrTotalDesc.Enabled := False;

      cxDBTextEdit3.Enabled := False;
      cxDBTextEdit1.Enabled := False;
  //    cxDBTextEdit2.Enabled := False;
      cxDBTextEdit4.Enabled := False;
  //    cxDBTextEdit6.Enabled := False;

      Panel3.Enabled := False;
      Panel6.Enabled := False;
      cxGrid3.Enabled := False;

      btnMensagem.Enabled := False;
    end;
  end
  else
  begin
    if frmPrincipal.A060426.Enabled then
    begin
      dbe_CODIGOAUXILIAR.Enabled := False;
      dbe_NOMEFANTASIA.Enabled := False;
      dbe_CODUNDCONTROLE.Enabled := False;
      dbDescricao.Enabled := False;
      dbQuantidade.Enabled := False;
      chkValorManual.Enabled := False;
      dbSelecao.Enabled := False;
      dbPrecoUnitario.Enabled := False;
      dbVlTotal.Enabled := False;
      DBEdit1.Enabled := False;
      dbDesconto.Enabled := True;
      dbDataEntrega.Enabled := False;
      dbDesenho.Enabled := False;
      dbMedida.Enabled := False;
  //    dbValorDesconto.Enabled := False;
      dbValorQuilo.Enabled := False;
  //    txtVlrTotalDesc.Enabled := False;

      cxDBTextEdit3.Enabled := False;
      cxDBTextEdit1.Enabled := False;
  //    cxDBTextEdit2.Enabled := False;
      cxDBTextEdit4.Enabled := False;
  //    cxDBTextEdit6.Enabled := False;

      Panel3.Enabled := False;
      Panel6.Enabled := False;
      cxGrid3.Enabled := False;

      btnMensagem.Enabled := False;
    end;
  end;
end;

procedure TfrmCadItemPedido.cxDBTextEdit4PropertiesChange(Sender: TObject);
begin
  inherited;
  CalculaTotaisBarramentos;
end;

procedure TfrmCadItemPedido.cxDBTextEdit6Exit(Sender: TObject);
begin
  if dmPedido.BloqueioEdicao then
  begin
    Application.MessageBox('Movimento em edição por outro usuário!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  inherited;
  if dmPedido.cdsItemPedido.State = dsBrowse then
    dmPedido.cdsItemPedido.Edit;

  dmPedido.CalculaTotalItem;
end;

end.




{procedure TfrmCadItemPedido.pGravaTabelas;
var
  txt, lst : string;
  id :integer;
begin
  with dmPedido do
  begin
    /////////////////////
    //   P A D R Ã O   //
    /////////////////////
    if AlteradoPad then
    begin
      tblPadrao.DisableControls;
      tblPadrao.First;
      while not(tblPadrao.Eof) do
      begin
        txt := '';
        if (tblPadraoID.AsInteger > 0) then
        begin
          if (tblPadraoMarcado.AsString = '0') then//delete
            txt := 'delete from crmPedItemAcess '+
                    'where codcoligada = '+cdsPedidoCODCOLIGADA.AsString+' '+
                      'and idmov = '+cdsItemPedidoIDMOV.AsString+' '+
                      'and nseqitem = '+cdsItemPedidoNSEQITEM.AsString+' '+
                      'and id = '+tblPadraoID.AsString+' '
          else//Update
            txt := 'update crmPedItemAcess '+
                      'set valor = '+StringReplace(tblPadraoValor.AsString,',','.', [rfReplaceAll,rfIgnoreCase])+', '+
                          'valorOriginal = '+StringReplace(tblPadraoValorOriginal.AsString,',','.', [rfReplaceAll,rfIgnoreCase])+', '+
                          'qtde = '+StringReplace(tblPadraoqtde.AsString,',','.', [rfReplaceAll,rfIgnoreCase])+' '+
                    'where codcoligada = '+cdsPedidoCODCOLIGADA.AsString+' '+
                      'and idmov = '+cdsItemPedidoIDMOV.AsString+' '+
                      'and nseqitem = '+cdsItemPedidoNSEQITEM.AsString+' '+
                      'and id = '+tblPadraoID.AsString+' ';
        end
        else if (tblPadraoMarcado.AsString = '1') then //Insert
        begin
          id := GeraCodigo('IDPedI_EV', 'C');

          txt := 'insert into crmPedItemAcess(id, '+
                                             'id_crmEstruVenda, '+
                                             'valor, '+
                                             'valororiginal, '+
                                             'qtde, '+
                                             'codcoligada, '+
                                             'idmov, '+
                                             'nseqitem) '+
                                     'values('+inttostr(id)+', '+
                                              tblPadraoid_crmEstruVenda.AsString+', '+
                                              StringReplace(tblPadraoValor.AsString,',','.', [rfReplaceAll,rfIgnoreCase])+', '+
                                              StringReplace(tblPadraoValorOriginal.AsString,',','.', [rfReplaceAll,rfIgnoreCase])+', '+
                                              StringReplace(tblPadraoqtde.AsString,',','.', [rfReplaceAll,rfIgnoreCase])+', '+
                                              cdsPedidoCODCOLIGADA.AsString+', '+
                                              cdsItemPedidoIDMOV.AsString+', '+
                                              cdsItemPedidoNSEQITEM.AsString+') ';
        end;

        if (txt <> '') then
          pExec(txt);

        tblPadrao.Next;
      end;
      tblPadrao.First;
      tblPadrao.EnableControls;
    end;

    /////////////////////
    //   E X T R A S   //
    /////////////////////
    {if AlteradoExt then
    begin
      lst := '';
      tblExtra.DisableControls;
      tblExtra.First;
      while not(tblExtra.Eof) do
      begin
        if (tblExtraID.AsInteger > 0) then//Update
        begin
          txt := 'update crmPedItemAcess2 '+
                    'set descricao = '''+tblExtraDescricao.AsString+''', '+
                        'valor = '+StringReplace(tblExtraValor.AsString,',','.', [rfReplaceAll,rfIgnoreCase])+', '+
                        'valorOriginal = '+StringReplace(tblExtraValorOriginal.AsString,',','.', [rfReplaceAll,rfIgnoreCase])+', '+
                        'qtde = '+StringReplace(tblExtraqtde.AsString,',','.', [rfReplaceAll,rfIgnoreCase])+' '+
                  'where id = '+tblExtraID.AsString+' ';
          lst := lst + tblExtraID.AsString+', ';
        end
        else //insert
        begin
          id := GeraCodigo('IDPedI_EV2', 'C');
          lst := lst + IntToStr(id)+', ';

          txt := 'insert into crmPedItemAcess2(id, '+
                                              'codcoligada, '+
                                              'idmov, '+
                                              'nseqitem, '+
                                              'descricao, '+
                                              'valor, '+
                                              'valororiginal, '+
                                              'qtde ) '+
                                      'values('+inttostr(id)+', '+
                                               cdsPedidoCODCOLIGADA.AsString+', '+
                                               cdsItemPedidoIDMOV.AsString+', '+
                                               cdsItemPedidoNSEQITEM.AsString+', '''+
                                               tblExtraDescricao.AsString+''', '+
                                               StringReplace(tblExtraValor.AsString,',','.', [rfReplaceAll,rfIgnoreCase])+', '+
                                               StringReplace(tblExtraValorOriginal.AsString,',','.', [rfReplaceAll,rfIgnoreCase])+', '+
                                               StringReplace(tblExtraqtde.AsString,',','.', [rfReplaceAll,rfIgnoreCase])+') ';
        end;

        if (txt <> '') then
          pExec(txt);

        tblExtra.Next;
      end;
      tblExtra.First;
      tblExtra.EnableControls;
      //Remove apagados
      if (lst <> '') then
      begin
        lst := copy(lst,1,length(lst)-2);
        txt := 'delete from crmPedItemAcess2 '+
                'where codcoligada = '+cdsPedidoCODCOLIGADA.AsString+' '+
                  'and idmov = '+cdsItemPedidoIDMOV.AsString+' '+
                  'and nseqitem = '+cdsItemPedidoNSEQITEM.AsString+' '+
                  'and id not in('+lst+') ';
        pExec(txt);
      end;

    end;}
 // end;
//end;
