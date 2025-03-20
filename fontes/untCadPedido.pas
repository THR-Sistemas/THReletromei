unit untCadPedido;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, untBaseCad, JvExControls, JvLabel,
  dxGDIPlusClasses, JvXPCore, JvXPButtons, Vcl.StdCtrls, Vcl.ComCtrls,
  Vcl.ExtCtrls, Data.DB, Vcl.DBCtrls, JvDBLookup, JvExStdCtrls, JvCombobox,
  JvDBCombobox, JvExMask, JvToolEdit, JvDBControls, Vcl.Mask, Vcl.Grids,
  Vcl.DBGrids, JvExDBGrids, JvDBGrid, JvExExtCtrls, JvNetscapeSplitter,
  Vcl.ImgList, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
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
  cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator, cxDBData, cxGridLevel,
  cxClasses, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, cxCheckBox, cxImageComboBox, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, System.ImageList,
  Vcl.Menus,SQLExpr, cxDropDownEdit, cxContainer, cxTextEdit, cxMaskEdit,
  cxSpinEdit, cxTimeEdit, cxDBEdit, cxGroupBox, cxRadioGroup, JvDBCheckBox,
  Datasnap.DBClient, cxMemo, Data.FMTBcd, Datasnap.Provider,
  JvExtComponent, JvPanel, cxLabel;

type
  TfrmCadPedido = class(TfrmBaseCad)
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
    GroupBox2: TGroupBox;
    Label29: TLabel;
    DBText6: TDBText;
    Label30: TLabel;
    DBText5: TDBText;
    dbDesconto: TDBEdit;
    dtFollwup: TJvDBDateEdit;
    tsFrete: TTabSheet;
    Label31: TLabel;
    rgFrete: TDBRadioGroup;
    tsObs: TTabSheet;
    Panel3: TPanel;
    Panel4: TPanel;
    dbOBS: TDBMemo;
    dbObservacoes: TDBMemo;
    JvNetscapeSplitter1: TJvNetscapeSplitter;
    ImageList1: TImageList;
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
    dbe_CODTRA: TDBEdit;
    dbeTransp_NOME: TDBEdit;
    Label36: TLabel;
    btnMensagem1: TJvXPButton;
    Panel7: TPanel;
    Label37: TLabel;
    btnMensagem3: TJvXPButton;
    dbe_SERIE: TDBEdit;
    Label20: TLabel;
    DBEdit1: TDBEdit;
    dbembalagem: TDBEdit;
    dbpesoliquido: TDBEdit;
    dbvolume: TDBEdit;
    dbpesobruto: TDBEdit;
    Label41: TLabel;
    Label42: TLabel;
    Label43: TLabel;
    Label44: TLabel;
    Label45: TLabel;
    DBEdit2: TDBEdit;
    PopupMenu1: TPopupMenu;
    menucopiaritem: TMenuItem;
    pObs: TPanel;
    TabMaquinas: TTabSheet;
    PageControl3: TPageControl;
    TabHoraMaquinas: TTabSheet;
    pnlEditaMaquina: TPanel;
    Label58: TLabel;
    lblhora: TLabel;
    db_maquina: TDBComboBox;
    db_HoraMaquina: TcxDBTimeEdit;
    btSalvaMaquina: TJvXPButton;
    btCancelaMaquina: TJvXPButton;
    pnlIncluiMaquina: TPanel;
    btnovamaquina: TJvXPButton;
    btexcluirmaquina: TJvXPButton;
    cxGrid7: TcxGrid;
    cxGrid7DBTableView1: TcxGridDBTableView;
    cxGrid7DBTableView1MAQUINA: TcxGridDBColumn;
    cxGrid7DBTableView1HORA: TcxGridDBColumn;
    cxGrid7DBTableView1STATUS: TcxGridDBColumn;
    cxGrid7Level1: TcxGridLevel;
    TabSheet3: TTabSheet;
    pnlEditaChapa: TPanel;
    Label59: TLabel;
    Label60: TLabel;
    db_codigoprd: TDBEdit;
    db_nomefantasia: TDBEdit;
    db_quantidade: TDBEdit;
    btSalvaChapa: TJvXPButton;
    btCancelaChapa: TJvXPButton;
    pnlIncluiChapa: TPanel;
    btNovaChapa: TJvXPButton;
    btExcluirChapa: TJvXPButton;
    cxGrid6: TcxGrid;
    cxGrid6DBTableView1: TcxGridDBTableView;
    cxGrid6DBTableView1CODIGOPRD: TcxGridDBColumn;
    cxGrid6DBTableView1DESCRICAO: TcxGridDBColumn;
    cxGrid6DBTableView1QTDE: TcxGridDBColumn;
    cxGrid6Level1: TcxGridLevel;
    tsPintura: TTabSheet;
    cxDBRadioGroup1: TcxDBRadioGroup;
    cxDBRadioGroup2: TcxDBRadioGroup;
    DBEdit4: TDBEdit;
    cxDBRadioGroup3: TcxDBRadioGroup;
    cxGroupBox1: TcxGroupBox;
    dbradioAbrigado: TcxDBRadioGroup;
    dbradioTempo: TcxDBRadioGroup;
    DBEdit7: TDBEdit;
    DBEdit8: TDBEdit;
    DBEdit6: TDBEdit;
    pnloculta2: TPanel;
    cxDBCheckBox1: TcxDBCheckBox;
    pnloculta: TPanel;
    DBEdit3: TDBEdit;
    cxGroupBox2: TcxGroupBox;
    DBEdit5: TDBEdit;
    lblral32: TLabel;
    lblmunsell: TLabel;
    DBEdit9: TDBEdit;
    DBEdit10: TDBEdit;
    lblral7035: TLabel;
    DBEdit11: TDBEdit;
    lbllaranja: TLabel;
    DBEdit12: TDBEdit;
    lblpretoral: TLabel;
    dbradioTipo: TcxDBRadioGroup;
    dbEspecialLote: TDBEdit;
    lblEspecialLote: TLabel;
    cxGroupBox3: TcxGroupBox;
    dbcamadaencontrada1: TDBEdit;
    dbcamadaencontrada2: TDBEdit;
    GroupBox3: TGroupBox;
    Label466: TLabel;
    DBText777: TDBText;
    Label477: TLabel;
    DBText888: TDBText;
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
    btnConsProd: TJvXPButton;
    btnAdiantar: TJvXPButton;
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
    TabAdiantamento: TTabSheet;
    panelbotoes: TPanel;
    lblStatus: TJvLabel;
    Label40: TLabel;
    btdesmembrar: TJvXPButton;
    cbStatus: TJvComboBox;
    btcanceladesm: TJvXPButton;
    btconfirmadesm: TJvXPButton;
    JvXPButton2: TJvXPButton;
    JvXPButton3: TJvXPButton;
    dtEntrega: TJvDateEdit;
    Panel9: TPanel;
    pnlPadrao: TPanel;
    Label38: TLabel;
    cxGrid2: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridDBTableView1SEL: TcxGridDBColumn;
    cxGridDBTableView1DESCRICAO: TcxGridDBColumn;
    cxGridDBTableView1QTDE: TcxGridDBColumn;
    cxGridDBTableView1VALOR: TcxGridDBColumn;
    cxGridLevel1: TcxGridLevel;
    cxGrid4: TcxGrid;
    cxGridDBTableView3: TcxGridDBTableView;
    cxGridDBTableView3SEL: TcxGridDBColumn;
    cxGridDBTableView3DESCRICAO: TcxGridDBColumn;
    cxGridDBTableView3QUANTIDADE: TcxGridDBColumn;
    cxGridDBTableView3VALORUNITARIO: TcxGridDBColumn;
    cxGridDBTableView3VALORTOTAL: TcxGridDBColumn;
    cxGridLevel3: TcxGridLevel;
    pnlExtra: TPanel;
    Label39: TLabel;
    cxGrid3: TcxGrid;
    cxGridDBTableView2: TcxGridDBTableView;
    cxGridDBTableView2SEL: TcxGridDBColumn;
    cxGridDBTableView2descricao: TcxGridDBColumn;
    cxGridDBTableView2qtde: TcxGridDBColumn;
    cxGridDBTableView2valor: TcxGridDBColumn;
    cxGridLevel2: TcxGridLevel;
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
    cxDBRadioGroup4: TcxDBRadioGroup;
    cxDBRadioGroup5: TcxDBRadioGroup;
    Label_46: TLabel;
    dbAtividade: TJvDBComboBox;
    Label_47: TLabel;
    TabSheet2: TTabSheet;
    cxGrid555: TcxGrid;
    cxGridDBTableView44: TcxGridDBTableView;
    cxGrid1DBTableView11DATA: TcxGridDBColumn;
    cxGrid1DBTableView11CONTATO: TcxGridDBColumn;
    cxGrid1DBTableView11CODUSUARIO: TcxGridDBColumn;
    cxGridLevel44: TcxGridLevel;
    cxDBMemo1: TcxDBMemo;
    sqlFollowUp: TSQLDataSet;
    dspFollowUp: TDataSetProvider;
    cdsFollowUp: TClientDataSet;
    cdsFollowUpCODCOLCFO: TSmallintField;
    cdsFollowUpCODCFO: TStringField;
    cdsFollowUpIDFOLLOWUP: TIntegerField;
    cdsFollowUpATIVOPASSIVO: TSmallintField;
    cdsFollowUpCONTATO: TStringField;
    cdsFollowUpDESCRICAO: TMemoField;
    cdsFollowUpDATA: TSQLTimeStampField;
    cdsFollowUpCODCOLIGADA: TSmallintField;
    cdsFollowUpIDMOVPEDIDO: TIntegerField;
    cdsFollowUpCODUSUARIO: TStringField;
    dtsFollowUp: TDataSource;
    DBCheckBox1: TDBCheckBox;
    TabSheet1: TTabSheet;
    cxDBMemo2: TcxDBMemo;
    cxGridRevisao: TcxGrid;
    cxGridDBTableViewRevisao: TcxGridDBTableView;
    cxGridDBColumn1: TcxGridDBColumn;
    cxGridDBColumn2: TcxGridDBColumn;
    cxGridDBColumn3: TcxGridDBColumn;
    cxGridLevel4_: TcxGridLevel;
    PopupMenu2: TPopupMenu;
    Excluir1: TMenuItem;
    Editar1: TMenuItem;
    Label_40: TLabel;
    DB_Text7: TDBText;
    cxDBRadioGroup7: TcxDBRadioGroup;
    TabSheetDesvio: TTabSheet;
    cxGridDesvio: TcxGrid;
    cxGridDBTableViewDesvio: TcxGridDBTableView;
    cxGridDBColumn4: TcxGridDBColumn;
    cxGridDBColumn6: TcxGridDBColumn;
    cxGridLevelDesvio: TcxGridLevel;
    cxDBMemoDesvio: TcxDBMemo;
    sqlDesvio: TSQLDataSet;
    dspDesvio: TDataSetProvider;
    cdsDesvio: TClientDataSet;
    dtsDesvio: TDataSource;
    sqlDesvioCODCOLIGADA: TSmallintField;
    sqlDesvioIDMOVPEDIDO: TIntegerField;
    sqlDesvioIDDESVIO: TIntegerField;
    sqlDesvioDESCRICAO: TMemoField;
    sqlDesvioDATA: TSQLTimeStampField;
    sqlDesvioCODUSUARIO: TStringField;
    cdsDesvioCODCOLIGADA: TSmallintField;
    cdsDesvioIDMOVPEDIDO: TIntegerField;
    cdsDesvioIDDESVIO: TIntegerField;
    cdsDesvioDESCRICAO: TMemoField;
    cdsDesvioDATA: TSQLTimeStampField;
    cdsDesvioCODUSUARIO: TStringField;
    popDesvio: TPopupMenu;
    MenuItemEditarDesvio: TMenuItem;
    MenuItemExcluirDesvio: TMenuItem;
    btnDesmembrar: TJvXPButton;
    TabSheetInfoTecnica: TTabSheet;
    cxGridInfo: TcxGrid;
    cxGridDBTableViewInfo: TcxGridDBTableView;
    cxGridDBColumn5: TcxGridDBColumn;
    cxGridDBColumn7: TcxGridDBColumn;
    cxGridLevel45: TcxGridLevel;
    cxDBMemoInfo: TcxDBMemo;
    cdsInfoTecnica: TClientDataSet;
    cdsInfoTecnicaCODCOLIGADA: TSmallintField;
    cdsInfoTecnicaIDMOVPEDIDO: TIntegerField;
    cdsInfoTecnicaIDINFOTECNICA: TIntegerField;
    cdsInfoTecnicaDESCRICAO: TMemoField;
    cdsInfoTecnicaDATA: TSQLTimeStampField;
    cdsInfoTecnicaCODUSUARIO: TStringField;
    dspInfoTecnica: TDataSetProvider;
    sqlInfoTecnica: TSQLDataSet;
    sqlInfoTecnicaCODCOLIGADA: TSmallintField;
    sqlInfoTecnicaIDMOVPEDIDO: TIntegerField;
    sqlInfoTecnicaIDINFOTECNICA: TIntegerField;
    sqlInfoTecnicaDESCRICAO: TMemoField;
    sqlInfoTecnicaDATA: TSQLTimeStampField;
    sqlInfoTecnicaCODUSUARIO: TStringField;
    dtsInfoTecnica: TDataSource;
    popInfo: TPopupMenu;
    MenuEditarItemInfo: TMenuItem;
    MenuExcluirItemInfo: TMenuItem;
    cxGridDBTableViewRevisaoColumn1: TcxGridDBColumn;
    cxGridDBTableViewRevisaoColumn2: TcxGridDBColumn;
    gbValidador: TGroupBox;
    lbUsuValidador: TLabel;
    dbtUsuarioValidador: TDBText;
    lbDataValidador: TLabel;
    dbtDataValidador: TDBText;
    lbUsuarioValidadorAlt: TLabel;
    dbtUsuarioValidadorAlt: TDBText;
    lbDataValidadorAlt: TLabel;
    dbtDataValidadorAlt: TDBText;
    cxDBCOperacaoTriangular: TcxDBCheckBox;
    LabelCliTri: TLabel;
    dbeTri_CODCFO: TDBEdit;
    dbeTriCliente_NOME: TDBEdit;
    tsConstrucao: TTabSheet;
    cxGroupBox4: TcxGroupBox;
    cxDBRadioGroup8: TcxDBRadioGroup;
    cxDBRadioGroup6: TcxDBRadioGroup;
    cxDBRadioGroupSaidaCampo: TcxDBRadioGroup;
    cxDBRadioGroupEntradaCampo: TcxDBRadioGroup;
    cxDBRadioGroupColunaEntrada: TcxDBRadioGroup;
    cxGBCaracteristicaEletrica: TcxGroupBox;
    cxGBCorrenteNominal: TcxGroupBox;
    cxGBCorrenteCurtoCircuito: TcxGroupBox;
    cxGBDisjuntor: TcxGroupBox;
    cxDBTensaoNominal: TcxDBRadioGroup;
    dbPrazo: TDBEdit;
    lbClienteFinal: TLabel;
    dbClienteFinal: TDBEdit;
    cxGDisjEntrada: TcxGroupBox;
    cxGLatPersonalizada: TcxGroupBox;
    dbLatPersonalizada: TDBEdit;
    dbCorrenteNominal: TDBMemo;
    dbCorrenteCurtoCircuito: TDBMemo;
    dbDisjuntor: TDBMemo;
    dbDisjEntrada: TDBMemo;
    cxDBRPoloDisjEntrada: TcxDBRadioGroup;
    cxDBRPoloDisjAlimentador: TcxDBRadioGroup;
    cxDBRadioGroupTerminalEntradaCXMO: TcxDBRadioGroup;
    cxDBRadioGroupTerminalAlimentadorCXMO: TcxDBRadioGroup;
    cxDBInspecaoFinal: TcxDBRadioGroup;
    dbDateReprogramacao: TJvDBDateEdit;
    lbReprogramacao: TLabel;
    dbrFinalidade: TDBRadioGroup;
    pNatureza: TJvPanel;
    dbeNatureza2_NOME: TDBEdit;
    dbe2_CODNAT: TDBEdit;
    cxLabel1: TcxLabel;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnAdicionarClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnIntegracaoClick(Sender: TObject);
    procedure btnFollowUpClick(Sender: TObject);
    procedure dbe_IDTIPOPEDIDOExit(Sender: TObject);
    procedure dbe_CODCFOExit(Sender: TObject);
    procedure dbe_CODNATExit(Sender: TObject);
    procedure dbe_CODCPGExit(Sender: TObject);
    procedure dbe_CODRPRExit(Sender: TObject);
    procedure dbe_IDREVISAOORCAMENTOExit(Sender: TObject);
    procedure dbe_CODTMVExit(Sender: TObject);
    procedure dbe_CODTRAExit(Sender: TObject);
    procedure btInserirItemClick(Sender: TObject);
    procedure btnComentarioClick(Sender: TObject);
    procedure btnColunasItemClick(Sender: TObject);
    procedure btnSalvarGridItemClick(Sender: TObject);
    procedure btnCarregarGridItemClick(Sender: TObject);
    procedure btnGridPadraoItemClick(Sender: TObject);
    procedure btnMensagem1Click(Sender: TObject);
    procedure btnMensagem3Click(Sender: TObject);
    procedure dbPrazoEntregaExit(Sender: TObject);
    procedure dbDataEntregaExit(Sender: TObject);
    procedure btEditarItemClick(Sender: TObject);
    procedure btExcluirItemClick(Sender: TObject);
    procedure cxGrid1DBTableView1DblClick(Sender: TObject);
    procedure btnConsProdClick(Sender: TObject);
    procedure JvXPButton2Click(Sender: TObject);
    procedure btnAdiantarClick(Sender: TObject);
    procedure JvXPButton3Click(Sender: TObject);
    procedure menucopiaritemClick(Sender: TObject);
    procedure PopupMenu1Popup(Sender: TObject);
    procedure JvXPButton7Click(Sender: TObject);
    procedure JvXPButton5Click(Sender: TObject);
    procedure JvXPButton6Click(Sender: TObject);
    procedure cxDBRadioGroup6PropertiesChange(Sender: TObject);
    procedure PageControl2Change(Sender: TObject);
    procedure dbAtividadeChange(Sender: TObject);
    procedure Excluir1Click(Sender: TObject);
    procedure Editar1Click(Sender: TObject);
    procedure btnEditarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure MenuItemEditarDesvioClick(Sender: TObject);
    procedure MenuItemExcluirDesvioClick(Sender: TObject);
    procedure btnDesmembrarClick(Sender: TObject);
    procedure MenuEditarItemInfoClick(Sender: TObject);
    procedure MenuExcluirItemInfoClick(Sender: TObject);
    procedure VerificaOrcamentoRestrito;
    procedure dbeTri_CODCFOExit(Sender: TObject);
    procedure cxDBCOperacaoTriangularClick(Sender: TObject);
    procedure dbrFinalidadeChange(Sender: TObject);
    procedure dbe2_CODNATExit(Sender: TObject);
  private
    { Private declarations }
    Natureza: String;
    procedure pVerificaStatus;

    procedure pCopiaAcessorios();
    procedure pCopiaItens();
    procedure pDesmembraItens();
    procedure CloneRecord(Cds: TClientDataSet; AIdSeq: Integer; ACampo: string; LinhaUnica: Boolean);

  public
    { Public declarations }
    IsOrcamento: boolean;
    IdMovDefault: Integer;
    DesmembraPedido,   MantemUsuarioOriginal : Boolean;

    constructor Create(Awner: TComponent; AIsOrcamento: boolean); reintroduce; overload;

    procedure pSetaDireitos; override;
    procedure pNovo; override;
    procedure pEditar; override;
    procedure pExcluir; override;
    procedure pRefresh; override;
    function fValidaCampos: boolean; override;
    function pGravar: boolean; override;
    procedure pCancelar; override;
    procedure HabilitaPrazoAtividade;
  end;

