unit untCadOrcamento;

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
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxSkinOffice2013White, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinXmas2008Blue, cxStyles, dxSkinscxPCPainter, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxNavigator, Data.DB, cxDBData, cxDropDownEdit,
  cxCheckBox, JvToolEdit, JvCombobox, JvExExtCtrls, JvNetscapeSplitter,
  cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxClasses, cxGridCustomView, cxGrid, cxTextEdit, cxMaskEdit, cxSpinEdit,
  cxTimeEdit, cxDBEdit, Vcl.DBCtrls, JvExStdCtrls, JvDBCombobox, JvExMask,
  JvDBControls, Vcl.Mask, Vcl.Menus, cxGroupBox, cxRadioGroup;

type
  TfrmCadOrcamento = class(TfrmBaseCad)
    PageControl2: TPageControl;
    tsIdentificacao: TTabSheet;
    pMovimento: TPanel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    Label17: TLabel;
    Label18: TLabel;
    Label19: TLabel;
    lblMotivo: TLabel;
    Label21: TLabel;
    Label22: TLabel;
    Label24: TLabel;
    Label25: TLabel;
    Label20: TLabel;
    Label45: TLabel;
    dbIdentificador: TDBEdit;
    dbDataEmissao: TJvDBDateEdit;
    dbDataEntrega: TJvDBDateEdit;
    dbStatus: TJvDBComboBox;
    dbPrazoEntrega: TDBEdit;
    dbPedidoCliente: TDBEdit;
    dbContato: TDBEdit;
    dbComissao: TDBEdit;
    GroupBox1: TGroupBox;
    Label23: TLabel;
    DBText1: TDBText;
    Label26: TLabel;
    DBText2: TDBText;
    Label27: TLabel;
    DBText3: TDBText;
    Label28: TLabel;
    DBText4: TDBText;
    dbDesconto: TDBEdit;
    dbproximocontato: TJvDBDateEdit;
    dbe_IDTIPOPEDIDO: TDBEdit;
    dbeTipoPedido_DESCRICAO: TDBEdit;
    dbe_IDMOTIVO: TDBEdit;
    dbeMotivo_DESCRICAO: TDBEdit;
    dbe_CODFILIAL: TDBEdit;
    dbeFilial_NOMEFANTASIA: TDBEdit;
    dbe_CODLOC: TDBEdit;
    dbeLocal_NOME: TDBEdit;
    dbe_CODCFO: TDBEdit;
    dbeCliente_NOME: TDBEdit;
    dbe_CGCCFO: TDBEdit;
    dbe_CODNAT: TDBEdit;
    dbeNatureza_NOME: TDBEdit;
    dbe_CODCPG: TDBEdit;
    dbeCPG_NOME: TDBEdit;
    dbe_CODRPR: TDBEdit;
    dbeRPR_NOME: TDBEdit;
    dbe_IDREVISAOORCAMENTO: TDBEdit;
    dbeRevisao_DESCRICAO: TDBEdit;
    dbe_CODTMV: TDBEdit;
    dbeMov_NOME: TDBEdit;
    btnIntegracao: TJvXPButton;
    btnComentario: TJvXPButton;
    btnFollowUp: TJvXPButton;
    dbe_SERIE: TDBEdit;
    DBEdit1: TDBEdit;
    DBEdit2: TDBEdit;
    tsFrete: TTabSheet;
    Label31: TLabel;
    Label41: TLabel;
    Label42: TLabel;
    Label43: TLabel;
    Label44: TLabel;
    rgFrete: TDBRadioGroup;
    dbe_CODTRA: TDBEdit;
    dbeTransp_NOME: TDBEdit;
    dbembalagem: TDBEdit;
    dbpesoliquido: TDBEdit;
    dbvolume: TDBEdit;
    dbpesobruto: TDBEdit;
    tsObs: TTabSheet;
    pObs: TPanel;
    Panel3: TPanel;
    Label36: TLabel;
    btnMensagem1: TJvXPButton;
    Panel4: TPanel;
    dbOBS: TDBMemo;
    dbObservacoes: TDBMemo;
    Panel7: TPanel;
    Label37: TLabel;
    btnMensagem3: TJvXPButton;
    JvNetscapeSplitter1: TJvNetscapeSplitter;
    pgMOV: TPageControl;
    tsProdutos: TTabSheet;
    JvNetscapeSplitter2: TJvNetscapeSplitter;
    pSpBotoes: TPanel;
    btEditarItem: TJvXPButton;
    btExcluirItem: TJvXPButton;
    btInserirItem: TJvXPButton;
    Panel8: TPanel;
    JvLabel1: TJvLabel;
    btnSalvarGridItem: TJvXPButton;
    btnCarregarGridItem: TJvXPButton;
    btnGridPadraoItem: TJvXPButton;
    btnColunasItem: TJvXPButton;
    btnRecalculo: TJvXPButton;
    Panel6: TPanel;
    Label32: TLabel;
    Label33: TLabel;
    Label34: TLabel;
    Label35: TLabel;
    dbValorBruto: TDBEdit;
    dbValorLiquido: TDBEdit;
    dbValorIPI: TDBEdit;
    dbValorST: TDBEdit;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1DBTableView1CODCOLIGADA: TcxGridDBColumn;
    cxGrid1DBTableView1IDMOV: TcxGridDBColumn;
    cxGrid1DBTableView1NSEQITEM: TcxGridDBColumn;
    cxGrid1DBTableView1IDPRD: TcxGridDBColumn;
    cxGrid1DBTableView1CODUND: TcxGridDBColumn;
    cxGrid1DBTableView1DESCRICAO: TcxGridDBColumn;
    cxGrid1DBTableView1QUANTIDADE: TcxGridDBColumn;
    cxGrid1DBTableView1SELECAOPRECO: TcxGridDBColumn;
    cxGrid1DBTableView1VALORUNITARIO: TcxGridDBColumn;
    cxGrid1DBTableView1VALORTOTAL: TcxGridDBColumn;
    cxGrid1DBTableView1DATAENTREGA: TcxGridDBColumn;
    cxGrid1DBTableView1PERCENTUALDESCONTO: TcxGridDBColumn;
    cxGrid1DBTableView1VALORDESCONTO: TcxGridDBColumn;
    cxGrid1DBTableView1DESENHO: TcxGridDBColumn;
    cxGrid1DBTableView1HISTORICO: TcxGridDBColumn;
    cxGrid1DBTableView1BASEICMS: TcxGridDBColumn;
    cxGrid1DBTableView1ALIQUOTAICMS: TcxGridDBColumn;
    cxGrid1DBTableView1VALORICMS: TcxGridDBColumn;
    cxGrid1DBTableView1BASEIPI: TcxGridDBColumn;
    cxGrid1DBTableView1ALIQUOTAIPI: TcxGridDBColumn;
    cxGrid1DBTableView1VALORIPI: TcxGridDBColumn;
    cxGrid1DBTableView1BASEST: TcxGridDBColumn;
    cxGrid1DBTableView1ALIQUOTAST: TcxGridDBColumn;
    cxGrid1DBTableView1VALORST: TcxGridDBColumn;
    cxGrid1DBTableView1CODGRUPO: TcxGridDBColumn;
    cxGrid1DBTableView1CODSUBGRUPO: TcxGridDBColumn;
    cxGrid1DBTableView1VALORQUILO: TcxGridDBColumn;
    cxGrid1DBTableView1VALORUNITORIGINAL: TcxGridDBColumn;
    cxGrid1DBTableView1MEDIDAS: TcxGridDBColumn;
    cxGrid1DBTableView1valormanual: TcxGridDBColumn;
    cxGrid1DBTableView1obsOPC: TcxGridDBColumn;
    cxGrid1DBTableView1obsDigitada: TcxGridDBColumn;
    cxGrid1DBTableView1PESOLIQUIDO: TcxGridDBColumn;
    cxGrid1DBTableView1CODIGOPRD: TcxGridDBColumn;
    cxGrid1DBTableView1NOMEFANTASIA: TcxGridDBColumn;
    cxGrid1DBTableView1CODIGOAUXILIAR: TcxGridDBColumn;
    cxGrid1DBTableView1DESCRICAOGRUPO: TcxGridDBColumn;
    cxGrid1DBTableView1DESCRICAOSUBGRUPO: TcxGridDBColumn;
    cxGrid1Level1: TcxGridLevel;
    tabFicha: TTabSheet;
    Panel13: TPanel;
    JvXPButton5: TJvXPButton;
    JvXPButton6: TJvXPButton;
    JvXPButton7: TJvXPButton;
    cxGrid9: TcxGrid;
    cxGridDBTableView6: TcxGridDBTableView;
    cxGridDBTableView6FICHA: TcxGridDBColumn;
    cxGridDBTableView6QTDE: TcxGridDBColumn;
    cxGridDBTableView6DESENHO: TcxGridDBColumn;
    cxGridDBTableView6CHAPA: TcxGridDBColumn;
    cxGridDBTableView6IDITEM: TcxGridDBColumn;
    cxGridLevel6: TcxGridLevel;
    btnConsProd: TJvXPButton;
    PopupMenu1: TPopupMenu;
    menucopiaritem: TMenuItem;
    tsPintura: TTabSheet;
    DBEdit6: TDBEdit;
    DBEdit8: TDBEdit;
    pnloculta: TPanel;
    DBEdit3: TDBEdit;
    pnloculta2: TPanel;
    cxDBCheckBox1: TcxDBCheckBox;
    DBEdit7: TDBEdit;
    cxDBRadioGroup2: TcxDBRadioGroup;
    DBEdit4: TDBEdit;
    cxDBRadioGroup1: TcxDBRadioGroup;
    cxDBRadioGroup3: TcxDBRadioGroup;
    cxGroupBox1: TcxGroupBox;
    dbradioAbrigado: TcxDBRadioGroup;
    dbradioTempo: TcxDBRadioGroup;
    dbradioTipo: TcxDBRadioGroup;
    cxGroupBox3: TcxGroupBox;
    dbcamadaencontrada1: TDBEdit;
    dbcamadaencontrada2: TDBEdit;
    cxDBRadioGroup5: TcxDBRadioGroup;
    cxDBRadioGroup4: TcxDBRadioGroup;
    procedure btEditarItemClick(Sender: TObject);
    procedure btExcluirItemClick(Sender: TObject);
    procedure btInserirItemClick(Sender: TObject);
    procedure btnAdicionarClick(Sender: TObject);
    procedure btnColunasItemClick(Sender: TObject);
    procedure btnSalvarGridItemClick(Sender: TObject);
    procedure btnCarregarGridItemClick(Sender: TObject);
    procedure btnGridPadraoItemClick(Sender: TObject);
    procedure btnConsProdClick(Sender: TObject);
    procedure btnComentarioClick(Sender: TObject);
    procedure btnFollowUpClick(Sender: TObject);
    procedure btnMensagem1Click(Sender: TObject);
    procedure btnMensagem3Click(Sender: TObject);
    procedure btnRecalculoClick(Sender: TObject);
    procedure menucopiaritemClick(Sender: TObject);
    procedure cxGrid1DBTableView1DblClick(Sender: TObject);
    procedure dbDataEntregaExit(Sender: TObject);
    procedure dbDescontoExit(Sender: TObject);
    procedure dbe_CODCFOExit(Sender: TObject);
    procedure dbe_CODNATExit(Sender: TObject);
    procedure dbe_CODCPGExit(Sender: TObject);
    procedure dbe_CODRPRExit(Sender: TObject);
    procedure dbe_IDREVISAOORCAMENTOExit(Sender: TObject);
    procedure dbe_CODTMVExit(Sender: TObject);
    procedure dbe_CODTRAExit(Sender: TObject);
    procedure dbe_IDMOTIVOExit(Sender: TObject);
    procedure dbe_IDTIPOPEDIDOExit(Sender: TObject);
    procedure dbe_SERIEKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbPrazoEntregaExit(Sender: TObject);
    procedure dbStatusClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormShow(Sender: TObject);
    procedure PopupMenu1Popup(Sender: TObject);
    procedure btnIntegracaoClick(Sender: TObject);
    procedure dbradioTipoPropertiesChange(Sender: TObject);
    procedure PageControl2Change(Sender: TObject);
  private
    { Private declarations }
    procedure pCalcular;
    procedure pCopiaItens();
 { Public declarations }
  public
    chv: integer;
    bAlteracao: Boolean;
    procedure pSetaDireitos; override;
    procedure pNovo; override;
    procedure pEditar; override;
    procedure pExcluir; override;
    procedure pRefresh; override;
    function fValidaCampos: boolean; override;
    function pGravar: boolean; override;
    procedure pCancelar; override;

    procedure pVerificaMotivo;
    procedure pVerificaStatus;
    procedure GeraLogStatus(idmov:Integer; status :String);
  end;

