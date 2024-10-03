unit untTelaGeralModalMensagem;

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
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid,
  dxSkinMetropolis, dxSkinMetropolisDark, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light;

type
  TfrmTelaGeralModalMensagem = class(TfrmBaseTelaGeralModal)
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1DBTableView1CODMEN: TcxGridDBColumn;
    cxGrid1DBTableView1DESCRICAO: TcxGridDBColumn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure btOKClick(Sender: TObject);
    procedure cxGrid1DBTableView1DblClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure ConfirmPedido(Sender: TObject);
    procedure ConfirmOrcamento(Sender: TObject);
  private
    { Private declarations }
  public
    Orcamento :boolean;
    tipo: integer;
  end;

var
  frmTelaGeralModalMensagem: TfrmTelaGeralModalMensagem;

implementation

{$R *.dfm}

uses udmTelaGeralModalMensagem, untFuncoes, udmPedido,udmOrcamento,untCadPedido,untCadOrcamento;

procedure TfrmTelaGeralModalMensagem.btOKClick(Sender: TObject);
begin
  inherited;
  if Orcamento then
    ConfirmOrcamento(Sender)
  else
    ConfirmPedido(Sender);

end;

procedure TfrmTelaGeralModalMensagem.ConfirmOrcamento(Sender: TObject);
begin
  if tipo = 1 then
  begin
    if not (dmOrcamento.cdsOrcamento.State in [dsEdit, dsInsert]) then
      dmOrcamento.cdsOrcamento.Edit;

    dmOrcamento.cdsOrcamentoHISTORICO.Value := dmTelaGeralModalMensagem.cdsMensagemDESCRICAOMEMO.Value;
    end
    else
    if tipo = 2 then
    begin
      if not (dmOrcamento.cdsItemOrcamento.State in [dsEdit, dsInsert]) then
         dmOrcamento.cdsItemOrcamento.Edit;

      dmOrcamento.cdsItemOrcamentoobsDigitada.Value := dmTelaGeralModalMensagem.cdsMensagemDESCRICAOMEMO.Value;
    end
    else
    if tipo = 3 then
    begin
      if not (dmOrcamento.cdsOrcamento.State in [dsEdit, dsInsert]) then
         dmOrcamento.cdsOrcamento.Edit;

      dmOrcamento.cdsOrcamentoOBS.Value := dmTelaGeralModalMensagem.cdsMensagemDESCRICAOMEMO.Value;
    end;
    Self.Close;
end;

procedure TfrmTelaGeralModalMensagem.ConfirmPedido(Sender: TObject);
begin
  if dmPedido.BloqueioEdicao then
  begin
    Application.MessageBox('Movimento em edição por outro usuário!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  if tipo = 1 then
  begin
    if not (dmPedido.cdsPedido.State in [dsEdit, dsInsert]) then
      dmPedido.cdsPedido.Edit;

    dmPedido.cdsPedidoHISTORICO.Value := dmTelaGeralModalMensagem.cdsMensagemDESCRICAOMEMO.Value;
    end
    else
    if tipo = 2 then
    begin
      if not (dmPedido.cdsItemPedido.State in [dsEdit, dsInsert]) then
         dmPedido.cdsItemPedido.Edit;

      dmPedido.cdsItemPedidoobsDigitada.Value := dmTelaGeralModalMensagem.cdsMensagemDESCRICAOMEMO.Value;
    end
    else
    if tipo = 3 then
    begin
      if not (dmPedido.cdsPedido.State in [dsEdit, dsInsert]) then
         dmPedido.cdsPedido.Edit;

      dmPedido.cdsPedidoOBS.Value := dmTelaGeralModalMensagem.cdsMensagemDESCRICAOMEMO.Value;
    end;
    Self.Close;
end;

procedure TfrmTelaGeralModalMensagem.cxGrid1DBTableView1DblClick(
  Sender: TObject);
begin
  inherited;
  btOKClick( sender );
end;

procedure TfrmTelaGeralModalMensagem.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  FreeAndNil(dmTelaGeralModalMensagem);
  frmTelaGeralModalMensagem := nil;
end;

procedure TfrmTelaGeralModalMensagem.FormCreate(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TdmTelaGeralModalMensagem, dmTelaGeralModalMensagem);
end;

procedure TfrmTelaGeralModalMensagem.FormShow(Sender: TObject);
begin
  inherited;
  btAtualizar.Visible := false;
  btAplicar.Visible := false;
  btPesquisar.Visible := false;

  with dmTelaGeralModalMensagem do
  begin
    cdsMensagem.Close;
    cdsMensagem.Params[0].Value := fGetColigada;
    cdsMensagem.Open;
  end;
end;

end.
