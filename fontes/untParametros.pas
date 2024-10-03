unit untParametros;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, untBase, Vcl.ComCtrls, cxGraphics,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, dxSkinsCore,dxSkinTheAsphaltWorld,
  dxSkinsDefaultPainters,dxSkinscxPCPainter, cxPCdxBarPopupMenu, Vcl.StdCtrls,
  Vcl.DBCtrls, cxPC, dxGDIPlusClasses, JvExControls, JvXPCore, JvXPButtons,
  Vcl.ExtCtrls,DB, cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxEdit, cxDBData, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGridLevel, cxClasses, cxGridCustomView, cxGrid, cxContainer, cxGroupBox,
  Vcl.Mask, JvDBLookup, JvExMask, JvToolEdit, JvDBControls, cxTextEdit,
  cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox,
  dxSkiniMaginary, Vcl.ImgList, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkinLilian, dxSkinLiquidSky,
  dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark,
  dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinPumpkin, dxSkinSeven,
  dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver,
  dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinValentine,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinXmas2008Blue, cxLabel, cxMemo, System.ImageList, cxDBEdit;

type
  TfrmParametros = class(TfrmBase)
    Panel2: TPanel;
    Label2: TLabel;
    btnConfirmar: TJvXPButton;
    btnCancelar: TJvXPButton;
    Label11: TLabel;
    pgcPrincipal: TPageControl;
    TabSheet1: TTabSheet;
    DBCheckBox1: TDBCheckBox;
    DBCheckBox2: TDBCheckBox;
    ImageList1: TImageList;
    Label1: TLabel;
    dbe_ITEM_ID: TDBEdit;
    dbe_ITEM_NAME: TDBEdit;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    cxDBMemo1: TcxDBMemo;
    cxDBMemo2: TcxDBMemo;
    cxDBMemo3: TcxDBMemo;
    cxDBMemo4: TcxDBMemo;
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormPaint(Sender: TObject);
    procedure dbe_ITEM_IDExit(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmParametros: TfrmParametros;

implementation

{$R *.dfm}

uses udmPrincipal,untFuncoes, udmParametros;

procedure TfrmParametros.btnCancelarClick(Sender: TObject);
begin
  inherited;
   if dmParametros.cdsParametros.State in [dsInsert,dsEdit]  then
     dmParametros.cdsParametros.Cancel;
end;

procedure TfrmParametros.btnConfirmarClick(Sender: TObject);
begin
  inherited;

  if dmParametros.cdsParametros.State in [dsInsert,dsEdit]  then
    dmParametros.cdsParametros.Post;

  dmPrincipal.cdsParametros.Close;
  dmPrincipal.cdsParametros.Params[0].Value := fGetColigada;
  dmPrincipal.cdsParametros.Open;
  close;
end;

procedure TfrmParametros.dbe_ITEM_IDExit(Sender: TObject);
begin
  inherited;
  if TDBEdit(Sender).Modified then
    Pesquisa(dmParametros.cdsParametros, 'CRMITEM', 'RELATORIOPEDIDO', ['RELATORIOPEDIDO','ITEM_NAME'],['ITEM_ID','ITEM_NAME'],['Id','Nome'], '', Sender, false, false);

  dbe_ITEM_ID.Modified := false;
  dbe_ITEM_NAME.Modified := false;
end;

procedure TfrmParametros.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  frmParametros := nil;
  FreeAndNil(dmParametros);
end;

procedure TfrmParametros.FormCreate(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TdmParametros,dmParametros);

  With dmParametros do
  begin
    cdsParametros.Close;
    cdsParametros.Params[0].Value := fGetColigada;
    cdsParametros.Open;
  end;
end;

procedure TfrmParametros.FormPaint(Sender: TObject);
begin
  inherited;
  self.Top := fAjustaTop(self.Height);
end;

procedure TfrmParametros.FormShow(Sender: TObject);
begin
  inherited;
  DBCheckBox1.SetFocus
end;

end.
