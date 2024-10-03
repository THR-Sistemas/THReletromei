unit untTelaGeralModalAgrupaExtrato;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, untBaseTelaGeralModal, dxGDIPlusClasses,
  JvExControls, JvXPCore, JvXPButtons, Vcl.ExtCtrls, Vcl.ComCtrls, cxGraphics,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles, dxSkinsCore,
  dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit,
  cxNavigator, Data.DB, cxDBData, cxGridLevel, cxClasses, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid, JvDBLookup,
  Vcl.Mask, JvExMask, JvToolEdit, JvSpeedButton, Vcl.StdCtrls, JvExStdCtrls,
  JvEdit, JvValidateEdit;

type
  TfrmTelaGeralModalAgrupaExtrato = class(TfrmBaseTelaGeralModal)
    Panel1: TPanel;
    Label1: TLabel;
    veValorSelecionado: TJvValidateEdit;
    Panel2: TPanel;
    Label2: TLabel;
    Label3: TLabel;
    sbFiltraExtrato: TJvSpeedButton;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    deDataInicialExtrato: TJvDateEdit;
    deDataFinalExtrato: TJvDateEdit;
    lcbCodCxa: TJvDBLookupCombo;
    lcbDescCxa: TJvDBLookupCombo;
    lcbCodFilial: TJvDBLookupCombo;
    lcbDescFilial: TJvDBLookupCombo;
    deDataCheque: TJvDateEdit;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmTelaGeralModalAgrupaExtrato: TfrmTelaGeralModalAgrupaExtrato;

implementation

{$R *.dfm}

end.
