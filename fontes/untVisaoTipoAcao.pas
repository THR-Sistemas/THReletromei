unit untVisaoTipoAcao;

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
  TfrmVisaoTipoAcao = class(TfrmBaseVisao)
    cxGrid1DBTableView1IDTIPOACAO: TcxGridDBColumn;
    cxGrid1DBTableView1DESCRICAO: TcxGridDBColumn;
    cxGrid1DBTableView1IDSCRIPTTM: TcxGridDBColumn;
    cxGrid1DBTableView1SCRIPTTM: TcxGridDBColumn;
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
  frmVisaoTipoAcao: TfrmVisaoTipoAcao;

implementation

{$R *.dfm}

uses udmTipoAcao,untFuncoes, untCadTipoAcao, untPrincipal;

procedure TfrmVisaoTipoAcao.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  if frmCadTipoAcao <> nil then
    frmCadTipoAcao.Close;
  frmVisaoTipoAcao := nil;
  DmTipoAcao.Free;
end;


procedure TfrmVisaoTipoAcao.FormCreate(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TdmTipoAcao, dmTipoAcao);
  cdsPad := DmTipoAcao.cdsTipoAcao;
  sqlPad := DmTipoAcao.sqlTipoAcao;
  Tabela := 'CRMTipoAcao';
end;

procedure TfrmVisaoTipoAcao.FormShow(Sender: TObject);
begin
  inherited;
  pRefresh;
  btnFiltrar.Visible := false;
end;


procedure TfrmVisaoTipoAcao.pAbrirTela;
begin
  pAbreCadastro(TfrmCadTipoAcao,frmCadTipoAcao);
end;

procedure TfrmVisaoTipoAcao.pEditar;
begin
  inherited;
  if (DmTipoAcao.cdsTipoAcao.RecNo <= 0) then
    Exit;
  pAbrirTela;
end;

procedure TfrmVisaoTipoAcao.pExcluir;
begin
  inherited;
  with DmTipoAcao.cdsTipoAcao do
  begin
    Delete;
    if ApplyUpdates(0) > 0 then
      raise Exception.Create('Erro ao Excluir Registro.');
  end;
end;



procedure TfrmVisaoTipoAcao.pNovo;
begin
  inherited;
  pAbrirTela;
end;

procedure TfrmVisaoTipoAcao.pRefresh;
var
  chv :Integer;
begin
  inherited;
  chv := -1;
  with DmTipoAcao.cdsTipoAcao do
  begin
    if Active then
      chv := FieldByName('IDTipoAcao').AsInteger;

    Close;
    Params[0].Value := fGetColigada;
    Open;
    if (chv > -1) then
      Locate('IDTipoAcao', chv, []);
  end;
  pRegistros;
end;

procedure TfrmVisaoTipoAcao.pSetaDireitos;
begin
  inherited;
  btnAdicionar.Enabled := frmprincipal.A070202.Enabled;
  btnEditar.Enabled := frmprincipal.A070203.Enabled;
  DmTipoAcao.DsTipoAcao.AutoEdit := frmprincipal.A070203.Enabled;
  btnExcluir.Enabled := frmprincipal.A070204.Enabled;
  panel1.Enabled := frmprincipal.A070205.Enabled;
end;

end.