var
  frmCadPedido: TfrmCadPedido;

implementation

{$R *.dfm}

uses untFuncoes, untPrincipal, untTelaGeralModalIntegracao, udmPedido,
  udmTelaGeralModalIntegracao, untCadFollowUp, udmPrincipal, untCadItemPedido,
  untColunasGrid, untTelaGeralModalMensagem, untComentarioPedido,untCadItemFichaTecnica,
  untCopiaPedido, untCadPedido2, untCadMotivos, untMotivoAlteraStatus,
  udmFollowUp, untCadRevisao, untCadDesvio, untCadInfoTecnica, untCadPedidoCancelamento;

{ TfrmCadPedido }

constructor TfrmCadPedido.Create(Awner: TComponent; AIsOrcamento: boolean);
var i: Integer;
    dm: string;
begin
  Inherited Create(Awner);
  IsOrcamento := AIsOrcamento;
  IdMovDefault := 0;
end;

procedure TfrmCadPedido.btEditarItemClick(Sender: TObject);
begin
  inherited;
  if dmPedido.cdsPedido.State in([dsinsert])then
  begin
    MessageDlg('Salvar o Pedido Antes!', mtError, [mbOK], 0);
    exit;
  end;

  if frmCadItemPedido = nil then
    Application.CreateForm(TfrmCadItemPedido, frmCadItemPedido);

  //abas
  frmCadItemPedido.tsIdentificacao.Enabled  := frmCadPedido.tsIdentificacao.Enabled;
  frmCadItemPedido.tsTributos.Enabled  := frmCadPedido.tsIdentificacao.Enabled;

  frmCadItemPedido.pnlTopHistorico.Enabled := (dmPedido.cdsPedidoINTEGRADO.AsString = 'N');
 // frmCadItemPedido.memObsDigitada.Enabled := (dmPedido.cdsPedidoINTEGRADO.AsString = 'N');
  frmCadItemPedido.TabSheet4.Enabled  := frmcadPedido.tsIdentificacao.Enabled;
  //btn
  frmCadItemPedido.btnAdicionar.Enabled     := frmcadPedido.tsIdentificacao.Enabled;
  frmCadItemPedido.btnConfirmar.Enabled   := frmcadPedido.tsIdentificacao.Enabled;
  frmCadItemPedido.btSair.Enabled       := frmcadPedido.tsIdentificacao.Enabled;
  frmCadItemPedido.btnCancelar.Enabled := frmcadPedido.tsIdentificacao.Enabled;

  frmCadItemPedido.ShowModal;

  if (dmPedido.cdsPedido.ChangeCount > 0) or (dmPedido.cdsItemPedido.ChangeCount > 0) or (dmPedido.cdsCRMESTRUVENDAPRODUTOS.ChangeCount > 0) or (dmPedido.cdsExtra.ChangeCount > 0)
  or (dmPedido.cdsBarramentos.ChangeCount > 0) or (dmPedido.ExtraMudancas = 1) then
    dmPedido.CalculaTotalGeral;
end;

