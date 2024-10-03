unit untCadPedidoCancelamento;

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
  TfrmCadPedidoCancelamento = class(TfrmBase)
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
  frmCadPedidoCancelamento: TfrmCadPedidoCancelamento;

implementation

{$R *.dfm}

uses udmPedido, untFuncoes, untCadPedido, untVisaoPedido, untPrincipal;

procedure TfrmCadPedidoCancelamento.btnCancelarClick(Sender: TObject);
begin
  inherited;

  dmPedido.cdsPedidoMOTIVOCANCELAMENTO.AsString := '';

  Close;
end;

procedure TfrmCadPedidoCancelamento.btnSalvarClick(Sender: TObject);
var
  chv:integer;
begin
  inherited;

  if frmPrincipal.A060428.Enabled then
  begin
    dmPedido.cdsPedidoSTATUS.AsString := 'Cancelado';
    dmPedido.cdsPedidoDATACANCELAMENTO.AsDateTime := Now();
    dmPedido.cdsPedidoUSUARIOCANCELAMENTO.AsString := fGetNomeUsuario;
  end
  else
  begin
    if Trim(cxDBMemo2.Lines.Text) = '' then
    begin
      Application.MessageBox('Favor informar o Motivo!', 'CRMi', MB_ICONWARNING);
      Exit;
    end;

    dmPedido.cdsPedidoSTATUS.AsString := 'Em Cancelamento';
    dmPedido.cdsPedidoDATACANCELAMENTO.AsDateTime := Now();
    dmPedido.cdsPedidoUSUARIOCANCELAMENTO.AsString := fGetNomeUsuario;
  end;

  Close;
end;

constructor TfrmCadPedidoCancelamento.Create(Awner: TComponent; ACodColCfo, AIdFollowUp,
  AIdPedido: Integer; ACodCfo: String; AAtivarQueryMov: Boolean; Atualiza:Boolean = true);
begin



end;

procedure TfrmCadPedidoCancelamento.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;

//  dmPedido.cdsRevisao.Cancel;
  frmCadPedidoCancelamento := nil;
end;

end.
