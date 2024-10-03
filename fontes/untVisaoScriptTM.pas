unit untVisaoScriptTM;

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
  TfrmVisaoScriptTM = class(TfrmBaseVisao)
    cxGrid1DBTableView1IDSCRIPTTM: TcxGridDBColumn;
    cxGrid1DBTableView1TITULO: TcxGridDBColumn;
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
  frmVisaoScriptTM: TfrmVisaoScriptTM;

implementation

{$R *.dfm}

uses udmScriptTM,untFuncoes, untCadScriptTM, untPrincipal;

procedure TfrmVisaoScriptTM.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  if frmCadScriptTM <> nil then
    frmCadScriptTM.Close;
  frmVisaoScriptTM := nil;
  DmScriptTM.Free;
end;


procedure TfrmVisaoScriptTM.FormCreate(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TdmScriptTM, dmScriptTM);
  cdsPad := DmScriptTM.cdsScriptTM;
  sqlPad := DmScriptTM.sqlScriptTM;
  Tabela := 'CRMScriptTM';
end;

procedure TfrmVisaoScriptTM.FormShow(Sender: TObject);
begin
  inherited;
  pRefresh;
  btnFiltrar.Visible := false;
end;


procedure TfrmVisaoScriptTM.pAbrirTela;
begin
  pAbreCadastro(TfrmCadScriptTM,frmCadScriptTM);
end;

procedure TfrmVisaoScriptTM.pEditar;
begin
  inherited;
  if (DmScriptTM.cdsScriptTM.RecNo <= 0) then
    Exit;

  pAbrirTela;
end;

procedure TfrmVisaoScriptTM.pExcluir;
begin
  inherited;
  with DmScriptTM.cdsScriptTM do
  begin
    Delete;
    if ApplyUpdates(0) > 0 then
      raise Exception.Create('Erro ao Excluir Registro.');
  end;
end;



procedure TfrmVisaoScriptTM.pNovo;
begin
  inherited;
  pAbrirTela;
end;

procedure TfrmVisaoScriptTM.pRefresh;
var
  chv :Integer;
begin
  inherited;
  chv := -1;
  with DmScriptTM.cdsScriptTM do
  begin
    if Active then
      chv := FieldByName('IDScriptTM').AsInteger;

    Close;
    Params[0].Value := fGetColigada;
    Open;
    if (chv > -1) then
      Locate('IDScriptTM', chv, []);
  end;
  pRegistros;
end;

procedure TfrmVisaoScriptTM.pSetaDireitos;
begin
  inherited;
  btnAdicionar.Enabled := frmprincipal.A070602.Enabled;
  btnEditar.Enabled := frmprincipal.A070603.Enabled;
  DmScriptTM.DsScriptTM.AutoEdit := frmprincipal.A070603.Enabled;
  btnExcluir.Enabled := frmprincipal.A070604.Enabled;
  panel1.Enabled := frmprincipal.A070605.Enabled;
end;
end.
