unit untVisaoMotivo;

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
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinPumpkin, dxSkinSeven,
  dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver,
  dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinXmas2008Blue, dxSkinscxPCPainter, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, Data.DB, cxDBData, Vcl.StdCtrls, cxGridLevel,
  cxClasses, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, Vcl.ComCtrls, dxGDIPlusClasses, JvExControls,
  JvXPCore, JvXPButtons, JvLabel, Vcl.ExtCtrls, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxSkinOffice2013White, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, cxNavigator;

type
  TfrmVisaoMotivo = class(TfrmBaseVisao)
    cxGrid1DBTableView1IDMOTIVO: TcxGridDBColumn;
    cxGrid1DBTableView1TIPOMOTIVO: TcxGridDBColumn;
    cxGrid1DBTableView1DESCRICAO: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure pSetaDireitos; override;
    //
    procedure pNovo; override;
    procedure pEditar; override;
    procedure pExcluir; override;
    procedure pRefresh; override;
    //--
    Procedure pAbrirTela;
  end;

var
  frmVisaoMotivo: TfrmVisaoMotivo;

implementation

{$R *.dfm}
uses udmMotivo, untPrincipal,untCadMotivo,untFuncoes;

procedure TfrmVisaoMotivo.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  if frmCadMotivo <> nil then
    frmCadMotivo.Close;
  frmVisaoMotivo := nil;
  DmMotivo.Free;
end;

procedure TfrmVisaoMotivo.FormCreate(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TdmMotivo, dmMotivo);
  cdsPad := DmMotivo.cdsMotivo;
  sqlPad := DmMotivo.sqlMotivo;
  Tabela := 'CRMMOTIVO';
end;

procedure TfrmVisaoMotivo.FormShow(Sender: TObject);
begin
  inherited;
  pRefresh;
  btnFiltrar.Visible := false;
end;

procedure TfrmVisaoMotivo.pAbrirTela;
begin
  pAbreCadastro(TfrmCadMotivo,frmCadMotivo);
end;

procedure TfrmVisaoMotivo.pEditar;
begin
  inherited;
  if (DmMotivo.cdsMotivo.RecNo <= 0) then
    Exit;
  pAbrirTela;
end;

procedure TfrmVisaoMotivo.pExcluir;
begin
  inherited;
  with DmMotivo.cdsMotivo do
  begin
    Delete;
    if ApplyUpdates(0) > 0 then
      raise Exception.Create('Erro ao Excluir Registro.');
  end;
end;



procedure TfrmVisaoMotivo.pNovo;
begin
  inherited;
  pAbrirTela;
end;

procedure TfrmVisaoMotivo.pRefresh;
var
  chv :Integer;
begin
  inherited;
  chv := -1;
  with DmMotivo.cdsMotivo do
  begin
    if Active then
      chv := FieldByName('IDMOTIVO').AsInteger;

    Close;
    Params[0].Value := fGetColigada;
    Open;
    if (chv > -1) then
      Locate('IDMOTIVO', chv, []);
  end;
  pRegistros;
end;

procedure TfrmVisaoMotivo.pSetaDireitos;
begin
  inherited;
  btnAdicionar.Enabled := frmprincipal.A070302.Enabled;
  btnEditar.Enabled := frmprincipal.A070303.Enabled;
  DmMotivo.DsMotivo.AutoEdit := frmprincipal.A070303.Enabled;
  btnExcluir.Enabled := frmprincipal.A070304.Enabled;
  panel1.Enabled := frmprincipal.A070305.Enabled;
end;

end.
