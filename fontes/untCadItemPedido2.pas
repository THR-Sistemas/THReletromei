unit untCadItemPedido2;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, untCadItemPedido, cxGraphics,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles, dxSkinsCore,
  dxSkinBlack, dxSkinOffice2013White, dxSkinTheAsphaltWorld, dxSkinscxPCPainter,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator, Data.DB,
  cxDBData, cxCheckBox, Vcl.StdCtrls, Vcl.DBCtrls, Vcl.ToolWin, Vcl.ComCtrls,
  JvExStdCtrls, JvEdit, JvValidateEdit, Vcl.ExtCtrls, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxGridCustomView, cxGrid, JvExExtCtrls, JvNetscapeSplitter, JvExMask,
  JvToolEdit, JvDBControls, Vcl.Mask, JvExControls, JvLabel, dxGDIPlusClasses,
  JvXPCore, JvXPButtons, JvCombobox, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, JvAnimatedImage, JvGIFCtrl, cxContainer,
  Vcl.Menus, cxTextEdit, cxDBEdit;

type
  TfrmCadItemPedido2 = class(TfrmCadItemPedido)
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btdesmembrarClick(Sender: TObject);
    procedure btcanceladesmClick(Sender: TObject);
  private
    procedure pModoAdiantamento(bhabilita:Boolean);
  public
    { Public declarations }
  end;

var
  frmCadItemPedido2: TfrmCadItemPedido2;

implementation

uses udmPedido,udmPrincipal,untCopiaPedido,untCadPedido2;

{$R *.dfm}


procedure TfrmCadItemPedido2.btcanceladesmClick(Sender: TObject);
begin
  inherited;
  pModoAdiantamento(False);
end;

procedure TfrmCadItemPedido2.btdesmembrarClick(Sender: TObject);
begin
  inherited;
  pModoAdiantamento(true);
end;

procedure TfrmCadItemPedido2.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  frmCadItemPedido2 := nil;
end;

procedure TfrmCadItemPedido2.FormShow(Sender: TObject);
begin
  inherited;
  lblDesconto.Visible := false;
end;

procedure TfrmCadItemPedido2.pModoAdiantamento(bhabilita: Boolean);
begin
  //cxGridDBTableView1SEL.Visible :=  bhabilita;
  cxGridDBTableView2SEL.Visible :=  bhabilita;
end;



end.