var
  frmCadOrcamento: TfrmCadOrcamento;

implementation

{$R *.dfm}

uses udmOrcamento, untFuncoes, untPrincipal, untTelaGeralModalIntegracao,
  udmTelaGeralModalIntegracao, untCadFollowUp, udmPrincipal, untCadItemOrcamento,
  untColunasGrid, untTelaGeralModalMensagem, untComentarioOrcamento,untCadItemFichaTecnica,
  untVisaoOrcamento,untCopiaPedido,untCadPedido2, untCadMotivos, untMotivoAlteraStatus,
  Data.SqlExpr;

{ TfrmCadOrcamento }

procedure TfrmCadOrcamento.btEditarItemClick(Sender: TObject);
begin
  inherited;
  if dmOrcamento.cdsOrcamento.State in([dsinsert])then
  begin
    MessageDlg('Salvar o Pedido Antes!', mtError, [mbOK], 0);
    exit;
  end;

  if frmCadItemOrcamento = nil then
    Application.CreateForm(TfrmCadItemOrcamento, frmCadItemOrcamento);

  //abas
  frmCadItemOrcamento.tsIdentificacao.Enabled  := frmCadOrcamento.tsIdentificacao.Enabled;
  frmCadItemOrcamento.tsTributos.Enabled  := frmCadOrcamento.tsIdentificacao.Enabled;

  frmCadItemOrcamento.pnlTopHistorico.Enabled := (dmOrcamento.cdsOrcamentoINTEGRADO.AsString = 'N');
  frmCadItemOrcamento.memObsDigitada.Enabled := (dmOrcamento.cdsOrcamentoINTEGRADO.AsString = 'N');
  frmCadItemOrcamento.TabSheet4.Enabled  := frmCadOrcamento.tsIdentificacao.Enabled;
  //btn
  frmCadItemOrcamento.btnAdicionar.Enabled     := frmCadOrcamento.tsIdentificacao.Enabled;
  frmCadItemOrcamento.btnConfirmar.Enabled   := frmCadOrcamento.tsIdentificacao.Enabled;
  frmCadItemOrcamento.btSair.Enabled       := frmCadOrcamento.tsIdentificacao.Enabled;
  frmCadItemOrcamento.btnCancelar.Enabled := frmCadOrcamento.tsIdentificacao.Enabled;

  frmCadItemOrcamento.ShowModal;

  btnRecalculoClick(nil);

  bAlteracao := false;
  btnConfirmarClick(Nil);
  bAlteracao := true;

end;

procedure TfrmCadOrcamento.btExcluirItemClick(Sender: TObject);
var
  i :integer;
  seq, txt :string;
  chv: integer;
begin
  inherited;

  if MessageDlg('Aviso: Deseja Realmente Excluir Esse Registro?', mtConfirmation, [mbYes,mbNo], 0) = mrYes then
    try
      seq := '';
      if cxGrid1DBTableView1.Controller.SelectedRowCount > 0 then
      begin
        for i := 0 to cxGrid1DBTableView1.Controller.SelectedRowCount - 1 do
        begin
          chv := cxGrid1DBTableView1.Controller.SelectedRecords[i].Values[cxGrid1DBTableView1NSEQITEM.Index];
          dmOrcamento.cdsItemOrcamento.Locate('NSEQITEM', chv, []);

          seq := seq + dmOrcamento.cdsItemOrcamentoNSEQITEM.AsString + ', ';
        end;
      end
      else
      begin
        Application.MessageBox( 'Aviso: Nenhum registro selecionado !','CRMi', MB_OK or MB_ICONQUESTION );
        exit;
      end;
      seq := copy(seq,1,length(seq)-2);

      txt := 'delete from CRMITEMMOVIMENTO '+
               'where codcoligada = '+dmOrcamento.cdsItemOrcamentoCODCOLIGADA.AsString+' '+
                 'and idmov = '+dmOrcamento.cdsItemOrcamentoIDMOV.AsString+' '+
                 'and NSEQITEM in('+seq+') ';
      pExec(txt);

      txt := 'delete from CRMESTRUVENDAPRODUTOS '+
               'where codcoligada = '+dmOrcamento.cdsItemOrcamentoCODCOLIGADA.AsString+' '+
                 'and idmov = '+dmOrcamento.cdsItemOrcamentoIDMOV.AsString+' '+
                 'and NSEQITMMOV in('+seq+') ';
      pExec(txt);

      txt := 'delete from CRMPEDITEMACESS '+
               'where codcoligada = '+dmOrcamento.cdsItemOrcamentoCODCOLIGADA.AsString+' '+
                 'and idmov = '+dmOrcamento.cdsItemOrcamentoIDMOV.AsString+' '+
                 'and nseqitem in('+seq+') ';
      pExec(txt);

      txt := 'delete from CRMPEDITEMACESS2 '+
               'where codcoligada = '+dmOrcamento.cdsItemOrcamentoCODCOLIGADA.AsString+' '+
                 'and idmov = '+dmOrcamento.cdsItemOrcamentoIDMOV.AsString+' '+
                 'and nseqitem in('+seq+') ';
      pExec(txt);

      txt := 'delete from CRMPEDITEMACESSBARRAMENTOS '+
               'where codcoligada = '+dmOrcamento.cdsItemOrcamentoCODCOLIGADA.AsString+' '+
                 'and idmov = '+dmOrcamento.cdsItemOrcamentoIDMOV.AsString+' '+
                 'and nseqitem in('+seq+') ';
      pExec(txt);

    except
      MessageDlg('Erro: Impossível Excluir Registro!', mtError, [mbOK], 0);
    end;

  with dmOrcamento.cdsItemOrcamento do
  begin
    Close;
    Params[0].Value := dmOrcamento.cdsOrcamentoIDMOV.Value;
    Params[1].Value := dmOrcamento.cdsOrcamentoCODCOLIGADA.Value;
    Open;
  end;
  pCalcular;
end;



procedure TfrmCadOrcamento.btInserirItemClick(Sender: TObject);
begin
  inherited;
  if dmOrcamento.cdsOrcamento.State <> dsBrowse then
    if fValidaCampos then
      btnConfirmarClick(Nil)
    else
      Exit;

  if frmCadItemOrcamento = nil then
    Application.CreateForm(TfrmCadItemOrcamento, frmCadItemOrcamento);
  dmOrcamento.cdsItemOrcamento.Insert;
  frmCadItemOrcamento.ShowModal;

  btnRecalculoClick(nil);

  bAlteracao := false;
  btnConfirmarClick(Nil);
  bAlteracao := true;
end;


procedure TfrmCadOrcamento.btnAdicionarClick(Sender: TObject);
begin
  inherited;
  if dbStatus.CanFocus then
    dbStatus.SetFocus;
end;


procedure TfrmCadOrcamento.btnCarregarGridItemClick(Sender: TObject);
begin
  inherited;
  CarregarGrid(cxGrid1DBTableView1,self.Name);
end;


procedure TfrmCadOrcamento.btnColunasItemClick(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TfrmColunasGrid, frmColunasGrid);
  frmColunasGrid.grid := cxGrid1DBTableView1;
  frmColunasGrid.ShowModal;
end;


procedure TfrmCadOrcamento.btnComentarioClick(Sender: TObject);
begin
  inherited;
  if frmComentarioOrcamento = nil then
    Application.CreateForm(TfrmComentarioOrcamento, frmComentarioOrcamento);
  frmComentarioOrcamento.ShowModal;
end;

procedure TfrmCadOrcamento.btnConsProdClick(Sender: TObject);
begin
  inherited;
  Pesquisa_semDataSet('TPRD','IDPRD',['NUMNOFABRIC','CODIGOPRD','NOMEFANTASIA','DESCRICAO','CODUNDCONTROLE','IDPRD'],['Cód.Fabricante','Código','Nome Fantasia','Descrição','Unidade', 'Id'],' AND ISNULL(INATIVO,0) = 0 AND ULTIMONIVEL = 1 ', true);
end;

