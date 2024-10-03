unit untRepoEstoqueFicha;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, untBaseCad, JvExControls, JvLabel,
  dxGDIPlusClasses, JvXPCore, JvXPButtons, Vcl.StdCtrls, Vcl.ComCtrls,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxStyles, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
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
  dxSkinXmas2008Blue, dxSkinscxPCPainter, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxGridCustomView, cxGrid, Vcl.DBCtrls, JvExMask, JvToolEdit, JvDBControls,
  JvExStdCtrls, JvCombobox, JvDBCombobox, Vcl.Mask;

type
  TfrmRepoEstoqueFicha = class(TfrmBaseCad)
    PageControl2: TPageControl;
    TabSheet1: TTabSheet;
    Label3: TLabel;
    Label6: TLabel;
    dbIdentificador: TDBEdit;
    dbStatus: TJvDBComboBox;
    Label4: TLabel;
    dbDataEmissao: TJvDBDateEdit;
    GroupBox1: TGroupBox;
    Label23: TLabel;
    DBText1: TDBText;
    Label26: TLabel;
    DBText2: TDBText;
    Label27: TLabel;
    DBText3: TDBText;
    Label28: TLabel;
    DBText4: TDBText;
    Panel3: TPanel;
    pSpBotoes: TPanel;
    btEditarItem: TJvXPButton;
    btExcluirItem: TJvXPButton;
    btInserirItem: TJvXPButton;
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
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmRepoEstoqueFicha: TfrmRepoEstoqueFicha;

implementation

{$R *.dfm}

end.
