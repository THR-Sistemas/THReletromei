unit untPrincipal;

interface

uses Windows, Forms, Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer,
  cxEdit, ImgList, Controls, Classes, ActnList, ActnMan, ComCtrls, StdCtrls,
  ActnCtrls,ToolWin, ActnMenus,jpeg, cxImage, ExtCtrls, StdActns,
  PlatformDefaultStyleActnCtrls, System.Actions,
  Vcl.Graphics, Data.FMTBcd,
  Data.SqlExpr, Data.DB,Datasnap.Provider,
  Datasnap.DBClient,DBXcommon,DBCtrls,dxSkinTheAsphaltWorld,dxBar, cxClasses, dxRibbon,
  dxBarApplicationMenu, Vcl.Menus, dxGDIPlusClasses,dxRibbonForm,ShellApi,
  dxSkinsdxRibbonPainter, dxBarExtDBItems, dxBarExtItems,Variants,
  dxRibbonSkins, dxSkinsCore, dxSkinsdxBarPainter, dxSkiniMaginary, dxSkinBlack,
  dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkinLilian, dxSkinLiquidSky,
  dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, Vcl.Buttons, dxSkinOffice2013White,
  dxSkinMetropolis, dxSkinMetropolisDark, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxRibbonCustomizationForm, System.ImageList,
  cxPC, dxSkinscxPCPainter, dxBarBuiltInMenu, dxTabbedMDI;