procedure TfrmCadOrcamento.btnFollowUpClick(Sender: TObject);
begin
  inherited;
  if (dmOrcamento.cdsOrcamentoINTEGRADO.Value = 'N') then
  begin
    if dmOrcamento.cdsOrcamento.State in([dsinsert])then
      MessageDlg('Salvar o Pedido Antes!', mtError, [mbOK], 0)
    else
    begin
     { if (dmOrcamento.cdsOrcamentoIDFOLLOWUP.AsInteger <> 0) and (Application.MessageBox('Deseja inserir um novo Follow-Up?', 'CRMi', MB_YESNO+MB_ICONQUESTION) = id_yes) then
        frmCadFollowUp := TfrmCadFollowUp.Create(Application, dmOrcamento.cdsOrcamentoCODCOLCFO.AsInteger, 0, dmOrcamento.cdsOrcamentoIDMOV.AsInteger, dmOrcamento.cdsOrcamentoCODCFO.AsString, false)
      else  }
        frmCadFollowUp := TfrmCadFollowUp.Create(Application, dmOrcamento.cdsOrcamentoCODCOLCFO.AsInteger, dmOrcamento.cdsOrcamentoIDFOLLOWUP.AsInteger, dmOrcamento.cdsOrcamentoIDMOV.AsInteger, dmOrcamento.cdsOrcamentoCODCFO.AsString, false);
    end;
  end
  else if (dmOrcamento.cdsOrcamentoINTEGRADO.Value = 'S') then
  begin
    frmCadFollowUp := TfrmCadFollowUp.Create(Application, dmOrcamento.cdsOrcamentoCODCOLCFO.AsInteger, dmOrcamento.cdsOrcamentoIDFOLLOWUP.AsInteger, dmOrcamento.cdsOrcamentoIDMOV.AsInteger, dmOrcamento.cdsOrcamentoCODCFO.AsString, false, false);
  end;

  frmCadFollowUp.bOrcamento := True;
  frmCadFollowUp.ShowModal;
end;

procedure TfrmCadOrcamento.btnGridPadraoItemClick(Sender: TObject);
begin
  inherited;
  CarregarGridPadrao(cxGrid1DBTableView1);
end;