procedure TfrmCadPedido.btExcluirItemClick(Sender: TObject);
begin
  if dmPedido.BloqueioEdicao then
  begin
    Application.MessageBox('Movimento em edição por outro usuário!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  inherited;

  with dmPedido do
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

    cdsItemPedido.Delete;

    dmPedido.CalculaTotalGeral;
  end;
end;

procedure TfrmCadPedido.btInserirItemClick(Sender: TObject);
begin
  if dmPedido.BloqueioEdicao then
  begin
    Application.MessageBox('Movimento em edição por outro usuário!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  inherited;
  if dmPedido.cdsPedido.State <> dsBrowse then
    if fValidaCampos then
      btnConfirmarClick(Nil)
    else
      Exit;

//  if SQLExecuteRetornoNumerico(' SELECT COUNT(A.NSEQITEM) ITENS FROM CRMITEMMOVIMENTO A (NOLOCK) ' +
//                               ' WHERE A.IDMOV = '+ dmPedido.cdsPedidoIDMOV.AsString+
//                               ' AND A.CODCOLIGADA = '+dmPedido.cdsPedidoCODCOLIGADA.AsString,'ITENS') >= 25 then
  if (dmPedido.cdsItemPedido.recordCount >= 25) then
  begin
    Application.MessageBox('Não é permitido adicionar mais de 25 itens!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  dmPedido.cdsItemPedido.Insert;
  if frmCadItemPedido = nil then
    Application.CreateForm(TfrmCadItemPedido, frmCadItemPedido);
  frmCadItemPedido.ShowModal;

  dmPedido.CalculaTotalGeral;
end;

procedure TfrmCadPedido.btnAdicionarClick(Sender: TObject);
begin
  if dmPedido.BloqueioEdicao then
  begin
    Application.MessageBox('Movimento em edição por outro usuário!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  inherited;
  if dbStatus.CanFocus then
    dbStatus.SetFocus;
end;

procedure TfrmCadPedido.btnCarregarGridItemClick(Sender: TObject);
begin
  inherited;
  CarregarGrid(cxGrid1DBTableView1,self.Name);
end;

procedure TfrmCadPedido.btnColunasItemClick(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TfrmColunasGrid, frmColunasGrid);
  frmColunasGrid.grid := cxGrid1DBTableView1;
  frmColunasGrid.ShowModal;
end;

procedure TfrmCadPedido.btnComentarioClick(Sender: TObject);
begin
  if dmPedido.BloqueioEdicao then
  begin
    Application.MessageBox('Movimento em edição por outro usuário!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  inherited;
  if frmComentarioPedido = nil then
    Application.CreateForm(TfrmComentarioPedido, frmComentarioPedido);
  frmComentarioPedido.ShowModal;
end;

procedure TfrmCadPedido.btnConsProdClick(Sender: TObject);
begin
  if dmPedido.BloqueioEdicao then
  begin
    Application.MessageBox('Movimento em edição por outro usuário!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  inherited;
  Pesquisa_semDataSet('TPRD','IDPRD',['NUMNOFABRIC','CODIGOPRD','NOMEFANTASIA','DESCRICAO','CODUNDCONTROLE','IDPRD'],['Cód.Fabricante','Código','Nome Fantasia','Descrição','Unidade', 'Id'],' AND ISNULL(INATIVO,0) = 0 AND ULTIMONIVEL = 1 ', true);
end;

procedure TfrmCadPedido.btnDesmembrarClick(Sender: TObject);
begin
  inherited;

  if dmPedido.BloqueioEdicao then
  begin
    Application.MessageBox('Movimento em edição por outro usuário!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  if dmPedido.cdsItemPedido.RecordCount = 1 then
  begin
    Application.MessageBox('Movimento não pode ser desmembrado pois possui um único item!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  inherited;
  With dmPedido do
  begin
    if not(cdsPedido.State = dsInsert) and not(cdsItemPedido.IsEmpty) then
    begin
      cdsExtraParcial.Close;
      sqlExtraParcial.ParamByName('IDMOV').AsInteger := cdsPedidoIDMOV.AsInteger;
      sqlExtraParcial.ParamByName('CODCOLIGADA').AsInteger := cdsPedidoCODCOLIGADA.AsInteger;
      cdsExtraParcial.Open;

      pCarregaAcessorios;
      tsProdutos.TabVisible := False;
      TabAdiantamento.TabVisible := True;
      TabAdiantamento.Caption := 'Desmembramento';

      pnlPadrao.Visible := False;
      pnlExtra.Visible := False;
      DesmembraPedido := True;
    end;
  end;
end;

procedure TfrmCadPedido.btnEditarClick(Sender: TObject);
begin
  if dmPedido.BloqueioEdicao then
  begin
    Application.MessageBox('Movimento em edição por outro usuário!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  inherited;

end;

procedure TfrmCadPedido.btnExcluirClick(Sender: TObject);
begin
  if dmPedido.BloqueioEdicao then
  begin
    Application.MessageBox('Movimento em edição por outro usuário!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  inherited;

end;

procedure TfrmCadPedido.btnFollowUpClick(Sender: TObject);
begin
  if dmPedido.BloqueioEdicao then
  begin
    Application.MessageBox('Movimento em edição por outro usuário!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  inherited;
  if (dmPedido.cdsPedidoINTEGRADO.Value = 'N') then
  begin
    if dmPedido.cdsPedido.State in([dsinsert])then
      MessageDlg('Salvar o Pedido Antes!', mtError, [mbOK], 0)
    else
    begin
     { if (dmPedido.cdsPedidoIDFOLLOWUP.AsInteger <> 0) and (Application.MessageBox('Deseja inserir um novo Follow-Up?', 'CRMi', MB_YESNO+MB_ICONQUESTION) = id_yes) then
        frmCadFollowUp := TfrmCadFollowUp.Create(Application, dmPedido.cdsPedidoCODCOLCFO.AsInteger, 0, dmPedido.cdsPedidoIDMOV.AsInteger, dmPedido.cdsPedidoCODCFO.AsString, false)
      else      }
        frmCadFollowUp := TfrmCadFollowUp.Create(Application, dmPedido.cdsPedidoCODCOLCFO.AsInteger, dmPedido.cdsPedidoIDFOLLOWUP.AsInteger, dmPedido.cdsPedidoIDMOV.AsInteger, dmPedido.cdsPedidoCODCFO.AsString, false);
    end;
  end
  else if (dmPedido.cdsPedidoINTEGRADO.Value = 'S') then
  begin
    frmCadFollowUp := TfrmCadFollowUp.Create(Application, dmPedido.cdsPedidoCODCOLCFO.AsInteger, dmPedido.cdsPedidoIDFOLLOWUP.AsInteger, dmPedido.cdsPedidoIDMOV.AsInteger, dmPedido.cdsPedidoCODCFO.AsString, false, false);
  end;
  frmCadFollowUp.ShowModal;
end;

procedure TfrmCadPedido.btnGridPadraoItemClick(Sender: TObject);
begin
  inherited;
  CarregarGridPadrao(cxGrid1DBTableView1);
end;

procedure TfrmCadPedido.btnIntegracaoClick(Sender: TObject);
begin
  if dmPedido.BloqueioEdicao then
  begin
    Application.MessageBox('Movimento em edição por outro usuário!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  inherited;
  if (dmPedido.cdsPedidoINTEGRADO.Value = 'N') then
  if dbe_CodCFO.Text <> '' then
  begin
    Application.CreateForm( TfrmTelaGeralModalIntegracao, frmTelaGeralModalIntegracao );
    frmPrincipal.codcfo := dbe_CodCFO.Text;
    dmTelaGeralModalIntegracao.cdsCliente.Close;
    dmTelaGeralModalIntegracao.cdsCliente.Params[0].Value := 1;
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

procedure TfrmCadPedido.btnMensagem1Click(Sender: TObject);
begin
  inherited;
  if frmTelaGeralModalMensagem = nil then
    Application.CreateForm( TfrmTelaGeralModalMensagem, frmTelaGeralModalMensagem );
  frmTelaGeralModalMensagem.tipo := 1;
  frmTelaGeralModalMensagem.ShowModal;
end;

procedure TfrmCadPedido.btnMensagem3Click(Sender: TObject);
begin
  if dmPedido.BloqueioEdicao then
  begin
    Application.MessageBox('Movimento em edição por outro usuário!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  inherited;
  Application.CreateForm( TfrmTelaGeralModalMensagem, frmTelaGeralModalMensagem );
  frmTelaGeralModalMensagem.tipo := 3;
  frmTelaGeralModalMensagem.ShowModal;
end;

procedure TfrmCadPedido.btnSalvarGridItemClick(Sender: TObject);
begin
  inherited;
  SalvarGrid(cxGrid1DBTableView1,self.Name);
end;

procedure TfrmCadPedido.menucopiaritemClick(Sender: TObject);
begin
  if dmPedido.BloqueioEdicao then
  begin
    Application.MessageBox('Movimento em edição por outro usuário!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  inherited;
  pCopiaItens;
end;

procedure TfrmCadPedido.MenuEditarItemInfoClick(Sender: TObject);
begin
  if dmPedido.BloqueioEdicao then
  begin
    Application.MessageBox('Movimento em edição por outro usuário!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  if (dmPedido.cdsPedidoINTEGRADO.Value = 'N') then
  begin
    if dmPedido.cdsPedido.State in([dsinsert])then
      MessageDlg('Salvar o Pedido Antes!', mtError, [mbOK], 0)
    else
    begin
      frmCadInfoTecnica := TfrmCadInfoTecnica.Create(Application, cdsInfoTecnicaIDINFOTECNICA.AsInteger, dmPedido.cdsPedidoIDMOV.AsInteger, false);
    end;
  end
  else if (dmPedido.cdsPedidoINTEGRADO.Value = 'S') then
  begin
      frmCadInfoTecnica := TfrmCadInfoTecnica.Create(Application, cdsInfoTecnicaIDINFOTECNICA.AsInteger, dmPedido.cdsPedidoIDMOV.AsInteger, false, false);
  end;

  frmCadInfoTecnica.ShowModal;

    cdsInfoTecnica.Close;
    sqlInfoTecnica.Params.ParamByName('CODCOLIGADA').AsInteger := dmPedido.cdsPedidoCODCOLIGADA.AsInteger;
    sqlInfoTecnica.Params.ParamByName('IDMOVPEDIDO').AsInteger := dmPedido.cdsPedidoIDMOV.AsInteger;
    cdsInfoTecnica.Open;
end;

procedure TfrmCadPedido.MenuExcluirItemInfoClick(Sender: TObject);
var codcoligada, idmov, idinfo : integer;
begin
  inherited;

  if dmPedido.BloqueioEdicao then
  begin
    Application.MessageBox('Movimento em edição por outro usuário!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  if (not cdsInfoTecnica.IsEmpty) and (Application.MessageBox('Deseja excluir esta informação?', 'CRMi', MB_YESNO + MB_ICONQUESTION) = idYes) then
  begin
    codcoligada := cdsInfoTecnicaCODCOLIGADA.AsInteger;
    idmov := cdsInfoTecnicaIDMOVPEDIDO.AsInteger;
    idinfo := cdsInfoTecnicaIDINFOTECNICA.AsInteger;

    cdsInfoTecnica.Delete;
    cdsInfoTecnica.ApplyUpdates(-1);

    SQLExecute(' DELETE FROM CRMINFOTECNICA WHERE CODCOLIGADA = ' + IntToStr(codcoligada) + ' AND IDMOVPEDIDO = ' + IntToStr(idmov) + ' AND IDINFOTECNICA = ' + IntToStr(idinfo));

  end;
end;

procedure TfrmCadPedido.MenuItemEditarDesvioClick(Sender: TObject);
begin
  if dmPedido.BloqueioEdicao then
  begin
    Application.MessageBox('Movimento em edição por outro usuário!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  if (dmPedido.cdsPedidoINTEGRADO.Value = 'N') then
  begin
    if dmPedido.cdsPedido.State in([dsinsert])then
      MessageDlg('Salvar o Pedido Antes!', mtError, [mbOK], 0)
    else
    begin
      frmCadDesvio := TfrmCadDesvio.Create(Application, cdsDesvioIDDESVIO.AsInteger, dmPedido.cdsPedidoIDMOV.AsInteger, false);
    end;
  end
  else if (dmPedido.cdsPedidoINTEGRADO.Value = 'S') then
  begin
      frmCadDesvio := TfrmCadDesvio.Create(Application, cdsDesvioIDDESVIO.AsInteger, dmPedido.cdsPedidoIDMOV.AsInteger, false, false);
  end;
  frmCadDesvio.ShowModal;

    cdsDesvio.Close;
    sqlDesvio.Params.ParamByName('CODCOLIGADA').AsInteger := dmPedido.cdsPedidoCODCOLIGADA.AsInteger;
    sqlDesvio.Params.ParamByName('IDMOVPEDIDO').AsInteger := dmPedido.cdsPedidoIDMOV.AsInteger;
    cdsDesvio.Open;
end;

procedure TfrmCadPedido.MenuItemExcluirDesvioClick(Sender: TObject);
var codcoligada, idmov, iddesvio : integer;
begin
  if dmPedido.BloqueioEdicao then
  begin
    Application.MessageBox('Movimento em edição por outro usuário!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  if (not cdsDesvio.IsEmpty) and (Application.MessageBox('Deseja excluir este desvio?', 'CRMi', MB_YESNO + MB_ICONQUESTION) = idYes) then
  begin
    codcoligada := cdsDesvioCODCOLIGADA.AsInteger;
    idmov := cdsDesvioIDMOVPEDIDO.AsInteger;
    iddesvio := cdsDesvioIDDESVIO.AsInteger;

    cdsDesvio.Delete;
    cdsDesvio.ApplyUpdates(-1);

    SQLExecute(' DELETE FROM CRMDESVIO WHERE CODCOLIGADA = ' + IntToStr(codcoligada) + ' AND IDMOVPEDIDO = ' + IntToStr(idmov) + ' AND IDDESVIO = ' + IntToStr(iddesvio));
  end;
end;

procedure TfrmCadPedido.PageControl2Change(Sender: TObject);
begin
  inherited;
  pgMOV.Visible := PageControl2.ActivePage <> tsPintura;
  JvNetscapeSplitter1.Visible := PageControl2.ActivePage <> tsPintura;


    cdsFollowUp.Close;
    cdsFollowUp.Params.ParamByName('CODCOLCFO').AsInteger := dmPedido.cdsPedidoCODCOLCFO.AsInteger;
    cdsFollowUp.Params.ParamByName('CODCFO').AsString := dmPedido.cdsPedidoCODCFO.AsString;
    cdsFollowUp.Params.ParamByName('IDMOVPEDIDO').AsInteger := dmPedido.cdsPedidoIDMOV.AsInteger;
  //  cdsFollowUp.Params.ParamByName('IDFOLLOWUP').AsInteger := AIdFollowUp;
    cdsFollowUp.Open;

    cdsDesvio.Close;
    sqlDesvio.Params.ParamByName('CODCOLIGADA').AsInteger := dmPedido.cdsPedidoCODCOLIGADA.AsInteger;
    sqlDesvio.Params.ParamByName('IDMOVPEDIDO').AsInteger := dmPedido.cdsPedidoIDMOV.AsInteger;
    cdsDesvio.Open;

    cdsInfoTecnica.Close;
    sqlInfoTecnica.Params.ParamByName('CODCOLIGADA').AsInteger := dmPedido.cdsPedidoCODCOLIGADA.AsInteger;
    sqlInfoTecnica.Params.ParamByName('IDMOVPEDIDO').AsInteger := dmPedido.cdsPedidoIDMOV.AsInteger;
    cdsInfoTecnica.Open;

  if PageControl2.ActivePage = tsIdentificacao then
  begin
    try
      pNatureza.BringToFront;
      dbe2_CODNAT.BringToFront;
    except on E: Exception do
    end;
  end;

end;

procedure TfrmCadPedido.cxDBCOperacaoTriangularClick(Sender: TObject);
begin
  dbetri_CODCFO.Enabled := cxDBCOperacaoTriangular.Checked;
  dbetricliente_nome.Enabled := cxDBCOperacaoTriangular.Checked;
end;

procedure TfrmCadPedido.cxDBRadioGroup6PropertiesChange(Sender: TObject);
begin
  inherited;
  dbradioAbrigado.Visible := dmPedido.cdsPedidoCAMADAMEDIA.Value = 'A';
  dbradioTempo.Visible := dmPedido.cdsPedidoCAMADAMEDIA.Value = 'T';
end;

procedure TfrmCadPedido.cxGrid1DBTableView1DblClick(Sender: TObject);
begin
  inherited;
//  if pSpBotoes.Enabled then
     btEditarItemClick(Sender);
end;

procedure TfrmCadPedido.dbAtividadeChange(Sender: TObject);
begin
  HabilitaPrazoAtividade;
end;

procedure TfrmCadPedido.dbDataEntregaExit(Sender: TObject);
begin
  inherited;
  {if dmPedido.cdsPedido.State in [dsInsert, dsEdit] then
  begin
    with dmPedido do
    begin
      if not cdsItemPedido.IsEmpty then
      begin
        cdsItemPedido.DisableControls;
        cdsItemPedido.First;
        while not cdsItemPedido.Eof do
        begin
          cdsItemPedido.Edit;
          cdsItemPedidoDATAENTREGA.AsDateTime := cdsPedidoDATAENTREGA.AsDateTime;
          cdsItemPedido.Post;
          cdsItemPedido.Next;
        end;
        cdsItemPedido.EnableControls;
      end;
    end;
    if dbPedidoCliente.CanFocus then dbPedidoCliente.SetFocus;
  end;     }
end;

procedure TfrmCadPedido.dbe2_CODNATExit(Sender: TObject);
var cID : String;
    i: Integer;
begin
  if dmPedido.BloqueioEdicao then
  begin
    Application.MessageBox('Movimento em edição por outro usuário!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  inherited;
  if TDBEdit(Sender).Modified then
    with dmPedido,dmPrincipal do
    begin
(*
        sqlAux3.Close;
        sqlAux3.CommandText := ' SELECT IDNAT FROM DNATUREZA ' +
                               ' WHERE CODCOLIGADA = ' + IntToStr( fGetColigada ) +
                               '   AND CODNAT = ' + QuotedStr( Natureza );
        sqlAux3.Open;
        sqlAux3.First;

        CID := '';
        while not sqlAux3.Eof do
        begin
          if cID <> '' then cID := cID + ' , ';
          cId := cId + sqlAux3.FieldByName('IDNAT').AsString;

          sqlAux3.Next;
        end;
*)

      Pesquisa(cdsPedido, 'DNATUREZA', 'IDNAT',
               ['CODNATUREZA','NOMENATUREZA','IDNAT'],['CODNAT','NOME','IDNAT'],
               ['Código','Nome','Id'],' AND ATIVO = 1 AND LEN(CODNAT) > 5 AND ( CODNAT like ''5.1%'' OR CODNAT like ''6.1%'' )',Sender, false, true);

      if cdsItemPedido.Active then
      begin
        try
          cdsItemPedido.Tag := 1;

          cdsItemPedido.First;
          while not cdsItemPedido.Eof do
          begin
            CalculaImpostos;
           // CalculaDescontos;
            if cdsItemPedido.State = dsBrowse then
              cdsItemPedido.Edit;
            CalculaTotalItem;
            cdsItemPedido.Next;
          end;
        finally
          cdsItemPedido.Tag := 0;
        end;

        CalculaTotalGeral;
      end;
    end;

  dbe_CODNAT.Modified := false;
  dbeNatureza_NOME.Modified := false;
end;

procedure TfrmCadPedido.dbeTri_CODCFOExit(Sender: TObject);
begin
  if TDBEdit(Sender).Modified then
    with dmPedido, dmPrincipal do
    begin
      Pesquisa(cdsPedido, 'FCFO', 'CODCFO', ['CODCFOTRIANGULAR','NOMECLIENTETRIANGULAR','CNPJCLIENTETRIANGULAR','CODCOLCFOTRIANGULAR'],['CODCFO','NOME','CGCCFO','CODCOLIGADA'],['Código','Nome','CNPJ/CPF','Coligada'],' AND ATIVO = 1 and pagrec in(1,3) ',Sender, false, true);

    end;

  dbeTri_CODCFO.Modified := false;
  dbeTriCliente_NOME.Modified := false;
end;

procedure TfrmCadPedido.dbe_CODCFOExit(Sender: TObject);
begin
  inherited;
  if TDBEdit(Sender).Modified then
    with dmPedido, dmPrincipal do
    begin
      Pesquisa(cdsPedido, 'FCFO', 'CODCFO', ['CODCFO','NOMECLIENTE','CNPJCLIENTE','CODCOLCFO'],['CODCFO','NOME','CGCCFO','CODCOLIGADA'],['Código','Nome','CNPJ/CPF','Coligada'],' AND ATIVO = 1 and pagrec in(1,3) AND (CODMUNICIPIO IN (select CODMUNICIPIO from CRMMUNICIPIOREGIAO WHERE IDREGIAO IN (SELECT IDREGIAO FROM CRMREGIAOUSUARIO WHERE ID_CRMUSUARIO = ' + IntToStr(fGetIdUsuario) + ')) OR CODCFO = ''003310'') ',Sender, false, true);

      sqlAux1.Close;
      sqlAux1.CommandText := ' SELECT A.CODRPR, ' +
                             '        B.NOME, ' +
                             '        ISNULL(B.PERCENTCOMISSAO,0) PERCENTCOMISSAO ' +
                             ' FROM FCFODEF A ' +
                             ' LEFT OUTER JOIN TRPR B ON B.CODRPR = A.CODRPR AND B.CODCOLIGADA = A.CODCOLIGADA ' +
                             ' WHERE A.CODCOLIGADA = ' + IntToStr( fGetColigada ) +
                             '   AND A.CODCOLCFO   = ' + IntToStr( cdsPedidoCODCOLCFO.AsInteger ) +
                             '   AND A.CODCFO      = ' + QuotedStr( cdsPedidoCODCFO.AsString );
      sqlAux1.Open;

      if not sqlAux1.IsEmpty then
      begin
        cdsPedidoCODRPR.AsString := sqlAux1.FieldByName('CODRPR').AsString;
        cdsPedidoNOMEREPRESENTANTE.AsString := sqlAux1.FieldByName('NOME').AsString;
        cdsPedidoCOMISSAO.AsFloat := sqlAux1.FieldByName('PERCENTCOMISSAO').AsFloat;
      end;

      sqlAux1.Close;
      sqlAux1.CommandText := ' SELECT CODCPGVENDA FROM TCPGFCFO WHERE DEFAULTVENDA = 1 ' +
                             '   AND CODCOLIGADA = ' + IntToStr( fGetColigada ) +
                             '   AND CODCOLCFO   = ' + IntToStr( cdsPedidoCODCOLCFO.AsInteger ) +
                             '   AND CODCFO      = ' + QuotedStr( cdsPedidoCODCFO.AsString );
      sqlAux1.Open;

      if not sqlAux1.IsEmpty then
      begin
        cdsPedidoCODCPG.AsString := sqlAux1.FieldByName('CODCPGVENDA').AsString;

        dbe_CODCPG.Modified := True;
        dbe_CODCPGExit(dbe_CODCPG);
      end
      else
      begin
        cdsPedidoCODCPG.Clear;

        dbe_CODCPG.Modified := True;
        dbe_CODCPGExit(dbe_CODCPG);
      end;
    end;

  dbe_CODCFO.Modified := false;
  dbeCliente_NOME.Modified := false;
  dbe_CGCCFO.Modified := false;
end;

procedure TfrmCadPedido.dbe_CODCPGExit(Sender: TObject);
begin
  inherited;
  if TDBEdit(Sender).Modified then
    with dmPedido do
      Pesquisa(cdsPedido, 'TCPG', 'CODCPG', ['CODCPG','DESCRICAOCPG'],['CODCPG','NOME'],['Código','Descrição'],' AND ISNULL(INATIVO,0) = 0 AND ISNULL(PLANOVENDA,0) = 1 ',Sender, false, true);

  dbe_CODCPG.Modified := false;
  dbeCPG_NOME.Modified := false;
end;

procedure TfrmCadPedido.dbe_CODNATExit(Sender: TObject);
var cID : String;
    i: Integer;
begin
  if dmPedido.BloqueioEdicao then
  begin
    Application.MessageBox('Movimento em edição por outro usuário!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  inherited;
  if TDBEdit(Sender).Modified then
    with dmPedido,dmPrincipal do
    begin
      sqlAux3.Close;
//      sqlAux3.CommandText := ' SELECT IDNAT FROM CRMVINCULANATUREZA ' +
//                             ' WHERE CODCOLIGADA = ' + IntToStr( cdsPedidoCODCOLCFO.AsInteger ) +
//                             '   AND CODCFO = ' + QuotedStr( cdsPedidoCODCFO.AsString );
      sqlAux3.CommandText := ' SELECT IDNAT FROM DNATUREZA ' +
                             ' WHERE CODCOLIGADA = ' + IntToStr( fGetColigada ) +
                             '   AND CODNAT = ' + QuotedStr( Natureza );
      sqlAux3.Open;
      sqlAux3.First;

      CID := '';
      while not sqlAux3.Eof do
      begin
        if cID <> '' then cID := cID + ' , ';
        cId := cId + sqlAux3.FieldByName('IDNAT').AsString;

        sqlAux3.Next;
      end;

      Pesquisa(cdsPedido, 'DNATUREZA', 'IDNAT', ['CODNATUREZA','NOMENATUREZA','IDNAT'],['CODNAT','NOME','IDNAT'],['Código','Nome','Id'],' AND ATIVO = 1 AND IDNAT IN ( ' + cID + ' ) ',Sender, false, true);

      if cdsItemPedido.Active then
      begin
        try
          cdsItemPedido.Tag := 1;

          cdsItemPedido.First;
          while not cdsItemPedido.Eof do
          begin
            CalculaImpostos;
           // CalculaDescontos;
            if cdsItemPedido.State = dsBrowse then
              cdsItemPedido.Edit;
            CalculaTotalItem;
            cdsItemPedido.Next;
          end;
        finally
          cdsItemPedido.Tag := 0;
        end;

        CalculaTotalGeral;
      end;
    end;

  dbe_CODNAT.Modified := false;
  dbeNatureza_NOME.Modified := false;
end;

procedure TfrmCadPedido.dbe_CODRPRExit(Sender: TObject);
begin
  inherited;
  if TDBEdit(Sender).Modified then
    with dmPedido do
    begin
      Pesquisa(cdsPedido, 'TRPR', 'CODRPR', ['CODRPR','NOMEREPRESENTANTE','COMISSAO'],['CODRPR','NOME','PERCENTCOMISSAO'],['Código','Nome', 'Comissão'], ' AND ISNULL(INATIVO,0) = 0 ', Sender, false, true);
      if cdsPedidoCOMISSAO.IsNull then
        cdsPedidoCOMISSAO.AsFloat := 0;
    end;

  dbe_CODRPR.Modified := false;
  dbeRPR_NOME.Modified := false;
end;

procedure TfrmCadPedido.dbe_CODTMVExit(Sender: TObject);
begin
  inherited;
  if TDBEdit(Sender).Modified then
    with dmPedido do
    begin
      Pesquisa(cdsPedido, 'TTMV', 'CODTMV', ['CODTMV','NOMETIPOMOVIMENTO'],['CODTMV','NOME'],['Código','Descrição'], ' AND CODTMV IN (''2.1.11'', ''2.1.13'', ''2.1.32'', ''2.1.19'') ', Sender, false, true);

      cdsSerie.Close;
      cdsSerie.Params[0].AsString  := cdsPedidoCODTMV.AsString;
      cdsSerie.Params[1].AsInteger := fGetColigada;
      cdsSerie.Open;

      cdsPedidoSERIE.AsString := cdsSerie.FieldByName('SERIE').AsString;
    end;

  dbe_CODTMV.Modified := false;
  dbeMov_NOME.Modified := false;
end;

procedure TfrmCadPedido.dbe_CODTRAExit(Sender: TObject);
begin
  inherited;
  if TDBEdit(Sender).Modified then
    with dmPedido do
      Pesquisa(cdsPedido, 'TTRA', 'CODTRA', ['CODTRA','NOMETRANSP'],['CODTRA','NOME'],['Código','Nome'], ' AND ISNULL(INATIVO,0) = 0 ', Sender, false, true);

  dbe_CODTRA.Modified := false;
  dbeTransp_NOME.Modified := false;
end;

procedure TfrmCadPedido.dbe_IDREVISAOORCAMENTOExit(Sender: TObject);
begin
  inherited;
  if TDBEdit(Sender).Modified then
  BEGIN
    with dmPedido do
      Pesquisa(cdsPedido, 'CRMREVISAOORCAMENTO','IDREVISAOORCAMENTO',['IDREVISAOORCAMENTO','DESCRICAOREVISAO'],['IDREVISAOORCAMENTO','DESCRICAO'],['Código','Descrição'], '', Sender, false, true);

  dbe_IDREVISAOORCAMENTO.Modified := false;
  dbeRevisao_DESCRICAO.Modified := false;

  Application.CreateForm(TFrmCadRevisao, FrmCadRevisao);

  with dmPedido do
  begin
      cdsRevisao.Close;
      sqlRevisao.Params.ParamByName('IDMOV').AsInteger := cdsPedido.FieldByName('IDMOV').AsInteger;
      sqlRevisao.Params.ParamByName('CODCOLIGADA').AsInteger := cdsPedido.FieldByName('CODCOLIGADA').AsInteger;
      cdsRevisao.Open;
      cdsRevisao.Insert;
  end;
  FrmCadRevisao.ShowModal;
  end;
end;

procedure TfrmCadPedido.dbe_IDTIPOPEDIDOExit(Sender: TObject);
begin
  inherited;
  if TDBEdit(Sender).Modified then
    with dmPedido do
    begin
      Pesquisa(cdsPedido, 'CRMTIPOPEDIDO','IDTIPOPEDIDO',['IDTIPOPEDIDO','DESCRICAOTIPOPEDIDO'],['IDTIPOPEDIDO','DESCRICAO'],['Código','Descrição'], '', Sender, false, true);
      if cdsPedidoIDTIPOPEDIDO.AsInteger = 3 then
         cdsPedidoCODTMV.AsString := '2.1.13'
      else
        cdsPedidoCODTMV.AsString := '2.1.32';   //2.1.11

      cdsPedidoNOMETIPOMOVIMENTO.AsString := getNomeTipoMovimento(cdsPedidoCODCOLIGADA.AsInteger, cdsPedidoCODTMV.AsString);

      cdsSerie.Close;
      cdsSerie.Params[0].Value := cdsPedidoCODTMV.AsString;
      cdsSerie.Params[1].Value := fGetColigada;
      cdsSerie.Open;

      cdsPedidoSERIE.AsString := cdsSerie.FieldByName('SERIE').AsString;
    end;

  dbe_IDTIPOPEDIDO.Modified := false;
  dbeTipoPedido_DESCRICAO.Modified := false;
end;

procedure TfrmCadPedido.dbPrazoEntregaExit(Sender: TObject);
begin
  inherited;
  if (dmPedido.cdsPedido.State in [dsInsert,dsEdit]) and (IsNumeric(dmPedido.cdsPedidoPRAZOENTREGA.AsString)) then
  begin
    dmPedido.cdsPedidoDATAENTREGA.AsDateTime := Datafinal(dmPedido.cdsPedidoDATAEMISSAO.AsDateTime,dmPedido.cdsPedidoPRAZOENTREGA.AsInteger);
    dbDataEntregaExit(sender);
  end;
end;

procedure TfrmCadPedido.dbrFinalidadeChange(Sender: TObject);
begin
  inherited;

  if PageControl2.ActivePage = tsIdentificacao then
  begin
    try
      dbe2_CODNAT.Enabled := dbrFinalidade.ItemIndex = 4;
      dbeNatureza2_NOME.Enabled := dbrFinalidade.ItemIndex = 4;
      pNatureza.BringToFront;
      dbe2_CODNAT.BringToFront;

      if dbrFinalidade.ItemIndex = 4 then
        dbe2_CODNAT.setfocus;
    except on E: Exception do
    end;
  end;


end;

procedure TfrmCadPedido.Editar1Click(Sender: TObject);
begin
  if dmPedido.BloqueioEdicao then
  begin
    Application.MessageBox('Movimento em edição por outro usuário!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  Application.CreateForm(TFrmCadRevisao, FrmCadRevisao);
  dmPedido.cdsRevisao.Edit;
  FrmCadRevisao.ShowModal;
end;

procedure TfrmCadPedido.Excluir1Click(Sender: TObject);
begin
  if dmPedido.BloqueioEdicao then
  begin
    Application.MessageBox('Movimento em edição por outro usuário!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  if Application.MessageBox('Deseja excluir esta revisão?', 'CRMi', MB_YESNO + MB_ICONQUESTION) = idYes then
  begin
    dmPedido.cdsRevisao.Delete;
    dmPedido.cdsRevisao.ApplyUpdates(-1);
  end;
end;

procedure TfrmCadPedido.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  BloqueiaEdicaoPedido(fGetColigada, 0, fGetUsuario, 'D');

  dmPedido.cdsPedido.ReadOnly := False;
  dmPedido.cdsItemPedido.ReadOnly := False;
  dmPedido.cdsRevisao.ReadOnly := False;
  cdsFollowUp.ReadOnly := False;
  dmPedido.cdsChapas.ReadOnly := False;

  {***********LENTIDÃO***********}
  dmPedido.cdsItemPedido.AfterScroll := Nil;
  dmPedido.cdsItemPedido.OnCalcFields := Nil;
  {***********LENTIDÃO***********}

  inherited;
  if frmCadItemPedido <> nil then
    frmCadItemPedido.Close;

  if frmCadPedido <> nil then
    frmCadPedido := nil;

  {***********LENTIDÃO***********}
  dmPedido.cdsItemPedido.AfterScroll := dmPedido.cdsItemPedidoAfterScroll;
  dmPedido.cdsItemPedido.OnCalcFields := dmPedido.cdsItemPedidoCalcFields;
  {***********LENTIDÃO***********}
end;

procedure TfrmCadPedido.FormCreate(Sender: TObject);
var i: Integer;
begin
  inherited;
  cdsPad := dmPedido.cdsPedido;
  DesmembraPedido := False;
  MantemUsuarioOriginal := False;
end;

procedure TfrmCadPedido.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if key = vk_f6 then
    btnAdicionarClick(Sender);
end;

procedure TfrmCadPedido.FormShow(Sender: TObject);
var
  bAbaId,bAbaObs,bFrete :Boolean;
begin
  inherited;
  dmPedido.ExtraMudancas := 0;

  pRegistros;
  CarregarGrid(cxGrid1DBTableView1,self.Name);
  PageControl2.ActivePageIndex := 0;
  TabAdiantamento.TabVisible := False;

  pVerificaStatus;

  bAbaId :=  (dmPedido.cdsPedidoINTEGRADO.Value = 'N') and ((dmPedido.cdsPedidoSTATUSENG.Value <> 'Concluído') or
    (dmPedido.cdsPedidoSTATUS.Value = 'Expedição')) ;

  //pMovimento.Enabled := (dmPedido.cdsPedidoINTEGRADO.Value = 'N');
  HabilitaDesabilitaCampos(pMovimento,bAbaId);
  dbPedidoCliente.Enabled := True;

  if (dmPedido.cdsPedidoSTATUS.AsString = 'Pedido de Venda') and (frmPrincipal.A060420.Enabled = True) then
    dbDataEntrega.Enabled := True
  else if (dmPedido.cdsPedidoSTATUS.AsString = 'Pedido de Venda') and (frmPrincipal.A060420.Enabled = False) then
    dbDataEntrega.Enabled := False;

  dbDateReprogramacao.Enabled := frmPrincipal.A060425.Enabled;

  TabMaquinas.TabVisible := False;

  MenuItemEditarDesvio.Enabled := (dmPedido.cdsPedidoSTATUS.Value <> 'Engenharia') and (dmPedido.cdsPedidoSTATUS.Value <> 'Planejamento')
    and (dmPedido.cdsPedidoSTATUS.Value <> 'Corte') and (dmPedido.cdsPedidoSTATUS.Value <> 'Montagem') and (dmPedido.cdsPedidoSTATUS.Value <> 'Expedição');

  MenuItemExcluirDesvio.Enabled := (dmPedido.cdsPedidoSTATUS.Value <> 'Engenharia') and (dmPedido.cdsPedidoSTATUS.Value <> 'Planejamento')
    and (dmPedido.cdsPedidoSTATUS.Value <> 'Corte') and (dmPedido.cdsPedidoSTATUS.Value <> 'Montagem') and (dmPedido.cdsPedidoSTATUS.Value <> 'Expedição');

  MenuEditarItemInfo.Enabled := (dmPedido.cdsPedidoSTATUS.Value <> 'Engenharia') and (dmPedido.cdsPedidoSTATUS.Value <> 'Planejamento')
    and (dmPedido.cdsPedidoSTATUS.Value <> 'Corte') and (dmPedido.cdsPedidoSTATUS.Value <> 'Montagem') and (dmPedido.cdsPedidoSTATUS.Value <> 'Expedição');

  MenuExcluirItemInfo.Enabled := (dmPedido.cdsPedidoSTATUS.Value <> 'Engenharia') and (dmPedido.cdsPedidoSTATUS.Value <> 'Planejamento')
    and (dmPedido.cdsPedidoSTATUS.Value <> 'Corte') and (dmPedido.cdsPedidoSTATUS.Value <> 'Montagem') and (dmPedido.cdsPedidoSTATUS.Value <> 'Expedição');

 { dmPedido.dtsPedido.AutoEdit := (dmPedido.cdsPedidoINTEGRADO.Value = 'N') and ((dmPedido.cdsPedidoSTATUSENG.Value <> 'Concluído') or
                         (dmPedido.cdsPedidoSTATUS.Value = 'Expedição')) ;   }

 { tsFrete.Enabled    := (dmPedido.cdsPedidoINTEGRADO.Value = 'N') and ((dmPedido.cdsPedidoSTATUSENG.Value <> 'Concluído') or
                         (dmPedido.cdsPedidoSTATUS.Value = 'Expedição')) ; }

  bFrete :=   (dmPedido.cdsPedidoINTEGRADO.Value = 'N') and ((dmPedido.cdsPedidoSTATUSENG.Value <> 'Concluído') or
    (dmPedido.cdsPedidoSTATUS.Value = 'Expedição')) ;

  dbembalagem.Enabled := bfrete;
  dbvolume.Enabled := bfrete;
  dbpesoliquido.Enabled := bfrete;
  dbpesobruto.Enabled := bfrete;

  bAbaObs :=  (dmPedido.cdsPedidoINTEGRADO.Value = 'N') and (dmPedido.cdsPedidoSTATUSENG.Value <> 'Concluído') ;


  pSpBotoes.Enabled := (dmPedido.cdsPedidoINTEGRADO.Value = 'N') and (dmPedido.cdsPedidoSTATUSENG.Value <> 'Concluído') ;

  btnAdiantar.Visible := dmPedido.cdsPedidoSTATUS.AsString = 'Pedido de Venda';
  btnDesmembrar.Visible := dmPedido.cdsPedidoSTATUS.AsString = 'Pedido de Venda';
  gbValidador.Visible := dmPedido.cdsPedidoSTATUS.AsString = 'Pedido de Venda';

  if (IsOrcamento) or
     (dmPedido.cdsPedidoSTATUS.AsString <> 'Pedido de Venda') or
     ((dmPedido.cdsPedidoSTATUS.AsString = 'Pedido de Venda') and (dmPedido.cdsPedidoSTATUSENG.Value <> 'Concluído') and (frmPrincipal.A060424.Enabled)) then
    dbStatus.Enabled := True
  else if ((dmPedido.cdsPedidoSTATUS.AsString = 'Pedido de Venda') and (dmPedido.cdsPedidoSTATUSENG.Value <> 'Concluído') and (not frmPrincipal.A060424.Enabled)) then
    dbStatus.Enabled := False
  else if ((dmPedido.cdsPedidoSTATUS.AsString = 'Pedido de Venda') and (dmPedido.cdsPedidoSTATUSENG.Value = 'Concluído')) then
    dbStatus.Enabled := False;

  dbradioAbrigado.Visible := dmPedido.cdsPedidoCAMADAMEDIA.Value = 'A';
  dbradioTempo.Visible := dmPedido.cdsPedidoCAMADAMEDIA.Value = 'T';

  dmPedido.cdsItemPedido.Close;
  dmPedido.cdsItemPedido.Params.ParamByName('IDMOV').AsInteger := dmPedido.cdsPedido.FieldByName('IDMOV').AsInteger;
  dmPedido.cdsItemPedido.Params.ParamByName('CODCOLIGADA').AsInteger := dmPedido.cdsPedido.FieldByName('CODCOLIGADA').AsInteger;
  dmPedido.cdsItemPedido.Open;

  if dbStatus.CanFocus then
    dbStatus.SetFocus;

  cxGroupBox2.Visible := not IsOrcamento;

  HabilitaPrazoAtividade;

  if (dmPedido.cdsPedidoSTATUS.AsString = 'Pedido de Venda') and (dmPedido.cdsPedidoSTATUSENG.Value = 'Concluído') then
  begin
    cxGridDBTableViewRevisao.PopupMenu := Nil;
    dbPrazo.Enabled := True;
    dbCLienteFinal.Enabled := True;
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

  VerificaOrcamentoRestrito;

  if cxDBCOperacaoTriangular.Enabled then
  begin
    dbetri_CODCFO.Enabled := cxDBCOperacaoTriangular.Checked;
    dbetricliente_nome.Enabled := cxDBCOperacaoTriangular.Checked;
  end;
end;

function TfrmCadPedido.fValidaCampos: boolean;
var
  Erro, Estado : string;
begin
  Estado := SQLExecuteRetornoString('SELECT CODETD FROM FCFO WHERE ((CODCOLIGADA = 0) OR (CODCOLIGADA = ' + IntToStr( fGetColigada ) + ')) AND CODCFO = ' +  QuotedStr( dmPedido.cdsPedidoCODCFO.AsString ), 'CODETD');
  Natureza := '';

  if Estado = 'MG' then
  begin
    if dmPedido.cdsPedidoFINALIDADE.AsString = 'R' then
      Natureza := '6.401.09'
    else if dmPedido.cdsPedidoFINALIDADE.AsString = 'I' then
      Natureza := '6.101.02'
    else if dmPedido.cdsPedidoFINALIDADE.AsString = 'S' then
      Natureza := '5.124.01'
    else if dmPedido.cdsPedidoFINALIDADE.AsString = 'U' then
      Natureza := '6.101.06';
  end
  else if Estado = 'PR' then
  begin
    if dmPedido.cdsPedidoFINALIDADE.AsString = 'R' then
      Natureza := '6.401.06'
    else if dmPedido.cdsPedidoFINALIDADE.AsString = 'I' then
      Natureza := '6.101.02'
    else if dmPedido.cdsPedidoFINALIDADE.AsString = 'S' then
      Natureza := '5.124.01'
    else if dmPedido.cdsPedidoFINALIDADE.AsString = 'U' then
      Natureza := '6.101.06';
  end
  else if Estado = 'RS' then
  begin
    if dmPedido.cdsPedidoFINALIDADE.AsString = 'R' then
      Natureza := '6.401.04'
    else if dmPedido.cdsPedidoFINALIDADE.AsString = 'I' then
      Natureza := '6.101.02'
    else if dmPedido.cdsPedidoFINALIDADE.AsString = 'S' then
      Natureza := '5.124.01'
    else if dmPedido.cdsPedidoFINALIDADE.AsString = 'U' then
      Natureza := '6.101.06';
  end
  else if Estado = 'RJ' then
  begin
    if dmPedido.cdsPedidoFINALIDADE.AsString = 'R' then
      Natureza := '6.401.07'
    else if dmPedido.cdsPedidoFINALIDADE.AsString = 'I' then
      Natureza := '6.101.02'
    else if dmPedido.cdsPedidoFINALIDADE.AsString = 'S' then
      Natureza := '5.124.01'
    else if dmPedido.cdsPedidoFINALIDADE.AsString = 'U' then
      Natureza := '6.101.06';
  end
  else if Estado = 'SC' then
  begin
    if dmPedido.cdsPedidoFINALIDADE.AsString = 'R' then
      Natureza := '6.401.04'
    else if dmPedido.cdsPedidoFINALIDADE.AsString = 'I' then
      Natureza := '6.101.02'
    else if dmPedido.cdsPedidoFINALIDADE.AsString = 'S' then
      Natureza := '5.124.01'
    else if dmPedido.cdsPedidoFINALIDADE.AsString = 'U' then
      Natureza := '6.101.06';
  end
  else if Estado = 'SP' then
  begin
    if dmPedido.cdsPedidoFINALIDADE.AsString = 'R' then
      Natureza := '5.401.07'
    else if dmPedido.cdsPedidoFINALIDADE.AsString = 'I' then
      Natureza := '5.101.01'
    else if dmPedido.cdsPedidoFINALIDADE.AsString = 'S' then
      Natureza := '5.124.01'
    else if dmPedido.cdsPedidoFINALIDADE.AsString = 'U' then
      Natureza := '5.101.02';
  end
  else if Estado <> '' then
  begin
    if dmPedido.cdsPedidoFINALIDADE.AsString = 'R' then
      Natureza := '6.401.05'
    else if dmPedido.cdsPedidoFINALIDADE.AsString = 'I' then
      Natureza := '6.101.01'
    else if dmPedido.cdsPedidoFINALIDADE.AsString = 'S' then
      Natureza := '5.124.01'
    else if dmPedido.cdsPedidoFINALIDADE.AsString = 'U' then
      Natureza := '6.101.07';
  end;

  if Natureza <> '' then
  begin
    dbe_CODNAT.Modified := True;
    dbe_CODNAT.Text := Natureza;
    dbe_CODNATExit(dbe_CODNAT);
  end;

  result := true;
  Erro := '';

  if (dbStatus.Visible) and (dbStatus.Text = '') then
    Erro := Erro + 'Status' + #13;
  if dbe_IDTIPOPEDIDO.Text = '' then
    Erro := Erro + 'Tipo de Pedido' + #13;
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

  if (dbrFinalidade.ItemIndex = -1) and ((IsOrcamento) or (dmPedido.cdsPedidoSTATUS.AsString = 'Pedido de Venda')) then
    Erro := Erro + 'Finalidade' + #13;

  if dbe_CODCPG.Text = '' then
    Erro := Erro + 'Condição de Pagamento' + #13;
//  if dbe_CODRPR.Text = '' then
//    Erro := Erro + 'Representante' + #13;
//  if dbComissao.Text = '' then
//    Erro := Erro + 'Comissão' + #13;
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
//  if dbe_CodTra.Text = '' then
//    Erro := Erro + 'Transportadora' + #13;
  if dbDesconto.Text = '' then
    Erro := Erro + 'Desconto' + #13;
  if (dbPrazo.Text = '') and (dmPedido.cdsPedidoSTATUS.AsString = 'Pedido de Venda') then
    Erro := Erro + 'Obra de Aplicação' + #13;
  if cxDBRadioGroup1.ItemIndex = -1 then
    Erro := Erro + 'Pintura Externa e Interna' + #13;
  if (IsOrcamento) and (dtFollwup.Date = 0) then
    Erro := Erro + 'Data Follow-Up' + #13;
  if rgFrete.ItemIndex = -1 then
    Erro := Erro + 'Tipo de Frete' + #13;
  if (cxDBCOperacaoTriangular.Checked) and (dbeTri_CODCFO.Text = '') then
    Erro := Erro + 'Montador' + #13;

  if dmPedido.cdsPedido.state = dsInsert then
  begin
    if cxDBRadioGroup8.ItemIndex = -1 then
      Erro := Erro + 'Acesso Traseiro' + #13;
    if cxDBRadioGroup6.ItemIndex = -1 then
      Erro := Erro + 'Entrada (Manutenção)' + #13;
    if cxDBRadioGroupEntradaCampo.ItemIndex = -1 then
      Erro := Erro + 'Entrada (Campo)' + #13;
    if cxDBRadioGroupSaidaCampo.ItemIndex = -1 then
      Erro := Erro + 'Saida (Campo)' + #13;
    if cxDBRadioGroupColunaEntrada.ItemIndex = -1 then
      Erro := Erro + 'Acesso (Conexões de Cabos)' + #13;
  end;

{  if (frmCadPedido2 <> nil) and (dmPedido.cdsPedidoSTATUS.AsString = 'Expedição') then
  begin
    if dbEmbalagem.Text = '' then
      Erro := Erro + 'Embalagem' + #13;

    if dbVolume.Text = '' then
      Erro := Erro + 'Volume' + #13;

    if dbPesoLiquido.Text = '' then
      Erro := Erro + 'Peso Líquido' + #13;

    if dbPesoBruto.Text = '' then
      Erro := Erro + 'Peso Bruto' + #13;
  end;

  if dmPedido.cdsPedidoSTATUS.AsString = 'Expedição' then
  begin
    dmPedido.cdsItemPedido.DisableControls;
    dmPedido.cdsItemPedido.First;

    while not dmPedido.cdsItemPedido.Eof do
    begin
      if ((dmPedido.cdsItemPedido.FieldByName('ENVIADO').AsInteger = 1) or (dmPedido.cdsItemPedido.FieldByName('ENVIADO').AsInteger = 4)) then
      begin
        if (dmPedido.cdsItemPedidoVOLUME.AsString = '') then
        begin
          Erro := Erro + 'Itens com Volume em Branco' + #13;
          break;
        end;

        if not (dmPedido.cdsItemPedidoPesoLiquido.AsFloat > 0) then
        begin
          Erro := Erro + 'Itens com Peso Liq. Vazio' + #13;
          break;
        end;
      end;

      dmPedido.cdsItemPedido.Next;
    end;

    dmPedido.cdsItemPedido.First;
    dmPedido.cdsItemPedido.EnableControls;
  end;

}

  if (frmCadPedido2 <> nil) and (dmPedido.cdsPedidoSTATUS.AsString = 'Engenharia') then
  begin
    if frmCadPedido2.dbProjetista.Text = '' then
      Erro := Erro + 'Projetista' + #13;

    if frmCadPedido2.dbHorasprojeto.Text = '' then
      Erro := Erro + 'Tempo Projeto' + #13;

    if frmCadPedido2.dtMetaFinalizacao.Text = '' then
      Erro := Erro + 'Meta Finalização' + #13;
  end;

  if (dmPedido.cdsPedidoSTATUS.AsString = 'Reposição de Estoque') then
    Erro := '';

  if (dbAtividade.Text = 'Forecast') and (dbPrazo.Text = '') then
    Erro := Erro + 'Prazo Atividade' + #13;

  if (dmPedido.cdsPedidoSTATUS.AsString = 'Pedido de Venda') and (dmPedido.cdsPedidoDATAENTREGA.AsDateTime < dmPedido.cdsPedidoDATAEMISSAO.AsDateTime) then
    erro := erro + 'Data Entrega inferior Data Emissão' + #13;

  if Trim(Erro) <> '' then
  begin
    Application.MessageBox(PChar('Atenção, campos obrigatórios:' + #13 + #13 + Erro), 'CRMi', MB_ICONWARNING);
    result := False;
  end;
end;

procedure TfrmCadPedido.HabilitaPrazoAtividade;
begin
  if dbAtividade.Visible then
  begin
//    dbPrazo.Enabled := dbAtividade.Text = 'Forecast';

    if (dbAtividade.Text <> 'Forecast') and (dmPedido.cdsPedido.State <> dsBrowse) then
      dmPedido.cdsPedidoVALIDADEATIVIDADE.Clear;
  end;
end;

procedure TfrmCadPedido.btnAdiantarClick(Sender: TObject);
begin
  if dmPedido.BloqueioEdicao then
  begin
    Application.MessageBox('Movimento em edição por outro usuário!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  inherited;
  With dmPedido do
  begin
    if not(cdsPedido.State = dsInsert) and not(cdsItemPedido.IsEmpty) then
    begin
      cdsExtraParcial.Close;
      sqlExtraParcial.ParamByName('IDMOV').AsInteger := cdsPedidoIDMOV.AsInteger;
      sqlExtraParcial.ParamByName('CODCOLIGADA').AsInteger := cdsPedidoCODCOLIGADA.AsInteger;
      cdsExtraParcial.Open;
      pCarregaAcessorios;
      tsProdutos.TabVisible := False;
      TabAdiantamento.TabVisible := True;
      TabAdiantamento.Caption := 'Adiantamento';
      pnlPadrao.Visible := True;
      pnlExtra.Visible := True;
      DesmembraPedido := False;
    end;
  end;
end;

procedure TfrmCadPedido.JvXPButton2Click(Sender: TObject);
begin
  inherited;
  tsProdutos.TabVisible := True;
  TabAdiantamento.TabVisible := False;
end;

procedure TfrmCadPedido.JvXPButton3Click(Sender: TObject);
var BloqueiaAdiantamento: Boolean;
begin
  if dmPedido.BloqueioEdicao then
  begin
    Application.MessageBox('Movimento em edição por outro usuário!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  MantemUsuarioOriginal := True;
  inherited;

  if not (dtentrega.Date > 0) then
  begin
    Application.MessageBox('Informe a Data de Entrega','CRM',mb_ok + MB_ICONWARNING);
    dtEntrega.SetFocus;
    Exit;
  end;

  if DesmembraPedido then
  begin
    if Application.MessageBox('Confirma o desmembramento dos itens selecionados ?','CRM',
       mb_yesno + MB_ICONQUESTION) = idyes then
    begin
      pDesmembraItens;
      btnAtualizarClick(nil);

      tsProdutos.TabVisible := True;
      TabAdiantamento.TabVisible := False;

      if dmPedido.cdsItemPedido.Active then
      begin
        try
          dmPedido.cdsItemPedido.Tag := 1;

          dmPedido.cdsItemPedido.First;
          while not dmPedido.cdsItemPedido.Eof do
          begin
            dmPedido.CalculaDescontos;
            if dmPedido.cdsItemPedido.State = dsBrowse then
              dmPedido.cdsItemPedido.Edit;
            dmPedido.CalculaTotalItem;
            dmPedido.cdsItemPedido.Next;
          end;
        finally
          dmPedido.cdsItemPedido.Tag := 0;
        end;

        dmPedido.CalculaTotalGeral;
      end;
    end;

  end
  else
  begin

    With dmPedido do
    begin
      BloqueiaAdiantamento := False;
      //cdsPadraoParcial.Filtered := False;
      cdsPadraoParcial.DisableControls;
      cdsPadraoParcial.First;

      //cdsExtraParcial.Filtered := False;
      cdsExtraParcial.DisableControls;
      cdsExtraParcial.First;

      cdsItemPedido.DisableControls;

      cdsItemPedido.First;
      while not cdsItemPedido.Eof do
      begin
        // Carrega os Acessórios Extras que tenham IDPRD
        while not cdsExtraParcial.Eof do
        begin
          if (cdsExtraParcialSEL.AsInteger = 1) then
            BloqueiaAdiantamento := True;

          cdsExtraParcial.Next;
        end;

        cdsItemPedido.Next;
      end;

      cdsPadraoParcial.First;
      cdsPadraoParcial.Filtered := True;
      cdsPadraoParcial.EnableControls;
      cdsExtraParcial.First;
      cdsExtraParcial.Filtered := True;
      cdsExtraParcial.EnableControls;
      cdsItemPedido.EnableControls;
    end;

    if BloqueiaAdiantamento = True then
    begin
      Application.MessageBox('Não é possível realizar adiantamento de acessórios extras!','CRM',mb_ok + MB_ICONWARNING);
      Exit;
    end;

    if Application.MessageBox('Confirma o adiantamento dos itens selecionados ?','CRM',
       mb_yesno + MB_ICONQUESTION) = idyes then
    begin
      pCopiaAcessorios;
      btnAtualizarClick(nil);
      tsProdutos.TabVisible := True;
      TabAdiantamento.TabVisible := False;

      if dmPedido.cdsItemPedido.Active then
      begin
        try
          dmPedido.cdsItemPedido.Tag := 1;

          dmPedido.cdsItemPedido.First;
          while not dmPedido.cdsItemPedido.Eof do
          begin
            dmPedido.CalculaDescontos;
            if dmPedido.cdsItemPedido.State = dsBrowse then
              dmPedido.cdsItemPedido.Edit;
            dmPedido.CalculaTotalItem;
            dmPedido.cdsItemPedido.Next;
          end;
        finally
          dmPedido.cdsItemPedido.Tag := 0;
        end;

        dmPedido.CalculaTotalGeral;
      end;
    end;


  end;

  MantemUsuarioOriginal := False;

end;

procedure TfrmCadPedido.JvXPButton5Click(Sender: TObject);
begin
  inherited;
  if dmPedido.cdsPedido.State in([dsinsert])then
  begin
    MessageDlg('Salvar o Pedido Antes!', mtError, [mbOK], 0);
    exit;
  end;

  if frmCadItemFicha = nil then
    Application.CreateForm(TfrmCadItemFicha, frmCadItemFicha);

  frmCadItemFicha.ShowModal;
end;

procedure TfrmCadPedido.JvXPButton6Click(Sender: TObject);
var i, chv: integer;
    seq, txt :string;
begin
  inherited;

  if MessageDlg('Aviso: Deseja Realmente Excluir Esse Registro?', mtConfirmation, [mbYes,mbNo], 0) = mrYes then
    try
      seq := '';
      if cxGridDBTableView6.Controller.SelectedRowCount > 0 then
      begin
        for i := 0 to cxGridDBTableView6.Controller.SelectedRowCount - 1 do
        begin
          chv := cxGrid1DBTableView1.Controller.SelectedRecords[i].Values[cxGridDBTableView6IDITEM.Index];
          dmPedido.cdsItemPedido.Locate('IDITEM', chv, []);

          seq := seq + dmPedido.cdsItemFichaIDITEM.AsString + ', ';
        end;
      end
      else
      begin
        Application.MessageBox( 'Aviso: Nenhum registro selecionado !','CRMi', MB_OK or MB_ICONQUESTION );
        exit;
      end;
      seq := copy(seq,1,length(seq)-2);

      txt := 'delete from CRMITEMFICHAMOVIMENTO '+
               'where codcoligada = '+dmPedido.cdsItemPedidoCODCOLIGADA.AsString+' '+
                 'and idmov = '+dmPedido.cdsItemPedidoIDMOV.AsString+' '+
                 'and IDITEM in('+seq+') ';
      pExec(txt);


    except
      MessageDlg('Erro: Impossível Excluir Registro!', mtError, [mbOK], 0);
    end;

  with dmPedido.cdsItemFicha do
  begin
    Close;
    dmPedido.sqlItemFicha.Params[0].Value := dmPedido.cdsPedidoCODCOLIGADA.Value;
    dmPedido.sqlItemFicha.Params[1].Value := dmPedido.cdsPedidoIDMOV.Value;
    Open;
  end;

end;
procedure TfrmCadPedido.JvXPButton7Click(Sender: TObject);
begin
  inherited;
   if dmPedido.cdsPedido.State <> dsBrowse then
    if fValidaCampos then
      btnConfirmarClick(Nil)
    else
      Exit;

  if frmCadItemFicha = nil then
    Application.CreateForm(TfrmCadItemFicha, frmCadItemFicha);
  dmPedido.cdsItemFicha.Insert;
  frmCadItemFicha.ShowModal;
end;

procedure TfrmCadPedido.pCancelar;
begin
  inherited;
  with dmPedido.cdsPedido do
    if (State in [dsInsert, dsEdit]) then
    begin
      dmPedido.cdsItemPedido.First;

      while not dmPedido.cdsItemPedido.Eof do
      begin
        dmPedido.cdsItemPedido.Cancel;
        dmPedido.cdsItemPedido.RevertRecord;
        dmPedido.cdsItemPedido.Next;
      end;

      Cancel;
      RevertRecord;
    end;
end;

procedure TfrmCadPedido.pEditar;
begin
  inherited;
  with dmPedido.cdsPedido do
    if (FieldByName('IDMOV').AsInteger > 0) then
      Edit;
end;

procedure TfrmCadPedido.pExcluir;
var txt :string;
begin
  inherited;
  with dmPedido do
  begin
    Try
      if cdsPedidoINTEGRADO.AsString = 'S' then
      begin
        Application.MessageBox('Pedido Integrado! Não pode excluído!','CRMi', MB_ICONWARNING);
        Abort;
      end;

      txt := 'delete from CRMESTRUVENDAPRODUTOS '+
               'where codcoligada = ' + IntToStr(cdsItemPedidoCODCOLIGADA.AsInteger)+' '+
                 'and idmov = '+ IntToStr(cdsItemPedidoIDMOV.AsInteger);
      pExec(txt);

      txt := 'delete from CRMPEDITEMACESS '+
               'where codcoligada = ' + IntToStr(cdsItemPedidoCODCOLIGADA.AsInteger)+' '+
                 'and idmov = '+ IntToStr(cdsItemPedidoIDMOV.AsInteger);
      pExec(txt);

      txt := 'delete from CRMPEDITEMACESS2 '+
               'where codcoligada = ' + IntToStr(cdsItemPedidoCODCOLIGADA.AsInteger)+' '+
                 'and idmov = '+ IntToStr(cdsItemPedidoIDMOV.AsInteger);
      pExec(txt);

      txt := 'delete from CRMPEDITEMACESS2 '+
               'where codcoligada = ' + IntToStr(cdsItemPedidoCODCOLIGADA.AsInteger)+' '+
                 'and idmov = '+ IntToStr(cdsItemPedidoIDMOV.AsInteger);
      pExec(txt);

      txt := 'delete from crmPedItemAcessBARRAMENTOS '+
               'where codcoligada = ' + IntToStr(cdsItemPedidoCODCOLIGADA.AsInteger)+' '+
                 'and idmov = '+ IntToStr(cdsItemPedidoIDMOV.AsInteger);
      pExec(txt);

      txt := ' DELETE FROM CRMITEMMOVIMENTO ' +
             '  WHERE ((CODCOLIGADA = ' + inttostr(fGetColigada)+') OR (CODCOLIGADA = 0)) '+
             '    AND IDMOV = ' + IntToStr(cdsPedidoIDMOV.AsInteger);
      pExec(txt);

      txt := ' DELETE FROM CRMMOVIMENTO ' +
             '  WHERE ((CODCOLIGADA = ' + inttostr(fGetColigada)+') OR (CODCOLIGADA = 0)) '+
             '    AND IDMOV = ' + IntToStr(cdsPedidoIDMOV.AsInteger);
      pExec(txt);

      btnAtualizarClick(Nil);
    Except
    End;
  end;
end;

function TfrmCadPedido.pGravar: boolean;
var statuseng :String;
    InicioProjetoAux: TDateTime;
begin
  result := false;
  statuseng := dmPedido.cdsPedidoSTATUSENG.AsString;


  with dmPedido do
  begin
    if (not isOrcamento) and (cdsPedidoSTATUS.AsString = 'Cancelado') and (cdsPedidoUSUARIOCANCELAMENTO.AsString = '') then
    begin
      Application.CreateForm(TFrmCadPedidoCancelamento, FrmCadPedidoCancelamento);
      FrmCadPedidoCancelamento.ShowModal;

      if cdsPedidoUSUARIOCANCELAMENTO.AsString = '' then
        Exit;
    end;

    try
      cdsItemPedido.ApplyUpdates(0);
      cdsCRMESTRUVENDAPRODUTOS.ApplyUpdates(0);
      cdsExtra.ApplyUpdates(0);
      cdsBarramentos.ApplyUpdates(0);
    except on E : Exception do
      showmessage(E.Message);

    end;

    if cdsPedidoSTATUS.AsString = ('Orçamento') then
    begin
      if dmPedido.cdsPedido.State = dsBrowse then
        dmPedido.cdsPedido.Edit;

      dmPedido.cdsPedidoMOTIVOCANCELAMENTO.Clear;
      dmPedido.cdsPedidoDATACANCELAMENTO.Clear;
      dmPedido.cdsPedidoUSUARIOCANCELAMENTO.Clear;
    end;

    if (cdsPedidoSTATUS.AsString = ('Expedição'))and (cdsItemPedido.Modified) then
      cdsItemPedido.ApplyUpdates(0);

    if (cdsPedidoSTATUS.AsString = ('Engenharia')) and (cdsPedidoSTATUSENG.NewValue <> cdsPedidoSTATUSENG.OldValue) then
    begin
      if (statuseng = 'Executando') and (cdsPedidoINICIOPROJETO.IsNull) then
      begin
        InicioProjetoAux := now;
        cdsPedidoINICIOPROJETO.AsDateTime := InicioProjetoAux;
        cdsPedidoFIMESTIMADOPROJETO.AsDateTime := dmPedido.CalculaFimProjeto(cdsPedidoINICIOPROJETO.AsDateTime, cdsPedidoTEMPOPROJETO.AsDateTime);

        with dmPrincipal.sqlAux1 do
        begin
          Close;
          CommandText := ' SELECT * FROM CRMMOVIMENTOHISTORICODATA WHERE CODCOLIGADA = ' + IntToStr(fGetColigada) + ' AND NUMEROMOV = ' + QuotedStr(cdsPedidoNUMEROMOV.AsString) ;
          Open;

          if IsEmpty then
          begin
            pExec(' INSERT INTO CRMMOVIMENTOHISTORICODATA (CODCOLIGADA, NUMEROMOV, INICIOPROJETO) VALUES (' + IntToStr(fGetColigada) + ', ' + QuotedStr(cdsPedidoNUMEROMOV.AsString) + ', ' + QuotedStr(FormatDateTime('YYYY-MM-DD HH:NN:SS', InicioProjetoAux)) + ') ');
          end;
        end;

      end;
      pAbreCadastro(TfrmMotivoAlteraStatus,frmMotivoAlteraStatus);
    end;

    if (IsOrcamento) and (cdsPedidoSTATUS.AsString = ('Orçamento')) then
    begin
      dmPedido.cdsPedidoMOTIVOCANCELAMENTO.Clear;
      dmPedido.cdsPedidoDATACANCELAMENTO.Clear;
      dmPedido.cdsPedidoUSUARIOCANCELAMENTO.Clear;
    end;

    if cdsPedido.State <> dsBrowse then
      cdsPedido.Post;

    if (cdsPedido.ApplyUpdates(0) > 0) then
      raise Exception.Create('Erro ao incluir registro');

    result := true;
  end;
end;

procedure TfrmCadPedido.pNovo;
begin
  inherited;
  with dmPedido.cdsPedido do
  if (State in [dsBrowse]) then
     Append
  else if (State in [dsInsert, dsEdit]) then
    raise Exception.Create('Erro salve o registro antes')
  else
    raise Exception.Create('Erro ao criar registro');
end;

procedure TfrmCadPedido.PopupMenu1Popup(Sender: TObject);
begin
  inherited;
  menucopiaritem.Visible := not (dmPedido.cdsItemPedido.IsEmpty) and  (btEditarItem.Enabled);
end;

procedure TfrmCadPedido.pRefresh;
var seq, chv: integer;
begin
  inherited;

  with dmPedido.cdsPedido do
  begin
    if IdMovDefault = 0 then
      chv := FieldByName('IDMOV').AsInteger
    else
      chv := IdMovDefault;

    Close;
    dmPedido.sqlPedido.CommandText := ' SELECT * FROM ( ' + dmPedido.sqlPadrao +  ' ) X WHERE X.IDMOV = ' + IntToStr(chv);
    Open;
    Locate('IDMOV', chv, []);

    seq := -1;
    if dmPedido.cdsItemPedido.Active then
      seq := dmPedido.cdsItemPedidoNSEQITEM.AsInteger;

    dmPedido.cdsExtraParcial.Close;
    dmPedido.sqlExtraParcial.ParamByName('IDMOV').AsInteger := chv;
    dmPedido.sqlExtraParcial.ParamByName('CODCOLIGADA').AsInteger := FieldByName('CODCOLIGADA').AsInteger;
    dmPedido.cdsExtraParcial.Open;

    dmPedido.cdsItemPedido.Close;
    dmPedido.cdsItemPedido.Params.ParamByName('IDMOV').AsInteger := chv;
    dmPedido.cdsItemPedido.Params.ParamByName('CODCOLIGADA').AsInteger := FieldByName('CODCOLIGADA').AsInteger;
    dmPedido.cdsItemPedido.Open;

    if seq <> -1 then
      dmPedido.cdsItemPedido.Locate('NSEQITEM', seq, []);
  end;
end;

procedure TfrmCadPedido.pSetaDireitos;
var
  bstatus :Boolean;
begin
  inherited;
  bStatus := (dmPedido.cdsPedidoSTATUS.AsString = 'Engenharia') or
             (dmPedido.cdsPedidoSTATUS.AsString = 'Planejamento');

  btnAdicionar.Enabled := frmPrincipal.A060401.Enabled and not(bStatus);
  btnConfirmar.Enabled := frmPrincipal.A060402.Enabled;
  btnEditar.Enabled := frmPrincipal.A060403.Enabled and not(bStatus);
  dmPedido.dtsPedido.AutoEdit := frmPrincipal.A060403.Enabled and not(bStatus);
  btnExcluir.Enabled := frmPrincipal.A060404.Enabled and not(bStatus);
  btnAtualizar.Enabled := frmPrincipal.A060405.Enabled;

  if (dmPedido.cdsPedidoSTATUS.AsString = 'Pedido de Venda') and (frmPrincipal.A060419.Enabled = False) then
  begin
//    tsPintura.Enabled := False;
    cxDBRadioGroup1.Enabled := False;
    cxDBCheckBox1.Enabled := False;
    cxDBRadioGroup2.Enabled := False;
    cxDBRadioGroup3.Enabled := False;
    cxDBInspecaoFinal.Enabled := False;
    cxGroupBox1.Enabled := False;
    cxGroupBox2.Enabled := False;

    dbEdit3.Enabled := False;
    dbEdit6.Enabled := False;
    dbEdit7.Enabled := False;
    dbEdit8.Enabled := False;
  end;

  if (dmPedido.cdsPedidoSTATUS.AsString = 'Pedido de Venda') and (dmPedido.cdsPedidoSTATUSENG.Value = 'Concluído') then
  begin
    tsFrete.Enabled := False;

    dbObservacoes.Enabled := False;

    cxGroupBox4.Enabled := True;
    cxDBRadioGroup8.Enabled := False;
    cxDBRadioGroup6.Enabled := False;
    cxDBRadioGroupEntradaCampo.Enabled := False;
    cxDBRadioGroupSaidaCampo.Enabled := False;
    cxDBRadioGroupColunaEntrada.Enabled := False;

    cxGBCorrenteNominal.Enabled := False;
    cxGBCorrenteCurtoCircuito.Enabled := False;
    cxGBDisjuntor.Enabled := False;
    cxDBTensaoNominal.Enabled := False;
    cxGDisjEntrada.Enabled := False;
    cxGLatPersonalizada.Enabled := False;

    cxDBRPoloDisjEntrada.Enabled := False;
    cxDBRPoloDisjAlimentador.Enabled := False;
    cxDBRadioGroupTerminalEntradaCXMO.Enabled := False;
    cxDBRadioGroupTerminalAlimentadorCXMO.Enabled := False;

    cxdbMemo2.Enabled := False;
  end;


  if (dmPedido.cdsPedidoSTATUS.AsString = 'Pedido de Venda') and (dmPedido.cdsPedidoSTATUSENG.Value = 'Concluído') then
  begin
    if tsFrete.Enabled = False then
    begin
      tsFrete.Enabled := True;
      rgFrete.Enabled := False;
      dbEmbalagem.Enabled := False;
      dbVolume.Enabled := False;
      dbPesoLiquido.Enabled := False;
      dbPesoBruto.Enabled := False;
    end;

    cxDBCOperacaoTriangular.Enabled := frmPrincipal.A060423.Enabled = True;
    dbeTri_CODCFO.Enabled := frmPrincipal.A060423.Enabled = True;
    dbeTriCliente_NOME.Enabled := frmPrincipal.A060423.Enabled = True;
  end
  else if (dmPedido.cdsPedidoSTATUS.AsString = 'Pedido de Venda') then
  begin
    cxDBCOperacaoTriangular.Enabled := True;
    dbeTri_CODCFO.Enabled := True;
    dbeTriCliente_NOME.Enabled := True;
  end;
end;

procedure TfrmCadPedido.pVerificaStatus;
begin
  with dmPedido do
  begin
    if IsOrcamento then
    begin
      if cdsPedidoSTATUS.AsString = 'Pedido de Venda' then
      begin
        dbStatus.Items.Clear;
        dbStatus.Items.Add('Orçamento');
        dbStatus.Items.Add('Orçamento Perdido');

        if cdsPedidoPEDIDOCOPIADO.AsInteger <> 1 then
          dbStatus.Items.Add('Cancelado');

        dbStatus.Items.Add('Pedido de Venda');

        dbStatus.Values.Clear;
        dbStatus.Values.Add('Orçamento');
        dbStatus.Values.Add('Orçamento Perdido');

        if cdsPedidoPEDIDOCOPIADO.AsInteger <> 1 then
          dbStatus.Values.Add('Cancelado');

        dbStatus.Values.Add('Pedido de Venda');
      end
      else if cdsPedidoSTATUS.AsString = 'Bloqueado' then
      begin
        dbStatus.Items.Clear;
        dbStatus.Items.Add('Orçamento');
        dbStatus.Items.Add('Orçamento Perdido');

        if cdsPedidoPEDIDOCOPIADO.AsInteger <> 1 then
          dbStatus.Items.Add('Cancelado');

        dbStatus.Items.Add('Bloqueado');

        dbStatus.Values.Clear;
        dbStatus.Values.Add('Orçamento');
        dbStatus.Values.Add('Orçamento Perdido');

        if cdsPedidoPEDIDOCOPIADO.AsInteger <> 1 then
          dbStatus.Values.Add('Cancelado');

        dbStatus.Values.Add('Bloqueado');
      end
      else
      begin
        dbStatus.Items.Clear;
        dbStatus.Items.Add('Orçamento');
        dbStatus.Items.Add('Orçamento Perdido');

        if cdsPedidoPEDIDOCOPIADO.AsInteger <> 1 then
          dbStatus.Items.Add('Cancelado');

        dbStatus.Values.Clear;
        dbStatus.Values.Add('Orçamento');
        dbStatus.Values.Add('Orçamento Perdido');

        if cdsPedidoPEDIDOCOPIADO.AsInteger <> 1 then
          dbStatus.Values.Add('Cancelado');
      end;
    end
    else
    begin
      if cdsPedidoSTATUS.AsString = 'Pedido de Venda' then
      begin
        dbStatus.Items.Clear;
        dbStatus.Items.Add('Pedido de Venda');

        if cdsPedidoPEDIDOCOPIADO.AsInteger <> 1 then
          dbStatus.Items.Add('Cancelado');

        dbStatus.Values.Clear;
        dbStatus.Values.Add('Pedido de Venda');

        if cdsPedidoPEDIDOCOPIADO.AsInteger <> 1 then
          dbStatus.Values.Add('Cancelado');
      end
      else if cdsPedidoSTATUS.AsString = 'Bloqueado' then
      begin
        dbStatus.Items.Clear;

        if cdsPedidoPEDIDOCOPIADO.AsInteger <> 1 then
          dbStatus.Items.Add('Cancelado');

        dbStatus.Items.Add('Bloqueado');

        dbStatus.Values.Clear;

        if cdsPedidoPEDIDOCOPIADO.AsInteger <> 1 then
          dbStatus.Values.Add('Cancelado');

        dbStatus.Values.Add('Bloqueado');
      end
      else
      begin
        dbStatus.Items.Clear;

        if cdsPedidoPEDIDOCOPIADO.AsInteger <> 1 then
          dbStatus.Items.Add('Cancelado');

        dbStatus.Values.Clear;

        if cdsPedidoPEDIDOCOPIADO.AsInteger <> 1 then
          dbStatus.Values.Add('Cancelado');
      end;
    end;
  end;
end;

procedure TfrmCadPedido.VerificaOrcamentoRestrito;
begin
  if IsOrcamento then
  begin
    if frmPrincipal.A061507.Enabled then
    begin
      dbIdentificador.Enabled := False;
      //dbStatus.Enabled := False;
      dbDataEmissao.Enabled := False;
      dbPrazoEntrega.Enabled := False;
      dbDataEntrega.Enabled := False;
  //    dbPedidoCliente.Enabled := False;
      DBCheckBox1.Enabled := False;
      dbe_CODFILIAL.Enabled := False;
      dbeFilial_NOMEFANTASIA.Enabled := False;
      DBEdit1.Enabled := False;
      btnFollowUp.Enabled := False;
      btnComentario.Enabled := False;
      dbe_CODCFO.Enabled := False;
      dbeCliente_NOME.Enabled := False;
      dbrFinalidade.Enabled := False;
      dbe2_CODNAT.Enabled := False;
      dbeNatureza2_NOME.Enabled := False;
      dbe_CGCCFO.Enabled := False;
      btnIntegracao.Enabled := False;
      dbe_CODNAT.Enabled := False;
      dbeNatureza_NOME.Enabled := False;
  //    dbe_CODCPG.Enabled := False;
  //    dbeCPG_NOME.Enabled := False;
  //    dbe_IDREVISAOORCAMENTO.Enabled := False;
  //    dbeRevisao_DESCRICAO.Enabled := False;
      dbContato.Enabled := False;
  //    dbDesconto.Enabled := False;
  //    dbAtividade.Enabled := False;
  //    dbPrazo.Enabled := False;
  //    dbClienteFinal.Enabled := False;
      DBEdit2.Enabled := False;
  //    dtFollwup.Enabled := False;

      cxDBCOperacaoTriangular.Enabled := False;
      dbetri_CODCFO.Enabled := False;
      dbetricliente_nome.Enabled := False;

      btnMensagem3.Enabled := False;
      dbObservacoes.Enabled := False;

      btNovaChapa.Enabled := False;
      btExcluirChapa.Enabled := False;
      db_codigoprd.Enabled := False;
      db_nomefantasia.Enabled := False;
      db_quantidade.Enabled := False;
      btSalvaChapa.Enabled := False;
      btCancelaChapa.Enabled := False;

      cxDBRadioGroup1.Enabled := False;
      cxDBCheckBox1.Enabled := False;
      cxDBRadioGroup2.Enabled := False;
      cxDBRadioGroup3.Enabled := False;
      cxDBInspecaoFinal.Enabled := False;
      cxGroupBox1.Enabled := False;

      cxGroupBox4.Enabled := True;
      cxDBRadioGroup8.Enabled := False;
      cxDBRadioGroupEntradaCampo.Enabled := False;
      cxDBRadioGroup6.Enabled := False;
      cxDBRadioGroupSaidaCampo.Enabled := False;
      cxDBRadioGroupColunaEntrada.Enabled := False;

      cxGBCorrenteNominal.Enabled := False;
      cxGBCorrenteCurtoCircuito.Enabled := False;
      cxGBDisjuntor.Enabled := False;
      cxGDisjEntrada.Enabled := False;
      cxGLatPersonalizada.Enabled := False;
      cxDBTensaoNominal.Enabled := False;

      cxDBRPoloDisjEntrada.Enabled := False;
      cxDBRPoloDisjAlimentador.Enabled := False;
      cxDBRadioGroupTerminalEntradaCXMO.Enabled := False;
      cxDBRadioGroupTerminalAlimentadorCXMO.Enabled := False;

      dbEdit3.Enabled := False;
      dbEdit6.Enabled := False;
      dbEdit7.Enabled := False;
      dbEdit8.Enabled := False;

      MenuItemEditarDesvio.Enabled := False;
      MenuItemExcluirDesvio.Enabled := False;

      MenuEditarItemInfo.Enabled := False;
      MenuExcluirItemInfo.Enabled := False;

      Editar1.Enabled := False;
      Excluir1.Enabled := False;

      btInserirItem.Enabled := False;
  //    btEditarItem.Enabled := False;
      btExcluirItem.Enabled := False;
      btnConsProd.Enabled := False;
      btnAdiantar.Enabled := False;
      btnDesmembrar.Enabled := False;
    end;

    if (dmPedido.cdsPedidoSTATUS.AsString = 'Pedido de Venda') and (dmPedido.cdsPedidoSTATUSENG.Value = 'Concluído') then
    begin
      cxDBCOperacaoTriangular.Enabled := frmPrincipal.A060423.Enabled = True;
      dbeTri_CODCFO.Enabled := frmPrincipal.A060423.Enabled = True;
      dbeTriCliente_NOME.Enabled := frmPrincipal.A060423.Enabled = True;
    end
    else if (dmPedido.cdsPedidoSTATUS.AsString = 'Pedido de Venda') then
    begin
      cxDBCOperacaoTriangular.Enabled := True;
      dbeTri_CODCFO.Enabled := True;
      dbeTriCliente_NOME.Enabled := True;
    end;
  end
  else
  begin
    if frmPrincipal.A060426.Enabled then
    begin
      dbIdentificador.Enabled := False;
      //dbStatus.Enabled := False;
      dbDataEmissao.Enabled := False;
      dbPrazoEntrega.Enabled := False;
      dbDataEntrega.Enabled := False;
  //    dbPedidoCliente.Enabled := False;
      DBCheckBox1.Enabled := False;
      dbe_CODFILIAL.Enabled := False;
      dbeFilial_NOMEFANTASIA.Enabled := False;
      DBEdit1.Enabled := False;
      btnFollowUp.Enabled := False;
      btnComentario.Enabled := False;
      dbe_CODCFO.Enabled := False;
      dbeCliente_NOME.Enabled := False;
      dbrFinalidade.Enabled := False;
      dbe2_CODNAT.Enabled := False;
      dbeNatureza2_NOME.Enabled := False;
      dbe_CGCCFO.Enabled := False;
      btnIntegracao.Enabled := False;
      dbe_CODNAT.Enabled := False;
      dbeNatureza_NOME.Enabled := False;
  //    dbe_CODCPG.Enabled := False;
  //    dbeCPG_NOME.Enabled := False;
  //    dbe_IDREVISAOORCAMENTO.Enabled := False;
  //    dbeRevisao_DESCRICAO.Enabled := False;
      dbContato.Enabled := False;
  //    dbDesconto.Enabled := False;
  //    dbAtividade.Enabled := False;
  //    dbPrazo.Enabled := False;
  //    dbClienteFinal.Enabled := False;
      DBEdit2.Enabled := False;
  //    dtFollwup.Enabled := False;

      cxDBCOperacaoTriangular.Enabled := False;
      dbetri_CODCFO.Enabled := False;
      dbetricliente_nome.Enabled := False;

      btnMensagem3.Enabled := False;
      dbObservacoes.Enabled := False;

      btNovaChapa.Enabled := False;
      btExcluirChapa.Enabled := False;
      db_codigoprd.Enabled := False;
      db_nomefantasia.Enabled := False;
      db_quantidade.Enabled := False;
      btSalvaChapa.Enabled := False;
      btCancelaChapa.Enabled := False;

      cxDBRadioGroup1.Enabled := False;
      cxDBCheckBox1.Enabled := False;
      cxDBRadioGroup2.Enabled := False;
      cxDBRadioGroup3.Enabled := False;
      cxDBInspecaoFinal.Enabled := False;
      cxGroupBox1.Enabled := False;

      cxGroupBox4.Enabled := True;
      cxDBRadioGroup8.Enabled := False;
      cxDBRadioGroupEntradaCampo.Enabled := False;
      cxDBRadioGroup6.Enabled := False;
      cxDBRadioGroupSaidaCampo.Enabled := False;
      cxDBRadioGroupColunaEntrada.Enabled := False;

      cxGBCorrenteNominal.Enabled := False;
      cxGBCorrenteCurtoCircuito.Enabled := False;
      cxGBDisjuntor.Enabled := False;
      cxGDisjEntrada.Enabled := False;
      cxGLatPersonalizada.Enabled := False;
      cxDBTensaoNominal.Enabled := False;

      cxDBRPoloDisjEntrada.Enabled := False;
      cxDBRPoloDisjAlimentador.Enabled := False;
      cxDBRadioGroupTerminalEntradaCXMO.Enabled := False;
      cxDBRadioGroupTerminalAlimentadorCXMO.Enabled := False;

      dbEdit3.Enabled := False;
      dbEdit6.Enabled := False;
      dbEdit7.Enabled := False;
      dbEdit8.Enabled := False;

      MenuItemEditarDesvio.Enabled := False;
      MenuItemExcluirDesvio.Enabled := False;

      MenuEditarItemInfo.Enabled := False;
      MenuExcluirItemInfo.Enabled := False;

      Editar1.Enabled := False;
      Excluir1.Enabled := False;

      btInserirItem.Enabled := False;
  //    btEditarItem.Enabled := False;
      btExcluirItem.Enabled := False;
      btnConsProd.Enabled := False;
      btnAdiantar.Enabled := False;
      btnDesmembrar.Enabled := False;
    end;

    if (dmPedido.cdsPedidoSTATUS.AsString = 'Pedido de Venda') and (dmPedido.cdsPedidoSTATUSENG.Value = 'Concluído') then
    begin
      cxDBCOperacaoTriangular.Enabled := frmPrincipal.A060423.Enabled = True;
      dbeTri_CODCFO.Enabled := frmPrincipal.A060423.Enabled = True;
      dbeTriCliente_NOME.Enabled := frmPrincipal.A060423.Enabled = True;
    end
    else if (dmPedido.cdsPedidoSTATUS.AsString = 'Pedido de Venda') then
    begin
      cxDBCOperacaoTriangular.Enabled := True;
      dbeTri_CODCFO.Enabled := True;
      dbeTriCliente_NOME.Enabled := True;
    end;
  end;

end;

procedure TfrmCadPedido.pCopiaAcessorios;
var
  item :TItem;
  ListaItens :TListaItens;
  idMov :Integer;
begin
  inherited;
  ListaItens := TListaItens.Create();

  With dmPedido do
  begin
    //cdsPadraoParcial.Filtered := False;
    cdsPadraoParcial.DisableControls;
    cdsPadraoParcial.First;

    //cdsExtraParcial.Filtered := False;
    cdsExtraParcial.DisableControls;
    cdsExtraParcial.First;

    cdsItemPedido.DisableControls;

    cdsItemPedido.First;
    while not cdsItemPedido.Eof do
    begin

      // Carrega os Acessórios Padrões
      while not cdsPadraoParcial.Eof do
      begin
        if cdsPadraoParcialSEL.AsInteger = 1 then
        begin
         // cdsItemPedido.Locate('NSEQITEM',cdsPadraoParcialNSEQITEM.AsInteger,[]);
          item := TItem.Create();
          item.Idprd := cdsPadraoParcialIDPRD.AsInteger;
          item.ValorOrig := cdsPadraoParcialVALORORIGINAL.AsFloat;
          item.Valor := cdsPadraoParcialValor.AsFloat;
          item.Qtde := cdsPadraoParcialqtde.AsFloat * cdsItemPedidoQUANTIDADE.AsFloat;
          item.NseqItem := cdsPadraoParcialNSEQITEM.AsInteger;
          item.IdEstrutura := cdsPadraoParcialid_crmEstruVenda.AsInteger;
          item.Idpadrao := cdsPadraoParcialID.AsInteger;
          item.ExtPad := 'P';
          ListaItens.Add(item);
        end;
        cdsPadraoParcial.Next;
      end;

      // Carrega os Acessórios Extras que tenham IDPRD
      while not cdsExtraParcial.Eof do
      begin
        if (cdsExtraParcialSEL.AsInteger = 1) and (cdsExtraParcialIDPRD.Value > 0) then
        begin
         // cdsItemPedido.Locate('NSEQITEM',cdsExtraParcialNSEQITEM.AsInteger,[]);
          item := TItem.Create();
          item.Idprd := cdsExtraParcialIDPRD.AsInteger;
          item.ValorOrig := cdsExtraParcialVALORORIGINAL.AsFloat;
          item.Valor := cdsExtraParcialValor.AsFloat;
          item.Qtde := cdsExtraParcialqtde.AsFloat * cdsItemPedidoQUANTIDADE.AsFloat;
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

      cdsItemPedido.Next;
    end;


    if ListaItens.Count > 0 then
    begin
      // Faz a copia do Pedido Original com os itens selecionados.
      idMov := CopiaPedidoParcial(cdsPedidoIDMOV.AsInteger,ListaItens,cdsPedidoSTATUS.AsString,'',dtentrega.Date);

      if (idmov > 0) then
        Application.MessageBox(PChar('Pedido ' + inttostr(idmov) + ' gerado com sucesso !!'),'CRM',mb_ok + MB_ICONINFORMATION)
      else
        Application.MessageBox(PChar('Falha na geração do pedido.'),'CRM',mb_ok + MB_ICONERROR);
    end
    else
      Application.MessageBox('Nenhum item selecionado para adiantamento.Verifique!!','CRM',mb_ok + MB_ICONWARNING);

    cdsPadraoParcial.First;
    cdsPadraoParcial.Filtered := True;
    cdsPadraoParcial.EnableControls;
    cdsExtraParcial.First;
    cdsExtraParcial.Filtered := True;
    cdsExtraParcial.EnableControls;
    cdsItemPedido.EnableControls;
  end;
end;

procedure TfrmCadPedido.CloneRecord(Cds: TClientDataSet; AIdSeq: Integer; ACampo: string; LinhaUnica: Boolean);
var CdsClone: TClientDataSet;
    i: integer;
begin
  CdsClone := TClientDataSet.Create(Application);
  try
    CdsClone.CloneCursor(Cds, True);

    if LinhaUnica then
    begin
      while not CdsClone.Eof do
      begin
        if CdsClone.FieldByName('NSEQITEM').AsInteger = AIdSeq then
        begin
          Cds.Append;
          for i := 0 to CdsClone.FieldCount - 1 do
          begin
            if (AnsiUpperCase(CdsClone.Fields[i].FieldName) <> 'NSEQITEM') and (AnsiUpperCase(CdsClone.Fields[i].FieldName) <> 'NSEQITMMOV') then
            begin
              if (AnsiUpperCase(CdsClone.Fields[i].FieldName) <> 'ID') then
                Cds.FieldByName(CdsClone.Fields[i].FieldName).Value := CdsClone.Fields[i].Value;
            end;
          end;
        end;
        CdsClone.Next;
      end;
    end
    else
    begin
      CdsClone.First;
      CdsClone.Filtered := false;
      CdsClone.Filter := ACampo + ' = ' + IntToStr(dmPedido.cdsItemPedidoNSEQITEM.AsInteger);
      CdsClone.Filtered := true;
      while not CdsClone.Eof do
      begin
        Cds.Append;

        for i := 0 to CdsClone.FieldCount - 1 do
        begin
          if (AnsiUpperCase(CdsClone.Fields[i].FieldName) <> 'NSEQITEM') and (AnsiUpperCase(CdsClone.Fields[i].FieldName) <> 'NSEQITMMOV') then
          begin
            if (AnsiUpperCase(CdsClone.Fields[i].FieldName) <> 'ID') then
              Cds.FieldByName(CdsClone.Fields[i].FieldName).Value := CdsClone.Fields[i].Value;
          end
          else if (AIdSeq > 0) then
            Cds.FieldByName(CdsClone.Fields[i].FieldName).Value := AIdSeq;
        end;

       // Cds.Post;
        CdsClone.Next;
      end;
    end;

    CdsClone.Close;
  finally
    CdsClone.Free;
  end;
end;

procedure TfrmCadPedido.pCopiaItens;
var idseq, idseqnovo: integer;
begin
  if dmPedido.BloqueioEdicao then
  begin
    Application.MessageBox('Movimento em edição por outro usuário!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;


//  if SQLExecuteRetornoNumerico(' SELECT COUNT(A.NSEQITEM) ITENS FROM CRMITEMMOVIMENTO A (NOLOCK) ' +
//                               ' WHERE A.IDMOV = '+ dmPedido.cdsPedidoIDMOV.AsString+
//                               ' AND A.CODCOLIGADA = '+dmPedido.cdsPedidoCODCOLIGADA.AsString,'ITENS') >= 25 then
  if (dmPedido.cdsItemPedido.recordCount >= 25) then
  begin
    Application.MessageBox('Não é permitido adicionar mais de 25 itens!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  with dmPedido do
  begin
    cdsItemPedido.DisableControls;

    cdsItemPedido.OnCalcFields := Nil;
    cdsCRMESTRUVENDAPRODUTOS.OnCalcFields := Nil;
    cdsExtra.OnCalcFields := Nil;
    cdsBarramentos.OnCalcFields := Nil;

    idseq := cdsItemPedidoNSEQITEM.AsInteger;
    CloneRecord(cdsItemPedido, idseq, '', true);
    idseqnovo := cdsItemPedidoNSEQITEM.AsInteger;
    cdsItemPedido.Locate('NSEQITEM',idseq,[]);

    CloneRecord(cdsCRMESTRUVENDAPRODUTOS, idseqnovo, 'NSEQITMMOV',false);
    CloneRecord(cdsExtra, idseqnovo, 'NSEQITEM',false);
    CloneRecord(cdsBarramentos, idseqnovo, 'NSEQITEM',false);

    cdsItemPedido.OnCalcFields := cdsItemPedidoCalcFields;
    cdsCRMESTRUVENDAPRODUTOS.OnCalcFields := cdsCRMESTRUVENDAPRODUTOSCalcFields;
    cdsExtra.OnCalcFields := cdsExtraCalcFields;
    cdsBarramentos.OnCalcFields := cdsBarramentosCalcFields;

    cdsItemPedido.First;
    while not cdsItemPedido.Eof do
    begin
      cdsItemPedido.Edit;
      dmPedido.CalculaTotalItem;
      cdsItemPedido.Post;

      cdsItemPedido.Next;
    end;

    cdsItemPedido.First;
    cdsItemPedido.EnableControls;

    dmPedido.CalculaTotalGeral;

  end;
end;

procedure TfrmCadPedido.pDesmembraItens;
var
  item :TItem;
  ListaItens :TListaItens;

  idMov :Integer;
  itemsel :Boolean;

  sNseqItm, sNseqItm2 :String;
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

         if (sNseqItm2 = '') then
           sNseqItm2 := '|' + cdsItemPedidoNSEQITEM.AsString + '|'
         else
           sNseqItm2 := sNseqItm2 + cdsItemPedidoNSEQITEM.AsString + '|';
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
         Application.MessageBox('Nenhum item selecionado para desmembramento.Verifique!!','CRM',mb_ok + MB_ICONWARNING)
      else
      begin
         // Faz a copia do Pedido Original com os itens selecionados.
         idMov := CopiaItensPedido(cdsPedidoIDMOV.AsInteger,cdsPedidoNUMEROMOV.AsString, dbStatus.Text, dbStatus.Text, dtEntrega.Date, nil,sNseqItm);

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
        if Pos('|' + cdsPadraoParcialNSEQITEM.AsString + '|', sNseqItm2) <> 0 then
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
        if Pos('' + cdsExtraParcialnseqitem.AsString + '|', sNseqItm2) <> 0 then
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
        end;
//        else
//          if ((cdsExtraParcialSEL.AsInteger = 1) and not(cdsExtraParcialIDPRD.Value > 0)) then
//          begin
//            Application.MessageBox(PChar('Item selecionado ' + cdsExtraParcialdescricao.AsString +
//                                   ' não é um produto cadastrado. Verifique!!'),'CRM',mb_ok + mb_iconwarning);
//          end;
        cdsExtraParcial.Next;
      end;

      if (ListaItens.Count > 0) or (sNseqItm <> '') then
      begin
        // Faz a copia do Pedido Original com os itens selecionados.
        if (ListaItens.Count > 0) then
            idMov := CopiaItensPedido(cdsPedidoIDMOV.AsInteger,cdsPedidoNUMEROMOV.AsString, dbStatus.Text, dbStatus.Text, dtEntrega.Date, ListaItens,sNseqItm)
        else
            idMov := CopiaItensPedido(cdsPedidoIDMOV.AsInteger,cdsPedidoNUMEROMOV.AsString, dbStatus.Text, dbStatus.Text, dtEntrega.Date, nil,sNseqItm);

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

end.
