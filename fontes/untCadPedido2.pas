unit untCadPedido2;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, untCadPedido, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, dxSkinsCore, dxSkinBlack,
  dxSkinOffice2013White, dxSkinTheAsphaltWorld, dxSkinscxPCPainter,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator, Data.DB,
  cxDBData, Vcl.ImgList, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid, Vcl.StdCtrls,
  Vcl.DBCtrls, Vcl.ExtCtrls, JvExStdCtrls, JvCombobox, JvDBCombobox, JvExMask,
  JvToolEdit, JvDBControls, Vcl.Mask, JvExExtCtrls, JvNetscapeSplitter,
  JvExControls, JvLabel, dxGDIPlusClasses, JvXPCore, JvXPButtons, Vcl.ComCtrls,
  cxCheckBox, cxImageComboBox, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinXmas2008Blue,DBxCommon, cxContainer, cxTextEdit, cxMaskEdit,
  cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, cxSpinEdit,
  cxTimeEdit, cxDBEdit, dxSkinMetropolis, dxSkinMetropolisDark,
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, System.ImageList, Vcl.Menus, cxGroupBox,
  cxRadioGroup, Data.FMTBcd, Datasnap.DBClient, Datasnap.Provider, Data.SqlExpr,
  cxMemo, JvExtComponent, JvPanel, cxLabel;

