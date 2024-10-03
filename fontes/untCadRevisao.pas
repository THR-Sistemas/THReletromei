unit untCadRevisao;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, untBase, Vcl.ComCtrls, Vcl.ExtCtrls,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer,
  cxEdit, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  cxGroupBox, cxRadioGroup, cxDBEdit, cxMemo, cxMaskEdit, cxDropDownEdit,
  cxCalendar, cxTextEdit, dxGDIPlusClasses, JvExControls, JvXPCore, JvXPButtons,
  Data.DB, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, cxStyles, dxSkinscxPCPainter, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxNavigator, cxDBData, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView,
  cxGrid;

type
  TfrmCadRevisao = class(TfrmBase)
    Panel1: TPanel;
    Panel2: TPanel;
    PageControl1: TPageControl;
    TabFollowUp: TTabSheet;
    cxDBMemo2: TcxDBMemo;
    pnlEdicao: TPanel;
    btnSalvar: TJvXPButton;
    btnCancelar: TJvXPButton;
    pnlInclusao: TPanel;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnSalvarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
  private
    { Private declarations }
    _iIdPedido: Integer;
    _bAtivarQueryMov: Boolean;
    _ACodColCfo,_AIdPedido  :Integer;
    _ACodCfo :String;

  public
    bOrcamento: Boolean;
    constructor Create(Awner: TComponent; ACodColCfo, AIdFollowUp, AIdPedido: Integer; ACodCfo: String; AAtivarQueryMov: Boolean; Atualiza:Boolean = true); reintroduce; overload;
  end;

var
  frmCadRevisao: TfrmCadRevisao;

implementation

{$R *.dfm}

uses udmFollowUp, untFuncoes, untCadPedido,untCadOrcamento, untVisaoPedido, udmPedido,udmOrcamento;

procedure TfrmCadRevisao.btnCancelarClick(Sender: TObject);
begin
  inherited;
  if dmPedido.cdsRevisao.State in [dsInsert,dsEdit] then
    dmPedido.cdsRevisao.Cancel;

  Close;
end;

procedure TfrmCadRevisao.btnSalvarClick(Sender: TObject);
var
  chv:integer;
begin
  inherited;

  if Trim(cxDBMemo2.Lines.Text) = '' then
  begin
    Application.MessageBox('Favor informar a Descrição!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  if dmPedido.cdsRevisao.State = dsInsert then
  begin
    dmPedido.cdsRevisaoCODCOLIGADA.AsInteger := dmPedido.cdsPedidoCODCOLIGADA.AsInteger;
    dmPedido.cdsRevisaoIDMOV.AsInteger := dmPedido.cdsPedidoIDMOV.AsInteger;
    dmPedido.cdsRevisaoREVISAO.AsInteger := dmPedido.cdsPedidoIDREVISAOORCAMENTO.AsInteger;
    dmPedido.cdsRevisaoDATA.AsDateTime := Now();
    dmPedido.cdsRevisaoUSUARIO.AsString := fGetNomeUsuario;
  end;

  dmPedido.cdsRevisaoDATAALTERACAO.AsDateTime := Now();
  dmPedido.cdsRevisaoUSUARIOALTERACAO.AsString := fGetNomeUsuario;
  dmPedido.cdsRevisao.Post;
  dmPedido.cdsRevisao.ApplyUpdates(-1);

  if dmPedido.cdsPedido.State <> dsBrowse then
  begin
    dmPedido.cdsPedido.Post;
    dmPedido.cdsPedido.ApplyUpdates(0);
  end;

  Close;
end;

constructor TfrmCadRevisao.Create(Awner: TComponent; ACodColCfo, AIdFollowUp,
  AIdPedido: Integer; ACodCfo: String; AAtivarQueryMov: Boolean; Atualiza:Boolean = true);
begin



end;

procedure TfrmCadRevisao.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  dmPedido.cdsRevisao.Cancel;

  with dmPedido do
  begin
      cdsRevisao.Close;
      sqlRevisao.Params.ParamByName('IDMOV').AsInteger := cdsPedido.FieldByName('IDMOV').AsInteger;
      sqlRevisao.Params.ParamByName('CODCOLIGADA').AsInteger := cdsPedido.FieldByName('CODCOLIGADA').AsInteger;
      cdsRevisao.Open;
  end;

  frmCadRevisao := nil;
end;

end.