type
  TfrmPrincipal = class(TdxRibbonForm)
    StatusBar1: TStatusBar;
    imgMenu: TcxImageList;
    actRibbon: TActionManager;
    WindowClose1: TWindowClose;
    WindowCascade1: TWindowCascade;
    WindowTileHorizontal1: TWindowTileHorizontal;
    WindowTileVertical1: TWindowTileVertical;
    WindowMinimizeAll1: TWindowMinimizeAll;
    WindowArrange1: TWindowArrange;
    SmallImages: TImageList;
    SmallDisabledImages: TImageList;
    LargeDisabledImages: TImageList;
    LargeImages: TImageList;
    dxBarManager1: TdxBarManager;
    dxBarManager1Bar1: TdxBar;
    dxBarLargeButton1: TdxBarLargeButton;
    dxBarLargeButton10: TdxBarLargeButton;
    dxBarManager1Bar6: TdxBar;
    dxBarManager1Bar7: TdxBar;
    dxBarLargeButton15: TdxBarLargeButton;
    dxBarLargeButton16: TdxBarLargeButton;
    dxBarLargeButton17: TdxBarLargeButton;
    dxBarLargeButton18: TdxBarLargeButton;
    dxBarLargeButton19: TdxBarLargeButton;
    dxBarButton2: TdxBarButton;
    dxBarButton3: TdxBarButton;
    dxBarButton5: TdxBarButton;
    dxBarButton7: TdxBarButton;
    dxBarButton8: TdxBarButton;
    dxBarLargeButton20: TdxBarLargeButton;
    dxBarApplicationMenu1: TdxBarApplicationMenu;
    dxBarLargeButton22: TdxBarLargeButton;
    dxBarLargeButton23: TdxBarLargeButton;
    dxBarLargeButton24: TdxBarLargeButton;
    dxBarManager1Bar8: TdxBar;
    Image24: TcxImageList;
    mImport: TMemo;
    memDetalhes: TMemo;
    ribMenu: TdxRibbon;
    dxRibbon1Tab3: TdxRibbonTab;
    dxRibbon1Tab4: TdxRibbonTab;
    ribMenuTab1: TdxRibbonTab;
    SNImages: TImageList;
    dxBarManager1Bar2: TdxBar;
    dxBarButton1: TdxBarButton;
    dxBarLargeButton2: TdxBarLargeButton;
    dxBarLargeButton3: TdxBarLargeButton;
    dxBarLargeButton4: TdxBarLargeButton;
    dxBarLargeButton5: TdxBarLargeButton;
    dxBarManager1Bar3: TdxBar;
    dxBarButton4: TdxBarButton;
    dxBarLargeButton6: TdxBarLargeButton;
    dxBarLargeButton7: TdxBarLargeButton;
    dxBarLargeButton8: TdxBarLargeButton;
    dxBarLargeButton9: TdxBarLargeButton;
    dxBarLargeButton11: TdxBarLargeButton;
    dxBarLargeButton12: TdxBarLargeButton;
    dxBarLargeButton13: TdxBarLargeButton;
    dxBarLargeButton14: TdxBarLargeButton;
    dxBarLargeButton21: TdxBarLargeButton;
    dxBarLargeButton25: TdxBarLargeButton;
    dxBarLargeButton26: TdxBarLargeButton;
    dxBarLargeButton27: TdxBarLargeButton;
    dxBarLargeButton28: TdxBarLargeButton;
    dxBarLargeButton29: TdxBarLargeButton;
    dxBarLargeButton30: TdxBarLargeButton;
    dxBarLargeButton31: TdxBarLargeButton;
    dxBarLargeButton32: TdxBarLargeButton;
    dxBarLargeButton33: TdxBarLargeButton;
    dxBarLargeButton34: TdxBarLargeButton;
    dxBarLargeButton35: TdxBarLargeButton;
    dxBarButton6: TdxBarButton;
    dxBarLargeButton36: TdxBarLargeButton;
    dxBarLargeButton37: TdxBarLargeButton;
    dxBarLargeButton38: TdxBarLargeButton;
    dxBarLargeButton39: TdxBarLargeButton;
    ribMenuTab5: TdxRibbonTab;
    ribMenuTab6: TdxRibbonTab;
    dxBarManager1Bar5: TdxBar;
    dxBarManager1Bar20: TdxBar;
    dxBarLargeButton40: TdxBarLargeButton;
    dxBarLargeButton41: TdxBarLargeButton;
    dxBarLargeButton42: TdxBarLargeButton;
    dxBarLargeButton43: TdxBarLargeButton;
    dxBarLargeButton44: TdxBarLargeButton;
    dxBarLargeButton45: TdxBarLargeButton;
    dxBarLargeButton46: TdxBarLargeButton;
    dxBarLargeButton47: TdxBarLargeButton;
    dxBarLargeButton48: TdxBarLargeButton;
    dxBarLargeButton49: TdxBarLargeButton;
    dxBarLargeButton50: TdxBarLargeButton;
    dxBarLargeButton51: TdxBarLargeButton;
    dxBarLargeButton52: TdxBarLargeButton;
    dxBarLargeButton53: TdxBarLargeButton;
    dxBarLargeButton54: TdxBarLargeButton;
    dxBarLargeButton55: TdxBarLargeButton;
    dxBarLargeButton56: TdxBarLargeButton;
    dxBarLargeButton57: TdxBarLargeButton;
    dxBarLargeButton58: TdxBarLargeButton;
    dxBarLargeButton59: TdxBarLargeButton;
    dxBarLargeButton60: TdxBarLargeButton;
    dxBarLargeButton61: TdxBarLargeButton;
    dxBarLargeButton62: TdxBarLargeButton;
    dxBarLargeButton63: TdxBarLargeButton;
    dxBarLargeButton64: TdxBarLargeButton;
    dxBarLargeButton65: TdxBarLargeButton;
    dxBarLargeButton66: TdxBarLargeButton;
    dxBarLargeButton67: TdxBarLargeButton;
    dxBarLargeButton68: TdxBarLargeButton;
    dxBarLargeButton69: TdxBarLargeButton;
    dxBarLargeButton70: TdxBarLargeButton;
    dxBarLargeButton71: TdxBarLargeButton;
    dxBarLargeButton72: TdxBarLargeButton;
    dxBarLargeButton73: TdxBarLargeButton;
    dxBarLargeButton74: TdxBarLargeButton;
    dxBarLargeButton75: TdxBarLargeButton;
    dxBarLargeButton76: TdxBarLargeButton;
    dxBarLargeButton77: TdxBarLargeButton;
    dxBarLargeButton78: TdxBarLargeButton;
    dxBarLargeButton79: TdxBarLargeButton;
    z: TPopupMenu;
    AnlisedeCrdito1: TMenuItem;
    dxBarLargeButton80: TdxBarLargeButton;
    dxBarLargeButton81: TdxBarLargeButton;
    dxBarLargeButton82: TdxBarLargeButton;
    dxBarLargeButton83: TdxBarLargeButton;
    ribMenuTab2: TdxRibbonTab;
    dxBarManager1Bar4: TdxBar;
    dxBarSubItem1: TdxBarSubItem;
    dxBarButton9: TdxBarButton;
    dxBarLargeButton84: TdxBarLargeButton;
    dxBarManager1Bar9: TdxBar;
    dxBarLargeButton85: TdxBarLargeButton;
    dxBarLargeButton86: TdxBarLargeButton;
    dxBarLargeButton87: TdxBarLargeButton;
    dxBarLargeButton88: TdxBarLargeButton;
    dxBarLargeButton89: TdxBarLargeButton;
    dxTabbedMDIManager1: TdxTabbedMDIManager;
    ImageFundo: TImage;
    actPrincipal: TActionManager;
    A0203: TAction;
    A020301: TAction;
    A020302: TAction;
    A020303: TAction;
    A020304: TAction;
    A020305: TAction;
    A020306: TAction;
    A020307: TAction;
    A0202: TAction;
    A020201: TAction;
    A020202: TAction;
    A020203: TAction;
    A020204: TAction;
    A020205: TAction;
    A020206: TAction;
    A0201: TAction;
    A020101: TAction;
    A0101: TAction;
    A0102: TAction;
    A0103: TAction;
    A0104: TAction;
    A3001: TAction;
    A300101: TAction;
    A300102: TAction;
    A300103: TAction;
    A300104: TAction;
    A300105: TAction;
    A300106: TAction;
    A300107: TAction;
    A300108: TAction;
    A300109: TAction;
    A0401: TAction;
    A020102: TAction;
    A020103: TAction;
    A020104: TAction;
    A020105: TAction;
    A020106: TAction;
    A0501: TAction;
    A0601: TAction;
    A060101: TAction;
    A060102: TAction;
    A060103: TAction;
    A060104: TAction;
    A060105: TAction;
    A060106: TAction;
    A0602: TAction;
    A060201: TAction;
    A060202: TAction;
    A060203: TAction;
    A060204: TAction;
    A060205: TAction;
    A060206: TAction;
    A0603: TAction;
    A060301: TAction;
    A060302: TAction;
    A060303: TAction;
    A060304: TAction;
    A060305: TAction;
    A060306: TAction;
    A0604: TAction;
    A060401: TAction;
    A060402: TAction;
    A060403: TAction;
    A060404: TAction;
    A060405: TAction;
    A060406: TAction;
    A060407: TAction;
    A060408: TAction;
    A060409: TAction;
    A060410: TAction;
    A060411: TAction;
    A060412: TAction;
    A060413: TAction;
    A060414: TAction;
    A060415: TAction;
    A060416: TAction;
    A060417: TAction;
    A060418: TAction;
    A060420: TAction;
    A060419: TAction;
    A060421: TAction;
    A060422: TAction;
    A060423: TAction;
    A060424: TAction;
    A060425: TAction;
    A060426: TAction;
    A060427: TAction;
    A060428: TAction;
    A0605: TAction;
    A060501: TAction;
    A060502: TAction;
    A060503: TAction;
    A060504: TAction;
    A060505: TAction;
    A060506: TAction;
    A0608: TAction;
    A060801: TAction;
    A060802: TAction;
    A060803: TAction;
    A060804: TAction;
    A060805: TAction;
    A060806: TAction;
    A0609: TAction;
    A060901: TAction;
    A060902: TAction;
    A060903: TAction;
    A060904: TAction;
    A060905: TAction;
    A060906: TAction;
    A0610: TAction;
    A061001: TAction;
    A061002: TAction;
    A061003: TAction;
    A061004: TAction;
    A061005: TAction;
    A061006: TAction;
    A0611: TAction;
    A061101: TAction;
    A061102: TAction;
    A061103: TAction;
    A061104: TAction;
    A061105: TAction;
    A061106: TAction;
    A0612: TAction;
    A061201: TAction;
    A061202: TAction;
    A061203: TAction;
    A061204: TAction;
    A061205: TAction;
    A061206: TAction;
    A0502: TAction;
    A050201: TAction;
    A050202: TAction;
    A050203: TAction;
    A050204: TAction;
    A050205: TAction;
    A050206: TAction;
    A0613: TAction;
    A061301: TAction;
    A061302: TAction;
    A061303: TAction;
    A061304: TAction;
    A061305: TAction;
    A061306: TAction;
    A061307: TAction;
    A0614: TAction;
    A061401: TAction;
    A061402: TAction;
    A061403: TAction;
    A061404: TAction;
    A061405: TAction;
    A061406: TAction;
    A0615: TAction;
    A061501: TAction;
    A061502: TAction;
    A061503: TAction;
    A061504: TAction;
    A061505: TAction;
    A061506: TAction;
    A0616: TAction;
    A0701: TAction;
    A070101: TAction;
    A070102: TAction;
    A070103: TAction;
    A070104: TAction;
    A070105: TAction;
    A070106: TAction;
    A0702: TAction;
    A070201: TAction;
    A070202: TAction;
    A070203: TAction;
    A070204: TAction;
    A070205: TAction;
    A070206: TAction;
    A0703: TAction;
    A070301: TAction;
    A070302: TAction;
    A070303: TAction;
    A070304: TAction;
    A070305: TAction;
    A070306: TAction;
    A0704: TAction;
    A070401: TAction;
    A070402: TAction;
    A070403: TAction;
    A070404: TAction;
    A070405: TAction;
    A070406: TAction;
    A0705: TAction;
    A070501: TAction;
    A070502: TAction;
    A070503: TAction;
    A070504: TAction;
    A070505: TAction;
    A070506: TAction;
    A0706: TAction;
    A070601: TAction;
    A070602: TAction;
    A070603: TAction;
    A070604: TAction;
    A070605: TAction;
    A070606: TAction;
    A050207: TAction;
    A061507: TAction;
    A060429: TAction;
    Action1: TAction;
    Action2: TAction;
    Action3: TAction;
    Action4: TAction;
    Action5: TAction;
    Action6: TAction;
    Action7: TAction;
    A0617: TAction;
    A061701: TAction;
    A061702: TAction;
    A061703: TAction;
    A061704: TAction;
    A061705: TAction;
    A061706: TAction;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormResize(Sender: TObject);
    procedure A0203Execute(Sender: TObject);
    procedure A0202Execute(Sender: TObject);
    procedure A0201Execute(Sender: TObject);
    procedure imgCRMClick(Sender: TObject);
    procedure A0103Execute(Sender: TObject);
    procedure A0101Execute(Sender: TObject);
    procedure A0104Execute(Sender: TObject);
    procedure A0102Execute(Sender: TObject);
    procedure A3001Execute(Sender: TObject);
    procedure cdsFolderReconcileError(DataSet: TCustomClientDataSet;
      E: EReconcileError; UpdateKind: TUpdateKind;
      var Action: TReconcileAction);
    procedure dxBarLookupCombo3KeyValueChange(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure dxBarButton30Click(Sender: TObject);
    procedure dxBarButton8Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure A0401Execute(Sender: TObject);
    procedure A0501Execute(Sender: TObject);
    procedure A0605Execute(Sender: TObject);
    procedure A0601Execute(Sender: TObject);
    procedure A0603Execute(Sender: TObject);
    procedure A0602Execute(Sender: TObject);
    procedure A0609Execute(Sender: TObject);
    procedure A0612Execute(Sender: TObject);
    procedure A0604Execute(Sender: TObject);
    procedure A0502Execute(Sender: TObject);
    procedure AnlisedeCrdito1Click(Sender: TObject);
    procedure A0613Execute(Sender: TObject);
    procedure A0614Execute(Sender: TObject);
    procedure A0615Execute(Sender: TObject);
    procedure A0616Execute(Sender: TObject);
    procedure A0701Execute(Sender: TObject);
    procedure A0702Execute(Sender: TObject);
    procedure A0703Execute(Sender: TObject);
    procedure A0704Execute(Sender: TObject);
    procedure A0705Execute(Sender: TObject);
    procedure A0706Execute(Sender: TObject);
    procedure A0617Execute(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    trocandoEmpresa,flag_comp_Enter,flag_comp,flag_cancela:boolean;
    TipoMov,Motivo :String;
    IdMotivo,Filial :Integer;
    fora: integer;
    codcfo: string;
    idmov: integer;

    Procedure pSetaAmbiente;
    Procedure pSetaDireitosMenus;
    Function fGetVersao(Par :String):String;

  end;

var
  frmPrincipal: TfrmPrincipal;

{*******************************************************************************
   MUDAR SEMPRE AQUI PARA CONTROLE DE VERSÃO DO APLICATIVO E SCRIPT PARA
   ATUALIZAR O B.D. E CONTROLAR VERSÃO DO BANCO.
*******************************************************************************}
//Const
//  VersaoAplicativo :String = '2.0.0.0';
//  VersaoBDAbilitado :String = '2.0.0.0';
{******************************************************************************}

implementation

uses udmPrincipal, untLogin, untVisaoUsuarios, untSetaEmpresa, SysUtils,
  untVisaoPerfil, untVisaoAcessos, untFuncoes, untTrocaSenha,untParametros,
  untGeradorRel,udmParametros, untVisaoFCFO, untVisaoMensagem,
  untVisaoRevisaoOrcamento, untVisaoTipoPedido, untVisaoMotivos,
  untVisaoEstruturaVenda, untVisaoPedido, untTelaGeralModalClientes,untVisaoProspect,
  untVisaoFichaTecnica,untVisaoRegiao,untVisaoOrcamento,untVisaoClientesInativos,
  untVisaoTipoAcao,untVisaoScriptTM,untVisaoOrigemContato,untVisaoRepresentante,
  untVisaoMotivo,udmTelaGeralModalClientes, untVisaoFeriado;

{$R *.dfm}

procedure TfrmPrincipal.A0201Execute(Sender: TObject);
begin
//  if MDIChildCount > 0 then
//   ExecuteAction(WindowMinimizeAll1);
  pAbreVisao(TfrmVisaoAcessos,frmVisaoAcessos);
end;

procedure TfrmPrincipal.A3001Execute(Sender: TObject);
begin
  pAbreCadastro(TfrmGeradorRel,frmGeradorRel);
end;

procedure TfrmPrincipal.AnlisedeCrdito1Click(Sender: TObject);
begin
  A0502Execute(Sender);
end;

procedure TfrmPrincipal.A0401Execute(Sender: TObject);
begin
  pAbreVisao(TfrmParametros,frmParametros);
end;

procedure TfrmPrincipal.A0501Execute(Sender: TObject);
begin
  ShellExecute(Handle, 'OPEN', 'calc.exe', nil, nil, sw_shownormal);
end;

procedure TfrmPrincipal.A0502Execute(Sender: TObject);
begin
  if not A050207.Enabled then
    Exit;

  fora := 1;
  if (frmTelaGeralModalClientes = nil) then
  begin
    Application.CreateForm( TfrmTelaGeralModalClientes, frmTelaGeralModalClientes );
    frmTelaGeralModalClientes.ShowModal;
  end;

  if frmVisaoPedido <> nil then
    frmVisaoPedido.pRefresh;
end;

procedure TfrmPrincipal.A0601Execute(Sender: TObject);
begin
  pAbreVisao(TfrmVisaoMensagem, frmVisaoMensagem);
end;

procedure TfrmPrincipal.A0602Execute(Sender: TObject);
begin
  pAbreVisao(TfrmVisaoTipoPedido, frmVisaoTipoPedido);
end;

procedure TfrmPrincipal.A0603Execute(Sender: TObject);
begin
  pAbreVisao(TfrmVisaoRevisaoOrcamento, frmVisaoRevisaoOrcamento);
end;

procedure TfrmPrincipal.A0604Execute(Sender: TObject);
begin
  if frmVisaoOrcamento <> nil then
  begin
    if (Application.MessageBox('Tela de Pedido e Orçamentos não podem ser abertas simultaneamente. Deseja fechar a tela de Orçamentos e abrir a de Pedidos?', 'CRMi', MB_ICONEXCLAMATION or MB_YESNO) = id_yes) then
      frmVisaoOrcamento.Close
    else
      exit;
  end;

  pAbreVisao(TfrmVisaoPedido, frmVisaoPedido);
end;

procedure TfrmPrincipal.A0605Execute(Sender: TObject);
begin
  pAbreVisao(TfrmVisaoFCFO, frmVisaoFCFO);
end;

procedure TfrmPrincipal.A0609Execute(Sender: TObject);
begin
  pAbreVisao(TfrmVisaoMotivos, frmVisaoMotivos);
end;

procedure TfrmPrincipal.A0612Execute(Sender: TObject);
begin
  pAbreVisao(TfrmVisaoEstruturaVenda, frmVisaoestruturaVenda);
end;

procedure TfrmPrincipal.A0613Execute(Sender: TObject);
begin
   pAbreVisao(TfrmVisaoFichaTecnica, frmVisaoFichaTecnica);
end;

procedure TfrmPrincipal.A0614Execute(Sender: TObject);
begin
  pAbreVisao(TfrmVisaoRegiao, frmVisaoRegiao);
end;

procedure TfrmPrincipal.A0615Execute(Sender: TObject);
begin
  if frmVisaoPedido <> nil then
  begin
    if (Application.MessageBox('Tela de Pedido e Orçamentos não podem ser abertas simultaneamente. Deseja fechar a tela de Pedidos e abrir a de Orçamentos?', 'CRMi', MB_ICONEXCLAMATION or MB_YESNO) = id_yes) then
      frmVisaoPedido.Close
    else
      exit;
  end;

  pAbreVisao(TfrmVisaoOrcamento, frmVisaoOrcamento);
end;

procedure TfrmPrincipal.A0616Execute(Sender: TObject);
begin
  pAbreVisao(TfrmVisaoClientesInativos, frmVisaoClientesInativos);
end;

procedure TfrmPrincipal.A0617Execute(Sender: TObject);
begin
  pAbreVisao(TfrmVisaoFeriado, frmVisaoFeriado);
end;

procedure TfrmPrincipal.A0701Execute(Sender: TObject);
begin
  pAbreVisao(TfrmVisaoProspect, frmVisaoProspect);
end;

procedure TfrmPrincipal.A0702Execute(Sender: TObject);
begin
   pAbreVisao(TfrmVisaoTipoAcao, frmVisaoTipoAcao);
end;

procedure TfrmPrincipal.A0703Execute(Sender: TObject);
begin
  pAbreVisao(TfrmVisaoMotivo, frmVisaoMotivo);
end;

procedure TfrmPrincipal.A0704Execute(Sender: TObject);
begin
  pAbreVisao(TfrmVisaoRepresentante, frmVisaoRepresentante);
end;

procedure TfrmPrincipal.A0705Execute(Sender: TObject);
begin
  pAbreVisao(TfrmVisaoOrigemContato, frmVisaoOrigemContato);
end;

procedure TfrmPrincipal.A0706Execute(Sender: TObject);
begin
  pAbreVisao(TfrmVisaoScriptTM, frmVisaoScriptTM);
end;

procedure TfrmPrincipal.A0103Execute(Sender: TObject);
begin
  Application.Terminate;
end;

procedure TfrmPrincipal.A0101Execute(Sender: TObject);
begin
  trocandoEmpresa := True;

  if frmSetaEmpresa = nil then
    Application.CreateForm(TfrmSetaEmpresa, frmSetaEmpresa);
  frmSetaEmpresa.ShowModal;
end;

procedure TfrmPrincipal.A0104Execute(Sender: TObject);
begin
  Application.CreateForm(TfrmTrocaSenha, frmTrocaSenha);
  frmTrocaSenha.userName := dmprincipal.cdsUsuario.FieldByName('NOME').AsString;
  frmTrocaSenha.userPass := dmPrincipal.cdsUsuario.FieldByName('CODUSUARIO').AsString;
  frmTrocaSenha.userID   := dmPrincipal.cdsUsuario.FieldByName('CODUSUARIO').AsString;
  frmTrocaSenha.Caption := 'Trocar Senha';
  frmTrocaSenha.ShowModal;
end;

procedure TfrmPrincipal.A0102Execute(Sender: TObject);
var
  i, result :Integer;
begin
  for i := 0 to Screen.FormCount-1 do
  begin
    if Screen.Forms[ i ] <> self then
      Screen.Forms[ i ].Close;
  end;

  frmLogin := TfrmLogin.Create(Self);
  result := frmLogin.ShowModal;

  if result = 7 then
    try
      frmLogin.Close;
      Application.Terminate;
    except
    end
  else
  begin
    frmLogin.close;
    //frmPrincipal.Show;

    frmPrincipal.trocandoEmpresa := false;
{    if dmPrincipal.cdsUsuario.FieldByName('SKIN').AsString <> '' then
    begin
      dmPrincipal.dxSkinController1.SkinName := dmPrincipal.cdsUsuario.FieldByName('SKIN').AsString;
      frmPrincipal.ribMenu.ColorSchemeName := dmPrincipal.dxSkinController1.SkinName;
    end;    }

    Application.CreateForm(TfrmSetaEmpresa, frmSetaEmpresa);
    frmSetaEmpresa.ShowModal;
  end;
  pSetaAmbiente;
  //Release;// hide the active form
end;

procedure TfrmPrincipal.cdsFolderReconcileError(DataSet: TCustomClientDataSet;
  E: EReconcileError; UpdateKind: TUpdateKind; var Action: TReconcileAction);
begin
   showmessage(E.Message);
end;

procedure TfrmPrincipal.dxBarButton30Click(Sender: TObject);
begin
  if ribMenu.ShowTabGroups  then
    ribMenu.ShowTabGroups := False
  else
    ribMenu.ShowTabGroups := True;
end;

procedure TfrmPrincipal.dxBarButton8Click(Sender: TObject);
begin
  if ribMenu.ShowTabGroups  then
    ribMenu.ShowTabGroups := False
  else
    ribMenu.ShowTabGroups := True;
end;

procedure TfrmPrincipal.dxBarLookupCombo3KeyValueChange(Sender: TObject);
begin
 { dmPrincipal.dxSkinController1.SkinName := dxBarLookupCombo3.Text;
  ribMenu.ColorSchemeName := dxBarLookupCombo3.Text;
  SQLExecute('UPDATE CRMUSUARIO2 SET SKIN = ' + QuotedStr(dxBarLookupCombo3.Text) +
             ' WHERE IDCRMUSUARIO = ' + IntToStr(fGetUsuario));      }
end;

function TfrmPrincipal.fGetVersao(Par: String): String;
var
 qAux :TSQLQuery;
begin
  CriaQuery(qAux);
  qAux.SQL.Add(' SELECT VERSAOBD FROM CRMVERSAO2 ');
  qAux.Open;

  if (Par = 'A') then
    Result := VersaoExe
  else if (Par = 'B') then
    Result := qAux.Fields[0].AsString
  else
  begin
    Result := '';
    raise Exception.Create('Parâmetro inválido.');
  end;
  qAux.Close;
  FreeAndNil(qAux);
end;

procedure TfrmPrincipal.A0202Execute(Sender: TObject);
begin
//  if MDIChildCount > 0 then
//   ExecuteAction(WindowMinimizeAll1);
  pAbreVisao(TfrmVisaoPerfil,frmVisaoPerfil);
end;

procedure TfrmPrincipal.A0203Execute(Sender: TObject);
begin
// if MDIChildCount > 0 then
//   ExecuteAction(WindowMinimizeAll1);
  pAbreVisao(TfrmVisaoUsuarios,frmVisaoUsuarios);
end;

procedure TfrmPrincipal.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  dmPrincipal.Conn.close;
  Application.Terminate;
end;

procedure TfrmPrincipal.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
var
 I :Integer;
begin
   if (Abs(GetKeyState(VK_SHIFT)) <> 127) and (Abs(GetKeyState(VK_SHIFT)) <> 128) then
    IF Application.MessageBox('Deseja Realmente Sair do Sistema ?','CRM', mb_YesNo + MB_ICONQUESTION )= idYes then
    begin
      for  I := 0 to Screen.FormCount-1 do
      if Screen.Forms[I].Name <> 'frmPrincipal' then
        Screen.Forms[I].Close;
      Release;
    end
    else
      CanClose := false;
end;

procedure TfrmPrincipal.FormCreate(Sender: TObject);
begin
  ribMenuTab1.Active := True;
end;

procedure TfrmPrincipal.FormResize(Sender: TObject);
begin
//  imgCRM.Top := round(((self.Height - ribMenu.Height - StatusBar1.Height)/2) - (imgCRM.Height / 2)) + ribMenu.Height;
 // imgCRM.Left := round((self.Width/2) - (imgCRM.Width/2));
//  imgCRM.Left := 0;
end;

procedure TfrmPrincipal.FormShow(Sender: TObject);
begin
//  Datafinal(Now, 7);

//  frmPrincipal.Color := clBtnHighlight;
end;

procedure TfrmPrincipal.imgCRMClick(Sender: TObject);
begin
//  imgCRM.SendToBack;
end;

procedure TfrmPrincipal.pSetaAmbiente;
begin
  frmPrincipal.Caption := 'CRMi -'{Fixo}+
                 //    'BAS'+{nome sistema}
                     '   (Empresa: '+dmPrincipal.cdsEmpresa.FieldByName('NOMEFANTASIA').AsString+')';
  StatusBar1.Panels.Items[0].Text := 'CRMi';//Fixo
  StatusBar1.Panels.Items[1].Text := 'Versão: '+ VersaoExe;
  StatusBar1.Panels.Items[2].Text := 'BD: '+dmPrincipal.cdsVersao.FieldByName('VERSAOBD').AsString;
  StatusBar1.Panels.Items[3].Text := 'Base: '+dmPrincipal.Conn.ConnectionName;
  StatusBar1.Panels.Items[4].Text := 'Usuário: '+dmPrincipal.cdsUsuario.FieldByName('NOME').AsString;

  pSetaDireitosMenus;


  dmPrincipal.cdsParametros.Close;
  dmPrincipal.cdsParametros.Params[0].AsInteger := fGetColigada;
  dmPrincipal.cdsParametros.Open;
end;

procedure TfrmPrincipal.pSetaDireitosMenus;
var
  Component: TComponent;
  I: Integer;
  act :string;
  status :boolean;
begin
  //if (dmPrincipal.cdsUsuario.FieldByName('MASTERUSER').AsString = 'S') then
  //  status := true
  //else
    status := false;

  Component := frmprincipal.actPrincipal;
  for I := 0 to TActionManager(Component).ActionCount-1 do
    if TActionManager(Component).Actions[i] is TAction then
      If (TAction(TActionManager(Component).Actions[i]).Category <> 'Basico') then
        TAction(TActionManager(Component).Actions[i]).Enabled := status;

  //if (dmPrincipal.cdsUsuario.FieldByName('MASTERUSER').AsString = 'S') then
    //exit;

  with dmPrincipal.cdsDireitos do
  begin
    close;
    Params.ParamByName('PCOLIG').AsInteger := fGetColigada;
    Params.ParamByName('PUSU').AsString := fGetUsuario;
    Open;

    First;
    while not(Eof) do
    begin
      for I := 0 to TActionManager(Component).ActionCount-1 do
      begin
        if TActionManager(Component).Actions[i] is TAction then
        begin
          act := TAction(TActionManager(Component).Actions[i]).Name;
          If (Pos(act, FieldByName('MENUS').AsString) > 0) then
            TAction(TActionManager(Component).Actions[i]).Enabled := true;
        end;
      end;//for

      next;
    end;//while

  end;//with
end;

end.