type
  TfrmCadPedido2 = class(TfrmCadPedido)
    lblNumMov: TLabel;
    dbedtnummov: TDBEdit;
    cxGrid1DBTableView1SEL: TcxGridDBColumn;
    cxGrid1DBTableView1ENVIADO: TcxGridDBColumn;
    dbstatuseng: TDBEdit;
    cxGridDBTableView3ENVIADO: TcxGridDBColumn;
    cxGridDBTableView1ENVIADO: TcxGridDBColumn;
    cxGridDBTableView2ENVIADO: TcxGridDBColumn;
    DBText8: TDBText;
    Label46: TLabel;
    cbstatuseng: TJvDBComboBox;
    lblstatuseng: TLabel;
    TabSolCompra: TTabSheet;
    PcSolCompra: TPageControl;
    TabVisao: TTabSheet;
    TabDados: TTabSheet;
    Panel10: TPanel;
    btNovoItem: TJvXPButton;
    btExcluiItem: TJvXPButton;
    cxGrid5: TcxGrid;
    cxGridDBTableView4: TcxGridDBTableView;
    cxGridLevel4: TcxGridLevel;
    Label47: TLabel;
    Label48: TLabel;
    Label49: TLabel;
    Label50: TLabel;
    Label51: TLabel;
    Label52: TLabel;
    JvDBDateEdit2: TJvDBDateEdit;
    dbQuantidade: TDBEdit;
    db_PRECO1: TDBEdit;
    dbVlTotal: TDBEdit;
    dbe_CODIGOAUXILIAR: TDBEdit;
    dbe_NOMEFANTASIA: TDBEdit;
    dbe_CODUNDCONTROLE: TDBEdit;
    btSalvarItem: TJvXPButton;
    btCancelarItem: TJvXPButton;
    cxGridDBTableView4NSEQITMMOV: TcxGridDBColumn;
    cxGridDBTableView4CODIGOPRD: TcxGridDBColumn;
    cxGridDBTableView4NOMEFANTASIA: TcxGridDBColumn;
    cxGridDBTableView4QUANTIDADE: TcxGridDBColumn;
    cxGridDBTableView4PRECOUNITARIO: TcxGridDBColumn;
    cxGridDBTableView4VALORTOTALITEM: TcxGridDBColumn;
    cxGridDBTableView4CODUND: TcxGridDBColumn;
    cxGridDBTableView4CODIGOAUXILIAR: TcxGridDBColumn;
    cxGridDBTableView4DATAENTREGA: TcxGridDBColumn;
    Panel11: TPanel;
    Label53: TLabel;
    DBText7: TDBText;
    DBText9: TDBText;
    btExcluiSolicitacao: TJvXPButton;
    Label54: TLabel;
    Label55: TLabel;
    DBText10: TDBText;
    Label56: TLabel;
    dbPrevLiberacao: TJvDBDateEdit;
    lblProjetista: TLabel;
    dbProjetista: TcxDBLookupComboBox;
    Label57: TLabel;
    DBText11: TDBText;
    dbtempoprojeto: TcxDBTimeEdit;
    lbltempoprojeto: TLabel;
    Label61: TLabel;
    DBE_CODIGOPRD: TDBEdit;
    pMenuItem: TPopupMenu;
    FichaTcnica1: TMenuItem;
    pMenuAcessorio: TPopupMenu;
    FichaTcnica2: TMenuItem;
    pMenuExtra: TPopupMenu;
    MenuItem1: TMenuItem;
    Label62: TLabel;
    DBMemo1: TDBMemo;
    TabMovSol: TTabSheet;
    cxGrid8: TcxGrid;
    cxGridDBTableView5: TcxGridDBTableView;
    cxGridLevel5: TcxGridLevel;
    cxGridDBTableView5IDMOV: TcxGridDBColumn;
    cxGridDBTableView5NUMEROMOV: TcxGridDBColumn;
    cxGridDBTableView5DATAEMISSAO: TcxGridDBColumn;
    cxGridDBTableView5VALORLIQUIDO: TcxGridDBColumn;
    Panel12: TPanel;
    JvXPButton1: TJvXPButton;
    JvXPButton4: TJvXPButton;
    ItensComerciais1: TMenuItem;
    ItensComerciais2: TMenuItem;
    mExtraItensComerciais: TMenuItem;
    cxGridDBTableView3PESOLIQUIDO: TcxGridDBColumn;
    cxGridDBTableView3VOLUME: TcxGridDBColumn;
    cxGridDBTableView3QTDEBAIXADA: TcxGridDBColumn;
    cxGridDBTableView3SALDO: TcxGridDBColumn;
    dbeditstatus: TDBEdit;
    cxGridDBTableView1EXISTEFICHA: TcxGridDBColumn;
    cxGridDBTableView2EXISTEFICHA: TcxGridDBColumn;
    cxGridDBTableView3EXISTEFICHA: TcxGridDBColumn;
    TabSheet4: TTabSheet;
    cxGrid10: TcxGrid;
    cxGridDBTableView7: TcxGridDBTableView;
    cxGridLevel7: TcxGridLevel;
    cxDBMemo3: TcxDBMemo;
    cxGridDBTableView7Column1: TcxGridDBColumn;
    cxGridDBTableView7Column2: TcxGridDBColumn;
    cxGridDBTableView7Column3: TcxGridDBColumn;
    cxGridDBTableView7Column4: TcxGridDBColumn;
    cxGridDBTableView5Column1: TcxGridDBColumn;
    cxGridDBTableView5Column2: TcxGridDBColumn;
    cxGridDBTableView5Column3: TcxGridDBColumn;
    cxGridDBTableView5Column4: TcxGridDBColumn;
    dtMetaFinalizacao: TJvDBDateEdit;
    lbDataFinalizacao: TLabel;
    dbHorasProjeto: TDBEdit;
    N1: TMenuItem;
    MarcarTodos1: TMenuItem;
    DesmarcarTodos1: TMenuItem;
    Panel5: TPanel;
    Label63: TLabel;
    Label64: TLabel;
    DBMemo2: TDBMemo;
    DBMemo3: TDBMemo;
    cxDBInspecao: TcxDBRadioGroup;
    cxGridDBTableView2ALTERADO: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure btEditarItemClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btconfirmadesmClick(Sender: TObject);
    procedure btcanceladesmClick(Sender: TObject);
    procedure btdesmembrarClick(Sender: TObject);
    procedure cxGrid1DBTableView1DblClick(Sender: TObject);
    procedure btnAtualizarClick(Sender: TObject);
    procedure cxGridDBTableView1SELPropertiesEditValueChanged(Sender: TObject);
    procedure cxGridDBTableView2SELPropertiesEditValueChanged(Sender: TObject);
    procedure cxGridDBTableView3SELPropertiesEditValueChanged(Sender: TObject);
    procedure btNovoItemClick(Sender: TObject);
    procedure btExcluiItemClick(Sender: TObject);
    procedure btSalvarItemClick(Sender: TObject);
    procedure btCancelarItemClick(Sender: TObject);
    procedure dbe_CODIGOAUXILIARExit(Sender: TObject);
    procedure dbQuantidadeExit(Sender: TObject);
    procedure cxGridDBTableView4DblClick(Sender: TObject);
    procedure btExcluiSolicitacaoClick(Sender: TObject);
    procedure btnovamaquinaClick(Sender: TObject);
    procedure btSalvaMaquinaClick(Sender: TObject);
    procedure btCancelaMaquinaClick(Sender: TObject);
    procedure btexcluirmaquinaClick(Sender: TObject);
    procedure db_codigoprdExit(Sender: TObject);
    procedure btSalvaChapaClick(Sender: TObject);
    procedure btCancelaChapaClick(Sender: TObject);
    procedure btNovaChapaClick(Sender: TObject);
    procedure btExcluirChapaClick(Sender: TObject);
    procedure FichaTcnica1Click(Sender: TObject);
    procedure FichaTcnica2Click(Sender: TObject);
    procedure MenuItem1Click(Sender: TObject);
    procedure TabVisaoShow(Sender: TObject);
    procedure TabMovSolShow(Sender: TObject);
    procedure cxGridDBTableView5DblClick(Sender: TObject);
    procedure JvXPButton4Click(Sender: TObject);
    procedure ItensComerciais1Click(Sender: TObject);
    procedure ItensComerciais2Click(Sender: TObject);
    procedure mExtraItensComerciaisClick(Sender: TObject);
    procedure TabHoraMaquinasShow(Sender: TObject);
    procedure cxGridDBTableView1CustomDrawCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var ADone: Boolean);
    procedure cxGridDBTableView2CustomDrawCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var ADone: Boolean);
    procedure cxGridDBTableView3CustomDrawCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var ADone: Boolean);
    procedure cbstatusengEnter(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btInserirItemClick(Sender: TObject);
    procedure btnAdiantarClick(Sender: TObject);
    procedure menucopiaritemClick(Sender: TObject);
    procedure btnAdicionarClick(Sender: TObject);
    procedure btnEditarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure MarcarTodos1Click(Sender: TObject);
    procedure DesmarcarTodos1Click(Sender: TObject);
  private
   procedure pVerificaStatus;
   procedure pModoSelecao(bhabilita: Boolean);
   procedure pSelecionaTudo(bSeleciona: Boolean = True);
   procedure pDesmembraItens;
   procedure pVoltarNaoEnviado(CodColigada, IdMov: Integer);
   procedure pEditaSolicitacao(bEdicao:Boolean);
   procedure pEditaMaquina(bEdicao:Boolean);
   procedure pEditaChapa(bEdicao:Boolean);
   procedure CalculaTotalItmSolCompra;
   procedure AtualizaSolicitacao(idmov:Integer);
   function fValidaCamposSolCompra: boolean;
   function fValidaCamposMaquinas: boolean;
   function fValidaCamposChapa: boolean;
   function NaoExisteChecado :boolean;
   function ExisteChecado :boolean;

  public
    procedure HabilitaDesabilitaSolCompra(idmov :integer);
  end;

var
  frmCadPedido2: TfrmCadPedido2;

implementation

uses udmPedido,untCadItemPedido2,untVisaoPedido,untCopiaPedido, untFuncoes,udmPrincipal, untTelaGeralModalFichaTecnica,
  udmTelaGeralModalFichaTecnica, untEditaSolCompra, untSolicitacaoCompra,
  udmTelaGeralModalItensCom, untTelaGeralModalItensCom, untPrincipal;

{$R *.dfm}



procedure TfrmCadPedido2.AtualizaSolicitacao(idmov:Integer);
var
  valorbruto :Double;
  sValorBruto :String;
  txt :String;
begin
  valorBruto := dmPedido.cdsSolCompraTOTALGERAL.Value;
  sValorBruto := StringReplace(StringReplace(FloatToStr(valorbruto), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]);

  txt := ' UPDATE TMOV SET VALORBRUTO = ' + sValorBruto + ',' +
         ' VALORLIQUIDO = ' + sValorBruto + ',' +
         ' VALOROUTROS = ' + sValorBruto + ',' +
         ' VALORBRUTOINTERNO = ' + sValorBruto +
         ' WHERE IDMOV = ' + IntToStr(idmov) +
         ' AND CODCOLIGADA = ' + IntToStr(fGetColigada);

  pExec(txt);

  txt := ' UPDATE TITMMOVHISTORICO SET HISTORICOLONGO = ' + QuotedStr(dmPedido.cdsSolCompraHISTORICO.AsString)  +
         ' WHERE IDMOV = ' + IntToStr(idmov) +
         ' AND CODCOLIGADA = ' + IntToStr(fGetColigada) +
         ' AND NSEQITMMOV = ' + dmPedido.cdsSolCompraNSEQITMMOV.AsString;

  pExec(txt);

  txt := ' UPDATE CRMMOVSOLICITACAO SET ' +
         ' DATAALTERACAO = ' + QuotedStr(FormatDateTime('MM/DD/YYYY HH:NN:SS', (now))) + ',' +
         ' USUARIOALTERACAO = ' + QuotedStr(fGetUsuario) +
         ' WHERE IDMOVSOL = ' + IntToStr(idmov) +
         ' AND CODCOLIGADA = ' + IntToStr(fGetColigada);

  pExec(txt);

end;

procedure TfrmCadPedido2.btCancelaChapaClick(Sender: TObject);
begin
  inherited;
  if dmPedido.cdsChapas.State in [dsInsert,dsEdit] then
    dmPedido.cdsChapas.Cancel;

  pEditaChapa(False);
end;

procedure TfrmCadPedido2.btcanceladesmClick(Sender: TObject);
begin
  inherited;
  pModoSelecao(false);
end;

procedure TfrmCadPedido2.btCancelaMaquinaClick(Sender: TObject);
begin
  inherited;
  if dmPedido.cdsMaquinas.State in [dsInsert,dsEdit] then
    dmPedido.cdsMaquinas.Cancel;

  pEditaMaquina(False);
end;

procedure TfrmCadPedido2.btCancelarItemClick(Sender: TObject);
begin
  inherited;
  if dmPedido.cdsSolCompra.State in [dsInsert,dsEdit] then
      dmPedido.cdsSolCompra.cancel;

  pEditaSolicitacao(false);
end;

procedure TfrmCadPedido2.btconfirmadesmClick(Sender: TObject);
begin
  inherited;
  if (cbStatus.Text = '') then
  begin
    Application.MessageBox('Informe o status do movimento a ser gerado.','CRM',mb_ok + MB_ICONWARNING);
    Abort;
  end;

  if Application.MessageBox(PChar('Confirma o desmembramento dos itens selecionados para ' + cbStatus.Text + ' ?'),'CRM',
    mb_yesno + MB_ICONQUESTION) = idyes then
  begin
    pModoSelecao(False);
    pDesmembraItens;
    if frmCadItemPedido2 <> nil then
      frmCadItemPedido2.Close;

    pSelecionaTudo(false);

    if dmPedido.cdsPedido.State in[dsEdit,dsInsert] then
    begin
      dmPedido.cdsPedido.Post;
      dmPedido.cdsPedido.ApplyUpdates(0);
    end
    else
    begin
      dmPedido.cdsPedido.Edit;
      dmPedido.cdsPedido.Post;
      dmPedido.cdsPedido.ApplyUpdates(0);
    end;

    dmPedido.pCarregaAcessorios;
    pRefresh;
  end;
end;

procedure TfrmCadPedido2.btdesmembrarClick(Sender: TObject);
begin
  if dmPedido.BloqueioEdicao then
  begin
    Application.MessageBox('Movimento em edição por outro usuário!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  inherited;
//  if (dbEditStatus.Text = 'Expedição') and (cbStatus.Text = 'Expedição') then
 //   pVoltarNaoEnviado(dmPedido.cdsItemPedidoCODCOLIGADA.AsInteger, dmPedido.cdsItemPedidoIDMOV.AsInteger);

  pModoSelecao(true);
end;

procedure TfrmCadPedido2.btEditarItemClick(Sender: TObject);
begin
  if dmPedido.BloqueioEdicao then
  begin
    Application.MessageBox('Movimento em edição por outro usuário!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  if dmPedido.cdsPedido.State in([dsinsert])then
  begin
    MessageDlg('Salvar o Pedido Antes!', mtError, [mbOK], 0);
    exit;
  end;

  if frmCadItemPedido2 = nil then
    Application.CreateForm(TfrmCadItemPedido2, frmCadItemPedido2);

  frmCadItemPedido2.ShowModal;
end;

procedure TfrmCadPedido2.btExcluiItemClick(Sender: TObject);
var
  idmov :Integer;
begin
  inherited;
  if dmPedido.cdsSolCompra.State in [dsInsert,dsEdit] then
    dmPedido.cdsSolCompra.Cancel;

  idmov :=  dmPedido.cdsSolCompraIDMOV.AsInteger;

  if not (dmPedido.cdsSolCompra.IsEmpty) and
  (Application.MessageBox('Confirma a exclusão deste item da solicitação ?','CRM',MB_YESNO + MB_ICONQUESTION) = idyes) then
  begin
    dmPedido.cdsSolCompra.delete;

    if (dmPedido.cdsSolCompra.ApplyUpdates(0) = 0) then
      AtualizaSolicitacao(idmov);
  end;
end;

procedure TfrmCadPedido2.btExcluirChapaClick(Sender: TObject);
begin
  inherited;
  if not (dmPedido.cdsChapas.IsEmpty) and
         (Application.MessageBox('Deseja excluir este registro ?','CRM',mb_yesno + mb_iconquestion) = idyes) then
  begin
    dmPedido.cdsChapas.Delete;
    dmPedido.cdsChapas.ApplyUpdates(0);
  end;
end;

procedure TfrmCadPedido2.btexcluirmaquinaClick(Sender: TObject);
begin
  inherited;
  if not (dmPedido.cdsMaquinas.IsEmpty) and
         (Application.MessageBox('Deseja excluir este registro ?','CRM',mb_yesno + mb_iconquestion) = idyes) then
  begin
    dmPedido.cdsMaquinas.Delete;
    dmPedido.cdsMaquinas.ApplyUpdates(0);
  end;
end;

procedure TfrmCadPedido2.btnAdiantarClick(Sender: TObject);
begin
  if dmPedido.BloqueioEdicao then
  begin
    Application.MessageBox('Movimento em edição por outro usuário!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  inherited;

end;

procedure TfrmCadPedido2.btnAdicionarClick(Sender: TObject);
begin
  if dmPedido.BloqueioEdicao then
  begin
    Application.MessageBox('Movimento em edição por outro usuário!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;
  inherited;

end;

procedure TfrmCadPedido2.btnAtualizarClick(Sender: TObject);
begin
  inherited;
  dmPedido.pCarregaAcessorios;

  dmPedido.cdsExtraParcial.Close;
  dmPedido.sqlExtraParcial.ParamByName('IDMOV').AsInteger := dmpedido.cdsItemPedidoIDMOV.AsInteger;
  dmPedido.sqlExtraParcial.ParamByName('CODCOLIGADA').AsInteger := dmpedido.cdsPedidoCODCOLIGADA.AsInteger;
  dmPedido.cdsExtraParcial.Open;

  cbstatuseng.Visible := (dmPedido.cdsPedidoSTATUSENG.AsString <> 'Concluído');
end;

procedure TfrmCadPedido2.btnConfirmarClick(Sender: TObject);
begin
  dmPedido.StatusNovo := cbstatuseng.Text;

  inherited;
end;

procedure TfrmCadPedido2.btnEditarClick(Sender: TObject);
begin
  if dmPedido.BloqueioEdicao then
  begin
    Application.MessageBox('Movimento em edição por outro usuário!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  inherited;

end;

procedure TfrmCadPedido2.btnExcluirClick(Sender: TObject);
begin
  if dmPedido.BloqueioEdicao then
  begin
    Application.MessageBox('Movimento em edição por outro usuário!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  inherited;

end;

procedure TfrmCadPedido2.btNovaChapaClick(Sender: TObject);
begin
  inherited;
   if dmPedido.cdsChapas.State in [dsInsert,dsEdit] then
    dmPedido.cdsChapas.Cancel;

  dmPedido.cdsChapas.Append;
  pEditaChapa(True);
  db_codigoprd.SetFocus;
end;

procedure TfrmCadPedido2.btnovamaquinaClick(Sender: TObject);
begin
  inherited;
  if dmPedido.cdsMaquinas.State in [dsInsert,dsEdit] then
    dmPedido.cdsMaquinas.Cancel;

  dmPedido.cdsMaquinas.Append;
  pEditaMaquina(True);
end;

procedure TfrmCadPedido2.btNovoItemClick(Sender: TObject);
begin
  inherited;
  if dmPedido.cdsSolCompra.State in [dsInsert,dsEdit] then
    dmPedido.cdsSolCompra.Cancel;

  dmPedido.cdsSolCompra.Append;
  pEditaSolicitacao(true);

end;

procedure TfrmCadPedido2.btSalvaChapaClick(Sender: TObject);
begin
  inherited;
  if fValidaCamposChapa then
  begin
    if dmPedido.cdsChapas.State in [dsInsert,dsEdit] then
    begin
      dmPedido.cdsChapas.Post;
      dmPedido.cdsChapas.ApplyUpdates(0);
    end;
    pEditaChapa(False);
  end;
end;

procedure TfrmCadPedido2.btSalvaMaquinaClick(Sender: TObject);
begin
  inherited;
  if fValidaCamposMaquinas then
  begin
    if dmPedido.cdsMaquinas.State in [dsInsert,dsEdit] then
    begin
      dmPedido.cdsMaquinas.Post;

    end;
    pEditaMaquina(False);
  end;
end;

procedure TfrmCadPedido2.btSalvarItemClick(Sender: TObject);
var
  idmov :Integer;
begin
  inherited;
  if fValidaCamposSolCompra then
  begin
    idmov := dmPedido.cdsSolCompraIDMOV.AsInteger;

    if dmPedido.cdsSolCompra.State in [dsInsert,dsEdit] then
    begin
      dmPedido.cdsSolCompra.Post;

      if (dmPedido.cdsSolCompra.ApplyUpdates(0) = 0) then
        AtualizaSolicitacao(idmov);
    end;
    pEditaSolicitacao(false);
  end;

end;

procedure TfrmCadPedido2.cbstatusengEnter(Sender: TObject);
begin
  inherited;
  dmPedido.StatusAntigo := cbstatuseng.Text;
end;

procedure TfrmCadPedido2.cxGrid1DBTableView1DblClick(Sender: TObject);
begin
  If (dmPedido.cdsPedidoSTATUS.Value <> 'Engenharia') and (dmPedido.cdsPedidoSTATUS.Value <> 'Planejamento')
    and (dmPedido.cdsPedidoSTATUS.Value <> 'Corte') and (dmPedido.cdsPedidoSTATUS.Value <> 'Montagem') and (dmPedido.cdsPedidoSTATUS.Value <> 'Expedição') Then
    btEditarItemClick(nil);
end;

procedure TfrmCadPedido2.cxGridDBTableView1CustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
var existebaixa: integer;
begin
  inherited;
  existebaixa := VarAsType( cxGridDBTableView1.ViewData.Records[AViewInfo.GridRecord.Index].Values[cxGridDBTableView1EXISTEFICHA.Index], varInteger );

  if existebaixa = 0 then
  begin
    ACanvas.Brush.Color := clWebDarkOrange;
    ACanvas.Font.Color := clWhite;
  end;
end;

procedure TfrmCadPedido2.cxGridDBTableView1SELPropertiesEditValueChanged(
  Sender: TObject);
  var Registro: TBookMark;
begin
  if dmPedido.BloqueioEdicao then
  begin
    Application.MessageBox('Movimento em edição por outro usuário!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  inherited;
  if (dmPedido.cdsPadraoParcialSEL.Value = 1) and ((dmPedido.cdsPadraoParcialENVIADO.Value = 1) OR (dmPedido.cdsPadraoParcialENVIADO.Value = 3)) then
  begin
    dmPedido.cdsPadraoParcialSEL.Value := 0;
    Exit;
  end;

  Registro := dmPedido.cdsPadraoParcial.GetBookMark;

  if (dmPedido.cdsItemPedidoSEL.AsInteger <> 1) then
  begin
    if not (dmPedido.cdsItemPedido.State in [dsInsert,dsEdit]) then
      dmPedido.cdsItemPedido.Edit;

    dmPedido.cdsItemPedidoSEL.AsInteger := 1;
    dmPedido.cdsItemPedido.Post;
  end;

  if ExisteChecado then
  begin
    if not (dmPedido.cdsItemPedido.State in [dsInsert,dsEdit]) then
      dmPedido.cdsItemPedido.Edit;

    dmPedido.cdsItemPedidoSEL.AsInteger := 1;
    dmPedido.cdsItemPedido.Post;
  end;

  if NaoExisteChecado then
  begin
    if not (dmPedido.cdsItemPedido.State in [dsInsert,dsEdit]) then
      dmPedido.cdsItemPedido.Edit;

    dmPedido.cdsItemPedidoSEL.AsInteger := 0;
    dmPedido.cdsItemPedido.Post;
  end;

  dmPedido.cdsPadraoParcial.GoToBookMark(Registro);
end;

procedure TfrmCadPedido2.cxGridDBTableView2CustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
var existebaixa: integer;
begin
  inherited;
  existebaixa := VarAsType( cxGridDBTableView2.ViewData.Records[AViewInfo.GridRecord.Index].Values[cxGridDBTableView2EXISTEFICHA.Index], varInteger );

  if existebaixa = 0 then
  begin
    ACanvas.Brush.Color := clWebDarkOrange;
    ACanvas.Font.Color := clWhite;
  end;

  if cxGridDBTableView2.ViewData.Records[AViewInfo.GridRecord.Index].Values[cxGridDBTableView2ALTERADO.Index] = 'S'  then
  begin
//    ACanvas.Brush.Color := clWebDarkOrange;
    ACanvas.Font.Color := clRed;
    ACanvas.Font.Style := ACanvas.Font.Style + [fsBold];;
  end;

end;

procedure TfrmCadPedido2.cxGridDBTableView2SELPropertiesEditValueChanged(
  Sender: TObject);
  var Registro: TBookMark;
begin
  if dmPedido.BloqueioEdicao then
  begin
    Application.MessageBox('Movimento em edição por outro usuário!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  inherited;
  if (dmPedido.cdsExtraParcialSEL.Value = 1) and ((dmPedido.cdsExtraParcialENVIADO.Value = 1) OR (dmPedido.cdsExtraParcialENVIADO.Value = 3)) then
  begin
    dmPedido.cdsExtraParcialSEL.Value := 0;
    Exit;
  end;

  if (dmPedido.cdsItemPedidoSEL.AsInteger <> 1) then
  begin
    if not (dmPedido.cdsItemPedido.State in [dsInsert,dsEdit]) then
      dmPedido.cdsItemPedido.Edit;

    dmPedido.cdsItemPedidoSEL.AsInteger := 1;
    dmPedido.cdsItemPedido.Post;
    Exit;
  end;

  Registro := dmPedido.cdsExtraParcial.GetBookMark;

  if ExisteChecado then
  begin
    if not (dmPedido.cdsItemPedido.State in [dsInsert,dsEdit]) then
      dmPedido.cdsItemPedido.Edit;

    dmPedido.cdsItemPedidoSEL.AsInteger := 1;
    dmPedido.cdsItemPedido.Post;
  end;

  if NaoExisteChecado then
  begin
    if not (dmPedido.cdsItemPedido.State in [dsInsert,dsEdit]) then
      dmPedido.cdsItemPedido.Edit;

    dmPedido.cdsItemPedidoSEL.AsInteger := 0;
    dmPedido.cdsItemPedido.Post;
  end;

  dmPedido.cdsExtraParcial.GoToBookMark(Registro);
end;

procedure TfrmCadPedido2.cxGridDBTableView3CustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
var existebaixa: integer;
begin
  inherited;
  existebaixa := VarAsType( cxGridDBTableView3.ViewData.Records[AViewInfo.GridRecord.Index].Values[cxGridDBTableView3EXISTEFICHA.Index], varInteger );

  if existebaixa = 0 then
  begin
    ACanvas.Brush.Color := clWebDarkOrange;
    ACanvas.Font.Color := clWhite;
  end;
end;

procedure TfrmCadPedido2.cxGridDBTableView3SELPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  if (dmPedido.cdsItemPedidoSEL.Value = 1) and ((dmPedido.cdsItemPedidoENVIADO.Value = 1) OR (dmPedido.cdsItemPedidoENVIADO.Value = 3)) then
     dmPedido.cdsItemPedidoSEL.Value := 0
   else
   begin
     pSelecionaTudo(dmPedido.cdsItemPedidoSEL.Value = 1);
   end;
end;

procedure TfrmCadPedido2.cxGridDBTableView4DblClick(Sender: TObject);
begin
  inherited;
  if btNovoItem.Enabled then
    pEditaSolicitacao(true);
end;

procedure TfrmCadPedido2.cxGridDBTableView5DblClick(Sender: TObject);
begin
  if dmPedido.BloqueioEdicao then
  begin
    Application.MessageBox('Movimento em edição por outro usuário!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  inherited;
  if not dmPedido.cdsMovSol.IsEmpty then
  begin
    dmPedido.cdsSolCompra.Close;
    dmPedido.sqlSolCompra.Params.ParamByName('IDMOV').AsInteger := dmPedido.cdsMovSolIDMOV.AsInteger;
    dmPedido.sqlSolCompra.Params.ParamByName('CODCOLIGADA').AsInteger := dmPedido.cdsPedido.FieldByName('CODCOLIGADA').AsInteger;
    dmPedido.cdsSolCompra.Open;

    pAbreCadastro(TfrmEditaSolCompra,frmEditaSolCompra);

    TabMovSolShow(Nil);
  end;

end;

procedure TfrmCadPedido2.dbe_CODIGOAUXILIARExit(Sender: TObject);
begin
  inherited;
  if TDBEdit(Sender).Modified then
  begin
    Pesquisa(dmPedido.cdsSolCompra, 'TPRD', 'IDPRD', ['CODIGOAUXILIAR','NOMEFANTASIA','DESCRICAO','CODIGOPRD', 'CODUND', 'CODTB2FAT','CODTB3FAT','IDPRD','PRECOUNITARIO'],
                                      ['CODIGOAUXILIAR', 'NOMEFANTASIA','DESCRICAO','CODIGOPRD','CODUNDCONTROLE','CODTB2FAT','CODTB3FAT', 'IDPRD','PRECO1'],
                                      ['Código Auxiliar','Nome Fantasia', 'Descrição', 'Código Fabricante', 'Unidade', 'Grupo', 'Sub-Grupo', 'ID', 'Peso','Vlr.Unit'], '', Sender, false, true);
  end;


  CalculaTotalItmSolCompra;

  dbe_CODIGOAUXILIAR.Modified := false;
  dbe_NOMEFANTASIA.Modified := false;
end;

procedure TfrmCadPedido2.dbQuantidadeExit(Sender: TObject);
begin
  inherited;
  CalculaTotalItmSolCompra;
end;

procedure TfrmCadPedido2.db_codigoprdExit(Sender: TObject);
begin
  inherited;
  if TDBEdit(Sender).Modified then
  begin
    Pesquisa(dmPedido.cdsChapas, 'TPRD', 'IDPRD', ['CODIGOPRD','DESCRICAO','IDPRD'],['CODIGOPRD', 'NOMEFANTASIA','IDPRD'],
                                                  ['Código Chapa','Descrição','ID'],' AND CODTB3FAT = ''03.001'' ', Sender, false, true);
  end;

  db_CODIGOPRD.Modified := false;
  db_NOMEFANTASIA.Modified := false;
end;

procedure TfrmCadPedido2.DesmarcarTodos1Click(Sender: TObject);
var
  I: Integer;
begin
  dmPedido.cdsItemPedido.DisableControls;
  dmPedido.cdsItemPedido.First;

  for I := 0 to Pred(dmPedido.cdsItemPedido.RecordCount) do
  begin
    dmPedido.cdsItemPedido.Edit;
    dmPedido.cdsItemPedidoSEL.AsInteger := 0;
    dmPedido.cdsItemPedido.Post;

    dmPedido.cdsItemPedido.Next;
  end;

  dmPedido.cdsItemPedido.First;
  dmPedido.cdsItemPedido.EnableControls
end;

function TfrmCadPedido2.NaoExisteChecado: boolean;
 var
   IdPadrao,IdExtra :Integer;
   NaoExiste :boolean;
begin
  With dmPedido do
  begin
    IdPadrao := cdsPadraoParcialID.AsInteger;
    IdExtra :=  cdsExtraParcialid.AsInteger;
    NaoExiste := False;

    cdsPadraoParcial.DisableControls;
    cdsExtraParcial.DisableControls;

    if not (cdsPadraoParcial.Locate('SEL',1,[loCaseInsensitive])) and
    not (cdsExtraParcial.Locate('SEL',1,[loCaseInsensitive])) then
        NaoExiste := True;

    cdsPadraoParcial.Locate('ID',IdPadrao,[loCaseInsensitive]);
    cdsExtraParcial.Locate('id',IdExtra,[loCaseInsensitive]);

    cdsPadraoParcial.EnableControls;
    cdsExtraParcial.EnableControls;
    result := NaoExiste;
  end;
end;

function TfrmCadPedido2.ExisteChecado: boolean;
 var
   IdPadrao,IdExtra :Integer;
   Existe :boolean;
begin
  With dmPedido do
  begin
    IdPadrao := cdsPadraoParcialID.AsInteger;
    IdExtra :=  cdsExtraParcialid.AsInteger;
    Existe := False;

    cdsPadraoParcial.DisableControls;
    cdsExtraParcial.DisableControls;

    if (cdsPadraoParcial.Locate('SEL',1,[loCaseInsensitive])) or
     (cdsExtraParcial.Locate('SEL',1,[loCaseInsensitive])) then
        Existe := True;

    cdsPadraoParcial.Locate('ID',IdPadrao,[loCaseInsensitive]);
    cdsExtraParcial.Locate('id',IdExtra,[loCaseInsensitive]);

    cdsPadraoParcial.EnableControls;
    cdsExtraParcial.EnableControls;
    result := Existe;
  end;
end;

procedure TfrmCadPedido2.FichaTcnica1Click(Sender: TObject);
begin
  inherited;
  if dmTelaGeralModalFichaTecnica = nil then
    Application.CreateForm(TdmTelaGeralModalFichaTecnica,dmTelaGeralModalFichaTecnica);


  // DATACRIACAO DO PP NO STATUS ENGENHARIA FOR MAIOR OU IGUAL a 04/05/2022 OU
  // SE FOR OS SEGUINTES PP's ESPECIFICOS 092948 094490 096350 096409 098000 096413
  if (dmPedido.cdsPedidoDATACRIACAO.AsDateTime >= StrToDate('04/05/2022'))
  or (Copy(dmPedido.cdsPedidoNUMEROMOV.AsString, 1, 6) = '092948')
  or (Copy(dmPedido.cdsPedidoNUMEROMOV.AsString, 1, 6) = '094490')
  or (Copy(dmPedido.cdsPedidoNUMEROMOV.AsString, 1, 6) = '096350')
  or (Copy(dmPedido.cdsPedidoNUMEROMOV.AsString, 1, 6) = '096409')
  or (Copy(dmPedido.cdsPedidoNUMEROMOV.AsString, 1, 6) = '098000')
  or (Copy(dmPedido.cdsPedidoNUMEROMOV.AsString, 1, 6) = '096413')
  then
  begin

    if (dmPedido.cdsPedidoSTATUS.AsString = 'Montagem') or
       (dmPedido.cdsPedidoSTATUS.AsString = 'Expedição') or
       (dmPedido.cdsPedidoSTATUS.AsString = 'Corte') or
       (dmPedido.cdsPedidoSTATUSENG.AsString = 'Concluído')
    then
      dmTelaGeralModalFichaTecnica.sqlItem.CommandText := dmTelaGeralModalFichaTecnica.sSQLItemConcluido +
                                                        ' AND 0 <> :IDPRD '
    else
      dmTelaGeralModalFichaTecnica.sqlItem.CommandText := dmTelaGeralModalFichaTecnica.sSQLItemNovo +
                                                        ' AND IDPRD = :IDPRD ';
  end
  else
    dmTelaGeralModalFichaTecnica.sqlItem.CommandText := dmTelaGeralModalFichaTecnica.sSQLItemNovoLegado +
                                                        ' AND IDPRD = :IDPRD ';

  Application.CreateForm(TfrmTelaGeralModalFichaTecnica,frmTelaGeralModalFichaTecnica);
  frmTelaGeralModalFichaTecnica.iIdPrd := dmPedido.cdsItemPedidoIDPRD.AsInteger;
  frmTelaGeralModalFichaTecnica.iIdItem := dmPedido.cdsItemPedidoNSEQITEM.AsInteger;
  frmTelaGeralModalFichaTecnica.sTipo := 'I';
  frmTelaGeralModalFichaTecnica.fQtde := dmPedido.cdsItemPedidoQUANTIDADE.AsFloat;

  dmTelaGeralModalFichaTecnica.cdsItem.Close;
  dmTelaGeralModalFichaTecnica.sqlItem.ParamByName('CODCOLIGADA').AsInteger := fGetColigada;
  dmTelaGeralModalFichaTecnica.sqlItem.ParamByName('IDPRD').Value := dmPedido.cdsItemPedidoIDPRD.AsInteger;
  dmTelaGeralModalFichaTecnica.sqlItem.ParamByName('IDMOV').Value := dmPedido.RetornaPedidoOriginal(dmPedido.cdsPedidoNUMEROMOV.AsString);
  dmTelaGeralModalFichaTecnica.sqlItem.ParamByName('TIPO').Value := 'I';
  dmTelaGeralModalFichaTecnica.sqlItem.ParamByName('IDITEM').Value := dmPedido.cdsItemPedidoNSEQITEM.AsInteger;
  dmTelaGeralModalFichaTecnica.cdsItem.Open;

  frmTelaGeralModalFichaTecnica.BloqueioEdicao := (dmPedido.cdsItemPedidoENVIADO.AsInteger = 3) or (dmPedido.cdsItemPedidoENVIADO.AsInteger = 1);

  frmTelaGeralModalFichaTecnica.ShowModal;

  dmPedido.cdsItemPedido.Close;
  dmPedido.cdsItemPedido.Params.ParamByName('IDMOV').AsInteger := dmPedido.cdsPedido.FieldByName('IDMOV').AsInteger;
  dmPedido.cdsItemPedido.Params.ParamByName('CODCOLIGADA').AsInteger := dmPedido.cdsPedido.FieldByName('CODCOLIGADA').AsInteger;
  dmPedido.cdsItemPedido.Open;
end;

procedure TfrmCadPedido2.FichaTcnica2Click(Sender: TObject);
begin
  inherited;
  if dmTelaGeralModalFichaTecnica = nil then
    Application.CreateForm(TdmTelaGeralModalFichaTecnica,dmTelaGeralModalFichaTecnica);

  // DATACRIACAO DO PP NO STATUS ENGENHARIA FOR MAIOR OU IGUAL a 04/05/2022 OU
  // SE FOR OS SEGUINTES PP's ESPECIFICOS 092948 094490 096350 096409 098000 096413
  if (dmPedido.cdsPedidoDATACRIACAO.AsDateTime >= StrToDate('04/05/2022'))
  or (Copy(dmPedido.cdsPedidoNUMEROMOV.AsString, 1, 6) = '092948')
  or (Copy(dmPedido.cdsPedidoNUMEROMOV.AsString, 1, 6) = '094490')
  or (Copy(dmPedido.cdsPedidoNUMEROMOV.AsString, 1, 6) = '096350')
  or (Copy(dmPedido.cdsPedidoNUMEROMOV.AsString, 1, 6) = '096409')
  or (Copy(dmPedido.cdsPedidoNUMEROMOV.AsString, 1, 6) = '098000')
  or (Copy(dmPedido.cdsPedidoNUMEROMOV.AsString, 1, 6) = '096413')
  then
  begin

    if (dmPedido.cdsPedidoSTATUS.AsString = 'Montagem') or
       (dmPedido.cdsPedidoSTATUS.AsString = 'Expedição') or
       (dmPedido.cdsPedidoSTATUS.AsString = 'Corte')
    then
      dmTelaGeralModalFichaTecnica.sqlItem.CommandText := dmTelaGeralModalFichaTecnica.sSQLItemExtruVenda +
                                                        ' AND 0 <> :IDITEM '
    else if (dmPedido.cdsPedidoSTATUSENG.AsString = 'Concluído') then
      dmTelaGeralModalFichaTecnica.sqlItem.CommandText := dmTelaGeralModalFichaTecnica.sSQLItemConcluido +
                                                        ' AND 0 <> :IDPRD '
    else
      dmTelaGeralModalFichaTecnica.sqlItem.CommandText := dmTelaGeralModalFichaTecnica.sSQLItemNovo +
                                                        ' AND IDPRD = :IDPRD ';
  end
  else
    dmTelaGeralModalFichaTecnica.sqlItem.CommandText := dmTelaGeralModalFichaTecnica.sSQLItemNovoLegado +
                                                        ' AND IDPRD = :IDPRD ';

  Application.CreateForm(TfrmTelaGeralModalFichaTecnica,frmTelaGeralModalFichaTecnica);
  frmTelaGeralModalFichaTecnica.iIdPrd := dmPedido.cdsPadraoParcialIDPRD.AsInteger;
  frmTelaGeralModalFichaTecnica.iIdItem := dmPedido.cdsPadraoParcialIDPEDIDO.AsInteger;
  frmTelaGeralModalFichaTecnica.sTipo := 'P';
  frmTelaGeralModalFichaTecnica.fQtde := dmPedido.cdsPadraoParcialQTDE.AsFloat;

  dmTelaGeralModalFichaTecnica.cdsItem.Close;
  dmTelaGeralModalFichaTecnica.sqlItem.ParamByName('CODCOLIGADA').AsInteger := fGetColigada;
  dmTelaGeralModalFichaTecnica.sqlItem.ParamByName('IDPRD').Value := dmPedido.cdsPadraoParcialIDPRD.AsInteger;
  dmTelaGeralModalFichaTecnica.sqlItem.ParamByName('IDMOV').Value := dmPedido.RetornaPedidoOriginal(dmPedido.cdsPedidoNUMEROMOV.AsString);
  dmTelaGeralModalFichaTecnica.sqlItem.ParamByName('TIPO').Value := 'P';
  dmTelaGeralModalFichaTecnica.sqlItem.ParamByName('IDITEM').Value := dmPedido.cdsPadraoParcialIDPEDIDO.AsInteger;
  dmTelaGeralModalFichaTecnica.cdsItem.Open;

  frmTelaGeralModalFichaTecnica.BloqueioEdicao := (dmPedido.cdsPadraoParcialENVIADO.AsInteger = 3) or (dmPedido.cdsPadraoParcialENVIADO.AsInteger = 1);

  frmTelaGeralModalFichaTecnica.ShowModal;

  dmPedido.pCarregaAcessorios;
end;

procedure TfrmCadPedido2.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  BloqueiaEdicaoPedido(fGetColigada, 0, fGetUsuario, 'D');

  dmPedido.cdsPedido.ReadOnly := False;
  dmPedido.cdsItemPedido.ReadOnly := False;
  dmPedido.cdsRevisao.ReadOnly := False;
  cdsFollowUp.ReadOnly := False;
  dmPedido.cdsChapas.ReadOnly := False;

   inherited;
   if frmCadItemPedido2 <> nil then
    frmCadItemPedido2.Close;

  if (frmVisaoPedido = nil) and (dmPedido <> nil) then
    FreeAndNil(dmPedido);

  frmCadPedido2 := nil;
end;

procedure TfrmCadPedido2.FormShow(Sender: TObject);
begin
  inherited;
  pVerificaStatus;
  TabAdiantamento.TabVisible := True;
  TabAdiantamento.Caption := 'Itens/Acessórios';
  panelbotoes.Visible := dmPedido.cdsPedidoSTATUSENG.AsString <> 'Concluído';


  cxGridDBTableView3QTDEBAIXADA.Visible := dmPedido.cdsPedidoSTATUS.AsString = 'Expedição';
  cxGridDBTableView3SALDO.Visible := dmPedido.cdsPedidoSTATUS.AsString = 'Expedição';

  panelbotoes.Visible :=  ((dmPedido.cdsPedidoSTATUS.AsString = 'Engenharia')) or
                           ((dmPedido.cdsPedidoSTATUSENG.AsString = 'Executando') and (dmPedido.cdsPedidoSTATUS.AsString = 'Planejamento')) and
                           (dmPedido.cdsPedidoSTATUSENG.AsString <> 'Concluído');


 { cxGridDBTableView3ENVIADO.Visible :=  (dmPedido.cdsPedidoSTATUS.AsString = 'Engenharia') or
                                         ((dmPedido.cdsPedidoSTATUS.AsString = 'Expedição') and
                                         (dmPedido.cdsPedidoSTATUSENG.AsString <> 'Concluído'))or
                                         (dmPedido.cdsPedidoSTATUS.AsString = 'Planejamento') ;

  cxGridDBTableView1ENVIADO.Visible :=  (dmPedido.cdsPedidoSTATUS.AsString = 'Engenharia') or
                                         ((dmPedido.cdsPedidoSTATUS.AsString = 'Expedição') and
                                         (dmPedido.cdsPedidoSTATUSENG.AsString <> 'Concluído')) or
                                         (dmPedido.cdsPedidoSTATUS.AsString = 'Planejamento') ;

  cxGridDBTableView2ENVIADO.Visible :=  (dmPedido.cdsPedidoSTATUS.AsString = 'Engenharia') or
                                         ((dmPedido.cdsPedidoSTATUS.AsString = 'Expedição') and
                                         (dmPedido.cdsPedidoSTATUSENG.AsString <> 'Concluído')) or
                                         (dmPedido.cdsPedidoSTATUS.AsString = 'Planejamento') ;      }


  cxGridDBTableView3ENVIADO.Visible := true;
  cxGridDBTableView1ENVIADO.Visible := true;
  cxGridDBTableView2ENVIADO.Visible := true;


  //lblstatuseng.Visible := dmPedido.cdsPedidoSTATUS.AsString = 'Engenharia';
  //dbstatuseng.Visible :=  dmPedido.cdsPedidoSTATUS.AsString = 'Engenharia';
  cbstatuseng.Visible :=  (dmPedido.cdsPedidoSTATUSENG.AsString <> 'Concluído');

  cxGridDBTableView3PESOLIQUIDO.Visible :=  (dmPedido.cdsPedidoSTATUS.AsString = 'Expedição');
  cxGridDBTableView3VOLUME.Visible :=  (dmPedido.cdsPedidoSTATUS.AsString = 'Expedição');

  if dmPedido.cdsPedidoSTATUS.AsString = 'Planejamento' then
  begin
    cbstatuseng.Items.Clear;
    cbstatuseng.Items.Add('Aguardando');

    if (dmPedido.cdsPedidoSTATUSENG.AsString = 'Executando') then
      cbstatuseng.Items.Add('Executando');

   // cbstatuseng.Items.Add('Corte');
    cbstatuseng.Items.Add('Dobra');
    cbstatuseng.Items.Add('Programação');
    cbstatuseng.Values.Clear;
    cbstatuseng.Values.Add('Aguardando');

    if (dmPedido.cdsPedidoSTATUSENG.AsString = 'Executando') then
      cbstatuseng.Values.Add('Executando');

   // cbstatuseng.Values.Add('Corte');
    cbstatuseng.Values.Add('Dobra');
    cbstatuseng.Values.Add('Programação');

    if (dmPedido.cdsPedidoSTATUSENG.AsString = 'Executando') then
      cbstatuseng.ReadOnly := True;

  end
  else
  if dmPedido.cdsPedidoSTATUS.AsString = 'Engenharia' then
  begin
    cbstatuseng.Items.Clear;
    cbstatuseng.Items.Add('Aguardando');
    cbstatuseng.Items.Add('Executando');
    cbstatuseng.Items.Add('Ag.Aprovação Cliente');
    cbstatuseng.Items.Add('Pausa');
    cbstatuseng.Items.Add('Desenho | Dxf');

    cbstatuseng.Values.Clear;
    cbstatuseng.Values.Add('Aguardando');
    cbstatuseng.Values.Add('Executando');
    cbstatuseng.Values.Add('Ag.Aprovação Cliente');
    cbstatuseng.Values.Add('Pausa');
    cbstatuseng.Values.Add('Desenho | Dxf');
  end
  else
  begin
    cbstatuseng.Items.Clear;
    cbstatuseng.Items.Add('Aguardando');
    cbstatuseng.Items.Add('Executando');
    cbstatuseng.Items.Add('Ag.Aprovação Cliente');
    cbstatuseng.Items.Add('Desenho | Dxf');

    cbstatuseng.Values.Clear;
    cbstatuseng.Values.Add('Aguardando');
    cbstatuseng.Values.Add('Executando');
    cbstatuseng.Values.Add('Ag.Aprovação Cliente');
    cbstatuseng.Values.Add('Desenho | Dxf');
  end;

  cbStatus.Enabled := (dmPedido.cdsPedidoSTATUSENG.AsString = 'Aguardando') or
                      (dmPedido.cdsPedidoSTATUSENG.AsString = 'Programação') or
                      (dmPedido.cdsPedidoSTATUSENG.AsString = 'Executando') ;

 // TabSolCompra.TabVisible := not dmPedido.cdsPedidoIDMOVSOL.IsNull;
  TabMaquinas.TabVisible   := (dmPedido.cdsPedidoSTATUS.AsString = 'Planejamento') or (dmPedido.cdsPedidoSTATUS.AsString = 'Corte');
  lblProjetista.Visible    :=  dmPedido.cdsPedidoSTATUS.AsString = 'Engenharia';
  dbProjetista.Visible     :=  dmPedido.cdsPedidoSTATUS.AsString = 'Engenharia';
  lbltempoprojeto.Visible  :=  dmPedido.cdsPedidoSTATUS.AsString = 'Engenharia';
  dbHorasProjeto.Visible   :=  dmPedido.cdsPedidoSTATUS.AsString = 'Engenharia';
  lbDataFinalizacao.Visible   :=  dmPedido.cdsPedidoSTATUS.AsString = 'Engenharia';
  dtMetaFinalizacao.Visible   :=  dmPedido.cdsPedidoSTATUS.AsString = 'Engenharia';
  pnlIncluiMaquina.Visible :=  dmPedido.cdsPedidoSTATUS.AsString = 'Planejamento';
  pnlEditaMaquina.Visible  :=  dmPedido.cdsPedidoSTATUS.AsString = 'Planejamento';

  if  (dmPedido.cdsPedidoSTATUS.AsString = 'Expedição') then
  begin
    dbvolume.Color := clInfoBk;
    dbpesoliquido.Color := clInfoBk;
    dbpesobruto.Color := clInfoBk;
    dbembalagem.Color := clInfoBk;
    dbe_CODTRA.Color := clInfoBk;
    dbeTransp_NOME.Color := clInfoBk;
    dbvolume.ReadOnly := False;
    dbpesoliquido.ReadOnly := False;
    dbpesobruto.ReadOnly := False;
    dbembalagem.ReadOnly := False;
    dbe_CODTRA.ReadOnly := False;
    dbeTransp_NOME.ReadOnly := False;
    dbOBS.Color := clInfoBk;
    dbObs.ReadOnly := False;
    tsObs.Enabled := True;
    dbe_CODTRA.Enabled := True;
    dbeTransp_NOME.Enabled := True;
    cbstatuseng.Visible := False;
  end;


  with dmPedido do
  begin
   // pnlDesmembrar.Visible :=  cdsPedidoSTATUS.AsString <> 'Expedição';
    cdsExtraParcial.Close;
    sqlExtraParcial.ParamByName('IDMOV').AsInteger := cdsItemPedidoIDMOV.AsInteger;
    sqlExtraParcial.ParamByName('CODCOLIGADA').AsInteger := cdsPedidoCODCOLIGADA.AsInteger;
    cdsExtraParcial.Open;

    pCarregaAcessorios;

  //  pCarregaAcessorios;

    if not ( cdsPedido.State in [dsInsert] ) then
    begin
      if cdsPedidoSTATUS.AsString = 'Engenharia' then
      begin
        cbStatus.Items.Clear;
        cbStatus.Items.Add('Planejamento');
      //  cbStatus.Items.Add('Expedição');
        cbstatus.ItemIndex := 0;
      end
      else
      if (cdsPedidoSTATUS.AsString = 'Corte') or (cdsPedidoSTATUS.ASString = 'Expedição') then
      begin
        cbStatus.Items.Clear;
        cbStatus.Items.Add('Expedição');
        cbstatus.ItemIndex := 0;
      end
       else
      if (cdsPedidoSTATUS.AsString = 'Planejamento') then
      begin
        cbStatus.Items.Clear;
        cbStatus.Items.Add('Corte');
        cbstatus.ItemIndex := 0;
      end
    end;

    cxGridDBTableView3.OptionsData.Editing := dmPedido.cdsPedidoINTEGRADO.AsString <> 'S';
    dbe_CODTRA.Enabled := dmPedido.cdsPedidoINTEGRADO.AsString <> 'S';
    dbeTransp_NOME.Enabled := dmPedido.cdsPedidoINTEGRADO.AsString <> 'S';
    JvXPButton4.Enabled := dmPedido.cdsPedidoINTEGRADO.AsString <> 'S';
    JvXPButton1.Enabled := dmPedido.cdsPedidoINTEGRADO.AsString <> 'S';
    cxDBRadioGroup1.Enabled := dmPedido.cdsPedidoINTEGRADO.AsString <> 'S';
    cxDBRadioGroup2.Enabled := dmPedido.cdsPedidoINTEGRADO.AsString <> 'S';
    cxDBRadioGroup3.Enabled := dmPedido.cdsPedidoINTEGRADO.AsString <> 'S';
    cxDBInspecaoFinal.Enabled := dmPedido.cdsPedidoINTEGRADO.AsString <> 'S';
    cxGroupBox1.Enabled := dmPedido.cdsPedidoINTEGRADO.AsString <> 'S';
    cxGroupBox2.Enabled := dmPedido.cdsPedidoINTEGRADO.AsString <> 'S';
    cxDBCheckBox1.Enabled := dmPedido.cdsPedidoINTEGRADO.AsString <> 'S';
    DBEdit6.Enabled := dmPedido.cdsPedidoINTEGRADO.AsString <> 'S';
    DBEdit3.Enabled := dmPedido.cdsPedidoINTEGRADO.AsString <> 'S';
    DBEdit7.Enabled := dmPedido.cdsPedidoINTEGRADO.AsString <> 'S';
    DBEdit8.Enabled := dmPedido.cdsPedidoINTEGRADO.AsString <> 'S';
  end;

  if dmPedido.BloqueioEdicao then
  begin
    dmPedido.cdsPedido.ReadOnly := True;
    dmPedido.cdsItemPedido.ReadOnly := True;
    dmPedido.cdsRevisao.ReadOnly := True;
    cdsFollowUp.ReadOnly := True;
    dmPedido.cdsChapas.ReadOnly := True;
  end
  else
  begin
    dmPedido.cdsPedido.ReadOnly := False;
    dmPedido.cdsItemPedido.ReadOnly := False;
    dmPedido.cdsRevisao.ReadOnly := False;
    cdsFollowUp.ReadOnly := False;
    dmPedido.cdsChapas.ReadOnly := False;
  end;
end;

procedure TfrmCadPedido2.pVerificaStatus;
begin
  with dmPedido do
  begin
    if not ( cdsPedido.State in [dsInsert] ) then
    begin
      if cdsPedidoSTATUS.AsString = 'Engenharia' then
      begin
        dbStatus.Items.Clear;
        dbStatus.Items.Add('Planejamento');
        dbStatus.Items.Add('Expedição');
        dbStatus.Items.Add('Engenharia');
        dbStatus.Values.Clear;
        dbStatus.Values.Add('Planejamento');
        dbStatus.Values.Add('Expedição');
        dbStatus.Values.Add('Engenharia');
      end
      else if cdsPedidoSTATUS.AsString = 'Planejamento' then
      begin
        dbStatus.Items.Clear;
        dbStatus.Items.Add('Engenharia');
        dbStatus.Items.Add('Expedição');
        dbStatus.Items.Add('Planejamento');
        dbStatus.Values.Clear;
        dbStatus.Values.Add('Engenharia');
        dbStatus.Values.Add('Expedição');
        dbStatus.Values.Add('Planejamento');
      end
      else
      begin
        dbStatus.Items.Clear;
        dbStatus.Items.Add('Expedição');
        dbStatus.Items.Add('Engenharia');
        dbStatus.Items.Add('Planejamento');
        dbStatus.Items.Add('Corte');
        dbStatus.Values.Clear;
        dbStatus.Values.Add('Expedição');
        dbStatus.Values.Add('Engenharia');
        dbStatus.Values.Add('Planejamento');
        dbStatus.Values.Add('Corte');
      end;
    end;
  end;
end;

procedure TfrmCadPedido2.pVoltarNaoEnviado(CodColigada, IdMov: Integer);
var
  qry: TSQLQuery;
  atualiza: Boolean;
begin
  CriaQuery(qry);
  try
    qry.SQL.Add(' SELECT COUNT(*) QTDENAOENVIADO FROM crmPedItemAcess ');
    qry.SQL.Add(' WHERE IDMOV = ' + IntToStr(IdMov) + ' AND CODCOLIGADA = ' + IntToStr(CodColigada));
    qry.SQL.Add('   AND ENVIADO = 0 ');
    qry.Open;
    atualiza := (qry.FieldByName('QTDENAOENVIADO').AsInteger = 0);

    if atualiza then
    begin
      qry.SQL.Clear;
      qry.SQL.Add(' SELECT COUNT(*) QTDENAOENVIADO FROM crmPedItemAcess2 ');
      qry.SQL.Add(' WHERE IDMOV = ' + IntToStr(IdMov) + ' AND CODCOLIGADA = ' + IntToStr(CodColigada));
      qry.SQL.Add('   AND ENVIADO = 0 ');
      qry.Open;
      atualiza := (qry.FieldByName('QTDENAOENVIADO').AsInteger = 0);
    end;

    if atualiza then
    begin
      qry.SQL.Clear;
      qry.SQL.Add(' UPDATE CRMITEMMOVIMENTO SET ENVIADO = 0 ' );
      qry.SQL.Add(' WHERE CODCOLIGADA = ' + IntToStr(CodColigada) + ' AND IDMOV = ' + IntToStr(IdMov));
      qry.SQL.Add(' UPDATE crmPedItemAcess SET ENVIADO = 0 ' );
      qry.SQL.Add(' WHERE CODCOLIGADA = ' + IntToStr(CodColigada) + ' AND IDMOV = ' + IntToStr(IdMov));
      qry.SQL.Add(' UPDATE crmPedItemAcess2 SET ENVIADO = 0 ' );
      qry.SQL.Add(' WHERE CODCOLIGADA = ' + IntToStr(CodColigada) + ' AND IDMOV = ' + IntToStr(IdMov));
      qry.ExecSQL;
      with dmPedido do
      begin
        cdsExtraParcial.Close;
        sqlExtraParcial.ParamByName('IDMOV').AsInteger := cdsItemPedidoIDMOV.AsInteger;
        sqlExtraParcial.ParamByName('CODCOLIGADA').AsInteger := cdsPedidoCODCOLIGADA.AsInteger;
        cdsExtraParcial.Open;

        pCarregaAcessorios;
      end;
    end;
  finally
    qry.Close;
    FreeAndNil(qry);
  end;
end;

procedure TfrmCadPedido2.TabHoraMaquinasShow(Sender: TObject);
begin
  inherited;
  With dmPedido do
  begin
    cdsMaquinas.Close;
    sqlMaquinas.Params.ParamByName('IDMOV').AsInteger := cdsPedidoIDMOV.AsInteger;
    sqlMaquinas.Params.ParamByName('CODCOLIGADA').AsInteger := cdsPedido.FieldByName('CODCOLIGADA').AsInteger;
    cdsMaquinas.Open;

    cdsChapas.Close;
    sqlChapas.Params.ParamByName('IDMOV').AsInteger := cdsPedidoIDMOV.AsInteger;
    sqlChapas.Params.ParamByName('CODCOLIGADA').AsInteger := cdsPedido.FieldByName('CODCOLIGADA').AsInteger;
    cdsChapas.Open;
  end;
end;

procedure TfrmCadPedido2.TabMovSolShow(Sender: TObject);
begin
  inherited;
  dmPedido.cdsMovSol.Close;
  dmPedido.sqlMovSol.Params.ParamByName('IDMOV').AsInteger := dmPedido.RetornaPedidoOriginal(dmPedido.cdsPedidoNUMEROMOV.AsString);
  dmPedido.sqlMovSol.Params.ParamByName('CODCOLIGADA').AsInteger := dmPedido.cdsPedidoCODCOLIGADA.AsInteger;
  dmPedido.cdsMovSol.Open;
end;

procedure TfrmCadPedido2.TabVisaoShow(Sender: TObject);
begin
  inherited;
  dmPedido.cdsSolCompra.Close;
  dmPedido.sqlSolCompra.Params.ParamByName('IDMOV').AsInteger := dmPedido.cdsPedido.FieldByName('IDMOVSOL').AsInteger;
  dmPedido.sqlSolCompra.Params.ParamByName('CODCOLIGADA').AsInteger := dmPedido.cdsPedido.FieldByName('CODCOLIGADA').AsInteger;
  dmPedido.cdsSolCompra.Open;

  HabilitaDesabilitaSolCompra(dmPedido.cdsPedidoIDMOVSOL.asInteger);
end;

procedure TfrmCadPedido2.pModoSelecao(bhabilita: Boolean);
begin
  cxGridDBTableView3SEL.Visible :=  bhabilita;
  cxGridDBTableView1SEL.Visible :=  bhabilita;
  cxGridDBTableView2SEL.Visible :=  bhabilita;
  btdesmembrar.Enabled := not bhabilita;
  btconfirmadesm.Visible := bhabilita;
  btcanceladesm.Visible := bhabilita;
  cbStatus.Visible := bhabilita;
  lblStatus.Visible := bhabilita;
//  MarcarTodos1.Enabled := bhabilita;
//  DesmarcarTodos1.Enabled := bhabilita;
end;

procedure TfrmCadPedido2.pSelecionaTudo(bSeleciona: Boolean);
begin
  With dmPedido do
  begin
    cdsPadraoParcial.DisableControls;
    cdsPadraoParcial.First;

    while not cdsPadraoParcial.Eof do
    begin
      cdsPadraoParcial.Edit;

      if (bSeleciona) and ((cdsPadraoParcialENVIADO.Value = 0) or (cdsPadraoParcialENVIADO.Value = 2)) then
        cdsPadraoParcialSEL.AsInteger := 1
      else
        cdsPadraoParcialSEL.AsInteger := 0;

      cdsPadraoParcial.Post;
      cdsPadraoParcial.Next;
    end;

    cdsExtraParcial.DisableControls;
    cdsExtraParcial.First;

    while not cdsExtraParcial.Eof do
    begin
      cdsExtraParcial.Edit;

      if (bSeleciona) and ((cdsExtraParcialENVIADO.Value = 0) or (cdsExtraParcialENVIADO.Value = 2)) then
        cdsExtraParcialSEL.AsInteger := 1
      else
        cdsExtraParcialSEL.AsInteger := 0;

      cdsExtraParcial.Post;
      cdsExtraParcial.Next;
    end;

    cdsPadraoParcial.First;
    cdsExtraParcial.First;
    cdsPadraoParcial.EnableControls;
    cdsExtraParcial.EnableControls;
  end;
end;

procedure TfrmCadPedido2.pDesmembraItens;
var
  item :TItem;
  ListaItens :TListaItens;
  idMov :Integer;
  itemsel :Boolean;
  sNseqItm :String;
begin
  inherited;
  ListaItens := TListaItens.Create();

  With dmPedido do
  begin
     sNseqItm := '';
     cdsItemPedido.DisableControls;
     cdsItemPedido.First;

     while not cdsItemPedido.Eof do
     begin
       if cdsItemPedidoSEL.AsInteger = 1 then
       begin
         if (sNseqItm = '') then
           sNseqItm := cdsItemPedidoNSEQITEM.AsString
         else
           sNseqItm := sNseqItm + ',' + cdsItemPedidoNSEQITEM.AsString;
       end;
       cdsItemPedido.Next;
     end;

     cdsItemPedido.First;
     cdsItemPedido.EnableControls;


    cdsPadraoParcial.Filtered := false;
    cdsExtraParcial.Filtered := false;

    if (cdsPadraoParcial.IsEmpty) and (cdsExtraParcial.IsEmpty) then
    begin
      if (sNseqItm = '') then
         Application.MessageBox('Nenhum item selecionado para adiantamento.Verifique!!','CRM',mb_ok + MB_ICONWARNING)
      else
      begin
         // Faz a copia do Pedido Original com os itens selecionados.
         idMov := CopiaItensPedido(cdsPedidoIDMOV.AsInteger,cdsPedidoNUMEROMOV.AsString, cbStatus.Text, dbeditStatus.Text, cdsPedidoDATAENTREGA.AsDateTime, nil ,sNseqItm);

         if (idmov > 0) then
            Application.MessageBox(PChar('Pedido ' + inttostr(idmov) + ' gerado com sucesso !!'),'CRM',mb_ok + MB_ICONINFORMATION)
         else
            Application.MessageBox(PChar('Falha na geração do pedido.'),'CRM',mb_ok + MB_ICONERROR);
      end;
    end
    else
    begin

      cdsPadraoParcial.DisableControls;
      cdsPadraoParcial.First;


      cdsExtraParcial.DisableControls;
      cdsExtraParcial.First;


      // Carrega os Acessórios Padrões
      while not cdsPadraoParcial.Eof do
      begin
        if cdsPadraoParcialSEL.AsInteger = 1 then
        begin
          item := TItem.Create();
          item.Idprd := cdsPadraoParcialIDPRD.AsInteger;
          item.ValorOrig := cdsPadraoParcialVALORORIGINAL.AsFloat;
          item.Valor := cdsPadraoParcialValor.AsFloat;
          item.Qtde := cdsPadraoParcialqtde.AsFloat;
          item.IdEstrutura := cdsPadraoParcialid_crmEstruVenda.AsInteger;
          item.Idpadrao := cdsPadraoParcialID.AsInteger;
          item.NseqItem := cdsPadraoParcialnseqitem.AsInteger;
          item.ExtPad := 'P';
          ListaItens.Add(item);
        end;
        cdsPadraoParcial.Next;
      end;

      // Carrega os Acessórios Extras que tenham IDPRD
      while not cdsExtraParcial.Eof do
      begin
        if (cdsExtraParcialSEL.AsInteger = 1)  then
        begin
          item := TItem.Create();
          item.Idprd := cdsExtraParcialIDPRD.AsInteger;
          item.ValorOrig := cdsExtraParcialVALORORIGINAL.AsFloat;
          item.Valor := cdsExtraParcialValor.AsFloat;
          item.Qtde := cdsExtraParcialqtde.AsFloat;
          item.IdExtra := cdsExtraParcialid.AsInteger;
          item.NseqItem := cdsExtraParcialnseqitem.AsInteger;
          item.ExtPad := 'E';
          ListaItens.Add(item);
        end
        else
          if ((cdsExtraParcialSEL.AsInteger = 1) and not(cdsExtraParcialIDPRD.Value > 0)) then
          begin
            Application.MessageBox(PChar('Item selecionado ' + cdsExtraParcialdescricao.AsString +
                                   ' não é um produto cadastrado. Verifique!!'),'CRM',mb_ok + mb_iconwarning);
          end;
        cdsExtraParcial.Next;
      end;

      if (ListaItens.Count > 0) or (sNseqItm <> '') then
      begin
        // Faz a copia do Pedido Original com os itens selecionados.
        if (ListaItens.Count > 0) then
            idMov := CopiaItensPedido(cdsPedidoIDMOV.AsInteger,cdsPedidoNUMEROMOV.AsString, cbStatus.Text, dbEditStatus.Text, cdsPedidoDATAENTREGA.AsDateTime, ListaItens,sNseqItm)
        else
            idMov := CopiaItensPedido(cdsPedidoIDMOV.AsInteger,cdsPedidoNUMEROMOV.AsString, cbStatus.Text, dbEditStatus.Text, cdsPedidoDATAENTREGA.AsDateTime, nil,sNseqItm);

        if (idmov > 0) then
          Application.MessageBox(PChar('Pedido ' + inttostr(idmov) + ' gerado com sucesso !!'),'CRM',mb_ok + MB_ICONINFORMATION)
        else
          Application.MessageBox(PChar('Falha na geração do pedido.'),'CRM',mb_ok + MB_ICONERROR);
      end;

      cdsPadraoParcial.First;
      cdsPadraoParcial.Filtered := True;
      cdsPadraoParcial.EnableControls;
      cdsExtraParcial.First;
      cdsExtraParcial.Filtered := True;
      cdsExtraParcial.EnableControls;
    end;
  end;
end;

procedure TfrmCadPedido2.pEditaChapa(bEdicao: Boolean);
begin
  pnlEditaChapa.Visible := bEdicao;
  pnlIncluiChapa.Visible := not bEdicao;
end;

procedure TfrmCadPedido2.pEditaMaquina(bEdicao: Boolean);
begin
  pnlEditaMaquina.Visible := bEdicao;
  pnlIncluiMaquina.Visible := not bEdicao;
end;

procedure TfrmCadPedido2.pEditaSolicitacao(bEdicao: Boolean);
begin
  tabvisao.TabVisible := not bEdicao;
  tabdados.TabVisible := bEdicao;
end;

function TfrmCadPedido2.fValidaCamposChapa: boolean;
var
  erro: string;
begin
  result := true;
  erro := '';

 // if Trim(dbe_CODIGOAUXILIAR.Text) = '' then
 //   erro := erro + 'Produto' + #13;

  if Trim(db_codigoprd.Text) = '' then
    erro := erro + 'Chapa' + #13;

  if not (dmPedido.cdsChapasQTDE.Value > 0)  then
    erro := erro + 'Quantidade' + #13;

  if Trim(Erro) <> '' then
  begin
    Application.MessageBox(PChar('Atenção, campo obrigatório:' + #13 + #13 + Erro), 'CRMi', MB_ICONWARNING);
    result := False;
  end;
end;

function TfrmCadPedido2.fValidaCamposMaquinas: boolean;
var
  erro: string;
begin
  result := true;
  erro := '';

 // if Trim(dbe_CODIGOAUXILIAR.Text) = '' then
 //   erro := erro + 'Produto' + #13;

  if Trim(db_maquina.Text) = '' then
    erro := erro + 'Máquina' + #13;

  if not (db_HoraMaquina.Time > 0)  then
    erro := erro + 'Hora' + #13;

  if Trim(Erro) <> '' then
  begin
    Application.MessageBox(PChar('Atenção, campo obrigatório:' + #13 + #13 + Erro), 'CRMi', MB_ICONWARNING);
    result := False;
  end;
end;

function TfrmCadPedido2.fValidaCamposSolCompra: boolean;
var
  erro: string;
begin
  result := true;
  erro := '';

 // if Trim(dbe_CODIGOAUXILIAR.Text) = '' then
 //   erro := erro + 'Produto' + #13;

  if Trim(dbe_NOMEFANTASIA.Text) = '' then
    erro := erro + 'Descrição do Produto' + #13;

  if not (dmPedido.cdsSolCompraQUANTIDADE.Value > 0)  then
    erro := erro + 'Quantidade' + #13;

  if dmPedido.cdsPedidoDATAENTREGA.AsDateTime < dmPedido.cdsPedidoDATAEMISSAO.AsDateTime then
    erro := erro + 'Data Entrega inferior Data Emissão' + #13;

  if Trim(Erro) <> '' then
  begin
    Application.MessageBox(PChar('Atenção, campo obrigatório:' + #13 + #13 + Erro), 'CRMi', MB_ICONWARNING);
    result := False;
  end;
end;

procedure TfrmCadPedido2.HabilitaDesabilitaSolCompra(idmov :integer);
var
  qAux :TSQLQuery;
  bHabilita :Boolean;
begin

  CriaQuery(qAux);
  qAux.SQL.Text := ' SELECT STATUS FROM TMOV WHERE IDMOV = ' + IntToStr(idmov) +
                   ' AND CODCOLIGADA = ' + IntToStr(fGetColigada);

  qAux.Open;

  if not qAux.IsEmpty then
    bHabilita := qAux.Fields[0].AsString = 'A'
  else
    bHabilita := False;


  btExcluiSolicitacao.Enabled := bHabilita;
  btNovoItem.Enabled := bHabilita;
  btExcluiItem.Enabled := bHabilita;
end;

procedure TfrmCadPedido2.ItensComerciais1Click(Sender: TObject);
begin
  inherited;
  if dmTelaGeralModalItensCom = nil then
    Application.CreateForm(TdmTelaGeralModalItensCom,dmTelaGeralModalItensCom);

  Application.CreateForm(TfrmTelaGeralModalItensCom,frmTelaGeralModalItensCom);
  dmTelaGeralModalItensCom.Idprd := dmPedido.cdsPadraoParcialIDPRD.AsInteger;


  dmTelaGeralModalItensCom.cdsItem.Close;
  dmTelaGeralModalItensCom.sqlItem.ParamByName('CODCOLIGADA').AsInteger := fGetColigada;
  dmTelaGeralModalItensCom.sqlItem.ParamByName('IDPRD').Value := dmPedido.cdsPadraoParcialIDPRD.AsInteger;
  dmTelaGeralModalItensCom.cdsItem.Open;

  frmTelaGeralModalItensCom.ShowModal;
end;

procedure TfrmCadPedido2.ItensComerciais2Click(Sender: TObject);
begin
  inherited;
   if dmTelaGeralModalItensCom = nil then
    Application.CreateForm(TdmTelaGeralModalItensCom,dmTelaGeralModalItensCom);

  Application.CreateForm(TfrmTelaGeralModalItensCom,frmTelaGeralModalItensCom);
  dmTelaGeralModalItensCom.Idprd := dmPedido.cdsItemPedidoIDPRD.AsInteger;


  dmTelaGeralModalItensCom.cdsItem.Close;
  dmTelaGeralModalItensCom.sqlItem.ParamByName('CODCOLIGADA').AsInteger := fGetColigada;
  dmTelaGeralModalItensCom.sqlItem.ParamByName('IDPRD').Value := dmPedido.cdsItemPedidoIDPRD.AsInteger;
  dmTelaGeralModalItensCom.cdsItem.Open;

  frmTelaGeralModalItensCom.ShowModal;
end;

procedure TfrmCadPedido2.JvXPButton4Click(Sender: TObject);
begin
  if dmPedido.BloqueioEdicao then
  begin
    Application.MessageBox('Movimento em edição por outro usuário!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  inherited;
  Application.CreateForm(TfrmSolicitacaoCompra,frmSolicitacaoCompra);
    frmSolicitacaoCompra.ShowModal;
end;

procedure TfrmCadPedido2.MarcarTodos1Click(Sender: TObject);
var
  I: Integer;
begin
  dmPedido.cdsItemPedido.DisableControls;
  dmPedido.cdsItemPedido.First;

  for I := 0 to Pred(dmPedido.cdsItemPedido.RecordCount) do
  begin
    dmPedido.cdsItemPedido.Edit;
    dmPedido.cdsItemPedidoSEL.AsInteger := 1;
    dmPedido.cdsItemPedido.Post;

    dmPedido.cdsItemPedido.Next;
  end;

  dmPedido.cdsItemPedido.First;
  dmPedido.cdsItemPedido.EnableControls;
end;

procedure TfrmCadPedido2.menucopiaritemClick(Sender: TObject);
begin
  if dmPedido.BloqueioEdicao then
  begin
    Application.MessageBox('Movimento em edição por outro usuário!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  inherited;

end;

procedure TfrmCadPedido2.MenuItem1Click(Sender: TObject);
var auxSQL: String;
begin
  inherited;
  if dmTelaGeralModalFichaTecnica = nil then
    Application.CreateForm(TdmTelaGeralModalFichaTecnica,dmTelaGeralModalFichaTecnica);

  if dmPedido.cdsExtraParcialINCLUSAOPC.AsInteger = 0 then
  begin
    if (dmPedido.cdsExtraParcialIDPRD.AsInteger > 0) then
        dmTelaGeralModalFichaTecnica.sqlItem.CommandText := dmTelaGeralModalFichaTecnica.sSQLItem +
                                                        ' AND ((IDPRD = :IDPRD) OR (IDEXTRA = :IDEXTRA)) AND (((F.UTILIZAITEMEXTRA = 1 OR I.INCLUSAOMANUAL = 1))) '
    else
        dmTelaGeralModalFichaTecnica.sqlItem.CommandText := dmTelaGeralModalFichaTecnica.sSQLItem +
                                                        ' AND I.IDMOV = :IDMOV AND IDEXTRA = :IDEXTRA AND (((F.UTILIZAITEMEXTRA = 1 OR I.INCLUSAOMANUAL = 1))) ';
  end
  else if dmPedido.cdsExtraParcialINCLUSAOPC.AsInteger = 1 then
  begin
    if (dmPedido.cdsExtraParcialIDPRD.AsInteger > 0) then
        dmTelaGeralModalFichaTecnica.sqlItem.CommandText := dmTelaGeralModalFichaTecnica.sSQLItemPC +
                                                        ' AND ((IDPRD = :IDPRD) OR (IDEXTRA = :IDEXTRA)) AND ((D.IDITMSEQ IS NOT NULL) OR (D.IDITMSEQ IS NULL AND INCLUSAOPC IS NOT NULL)) '
    else
        dmTelaGeralModalFichaTecnica.sqlItem.CommandText := dmTelaGeralModalFichaTecnica.sSQLItemPC +
                                                        ' AND I.IDMOV = :IDMOV AND IDEXTRA = :IDEXTRA AND ((D.IDITMSEQ IS NOT NULL) OR (D.IDITMSEQ IS NULL AND INCLUSAOPC IS NOT NULL)) ';
  end
  else
  begin
    if (dmPedido.cdsExtraParcialIDPRD.AsInteger > 0) then
        dmTelaGeralModalFichaTecnica.sqlItem.CommandText := dmTelaGeralModalFichaTecnica.sSQLItemPC +
                                                        ' AND ((IDEXTRA = :IDEXTRA)) '///AND ((D.IDITMSEQ IS NOT NULL) OR (D.IDITMSEQ IS NULL AND INCLUSAOPC IS NOT NULL)) '
    else
        dmTelaGeralModalFichaTecnica.sqlItem.CommandText := dmTelaGeralModalFichaTecnica.sSQLItemPC +
                                                        ' AND I.IDMOV = :IDMOV AND IDEXTRA = :IDEXTRA commit transaction'; // AND ((D.IDITMSEQ IS NOT NULL) OR (D.IDITMSEQ IS NULL AND INCLUSAOPC IS NOT NULL)) ';
  end;

//  auxSQL :=  StringReplace(dmTelaGeralModalFichaTecnica.sqlItem.CommandText, 'AND ((D.IDITMSEQ IS NOT NULL) OR (D.IDITMSEQ IS NULL AND INCLUSAOPC IS NOT NULL))', '', []);
  dmTelaGeralModalFichaTecnica.sqlFichaExtra.CommandText := dmTelaGeralModalFichaTecnica.sqlItem.CommandText; //auxSQL;

  Application.CreateForm(TfrmTelaGeralModalFichaTecnica,frmTelaGeralModalFichaTecnica);

  frmTelaGeralModalFichaTecnica.iIdItem := dmPedido.cdsExtraParcialIDPEDIDO.AsInteger;
  frmTelaGeralModalFichaTecnica.sTipo := 'E';
  frmTelaGeralModalFichaTecnica.fQtde := dmPedido.cdsExtraParcialqtde.AsFloat;

  dmTelaGeralModalFichaTecnica.cdsItem.Close;
  dmTelaGeralModalFichaTecnica.sqlItem.ParamByName('CODCOLIGADA').AsInteger := fGetColigada;
  dmTelaGeralModalFichaTecnica.sqlItem.ParamByName('IDMOV').AsInteger := dmPedido.RetornaPedidoOriginal(dmPedido.cdsPedidoNUMEROMOV.AsString);

  dmTelaGeralModalFichaTecnica.sqlFichaExtra.Close;
  dmTelaGeralModalFichaTecnica.sqlFichaExtra.ParamByName('CODCOLIGADA').AsInteger := fGetColigada;
  dmTelaGeralModalFichaTecnica.sqlFichaExtra.ParamByName('IDMOV').AsInteger := dmPedido.RetornaPedidoOriginal(dmPedido.cdsPedidoNUMEROMOV.AsString);

  if (dmPedido.cdsExtraParcialIDPRD.AsInteger > 0) then
  begin
    if dmPedido.cdsExtraParcialINCLUSAOPC.AsInteger <> 2 then
    begin
      dmTelaGeralModalFichaTecnica.sqlItem.ParamByName('IDPRD').AsInteger := dmPedido.cdsExtraParcialIDPRD.AsInteger;
      dmTelaGeralModalFichaTecnica.sqlFichaExtra.ParamByName('IDPRD').AsInteger := dmPedido.cdsExtraParcialIDPRD.AsInteger;
      frmTelaGeralModalFichaTecnica.iIdPrd := dmPedido.cdsExtraParcialIDPRD.AsInteger;
    end;
    frmTelaGeralModalFichaTecnica.iIdExtra := dmPedido.cdsExtraParcialIDPEDIDO.AsInteger;
    dmTelaGeralModalFichaTecnica.sqlItem.ParamByName('IDEXTRA').AsInteger := dmPedido.cdsExtraParcialIDPEDIDO.AsInteger;
    dmTelaGeralModalFichaTecnica.sqlFichaExtra.ParamByName('IDEXTRA').AsInteger := dmPedido.cdsExtraParcialIDPEDIDO.AsInteger;
  end
  else
  begin
    dmTelaGeralModalFichaTecnica.sqlItem.ParamByName('IDEXTRA').AsInteger := dmPedido.cdsExtraParcialIDPEDIDO.AsInteger;
    dmTelaGeralModalFichaTecnica.sqlFichaExtra.ParamByName('IDEXTRA').AsInteger := dmPedido.cdsExtraParcialIDPEDIDO.AsInteger;
    frmTelaGeralModalFichaTecnica.iIdExtra := dmPedido.cdsExtraParcialIDPEDIDO.AsInteger;
  end;

  dmTelaGeralModalFichaTecnica.sqlFichaExtra.ParamByName('TIPO').Value := 'E';
  dmTelaGeralModalFichaTecnica.sqlFichaExtra.ParamByName('IDITEM').Value := dmPedido.cdsExtraParcialIDPEDIDO.AsInteger;
  dmTelaGeralModalFichaTecnica.sqlFichaExtra.Open;

  dmTelaGeralModalFichaTecnica.sqlItem.ParamByName('TIPO').Value := 'E';
  dmTelaGeralModalFichaTecnica.sqlItem.ParamByName('IDITEM').Value := dmPedido.cdsExtraParcialIDPEDIDO.AsInteger;
  dmTelaGeralModalFichaTecnica.cdsItem.Open;

  frmTelaGeralModalFichaTecnica.BloqueioEdicao := (dmPedido.cdsExtraParcialENVIADO.AsInteger = 3) or (dmPedido.cdsExtraParcialENVIADO.AsInteger = 1);



  // ROTINA PARA CARREGAR DADOS DA FICHA TECNICA DO PADRÃO EM OUTROS MOVIMENTOS ALTERADOS
  frmTelaGeralModalFichaTecnica.ExibeSincronizar := (dmPedido.cdsExtraParcialALTERADO.AsString = 'S') and (frmPrincipal.A060429.Enabled);

  if (dmPedido.cdsPedidoDATACRIACAO.AsDateTime >= StrToDate('04/05/2022'))
  or (Copy(dmPedido.cdsPedidoNUMEROMOV.AsString, 1, 6) = '092948')
  or (Copy(dmPedido.cdsPedidoNUMEROMOV.AsString, 1, 6) = '094490')
  or (Copy(dmPedido.cdsPedidoNUMEROMOV.AsString, 1, 6) = '096350')
  or (Copy(dmPedido.cdsPedidoNUMEROMOV.AsString, 1, 6) = '096409')
  or (Copy(dmPedido.cdsPedidoNUMEROMOV.AsString, 1, 6) = '098000')
  or (Copy(dmPedido.cdsPedidoNUMEROMOV.AsString, 1, 6) = '096413')
  then
    dmTelaGeralModalFichaTecnica.sqlFichaPadrao.CommandText := dmTelaGeralModalFichaTecnica.sSQLItemNovo +
                                                        ' AND IDPRD = :IDPRD '
  else
    dmTelaGeralModalFichaTecnica.sqlFichaPadrao.CommandText := dmTelaGeralModalFichaTecnica.sSQLItemNovoLegado +
                                                        ' AND IDPRD = :IDPRD ';

  dmTelaGeralModalFichaTecnica.sqlFichaPadrao.Close;
  dmTelaGeralModalFichaTecnica.sqlFichaPadrao.ParamByName('CODCOLIGADA').AsInteger := fGetColigada;

  dmTelaGeralModalFichaTecnica.sqlFichaPadrao.ParamByName('IDPRD').Value := dmPedido.cdsExtraParcialIDPRD.AsInteger;

  dmTelaGeralModalFichaTecnica.sqlFichaPadrao.ParamByName('IDMOV').Value := dmPedido.RetornaPedidoOriginal(dmPedido.cdsPedidoNUMEROMOV.AsString);
  dmTelaGeralModalFichaTecnica.sqlFichaPadrao.ParamByName('TIPO').Value := 'P';
  dmTelaGeralModalFichaTecnica.sqlFichaPadrao.ParamByName('IDITEM').Value := dmPedido.cdsExtraParcialIDPEDIDOALTERADO.AsInteger;
  dmTelaGeralModalFichaTecnica.sqlFichaPadrao.Open;

  //*****************************************************************************************************


  frmTelaGeralModalFichaTecnica.ShowModal;

  with dmPedido do
  begin
    cdsExtraParcial.Close;
    sqlExtraParcial.ParamByName('IDMOV').AsInteger := cdsItemPedidoIDMOV.AsInteger;
    sqlExtraParcial.ParamByName('CODCOLIGADA').AsInteger := cdsPedidoCODCOLIGADA.AsInteger;
    cdsExtraParcial.Open;
  end;
end;

procedure TfrmCadPedido2.mExtraItensComerciaisClick(Sender: TObject);
begin
  inherited;

  if (dmPedido.cdsExtraParcialIDPRD.IsNull) or (dmPedido.cdsExtraParcialIDPRD.AsInteger = 0) then
    Application.MessageBox('Não existe produto padrão vinculado a este acessório extra.','CRM',mb_ok + mb_iconwarning)
  else
  begin
    if dmTelaGeralModalItensCom = nil then
      Application.CreateForm(TdmTelaGeralModalItensCom,dmTelaGeralModalItensCom);

    Application.CreateForm(TfrmTelaGeralModalItensCom,frmTelaGeralModalItensCom);
    dmTelaGeralModalItensCom.Idprd := dmPedido.cdsExtraParcialIDPRD.AsInteger;
    frmTelaGeralModalItensCom.BloqueioEdicao := True;

    dmTelaGeralModalItensCom.cdsItem.Close;
    dmTelaGeralModalItensCom.sqlItem.ParamByName('CODCOLIGADA').AsInteger := fGetColigada;
    dmTelaGeralModalItensCom.sqlItem.ParamByName('IDPRD').Value := dmPedido.cdsExtraParcialIDPRD.AsInteger;
    dmTelaGeralModalItensCom.cdsItem.Open;

    frmTelaGeralModalItensCom.ShowModal;
  end;
end;

procedure TfrmCadPedido2.btExcluiSolicitacaoClick(Sender: TObject);
var
  txt,coligada,idmov :String;
  trans: TDBXTransaction;
begin
  if dmPedido.BloqueioEdicao then
  begin
    Application.MessageBox('Movimento em edição por outro usuário!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  inherited;

  if dmPedido.cdsMovSol.IsEmpty then
    Exit;

  if (dmPedido.cdsSolCompraSTATUS.AsString = 'F') or (dmPedido.cdsSolCompraSTATUS.AsString = 'C') then
  begin
    Application.MessageBox('Não é possível excluir uma solicitação finalizada ou cancelada','CRM',mb_ok + mb_iconerror);
    Abort;
  end;

  if Application.MessageBox('Tem certeza que deseja excluir esta solicitação de compras ?','CRM',mb_yesno + mb_iconquestion) = idyes then
  begin
    try
      trans := dmPrincipal.Conn.BeginTransaction(TDBXIsolations.ReadCommitted);

      coligada := dmpedido.cdsPedidoCODCOLIGADA.AsString;
      idmov := dmpedido.cdsMovSolIDMOV.asString;

      txt := 'DELETE FROM TITMMOVHISTORICO '+
                 'WHERE CODCOLIGADA = ' + coligada +
                   'AND IDMOV = ' + idmov;
      pExec(txt);

      txt := 'DELETE FROM TITMMOV '+
                 'WHERE CODCOLIGADA = ' + coligada +
                   'AND IDMOV = ' + idmov;
      pExec(txt);

      txt := 'DELETE FROM TMOVHISTORICO '+
                 'WHERE CODCOLIGADA = ' + coligada +
                   'AND IDMOV = ' + idmov;
      pExec(txt);

      txt := 'DELETE FROM TMOVFISCAL '+
                 'WHERE CODCOLIGADA = ' + coligada +
                   'AND IDMOV = ' + idmov;
      pExec(txt);

      txt := 'DELETE FROM TMOV '+
                 'WHERE CODCOLIGADA = ' + coligada +
                   'AND IDMOV = ' + idmov;
      pExec(txt);

      if not (dmPedido.cdsPedido.State in [dsInsert,dsEdit]) then
        dmPedido.cdsPedido.Edit;

      txt := 'UPDATE CRMMOVIMENTO SET IDMOVSOL = NULL '+
                 ' WHERE CODCOLIGADA = ' + coligada +
                   ' AND IDMOVSOL = ' + idmov;
      pExec(txt);


      dmPrincipal.Conn.CommitFreeAndNil(trans);

      TabMovSolShow(nil);

      if dmPedido.cdsMovSol.IsEmpty then
      begin
        if not (dmPedido.cdsPedido.State in [dsInsert,dsEdit]) then
          dmPedido.cdsPedido.Edit;

        dmPedido.cdsPedidoTEMSOLICITACAO.AsInteger :=0;
        dmPedido.cdsPedido.Post;
        dmPedido.cdsPedido.ApplyUpdates(0);
      end;

      Application.MessageBox('Solicitação excluída com sucesso !!','CRM',mb_ok + MB_ICONINFORMATION);
     // TabSolCompra.TabVisible := False;

    Except
    on E: Exception do
      begin
       dmPrincipal.Conn.RollbackFreeAndNil(trans);
       Application.MessageBox(PChar('Não foi possível excluir a solicitação de compras !!. ' + E.Message),'CRM',mb_ok + MB_ICONINFORMATION);
      end;
    end;

  end;
end;

procedure TfrmCadPedido2.btInserirItemClick(Sender: TObject);
begin
  if dmPedido.BloqueioEdicao then
  begin
    Application.MessageBox('Movimento em edição por outro usuário!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  inherited;

end;

procedure TfrmCadPedido2.CalculaTotalItmSolCompra;
begin
  if not (dmPedido.cdsSolCompra.State in [dsInsert,dsEdit]) then
    dmPedido.cdsSolCompra.Edit;

  if (dmPedido.cdsSolCompraQUANTIDADE.Value > 0) then
  dmPedido.cdsSolCompraVALORTOTALITEM.Value := dmPedido.cdsSolCompraQUANTIDADE.Value *
                                                  dmPedido.cdsSolCompraPRECOUNITARIO.Value
  else
    dmPedido.cdsSolCompraVALORTOTALITEM.AsFloat := 0;
end;

end.





