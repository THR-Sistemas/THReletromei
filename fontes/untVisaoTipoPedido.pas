unit untVisaoTipoPedido;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, untBaseVisao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, dxSkinsCore, dxSkinBlack,
  dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, dxSkinscxPCPainter, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData,
  Vcl.StdCtrls, cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, Vcl.ComCtrls, dxGDIPlusClasses,
  JvExControls, JvXPCore, JvXPButtons, JvLabel, Vcl.ExtCtrls;

type
  TfrmVisaoTipoPedido = class(TfrmBaseVisao)
    cxGrid1DBTableView1CODCOLIGADA: TcxGridDBColumn;
    cxGrid1DBTableView1IDTIPOPEDIDO: TcxGridDBColumn;
    cxGrid1DBTableView1DESCRICAO: TcxGridDBColumn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure pSetaDireitos; override;
    procedure pNovo; override;
    procedure pEditar; override;
    procedure pExcluir; override;
    procedure pRefresh; override;
    procedure pAbrirTela;
  end;

var
  frmVisaoTipoPedido: TfrmVisaoTipoPedido;

implementation

{$R *.dfm}

uses untCadTipoPedido, udmTipoPedido, untFuncoes, untPrincipal;

{ TfrmVisaoTipoPedido }

procedure TfrmVisaoTipoPedido.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  if frmCadTipoPedido <> nil then
    frmCadTipoPedido.Close;

  frmVisaoTipoPedido := nil;
  FreeAndNil(dmTipoPedido);
end;

procedure TfrmVisaoTipoPedido.FormCreate(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TdmTipoPedido, dmTipoPedido);
  cdsPad := dmTipoPedido.cdsTipoPedido;
  sqlPad := dmTipoPedido.sqlTipoPedido;
  Tabela := 'CRMTIPOPEDIDO';
end;

procedure TfrmVisaoTipoPedido.FormShow(Sender: TObject);
begin
  inherited;
  pRefresh;
end;

procedure TfrmVisaoTipoPedido.pAbrirTela;
begin
  if frmCadTipoPedido <> nil then
    frmCadTipoPedido.Show
  else
  begin
    Application.CreateForm(TfrmCadTipoPedido, frmCadTipoPedido);
    frmCadTipoPedido.Show;
  end;
end;

procedure TfrmVisaoTipoPedido.pEditar;
begin
  inherited;
  if (dmTipoPedido.cdsTipoPedido.RecNo <= 0) then
    Exit;

  pAbrirTela;

  if dmTipoPedido.cdsTipoPedido.State <> dsBrowse then
    frmCadTipoPedido.btnCancelarClick(self);
end;

procedure TfrmVisaoTipoPedido.pExcluir;
var
  txt :string;
begin
  inherited;
  with dmTipoPedido do
  begin
    Try
      txt := ' DELETE FROM CRMTIPOPEDIDO ' +
             '  WHERE ((CODCOLIGADA = ' + inttostr(fGetColigada)+') OR (CODCOLIGADA = 0)) '+
             '    AND IDTIPOPEDIDO = ' + IntToStr(cdsTipoPedidoIDTIPOPEDIDO.AsInteger);
      pExec(txt);

      btnAtualizarClick(Nil);
    Except
    End;

  end;
end;

procedure TfrmVisaoTipoPedido.pNovo;
begin
  inherited;
  pAbrirTela;
end;

procedure TfrmVisaoTipoPedido.pRefresh;
var
  chv: integer;
begin
  inherited;

  chv := -1;

  with dmTipoPedido do
  begin
    if Active then
      chv := cdsTipoPedido.FieldByName('IDTIPOPEDIDO').AsInteger;

    cdsTipoPedido.Close;
    cdsTipoPedido.Params.ParamByName('PCOLIGADA').AsInteger := fGetColigada;
    cdsTipoPedido.Open;

    if (chv > 0) then
      cdsTipoPedido.Locate('IDTIPOPEDIDO', chv, []);
  end;

  pRegistros;
end;

procedure TfrmVisaoTipoPedido.pSetaDireitos;
begin
  inherited;
  btnAdicionar.Enabled := frmPrincipal.A060201.Enabled;
  btnEditar.Enabled := frmPrincipal.A060203.Enabled;
  dmTipoPedido.dtsTipoPedido.AutoEdit := frmPrincipal.A060203.Enabled;
  btnExcluir.Enabled := frmPrincipal.A060204.Enabled;
  btnAtualizar.Enabled := frmPrincipal.A060205.Enabled;
  Panel1.Enabled := frmPrincipal.A060206.Enabled;
end;

end.