procedure TfrmCadOrcamento.btnIntegracaoClick(Sender: TObject);
begin
   inherited;
  if (dmOrcamento.cdsOrcamentoINTEGRADO.Value = 'N') then
  if dbe_CodCFO.Text <> '' then
  begin
    Application.CreateForm( TfrmTelaGeralModalIntegracao, frmTelaGeralModalIntegracao );
    frmPrincipal.codcfo := dbe_CodCFO.Text;
    dmTelaGeralModalIntegracao.cdsCliente.Close;
    dmTelaGeralModalIntegracao.cdsCliente.Params[0].Value := 0;
    dmTelaGeralModalIntegracao.sqlCliente.CommandText := dmTelaGeralModalIntegracao.sqlPadraoCliente + ' AND FCFO.CODCFO = ''' + dbe_CODCFO.Text + '''';
    dmTelaGeralModalIntegracao.cdsCliente.Open;
    frmPrincipal.fora := 1;
    frmTelaGeralModalIntegracao.ShowModal;
  end
  else
  begin
    Application.MessageBox(' Aviso: Nenhum Cliente Selecionado !', 'CRMi', MB_ICONSTOP or MB_OK);
    exit;
  end;
end;

procedure TfrmCadOrcamento.btnMensagem1Click(Sender: TObject);
begin
  inherited;
  if frmTelaGeralModalMensagem = nil then
    Application.CreateForm( TfrmTelaGeralModalMensagem, frmTelaGeralModalMensagem );
    frmTelaGeralModalMensagem.Orcamento := True;
    frmTelaGeralModalMensagem.tipo := 1;
    frmTelaGeralModalMensagem.ShowModal;
end;


procedure TfrmCadOrcamento.btnMensagem3Click(Sender: TObject);
begin
  inherited;
  Application.CreateForm( TfrmTelaGeralModalMensagem, frmTelaGeralModalMensagem );
  frmTelaGeralModalMensagem.Orcamento := True;
  frmTelaGeralModalMensagem.tipo := 3;
  frmTelaGeralModalMensagem.ShowModal;
end;


procedure TfrmCadOrcamento.btnRecalculoClick(Sender: TObject);
var vlAux, vlAliquota, vlTotal, vlLiquido : Real;
    vlIPI, bcIPI, vlAliqIPI : Real;
    vlICMS, bcICMS, vlAliqICMS : Real;
    vlICMSub, bcICMSSub, vlAliqICMSSub : Real;
    vDist, vUnitario, vValorDescontado: Real;
    nSEQ: integer;
begin
  inherited;
  with dmOrcamento do
  begin
    if (dmOrcamento.cdsOrcamentoSTATUS.AsString = 'Expedição') then
    begin
      pCalcular;
      Exit;
    end;


    if not (cdsOrcamento.State in [dsEdit, dsInsert]) then
      cdsOrcamento.Edit;

    if not(cdsItemOrcamento.Active) then
      cdsItemOrcamento.open;

    //if not (cdsItemOrcamento.State in [dsEdit, dsInsert]) then
       //cdsItemOrcamento.Edit;

    with dmPrincipal do
    begin
      sqlAux2.Close;
      sqlAux2.CommandText := ' SELECT X.* FROM (SELECT B.*, B.IDPRD AS IDPRD2   ' +
                     ' FROM CRMITEMMOVIMENTO B, CRMMOVIMENTO A                   ' +
                     ' WHERE A.CODCOLIGADA = B.CODCOLIGADA AND A.IDMOV = B.IDMOV ' +
                     '   AND B.IDMOV = ' + IntToStr( cdsOrcamentoIDMOV.AsInteger )    +
                     ' ) X WHERE X.IDPRD IS NOT NULL ';
      sqlAux2.Open;
      sqlAux2.First;
      while not sqlAux2.Eof do
      begin

        if sqlAux2.FieldByName('ValorManual').AsString = 'N' then
        begin
          vUnitario := calculaDesconto(sqlAux2.FieldByName('CODCOLIGADA').AsInteger,
                                       sqlAux2.FieldByName('IDMOV').AsInteger,
                                       sqlAux2.FieldByName('NSEQITEM').AsInteger,
                                       sqlAux2.FieldByName('PERCENTUALDESCONTO').AsFloat,
                                       cdsOrcamento.FieldByName('DESCONTO').AsFloat);
        end
        else
        begin
          vValorDescontado := (sqlAux2.FieldByName('VALORUNITORIGINAL').AsFloat * (sqlAux2.FieldByName('PERCENTUALDESCONTO').AsFloat / 100));
          if cdsOrcamentoDESCONTO.Value > 0 then
            vUnitario := (sqlAux2.FieldByName('VALORUNITORIGINAL').AsFloat - vValorDescontado) - ( (sqlAux2.FieldByName('VALORUNITORIGINAL').AsFloat - vValorDescontado) * (cdsOrcamentoDESCONTO.AsFloat / 100) )
          else
            vUnitario := sqlAux2.FieldByName('VALORUNITORIGINAL').AsFloat - vValorDescontado;
        end;

        vlTotal := sqlAux2.FieldByName('QUANTIDADE').AsFloat * vUnitario;

        sqlAux1.Close;
        sqlAux1.CommandText := ' SELECT ISNULL(ALIQUOTA,0) ALIQIPI FROM TTRBPRD ' +
                               ' WHERE CODTRB = ''IPI'' ' +
                               ' AND CODCOLIGADA = ' + IntToStr( fGetColigada ) +
                               ' AND IDPRD = ' + sqlAux2.FieldByName('IDPRD2').AsString;
        sqlAux1.Open;

        vlAliqIPI := sqlAux1.FieldByName('ALIQIPI').AsFloat;
        bcIPI := vlTotal;
        vlIPI := TBRound( TBRound(( bcIPI * sqlAux1.FieldByName('ALIQIPI').AsFloat ),2) / 100,2 );

        sqlAux1.Close;
        sqlAux1.CommandText := ' SELECT ISNULL(ALIQICMS,0) ALIQICMS ' +
                               ' FROM DNATUREZA ' +
                               ' WHERE CODCOLIGADA = ' + IntToStr( fGetColigada ) +
                               '   AND IDNAT = ' + IntToStr( cdsOrcamentoIDNAT.Value );
        sqlAux1.Open;

        vlAliqICMS := sqlAux1.FieldByName('ALIQICMS').AsFloat;
        bcICMS := vlTotal;
        vlICMS := TBRound( TBRound(( bcICMS * sqlAux1.FieldByName('ALIQICMS').AsFloat ),2) / 100,2 );

        sqlAux1.Close;
        sqlAux1.CommandText := ' SELECT ISNULL(ALIQICMS,0) ALIQICMS, ISNULL(ALIQSUBST,0) ALIQSUBST ' +
                               ' FROM DNATUREZA ' +
                               ' WHERE CODCOLIGADA = ' + IntToStr( fGetColigada ) +
                               '   AND IDNAT = ' + IntToStr( cdsOrcamentoIDNAT.AsInteger ) ;
        sqlAux1.Open;

        vlAliqICMSSub := sqlAux1.FieldByName('ALIQSUBST').AsFloat;

        sqlAux3.Close;
        sqlAux3.CommandText := ' SELECT FATORSUBST, FATORICMS ' +
                               ' FROM DNATUREZA ' +
                               ' WHERE IDNAT = ' + IntToStr( cdsOrcamentoIDNAT.AsInteger ) +
                               '   AND CODCOLIGADA = ' + IntToStr( fGetColigada ) +
                               '   AND FATORSUBST > 0 ';
        sqlAux3.Open;

        if not sqlAux3.IsEmpty then
        begin

          bcICMSSub := TBRound( ( ( TBRound(vlTotal,2) + TBRound(vlIPI,2) ) * ( sqlAux3.FieldByName('FATORSUBST').AsFloat / 100 ) ) + ( TBRound(vlTotal,2) + TBRound(vlIPI,2) ) ,2 );
          vlICMSub := TBRound( (bcICMSSub * vlAliqICMSSub) / 100, 2 ) - vlICMS;

        end
        else
        begin

          bcICMSSub := 0;
          vlICMSub := 0;

        end;

        sqlAux3.Close;
        sqlAux3.CommandText := ' UPDATE CRMITEMMOVIMENTO SET CODCOLIGADA = ' + IntToStr( fGetColigada ) +
                               ' ,VALORUNITARIO = ' + StringReplace(StringReplace(FloatToStr(vUnitario), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) +
                               ' ,ALIQUOTAIPI = ' + StringReplace(StringReplace(FloatToStr(vlAliqIPI), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) +
                               ' ,BASEIPI = ' + StringReplace(StringReplace(FloatToStr(bcIPI), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) +
                               ' ,VALORIPI = ' + StringReplace(StringReplace(FloatToStr(vlIPI), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) +
                               ' ,ALIQUOTAICMS = ' + StringReplace(StringReplace(FloatToStr(vlAliqICMS), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) +
                               ' ,BASEICMS = ' + StringReplace(StringReplace(FloatToStr(bcICMS), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) +
                               ' ,VALORICMS = ' + StringReplace(StringReplace(FloatToStr(vlICMS), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) +
                               ' ,ALIQUOTAST = ' + StringReplace(StringReplace(FloatToStr(vlAliqICMSSub), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) +
                               ' ,BASEST = ' + StringReplace(StringReplace(FloatToStr(bcICMSSub), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) +
                               ' ,VALORST = ' + StringReplace(StringReplace(FloatToStr(vlICMSub), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) +
                               ' ,VALORTOTAL = ' + StringReplace(StringReplace(FloatToStr(vlTotal), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) +
                               ' WHERE IDMOV = ' + sqlAux2.FieldByName('IDMOV').AsString +
                               ' AND NSEQITEM = ' + sqlAux2.FieldByName('NSEQITEM').AsString;
        sqlAux3.ExecSQL;

        sqlAux2.Next;

      end;
      pCalcular;

      nSEQ := -1;
      if cdsItemOrcamento.Active then
        nSEQ := cdsItemOrcamentoNSEQITEM.AsInteger;
      cdsItemOrcamento.Close;
      cdsItemOrcamento.Params[0].AsInteger := cdsOrcamentoIDMOV.AsInteger;
      cdsItemOrcamento.Params[1].AsInteger := cdsOrcamentoCODCOLIGADA.AsInteger;
      cdsItemOrcamento.Open;
      if nSEQ <> -1 then
       cdsItemOrcamento.Locate('NSEQITEM', nSEQ, []);

      cdsBarramentos.Close;
      cdsBarramentos.Params[0].AsInteger := cdsOrcamentoCODCOLIGADA.AsInteger;
      cdsBarramentos.Params[1].AsInteger := cdsItemOrcamentoIDMOV.AsInteger;
      cdsBarramentos.Params[2].AsInteger := cdsItemOrcamentoNSEQITEM.AsInteger;
      cdsBarramentos.Open;

      sqlAux2.Close;
      sqlAux2.CommandText := 'Delete FROM CRMITEMMOVIMENTO WHERE idprd is null';
      sqlAux2.ExecSQL;

    end;
  end;
end;

procedure TfrmCadOrcamento.btnSalvarGridItemClick(Sender: TObject);
begin
  inherited;
  SalvarGrid(cxGrid1DBTableView1,self.Name);
end;


procedure TfrmCadOrcamento.menucopiaritemClick(Sender: TObject);
begin
  inherited;
  pCopiaItens;
end;

procedure TfrmCadOrcamento.PageControl2Change(Sender: TObject);
begin
  inherited;
  pgMOV.Visible := PageControl2.ActivePage <> tsPintura;
  JvNetscapeSplitter1.Visible := PageControl2.ActivePage <> tsPintura;

end;

procedure TfrmCadOrcamento.cxGrid1DBTableView1DblClick(Sender: TObject);
begin
  inherited;
  if btEditarItem.Enabled then
     btEditarItemClick(Sender);
end;



procedure TfrmCadOrcamento.dbDataEntregaExit(Sender: TObject);
begin
  inherited;
  if dmOrcamento.cdsOrcamento.State in [dsInsert, dsEdit] then
  begin
    with dmOrcamento do
    begin
      if not cdsItemOrcamento.IsEmpty then
      begin
        cdsItemOrcamento.DisableControls;
        cdsItemOrcamento.First;
        while not cdsItemOrcamento.Eof do
        begin
          cdsItemOrcamento.Edit;
          cdsItemOrcamentoDATAENTREGA.AsDateTime := cdsOrcamentoDATAENTREGA.AsDateTime;
          cdsItemOrcamento.Post;
          cdsItemOrcamento.Next;
        end;
        cdsItemOrcamento.EnableControls;
      end;
    end;
    if dbPedidoCliente.CanFocus then dbPedidoCliente.SetFocus;
  end;
end;


procedure TfrmCadOrcamento.dbDescontoExit(Sender: TObject);
begin
  inherited;
  if dbDesconto.Modified then
    btnRecalculoClick(Sender);
end;


procedure TfrmCadOrcamento.dbe_CODCFOExit(Sender: TObject);
begin
  inherited;
  if TDBEdit(Sender).Modified then
    with dmOrcamento, dmPrincipal do
    begin
      Pesquisa(cdsOrcamento, 'FCFO', 'CODCFO', ['CODCFO','NOMECLIENTE','CNPJCLIENTE','CODCOLCFO'],['CODCFO','NOME','CGCCFO','CODCOLIGADA'],['Código','Nome','CNPJ/CPF','Coligada'],
                  '  AND ATIVO = 1 and pagrec in(1,3)  AND ' +
                  '  CODMUNICIPIO IN (    ' +
                  '  SELECT G.CODMUNICIPIO FROM CRMREGIAOUSUARIO R (NOLOCK) ' +
                  '  INNER JOIN CRMMUNICIPIOREGIAO C ON C.IDREGIAO = R.IDREGIAO ' +
                  '  INNER JOIN GMUNICIPIO G ON G.CODMUNICIPIO = C.CODMUNICIPIO AND G.CODETDMUNICIPIO = C.CODETDMUNICIPIO '+
                  '  WHERE R.ID_CRMUSUARIO = ' + IntToStr(fGetIdUsuario)   + ')'                                          +
                  '  AND CODETD IN (                                                                                      '+
                  '  SELECT G.CODETDMUNICIPIO FROM CRMREGIAOUSUARIO R  (NOLOCK)                                           '+
                  '  INNER JOIN CRMMUNICIPIOREGIAO C ON C.IDREGIAO = R.IDREGIAO                                           '+
                  '  INNER JOIN GMUNICIPIO G ON G.CODMUNICIPIO = C.CODMUNICIPIO AND G.CODETDMUNICIPIO = C.CODETDMUNICIPIO '+
                  '  WHERE R.ID_CRMUSUARIO = ' + IntToStr(fGetIdUsuario) + ')',Sender, false, true)  ;

      sqlAux1.Close;
      sqlAux1.CommandText := ' SELECT A.CODRPR, ' +
                             '        B.NOME, ' +
                             '        ISNULL(B.PERCENTCOMISSAO,0) PERCENTCOMISSAO ' +
                             ' FROM FCFODEF A ' +
                             ' LEFT OUTER JOIN TRPR B ON B.CODRPR = A.CODRPR AND B.CODCOLIGADA = A.CODCOLIGADA ' +
                             ' WHERE A.CODCOLIGADA = ' + IntToStr( fGetColigada ) +
                             '   AND A.CODCOLCFO   = ' + IntToStr( cdsOrcamentoCODCOLCFO.AsInteger ) +
                             '   AND A.CODCFO      = ' + QuotedStr( cdsOrcamentoCODCFO.AsString );
      sqlAux1.Open;

      if not sqlAux1.IsEmpty then
      begin
        cdsOrcamentoCODRPR.AsString := sqlAux1.FieldByName('CODRPR').AsString;
        cdsOrcamentoNOMEREPRESENTANTE.AsString := sqlAux1.FieldByName('NOME').AsString;
        cdsOrcamentoCOMISSAO.AsFloat := sqlAux1.FieldByName('PERCENTCOMISSAO').AsFloat;
      end;

    end;

  dbe_CODCFO.Modified := false;
  dbeCliente_NOME.Modified := false;
  dbe_CGCCFO.Modified := false;
end;



procedure TfrmCadOrcamento.dbe_CODCPGExit(Sender: TObject);
begin
  inherited;
  if TDBEdit(Sender).Modified then
    with dmOrcamento do
      Pesquisa(cdsOrcamento, 'TCPG', 'CODCPG', ['CODCPG','DESCRICAOCPG'],['CODCPG','NOME'],['Código','Descrição'],' AND ISNULL(INATIVO,0) = 0 AND ISNULL(PLANOVENDA,0) = 1 ',Sender, false, true);

  dbe_CODCPG.Modified := false;
  dbeCPG_NOME.Modified := false;
end;

procedure TfrmCadOrcamento.dbe_CODNATExit(Sender: TObject);
var cID : String;
    sqlWhere :String;
begin
  inherited;
  if TDBEdit(Sender).Modified then
    with dmOrcamento,dmPrincipal do
    begin
      sqlAux3.Close;
      sqlAux3.CommandText := ' SELECT IDNAT FROM CRMVINCULANATUREZA ' +
                             ' WHERE CODCOLIGADA = ' + IntToStr( cdsOrcamentoCODCOLCFO.AsInteger ) +
                             '   AND CODCFO = ' + QuotedStr( cdsOrcamentoCODCFO.AsString );
      sqlAux3.Open;
      sqlAux3.First;

      CID := '';
      while not sqlAux3.Eof do
      begin
        if cID <> '' then cID := cID + ' , ';
        cId := cId + sqlAux3.FieldByName('IDNAT').AsString;

        sqlAux3.Next;
      end;

      if (cID <> '') then
        sqlWhere :=  ' AND ATIVO = 1 AND IDNAT IN ( ' + cID + ' ) '
      else
        sqlWhere :=  ' AND ATIVO = 2 ' ;

      Pesquisa(cdsOrcamento, 'DNATUREZA', 'IDNAT', ['CODNATUREZA','NOMENATUREZA','IDNAT'],['CODNAT','NOME','IDNAT'],['Código','Nome','Id'],sqlWhere,Sender, false, true);

    end;

  dbe_CODNAT.Modified := false;
  dbeNatureza_NOME.Modified := false;
end;



procedure TfrmCadOrcamento.dbe_CODRPRExit(Sender: TObject);
begin
  inherited;
  if TDBEdit(Sender).Modified then
    with dmOrcamento do
    begin
      Pesquisa(cdsOrcamento, 'TRPR', 'CODRPR', ['CODRPR','NOMEREPRESENTANTE','COMISSAO'],['CODRPR','NOME','PERCENTCOMISSAO'],['Código','Nome', 'Comissão'], ' AND ISNULL(INATIVO,0) = 0 ', Sender, false, true);
      if cdsOrcamentoCOMISSAO.IsNull then
        cdsOrcamentoCOMISSAO.AsFloat := 0;
    end;

  dbe_CODRPR.Modified := false;
  dbeRPR_NOME.Modified := false;
end;




procedure TfrmCadOrcamento.dbe_CODTMVExit(Sender: TObject);
begin
  inherited;
  if TDBEdit(Sender).Modified then
    with dmOrcamento do
    begin
      Pesquisa(cdsOrcamento, 'TTMV', 'CODTMV', ['CODTMV','NOMETIPOMOVIMENTO'],['CODTMV','NOME'],['Código','Descrição'], ' AND CODTMV IN (''2.1.11'', ''2.1.13'', ''2.1.32'', ''2.1.19'') ', Sender, false, true);

      cdsSerie.Close;
      cdsSerie.Params[0].AsString  := cdsOrcamentoCODTMV.AsString;
      cdsSerie.Params[1].AsInteger := fGetColigada;
      cdsSerie.Open;

      cdsOrcamentoSERIE.AsString := cdsSerie.FieldByName('SERIE').AsString;
    end;

  dbe_CODTMV.Modified := false;
  dbeMov_NOME.Modified := false;
end;

procedure TfrmCadOrcamento.dbe_CODTRAExit(Sender: TObject);
begin
  inherited;
  if TDBEdit(Sender).Modified then
    with dmOrcamento do
      Pesquisa(cdsOrcamento, 'TTRA', 'CODTRA', ['CODTRA','NOMETRANSP'],['CODTRA','NOME'],['Código','Nome'], ' AND ISNULL(INATIVO,0) = 0 ', Sender, false, true);

  dbe_CODTRA.Modified := false;
  dbeTransp_NOME.Modified := false;
end;

procedure TfrmCadOrcamento.dbe_IDMOTIVOExit(Sender: TObject);
var
  txt: string;
begin
  inherited;
  if TDBEdit(Sender).Modified then
  begin
    if dbStatus.ItemIndex in [0, 2] then
      txt := ' AND TIPO = ''O'' '
    else if dbStatus.ItemIndex in [1] then
      txt := ' AND TIPO = ''P'' ';

    with dmOrcamento do
      Pesquisa(cdsOrcamento, 'CRMMOTIVOS', 'IDMOTIVO', ['IDMOTIVO','DESCRICAOMOTIVO'],['IDMOTIVO','DESCRICAO'],['Código','Descrição'], txt, Sender, false, true);
  end;
  dbe_IDMOTIVO.Modified := false;
  dbeMotivo_DESCRICAO.Modified := false;
end;



procedure TfrmCadOrcamento.dbe_IDREVISAOORCAMENTOExit(Sender: TObject);
begin
  inherited;
  if TDBEdit(Sender).Modified then
    with dmOrcamento do
      Pesquisa(cdsOrcamento, 'CRMREVISAOORCAMENTO','IDREVISAOORCAMENTO',['IDREVISAOORCAMENTO','DESCRICAOREVISAO'],['IDREVISAOORCAMENTO','DESCRICAO'],['Código','Descrição'], '', Sender, false, true);

  dbe_IDREVISAOORCAMENTO.Modified := false;
  dbeRevisao_DESCRICAO.Modified := false;
end;


procedure TfrmCadOrcamento.dbe_IDTIPOPEDIDOExit(Sender: TObject);
begin
  inherited;
  if TDBEdit(Sender).Modified then
    with dmOrcamento do
    begin
      Pesquisa(cdsOrcamento, 'CRMTIPOPEDIDO','IDTIPOPEDIDO',['IDTIPOPEDIDO','DESCRICAOTIPOPEDIDO'],['IDTIPOPEDIDO','DESCRICAO'],['Código','Descrição'], '', Sender, false, true);
      if cdsOrcamentoIDTIPOPEDIDO.AsInteger = 3 then
         cdsOrcamentoCODTMV.AsString := '2.1.13'
      else
        cdsOrcamentoCODTMV.AsString := '2.1.32'; //2.1.11

      cdsOrcamentoNOMETIPOMOVIMENTO.AsString := getNomeTipoMovimento(cdsOrcamentoCODCOLIGADA.AsInteger, cdsOrcamentoCODTMV.AsString);

      cdsSerie.Close;
      cdsSerie.Params[0].Value := cdsOrcamentoCODTMV.AsString;
      cdsSerie.Params[1].Value := fGetColigada;
      cdsSerie.Open;

      cdsOrcamentoSERIE.AsString := cdsSerie.FieldByName('SERIE').AsString;
    end;

  dbe_IDTIPOPEDIDO.Modified := false;
  dbeTipoPedido_DESCRICAO.Modified := false;
end;


procedure TfrmCadOrcamento.dbe_SERIEKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  //if key = 13 then
    //btInserirItemClick(Sender);
end;



procedure TfrmCadOrcamento.dbPrazoEntregaExit(Sender: TObject);
begin
  inherited;
  if (dmOrcamento.cdsOrcamento.State in [dsInsert,dsEdit]) and (IsNumeric(dmOrcamento.cdsOrcamentoPRAZOENTREGA.AsString)) then
  begin
    dmOrcamento.cdsOrcamentoDATAENTREGA.AsDateTime := Datafinal(dmOrcamento.cdsOrcamentoDATAEMISSAO.AsDateTime,dmOrcamento.cdsOrcamentoPRAZOENTREGA.AsInteger);
    dbDataEntregaExit(sender);
  end;
end;


procedure TfrmCadOrcamento.dbradioTipoPropertiesChange(Sender: TObject);
begin
  inherited;
  dbradioAbrigado.Visible := dmOrcamento.cdsOrcamentoCAMADAMEDIA.Value = 'A';
  dbradioTempo.Visible := dmOrcamento.cdsOrcamentoCAMADAMEDIA.Value = 'T';

end;

procedure TfrmCadOrcamento.dbStatusClick(Sender: TObject);
begin
  inherited;
 { if dbStatus.ItemIndex = 0 then
  begin
    Label21.Visible := true;
    Label21.Caption := 'Motivo Orçamento';
    dbe_IDMotivo.Visible := true;
    dbeMotivo_DESCRICAO.Visible := true;
  end
  else
  if dbStatus.ItemIndex = 1 then
  begin
    Label21.Visible := true;
    Label21.Caption := 'Motivo Orçamento Perdido';
    dbe_IDMotivo.Visible := true;
    dbeMotivo_DESCRICAO.Visible := true;
  end
  else
  if dbStatus.ItemIndex = 2 then
  begin
    Label21.Visible := true;
    Label21.Caption := 'Motivo Orçamento/Compra';
    dbe_IDMotivo.Visible := true;
    dbeMotivo_DESCRICAO.Visible := true;
  end
  else
  begin
    Label21.Visible := false;
    dbe_IDMotivo.Visible := false;
    dbeMotivo_DESCRICAO.Visible := false;
    dbeMotivo_DESCRICAO.Visible := false;
  end;   }
end;



procedure TfrmCadOrcamento.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  if frmCadItemOrcamento <> nil then
    frmCadItemOrcamento.Close;
  if frmVisaoOrcamento = nil then
    FreeAndNil(dmOrcamento);

  if frmCadOrcamento <> nil then
    frmCadOrcamento := nil;
end;



procedure TfrmCadOrcamento.FormCreate(Sender: TObject);
begin
  inherited;
  chv := -1;
  if dmOrcamento = nil then
    Application.CreateForm(TdmOrcamento, dmOrcamento);
  cdsPad := dmOrcamento.cdsOrcamento;
end;


procedure TfrmCadOrcamento.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if key = vk_f6 then
    btnAdicionarClick(Sender);
end;



procedure TfrmCadOrcamento.FormShow(Sender: TObject);
var
  bAbaId,bAbaObs :Boolean;
begin
  inherited;
  pRegistros;
  CarregarGrid(cxGrid1DBTableView1,self.Name);
  PageControl2.ActivePageIndex := 0;
  //TabAdiantamento.TabVisible := False;

  bAlteracao := true;

  pVerificaMotivo;
 // pVerificaStatus;

  bAbaId :=  (dmOrcamento.cdsOrcamentoINTEGRADO.Value = 'N') and ((dmOrcamento.cdsOrcamentoSTATUSENG.Value <> 'Concluído') or
                         (dmOrcamento.cdsOrcamentoSTATUS.Value = 'Expedição')) ;

  //pMovimento.Enabled := (dmOrcamento.cdsOrcamentoINTEGRADO.Value = 'N');
  HabilitaDesabilitaCampos(pMovimento,bAbaId);
  dbDataEntrega.Enabled := True;
 // TabMaquinas.TabVisible := False;

 { dmOrcamento.dtsPedido.AutoEdit := (dmOrcamento.cdsOrcamentoINTEGRADO.Value = 'N') and ((dmOrcamento.cdsOrcamentoSTATUSENG.Value <> 'Concluído') or
                         (dmOrcamento.cdsOrcamentoSTATUS.Value = 'Expedição')) ;   }

  tsFrete.Enabled    := (dmOrcamento.cdsOrcamentoINTEGRADO.Value = 'N') and ((dmOrcamento.cdsOrcamentoSTATUSENG.Value <> 'Concluído') or
                         (dmOrcamento.cdsOrcamentoSTATUS.Value = 'Expedição')) ;

  bAbaObs :=  (dmOrcamento.cdsOrcamentoINTEGRADO.Value = 'N') and (dmOrcamento.cdsOrcamentoSTATUSENG.Value <> 'Concluído') ;

  dbradioAbrigado.Visible := dmOrcamento.cdsOrcamentoCAMADAMEDIA.Value = 'A';
  dbradioTempo.Visible := dmOrcamento.cdsOrcamentoCAMADAMEDIA.Value = 'T';


  pSpBotoes.Enabled := (dmOrcamento.cdsOrcamentoINTEGRADO.Value = 'N') and (dmOrcamento.cdsOrcamentoSTATUSENG.Value <> 'Concluído') ;

  //btnAdiantar.Visible := dmOrcamento.cdsOrcamentoSTATUS.AsString = 'Pedido de Venda';

  dmOrcamento.cdsItemOrcamento.Close;
  dmOrcamento.cdsItemOrcamento.Params.ParamByName('IDMOV').AsInteger := dmOrcamento.cdsOrcamento.FieldByName('IDMOV').AsInteger;
  dmOrcamento.cdsItemOrcamento.Params.ParamByName('CODCOLIGADA').AsInteger := dmOrcamento.cdsOrcamento.FieldByName('CODCOLIGADA').AsInteger;
  dmOrcamento.cdsItemOrcamento.Open;

  if dbStatus.CanFocus then
    dbStatus.SetFocus;
end;




function TfrmCadOrcamento.fValidaCampos: boolean;
var
  Erro: string;
begin
  result := true;
  Erro := '';

  if dbStatus.Text = '' then
    Erro := Erro + 'Status' + #13;
  //if dbe_IDTIPOPEDIDO.Text = '' then
  //  Erro := Erro + 'Tipo de Pedido' + #13;
  if dbDataEmissao.Date = 0 then
    Erro := Erro + 'Data Emissão' + #13;
  if dbDataEntrega.Date = 0 then
    Erro := Erro + 'Data Entrega' + #13;
  if dbPrazoEntrega.Text = '' then
    Erro := Erro + 'Prazo de Entrega' + #13;
  if dbe_CodFilial.Text = '' then
    Erro := Erro + 'Filial' + #13;
  if dbe_CodLoc.Text = '' then
    Erro := Erro + 'Local de Estoque' + #13;
  if dbe_CodCFO.Text = '' then
    Erro := Erro + 'Cliente' + #13;
  if dbe_CodNat.Text = '' then
    Erro := Erro + 'Natureza' + #13;
  if dbe_CODCPG.Text = '' then
    Erro := Erro + 'Condição de Pagamento' + #13;
  if dbe_CODRPR.Text = '' then
    Erro := Erro + 'Representante' + #13;
  if dbComissao.Text = '' then
    Erro := Erro + 'Comissão' + #13;
  if dbe_IDRevisaoORCAMENTO.Text = '' then
    Erro := Erro + 'Revisão de Orçamento' + #13;
  if dbe_CodTmv.Text = '' then
    Erro := Erro + 'Tipo de Movimento (Integração)' + #13;
  if dbe_Serie.Text = '' then
    Erro := Erro + 'Série (Integração)' + #13;
  if dbPedidoCliente.Text = '' then
    Erro := Erro + 'N° Pedido Cliente' + #13;
  if dbContato.Text = '' then
    Erro := Erro + 'Contato do Orçamento' + #13;
  if dbe_CodTra.Text = '' then
    Erro := Erro + 'Transportadora' + #13;
{  if dbOBS.Text = '' then
    Erro := Erro + 'Observações' + #13;  }
  if dbDesconto.Text = '' then
    Erro := Erro + 'Desconto' + #13;
  if dbProximoContato.Date = 0 then
    Erro := Erro + 'Próximo Contato' + #13;
  if cxDBRadioGroup1.ItemIndex = -1 then
    Erro := Erro + 'Pintura Externa e Interna' + #13;


  if dmOrcamento.cdsOrcamentoSTATUS.AsString = 'Expedição' then
  begin
    dmOrcamento.cdsItemOrcamento.DisableControls;
    dmOrcamento.cdsItemOrcamento.First;

    while not dmOrcamento.cdsItemOrcamento.Eof do
    begin
      if (dmOrcamento.cdsItemOrcamentoVOLUME.AsString = '') then
      begin
        Erro := Erro + 'Itens com Volume em Branco' + #13;
        break;
      end;

      if not (dmOrcamento.cdsItemOrcamentoPesoLiquido.AsFloat > 0) then
      begin
        Erro := Erro + 'Itens com Peso Liq. Vazio' + #13;
        break;
      end;

      dmOrcamento.cdsItemOrcamento.Next;
    end;

    dmOrcamento.cdsItemOrcamento.First;
    dmOrcamento.cdsItemOrcamento.EnableControls;
  end;


 { if dbStatus.Items.Text = 'Orçamento' then
    if dbe_IDMOTIVO.Text = '' then
      Erro := Erro + 'Motivo Orçamento' + #13;

  if dbStatus.Items.Text = 'Orçamento Perdido' then
    if dbe_IDMotivo.Text = '' then
      Erro := Erro + 'Motivo Orçamento Perdido' + #13;  }

  if (dmOrcamento.cdsOrcamentoSTATUS.AsString = 'Reposição de Estoque') then
    Erro := '';

  if Trim(Erro) <> '' then
  begin
    Application.MessageBox(PChar('Atenção, campos obrigatórios:' + #13 + #13 + Erro), 'CRMi', MB_ICONWARNING);
    result := False;
  end;
end;

procedure TfrmCadOrcamento.GeraLogStatus(idmov:Integer; status :String);
var
 txt : String;
begin
  {txt :=  ' INSERT INTO CRMLOGSTATUS (CODCOLIGADA,IDMOV,STATUS, ' +
          ' DATA,USUARIO) VALUES (' + IntToStr(fgetColigada) + ',' +
          IntToStr(idmov) + ',' +  QuotedStr(status) + ',' +
          QuotedStr(FormatDateTime('DD/MM/YYYY HH:mm:ss',now)) + ',' +
          QuotedStr(fGetUsuario) + ')';

  pExec(txt);    }
end;





procedure TfrmCadOrcamento.pCalcular;
begin
  with dmOrcamento, dmPrincipal do
  begin

    if not (cdsOrcamento.State in [dsEdit, dsInsert]) then
      cdsOrcamento.Edit;

    sqlAux1.Close;
    sqlAux1.CommandText := ' SELECT ISNULL( SUM(VALORTOTAL) ,0) VTOTAL, ISNULL( ROUND(SUM(VALORIPI),2) ,0) VTIPI, ISNULL( ISNULL(SUM(VALORST),0),0) VTST ' +
                           ' FROM CRMITEMMOVIMENTO WHERE IDMOV = ' + IntToStr(cdsOrcamentoIDMOV.AsInteger);
    sqlAux1.Open;

    cdsOrcamentoVALORBRUTO.AsFloat := sqlAux1.FieldByName('VTOTAL').AsFloat;
    cdsOrcamentoVALORIPI.AsFloat   := sqlAux1.FieldByName('VTIPI').AsFloat;
    if sqlAux1.FieldByName('VTST').AsFloat > 0 then
      cdsOrcamentoVALORST.AsFloat := sqlAux1.FieldByName('VTST').AsFloat
    else
      cdsOrcamentoVALORST.AsFloat := 0;

    cdsOrcamentoVALORLIQUIDO.AsFloat := cdsOrcamentoVALORBRUTO.AsFloat + cdsOrcamentoVALORIPI.AsFloat + cdsOrcamentoVALORST.AsFloat;
  end;
end;

procedure TfrmCadOrcamento.pCancelar;
begin
  inherited;
  with dmOrcamento.cdsOrcamento do
    if (State in [dsInsert, dsEdit]) then
    begin
      Cancel;
      RevertRecord;
      btnRecalculoClick(nil);
    end;
end;

procedure TfrmCadOrcamento.pEditar;
begin
  inherited;
  with dmOrcamento.cdsOrcamento do
    if (FieldByName('IDMOV').AsInteger > 0) then
      Edit;
end;

procedure TfrmCadOrcamento.pExcluir;
var
  txt :string;
begin
  inherited;
  with dmOrcamento do
  begin
    Try
      if cdsOrcamentoINTEGRADO.AsString = 'S' then
      begin
        Application.MessageBox('Pedido Integrado! Não pode excluído!','CRMi', MB_ICONWARNING);
        Abort;
      end;

      txt := 'delete from CRMESTRUVENDAPRODUTOS '+
               'where codcoligada = ' + IntToStr(cdsItemOrcamentoCODCOLIGADA.AsInteger)+' '+
                 'and idmov = '+ IntToStr(cdsItemOrcamentoIDMOV.AsInteger);
      pExec(txt);

      txt := 'delete from CRMPEDITEMACESS '+
               'where codcoligada = ' + IntToStr(cdsItemOrcamentoCODCOLIGADA.AsInteger)+' '+
                 'and idmov = '+ IntToStr(cdsItemOrcamentoIDMOV.AsInteger);
      pExec(txt);

      txt := 'delete from CRMPEDITEMACESS2 '+
               'where codcoligada = ' + IntToStr(cdsItemOrcamentoCODCOLIGADA.AsInteger)+' '+
                 'and idmov = '+ IntToStr(cdsItemOrcamentoIDMOV.AsInteger);
      pExec(txt);

      txt := 'delete from CRMPEDITEMACESS2 '+
               'where codcoligada = ' + IntToStr(cdsItemOrcamentoCODCOLIGADA.AsInteger)+' '+
                 'and idmov = '+ IntToStr(cdsItemOrcamentoIDMOV.AsInteger);
      pExec(txt);

      txt := 'delete from crmPedItemAcessBARRAMENTOS '+
               'where codcoligada = ' + IntToStr(cdsItemOrcamentoCODCOLIGADA.AsInteger)+' '+
                 'and idmov = '+ IntToStr(cdsItemOrcamentoIDMOV.AsInteger);
      pExec(txt);

      txt := ' DELETE FROM CRMITEMMOVIMENTO ' +
             '  WHERE ((CODCOLIGADA = ' + inttostr(fGetColigada)+') OR (CODCOLIGADA = 0)) '+
             '    AND IDMOV = ' + IntToStr(cdsOrcamentoIDMOV.AsInteger);
      pExec(txt);

      txt := ' DELETE FROM CRMMOVIMENTO ' +
             '  WHERE ((CODCOLIGADA = ' + inttostr(fGetColigada)+') OR (CODCOLIGADA = 0)) '+
             '    AND IDMOV = ' + IntToStr(cdsOrcamentoIDMOV.AsInteger);
      pExec(txt);

      btnAtualizarClick(Nil);
    Except
    End;
  end;
end;

function TfrmCadOrcamento.pGravar: boolean;
var
  bGeraLog:Boolean;
  idmov :Integer;
  statuseng :String;
begin
  result := false;
  bGeraLog := false;
  idmov := dmOrcamento.cdsOrcamentoIDMOV.AsInteger;
  statuseng := dmOrcamento.cdsOrcamentoSTATUSENG.AsString;

  with dmOrcamento do
  begin
    if bAlteracao then
      btnRecalculoClick(nil);

    if (cdsOrcamentoSTATUS.AsString = ('Expedição')) and (cdsItemOrcamento.ChangeCount > 0) then
      cdsItemOrcamento.ApplyUpdates(0);

    if (cdsOrcamentoSTATUS.AsString = ('Engenharia')) and (cdsOrcamentoSTATUSENG.NewValue <> cdsOrcamentoSTATUSENG.OldValue) then
    begin
      bGeraLog := True;

      if (statuseng = 'Executando') and (cdsOrcamentoINICIOPROJETO.IsNull) then
        cdsOrcamentoINICIOPROJETO.AsDateTime := now;

    //  cdsOrcamentoMOTIVOPAUSA.Clear;
      pAbreCadastro(TfrmMotivoAlteraStatus,frmMotivoAlteraStatus);

    end;

    if cdsOrcamento.State <> dsBrowse then
      cdsOrcamento.Post;

    if (cdsOrcamento.ApplyUpdates(0) > 0) then
      raise Exception.Create('Erro ao incluir registro')
    else
    if bGeraLog then
      GeraLogStatus(idmov,statuseng);

    result := true;
  end;
end;

procedure TfrmCadOrcamento.pNovo;
begin
  inherited;
  with dmOrcamento.cdsOrcamento do
  if (State in [dsBrowse]) then
     Append
  else if (State in [dsInsert, dsEdit]) then
    raise Exception.Create('Erro salve o registro antes')
  else // if State in [dsInactive] then
    raise Exception.Create('Erro ao criar registro');
end;



procedure TfrmCadOrcamento.PopupMenu1Popup(Sender: TObject);
begin
  inherited;
  menucopiaritem.Visible := not (dmOrcamento.cdsItemOrcamento.IsEmpty) and  (btEditarItem.Enabled);
end;

procedure TfrmCadOrcamento.pRefresh;
var
  seq: integer;
begin
  inherited;

  with dmOrcamento.cdsOrcamento do
  begin
    if chv = -1 then
    begin
      chv := FieldByName('IDMOV').AsInteger;
      Close;
      Open;
      Locate('IDMOV', chv, []);
    end
    else
    begin
      Close;
      dmOrcamento.sqlOrcamento.CommandText := ' SELECT * FROM ( ' + dmOrcamento.sqlPadrao +  ' ) X ' + ' WHERE IDMOV = ' + IntToStr(chv) ;
      Open;
    end;
    chv := -1;

    seq := -1;
    if dmOrcamento.cdsItemOrcamento.Active then
      seq := dmOrcamento.cdsItemOrcamentoNSEQITEM.AsInteger;
    dmOrcamento.cdsItemOrcamento.Close;
    dmOrcamento.cdsItemOrcamento.Params.ParamByName('IDMOV').AsInteger := FieldByName('IDMOV').AsInteger;
    dmOrcamento.cdsItemOrcamento.Params.ParamByName('CODCOLIGADA').AsInteger := FieldByName('CODCOLIGADA').AsInteger;
    dmOrcamento.cdsItemOrcamento.Open;
    if seq <> -1 then
      dmOrcamento.cdsItemOrcamento.Locate('NSEQITEM', seq, []);
  end;
end;

procedure TfrmCadOrcamento.pSetaDireitos;
var
  bstatus :Boolean;
begin
  inherited;
  bStatus := (dmOrcamento.cdsOrcamentoSTATUS.AsString = 'Engenharia') or
             (dmOrcamento.cdsOrcamentoSTATUS.AsString = 'Planejamento');

  btnAdicionar.Enabled := frmPrincipal.A060401.Enabled and not(bStatus);
  btnConfirmar.Enabled := frmPrincipal.A060402.Enabled;
  btnEditar.Enabled := frmPrincipal.A060403.Enabled and not(bStatus);
  dmOrcamento.dtsOrcamento.AutoEdit := frmPrincipal.A060403.Enabled and not(bStatus);
  btnExcluir.Enabled := frmPrincipal.A060404.Enabled and not(bStatus);
  btnAtualizar.Enabled := frmPrincipal.A060405.Enabled;
end;

procedure TfrmCadOrcamento.pVerificaMotivo;
begin
 { with dmOrcamento do
  begin
    if cdsOrcamento.State in [dsInsert] then
    begin
        lblMotivo.Visible := true;
        lblMotivo.Caption := 'Motivo Orçamento';
        dbe_IDMOTIVO.Visible := true;
        dbeMotivo_DESCRICAO.Visible := true;
    end
    else
    begin
      if cdsOrcamentoSTATUS.AsString = 'Orçamento' then
      begin
        lblMotivo.Visible := true;
        lblMotivo.Caption := 'Motivo Orçamento';
        dbe_IDMOTIVO.Visible := true;
        dbeMotivo_DESCRICAO.Visible := true;
      end
      else
      if cdsOrcamentoSTATUS.AsString = 'Orçamento Perdido' then
      begin
        lblMotivo.Visible := true;
        lblMotivo.Caption := 'Motivo Orçamento Perdido';
        dbe_IDMOTIVO.Visible := true;
        dbeMotivo_DESCRICAO.Visible := true;
      end
      else
      if cdsOrcamentoSTATUS.AsString = 'Orçamento/Compra' then
      begin
        lblMotivo.Visible := true;
        lblMotivo.Caption := 'Motivo Orçamento/Compra';
        dbe_IDMOTIVO.Visible := true;
        dbeMotivo_DESCRICAO.Visible := true;
      end
      else
      begin
        lblMotivo.Visible := false;
        dbe_IDMOTIVO.Visible := false;
        dbeMotivo_DESCRICAO.Visible := false;
      end;
    end;
  end;   }
end;

procedure TfrmCadOrcamento.pVerificaStatus;
begin
  with dmOrcamento do
  begin
    if not ( cdsOrcamento.State in [dsInsert] ) then
    begin
      if cdsOrcamentoSTATUS.AsString = 'Pedido de Venda' then
      begin
        dbStatus.Items.Clear;
        dbStatus.Items.Add('Orçamento');
        dbStatus.Items.Add('Orçamento Perdido');
        dbStatus.Items.Add('Orçamento/Compra');
        dbStatus.Items.Add('Cancelado');
        dbStatus.Items.Add('Pedido de Venda');
        dbStatus.Items.Add('Reposição de Estoque');
        dbStatus.Values.Clear;
        dbStatus.Values.Add('Orçamento');
        dbStatus.Values.Add('Orçamento Perdido');
        dbStatus.Values.Add('Orçamento/Compra');
        dbStatus.Values.Add('Cancelado');
        dbStatus.Values.Add('Pedido de Venda');
      end
      else if cdsOrcamentoSTATUS.AsString = 'Bloqueado' then
      begin
        dbStatus.Items.Clear;
        dbStatus.Items.Add('Orçamento');
        dbStatus.Items.Add('Orçamento Perdido');
        dbStatus.Items.Add('Orçamento/Compra');
        dbStatus.Items.Add('Cancelado');
        dbStatus.Items.Add('Bloqueado');
        dbStatus.Items.Add('Reposição de Estoque');
        dbStatus.Values.Clear;
        dbStatus.Values.Add('Orçamento');
        dbStatus.Values.Add('Orçamento Perdido');
        dbStatus.Values.Add('Orçamento/Compra');
        dbStatus.Values.Add('Cancelado');
        dbStatus.Values.Add('Bloqueado');
      end
      else
      begin
        dbStatus.Items.Clear;
        dbStatus.Items.Add('Orçamento');
        dbStatus.Items.Add('Orçamento Perdido');
        dbStatus.Items.Add('Orçamento/Compra');
        dbStatus.Items.Add('Cancelado');
        dbStatus.Items.Add('Reposição de Estoque');
        dbStatus.Values.Clear;
        dbStatus.Values.Add('Orçamento');
        dbStatus.Values.Add('Orçamento Perdido');
        dbStatus.Values.Add('Orçamento/Compra');
        dbStatus.Values.Add('Cancelado');
      end;
    end;
  end;
end;





procedure TfrmCadOrcamento.pCopiaItens;
var
  txt :string;
  qAux :TSQLQuery;
  nSeq,id,idmov :Integer;
begin
  inherited;

  txt := '';
  idmov :=  dmOrcamento.cdsOrcamentoIDMOV.AsInteger;

  if dmOrcamento.PedidosGerados(dmOrcamento.cdsOrcamentoCODCOLIGADA.AsInteger,
                             dmOrcamento.cdsOrcamentoIDMOV.AsInteger,
                             dmOrcamento.cdsOrcamentoNUMEROMOV.AsString) > 0 then
  begin
    Application.MessageBox('Status não permitido para cópia de item !!','CRM',mb_ok + MB_ICONWARNING);
    Exit;
  end;

  if Application.MessageBox('Tem certeza que deseja copiar este item ?','CRM',mb_yesno + MB_ICONQUESTION) = idyes then
  begin

    CriaQuery(qAux);

    qAux.sql.Text := ' SELECT MAX(NSEQITEM) + 1 NSEQ FROM CRMITEMMOVIMENTO ' +
                     ' WHERE CODCOLIGADA = ' + IntToStr(fGetColigada) +
                     ' AND IDMOV = ' + IntToStr(idmov);
    qAux.Open;

    nSeq := qAux.Fields[0].AsInteger;

    FreeAndNil(qAux);


    txt := 'INSERT INTO CRMITEMMOVIMENTO (CODCOLIGADA, '+
                     'IDMOV, '+
                     'NSEQITEM, '+
                     'IDPRD, '+
                     'CODUND, '+
                     'DESCRICAO, '+
                     'QUANTIDADE, '+
                     'SELECAOPRECO, '+
                     'VALORUNITARIO, '+
                     'VALORTOTAL, '+
                     'VALORMANUAL,' +
                     'DATAENTREGA, '+
                     'PERCENTUALDESCONTO, '+
                     'VALORDESCONTO, '+
                     'DESENHO, '+
                     'HISTORICO, '+
                     'BASEICMS, '+
                     'ALIQUOTAICMS, '+
                     'VALORICMS, '+
                     'BASEIPI, '+
                     'ALIQUOTAIPI, '+
                     'VALORIPI, '+
                     'BASEST, '+
                     'ALIQUOTAST, '+
                     'VALORST, '+
                     'CODGRUPO, ' +
                     'CODSUBGRUPO, '+
                     'VALORQUILO, '+
                     'VALORUNITORIGINAL, '+
                     'PESOLIQUIDO,' +
                     'obsDigitada, '+
                     'obsOPC ) '+
              '(SELECT A.CODCOLIGADA, '+
                     'A.IDMOV, '+
                     IntToStr(nSEQ) + ',' +
                     'A.IDPRD, '+
                     'A.CODUND, '+
                     'A.DESCRICAO, '+
                     'A.QUANTIDADE, '+
                     'A.SELECAOPRECO, '+
                     'A.VALORUNITARIO, '+
                     'A.VALORTOTAL, '+
                     'A.VALORMANUAL,' +
                     'A.DATAENTREGA, '+
                     'A.PERCENTUALDESCONTO, '+
                     'A.VALORDESCONTO, '+
                     'A.DESENHO, '+
                     'A.HISTORICO, '+
                     'A.BASEICMS, '+
                     'A.ALIQUOTAICMS, '+
                     'A.VALORICMS, '+
                     'A.BASEIPI, '+
                     'A.ALIQUOTAIPI, '+
                     'A.VALORIPI, '+
                     'A.BASEST, '+
                     'A.ALIQUOTAST, '+
                     'A.VALORST, '+
                     'A.CODGRUPO, ' +
                     'A.CODSUBGRUPO, '+
                     'A.VALORQUILO, '+
                     'A.VALORUNITORIGINAL, '+
                     'A.PESOLIQUIDO, ' +
                     'A.obsDigitada, '+
                     'A.obsOPC '+
                'FROM CRMITEMMOVIMENTO A, '+
                'CRMMOVIMENTO B '+
                'WHERE A.CODCOLIGADA = B.CODCOLIGADA AND A.IDMOV = B.IDMOV '+
                'AND A.IDMOV = '+IntToStr(idmov)+' '+
                'AND NSEQITEM = ' + IntToStr(dmOrcamento.cdsItemOrcamentoNSEQITEM.AsInteger)+' '+
                'AND A.CODCOLIGADA = '+IntToStr(dmOrcamento.cdsOrcamentoCODCOLIGADA.AsInteger)+') ';

    pExec(txt);

    with dmPrincipal.sqlAux1 do
    begin
      txt := 'select id,'+
                    'codcoligada,'+
                    'idmov,'+
                    'nseqitem,'+
                    'id_crmEstruVenda,'+
                    'valor, '+
                    'valorOriginal, '+
                    'qtde '+
               'from crmPedItemAcess '+
              'where codcoligada = '+IntToStr(dmOrcamento.cdsOrcamentoCODCOLIGADA.AsInteger)+' '+
              'AND NSEQITEM = ' + IntToStr(dmOrcamento.cdsItemOrcamentoNSEQITEM.AsInteger)+' '+
                'and idmov = '+IntToStr(idmov)+' ';
      Close;
      CommandText := txt;
      Open;

      while not(eof) do
      begin
        id := GeraCodigo('IDPedI_EV', 'C');
        txt := 'insert into crmPedItemAcess(id, '+
                                           'id_crmEstruVenda, '+
                                           'valor, '+
                                           'valorOriginal, '+
                                           'qtde, '+
                                           'codcoligada, '+
                                           'idmov, '+
                                           'nseqitem) '+
                                   'values('+inttostr(id)+', '+
                                            fieldbyname('id_crmEstruVenda').AsString+', '+
                                            StringReplace(fieldbyname('valor').AsString,',','.', [rfReplaceAll,rfIgnoreCase])+', '+
                                            StringReplace(fieldbyname('valorOriginal').AsString,',','.', [rfReplaceAll,rfIgnoreCase])+', '+
                                            StringReplace(fieldbyname('qtde').AsString,',','.', [rfReplaceAll,rfIgnoreCase])+', '+
                                            fieldbyname('codcoligada').AsString+', '+
                                            inttostr(idmov)+', '+
                                            IntToStr(nSEQ) +') ';
        //
        dmPrincipal.sqlAux2.Close;
        dmPrincipal.sqlAux2.CommandText := txt;
        dmPrincipal.sqlAux2.ExecSQL;
        //
        Next;
      end;

      // estrutura
      txt := 'select codcoligada,'+
                    'NSEQITMMOV,'+
                    'CODCOLPRD,'+
                    'IDPRD,'+
                    'valor,'+
                    'valorOriginal,'+
                    'qtde '+
               'from CRMESTRUVENDAPRODUTOS '+
              'where codcoligada = '+IntToStr(dmOrcamento.cdsOrcamentoCODCOLIGADA.AsInteger)+' '+
              'AND NSEQITMMOV = ' + IntToStr(dmOrcamento.cdsItemOrcamentoNSEQITEM.AsInteger)+' '+
                'and idmov = '+IntToStr(idmov)+' ';
      Close;
      CommandText := txt;
      Open;

      while not(eof) do
      begin
        id := GeraCodigo( 'IDESTRUVENDAPRODUTOS', 'C' );

        txt := ' INSERT INTO CRMESTRUVENDAPRODUTOS ( '+
                   '             CODCOLIGADA,        '+
                   '             IDMOV,              '+
                   '             NSEQITMMOV,         '+
                   '							ID,                '+
                   '							CODCOLPRD,         '+
                   '							IDPRD,             '+
                   '							VALOR,             '+
                   '              VALORORIGINAL,     '+
                   '							QTDE)              '+
                   '			 VALUES (                  '+
                    IntToStr(FieldByName('codcoligada').AsInteger) +
                    ',' + IntToStr(idMov) +
                    ',' + IntToStr(nSEQ) +
                    ',' + IntToStr(id) +
                    ',' + IntToStr(FieldByName('CODCOLPRD').AsInteger) +
                    ',' + IntToStr(FieldByName('IDPRD').AsInteger) +
                    ','+ StringReplace(
                      StringReplace( FloatToStr(FieldByName('valor').AsFloat),
                      '.', '', [rfReplaceAll, rfIgnoreCase])
                    , ',', '.', [rfReplaceAll, rfIgnoreCase]) +
                    ','+ StringReplace(
                      StringReplace( FloatToStr(FieldByName('valorOriginal').AsFloat),
                      '.', '', [rfReplaceAll, rfIgnoreCase])
                    , ',', '.', [rfReplaceAll, rfIgnoreCase]) +
                    ',' + StringReplace(
                      StringReplace( FloatToStr(FieldByName('qtde').AsFloat),
                      '.', '', [rfReplaceAll, rfIgnoreCase])
                    , ',', '.', [rfReplaceAll, rfIgnoreCase])  +
                    ')';

        //
        dmPrincipal.sqlAux2.Close;
        dmPrincipal.sqlAux2.CommandText := txt;
        dmPrincipal.sqlAux2.ExecSQL;
        //
        Next;
      end;

      txt := 'select id, '+
                    'codcoligada, '+
                    'idmov, '+
                    'nseqitem, '+
                    'descricao, '+
                    'valor, '+
                    'valorOriginal, '+
                    'qtde '+
               'from crmPedItemAcess2 '+
              'where codcoligada = '+IntToStr(dmOrcamento.cdsOrcamentoCODCOLIGADA.AsInteger)+' '+
               'AND NSEQITEM = ' + IntToStr(dmOrcamento.cdsItemOrcamentoNSEQITEM.AsInteger)+' '+
                'and idmov = '+IntToStr(idmov)+' ';
      Close;
      CommandText := txt;
      Open;
      while not(eof) do
      begin
        id := GeraCodigo('IDPedI_EV2', 'C');
        txt := 'insert into crmPedItemAcess2(id, '+
                                            'codcoligada, '+
                                            'idmov, '+
                                            'nseqitem, '+
                                            'descricao, '+
                                            'valor, '+
                                            'valorOriginal, '+
                                            'qtde) '+
                                    'values('+inttostr(id)+', '+
                                             fieldbyname('CODCOLIGADA').AsString+', '+
                                             inttostr(idmov)+', '+
                                             IntToStr(nSEQ) +', '''+
                                             fieldbyname('Descricao').AsString+''', '+
                                             StringReplace(fieldbyname('Valor').AsString,',','.', [rfReplaceAll,rfIgnoreCase])+', '+
                                             StringReplace(fieldbyname('ValorOriginal').AsString,',','.', [rfReplaceAll,rfIgnoreCase])+', '+
                                             StringReplace(fieldbyname('qtde').AsString,',','.', [rfReplaceAll,rfIgnoreCase])+') ';
        //
        dmPrincipal.sqlAux2.Close;
        dmPrincipal.sqlAux2.CommandText := txt;
        dmPrincipal.sqlAux2.ExecSQL;
        //
        Next;
      end;

      // barramento
      txt := ' select codcoligada,' +
             '        nseqitem,' +
             '        descricao,' +
             '        valor,' +
             '        valorOriginal,'+
             '        qtde,' +
             '        sel ' +
             ' from crmPedItemAcessBARRAMENTOS ' +
             ' where codcoligada = ' + IntToStr(dmOrcamento.cdsOrcamentoCODCOLIGADA.AsInteger)+' '+
             ' AND NSEQITEM = ' + IntToStr(dmOrcamento.cdsItemOrcamentoNSEQITEM.AsInteger)+' '+
             '   and idmov = ' + IntToStr(idmov)+' ';
      Close;
      CommandText := txt;
      Open;
      while not(eof) do
      begin
        id := GeraCodigo('IDPedI_BARRAMENTO', 'C');
        txt := 'insert into crmPedItemAcessBARRAMENTOS(id, '+
                                                      'codcoligada, '+
                                                      'idmov, '+
                                                      'nseqitem, '+
                                                      'descricao, '+
                                                      'valor, '+
                                                      'valorOriginal, '+
                                                      'qtde,  '+
                                                      'sel )  '+
                                              'values('+inttostr(id)+', '+
                                                       fieldbyname('CODCOLIGADA').AsString+', '+
                                                       inttostr(idmov)+', '+
                                                       IntToStr(nSEQ) + ', '''+
                                                       fieldbyname('Descricao').AsString+''', '+
                                                       StringReplace(fieldbyname('Valor').AsString,',','.', [rfReplaceAll,rfIgnoreCase])+','+
                                                       StringReplace(fieldbyname('ValorOriginal').AsString,',','.', [rfReplaceAll,rfIgnoreCase])+','+
                                                       StringReplace(fieldbyname('qtde').AsString,',','.', [rfReplaceAll,rfIgnoreCase])+','+
                                                       IntToStr(fieldbyname('sel').AsInteger) +
                                               ') ';
        //
        dmPrincipal.sqlAux2.Close;
        dmPrincipal.sqlAux2.CommandText := txt;
        dmPrincipal.sqlAux2.ExecSQL;
        //
        Next;
      end;

      btnAtualizarClick(self);
      btnRecalculoClick(self);
    end;
  end;
end;

end.
