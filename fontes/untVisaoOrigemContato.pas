unit untVisaoOrigemContato;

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
  TfrmVisaoOrigemContato = class(TfrmBaseVisao)
    cxGrid1DBTableView1IDORIGEMCONTATO: TcxGridDBColumn;
    cxGrid1DBTableView1DESCRICAO: TcxGridDBColumn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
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
  frmVisaoOrigemContato: TfrmVisaoOrigemContato;

implementation

{$R *.dfm}

uses udmOrigemContato,untFuncoes, untCadOrigemContato, untPrincipal;

procedure TfrmVisaoOrigemContato.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  if frmCadOrigemContato <> nil then
    frmCadOrigemContato.Close;
  frmVisaoOrigemContato := nil;
  DmOrigemContato.Free;
end;


procedure TfrmVisaoOrigemContato.FormCreate(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TdmOrigemContato, dmOrigemContato);
  cdsPad := DmOrigemContato.cdsOrigemContato;
  sqlPad := DmOrigemContato.sqlOrigemContato;
  Tabela := 'CRMOrigemContato';
end;

procedure TfrmVisaoOrigemContato.FormShow(Sender: TObject);
begin
  inherited;
  pRefresh;
  btnFiltrar.Visible := false;
end;


procedure TfrmVisaoOrigemContato.pAbrirTela;
begin
  pAbreCadastro(TfrmCadOrigemContato,frmCadOrigemContato);
end;

procedure TfrmVisaoOrigemContato.pEditar;
begin
  inherited;
  if (DmOrigemContato.cdsOrigemContato.RecNo <= 0) then
    Exit;
  pAbrirTela;
end;

procedure TfrmVisaoOrigemContato.pExcluir;
begin
  inherited;
  with DmOrigemContato.cdsOrigemContato do
  begin
    Delete;
    if ApplyUpdates(0) > 0 then
      raise Exception.Create('Erro ao Excluir Registro.');
  end;
end;



procedure TfrmVisaoOrigemContato.pNovo;
begin
  inherited;
  pAbrirTela;
end;

procedure TfrmVisaoOrigemContato.pRefresh;
var
  chv :Integer;
begin
  inherited;
  chv := -1;
  with DmOrigemContato.cdsOrigemContato do
  begin
    if Active then
      chv := FieldByName('IDOrigemContato').AsInteger;

    Close;
    Params[0].Value := fGetColigada;
    Open;
    if (chv > -1) then
      Locate('IDOrigemContato', chv, []);
  end;
  pRegistros;
end;

procedure TfrmVisaoOrigemContato.pSetaDireitos;
begin
  inherited;
  btnAdicionar.Enabled := frmprincipal.A070502.Enabled;
  btnEditar.Enabled := frmprincipal.A070503.Enabled;
  DmOrigemContato.DsOrigemContato.AutoEdit := frmprincipal.A070503.Enabled;
  btnExcluir.Enabled := frmprincipal.A070504.Enabled;
  panel1.Enabled := frmprincipal.A070505.Enabled;
end;

end.
