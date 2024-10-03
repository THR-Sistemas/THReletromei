unit untVisaoFichaTecnica;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, untBaseVisao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, dxSkinsCore, dxSkinBlack,
  dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxSkinOffice2013White, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinXmas2008Blue, dxSkinscxPCPainter, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData, Vcl.StdCtrls,
  cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, Vcl.ComCtrls, dxGDIPlusClasses,
  JvExControls, JvXPCore, JvXPButtons, JvLabel, Vcl.ExtCtrls, cxImageComboBox;

type
  TfrmVisaoFichaTecnica = class(TfrmBaseVisao)
    cxGrid1DBTableView1DESCRICAO: TcxGridDBColumn;
    cxGrid1DBTableView1ACABAMENTO: TcxGridDBColumn;
    cxGrid1DBTableView1CHAPA: TcxGridDBColumn;
    cxGrid1DBTableView1DESENHO: TcxGridDBColumn;
    cxGrid1DBTableView1DIMENSAO: TcxGridDBColumn;
    cxGrid1DBTableView1PERMITEMULTIPLO: TcxGridDBColumn;
    cxGrid1DBTableView1UTILIZAITEMEXTRA: TcxGridDBColumn;
    cxGrid1DBTableView1ESTOQUE: TcxGridDBColumn;
    CheckBox1: TCheckBox;
    pnlItem: TPanel;
    Panel4: TPanel;
    JvLabel3: TJvLabel;
    JvXPButton2: TJvXPButton;
    JvXPButton3: TJvXPButton;
    JvXPButton4: TJvXPButton;
    JvXPButton5: TJvXPButton;
    Panel5: TPanel;
    Panel6: TPanel;
    cxGrid2: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridLevel1: TcxGridLevel;
    cxGridDBTableView1Column1: TcxGridDBColumn;
    cxGridDBTableView1Column2: TcxGridDBColumn;
    btIntegrar: TJvXPButton;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure CheckBox1Click(Sender: TObject);
    procedure btIntegrarClick(Sender: TObject);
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
  frmVisaoFichaTecnica: TfrmVisaoFichaTecnica;

implementation

{$R *.dfm}

uses untCadFichaTecnica, untCadFichaTecnicaLote, udmFichaTecnica, udmFichaTecnicaLote, untFuncoes, untPrincipal,
  udmPrincipal;

procedure TfrmVisaoFichaTecnica.btIntegrarClick(Sender: TObject);
begin
  Application.CreateForm(TfrmCadFichaTecnicaLote, frmCadFichaTecnicaLote);
  frmCadFichaTecnicaLote.ShowModal;
end;

procedure TfrmVisaoFichaTecnica.CheckBox1Click(Sender: TObject);
begin
  inherited;

  pnlItem.Visible := CheckBox1.Checked;
end;

procedure TfrmVisaoFichaTecnica.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  if frmCadFichaTecnica <> nil then
    frmCadFichaTecnica.Close;

  frmVisaoFichaTecnica := nil;
  FreeAndNil(dmFichaTecnica);
  FreeAndNil(dmFichaTecnicaLote);
end;

procedure TfrmVisaoFichaTecnica.FormCreate(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TdmFichaTecnica, dmFichaTecnica);
  Application.CreateForm(TdmFichaTecnicaLote, dmFichaTecnicaLote);
  cdsPad := dmFichaTecnica.cdsFicha;
  sqlPad := dmFichaTecnica.sqlFicha;
  Tabela := 'CRMFICHATECNICA';
end;

procedure TfrmVisaoFichaTecnica.FormShow(Sender: TObject);
begin
  inherited;

  btIntegrar.Enabled := frmPrincipal.A061307.Enabled;

  pRefresh;
end;


procedure TfrmVisaoFichaTecnica.pAbrirTela;
begin
  if frmCadFichaTecnica <> nil then
    frmCadFichaTecnica.Show
  else
  begin
    Application.CreateForm(TfrmCadFichaTecnica, frmCadFichaTecnica);
    frmCadFichaTecnica.Show;
  end;
end;

procedure TfrmVisaoFichaTecnica.pEditar;
begin
  inherited;
  if (dmFichaTecnica.cdsFicha.RecNo <= 0) then
    Exit;

  pAbrirTela;

  if dmFichaTecnica.cdsFicha.State <> dsBrowse then
    frmCadFichaTecnica.btnCancelarClick(self);
end;

procedure TfrmVisaoFichaTecnica.pExcluir;
var
  txt :string;
begin
  inherited;
  with dmFichaTecnica do
  begin
    Try
      txt := ' DELETE FROM CRMFICHATECNICA ' +
             '  WHERE ((CODCOLIGADA = ' + inttostr(fGetColigada)+') OR (CODCOLIGADA = 0)) '+
             '    AND IDFICHATECNICA = ' + IntToStr(cdsFichaIDFICHATECNICA.AsInteger);
      pExec(txt);

      btnAtualizarClick(Nil);
    Except
    End;

  end;
end;

procedure TfrmVisaoFichaTecnica.pNovo;
begin
  inherited;
  pAbrirTela;
end;

procedure TfrmVisaoFichaTecnica.pRefresh;
var
  chv: integer;
begin
  dmFichaTecnica.cdsFicha.AfterScroll := Nil;

  inherited;

  chv := -1;

  with dmFichaTecnica do
  begin
    if Active then
      chv := cdsFicha.FieldByName('IDFICHATECNICA').AsInteger;

    cdsFicha.Close;
    cdsFicha.Params.ParamByName('PCOLIGADA').AsInteger := fGetColigada;
    cdsFicha.Open;

    if (chv > 0) then
      cdsFicha.Locate('IDFICHATECNICA', chv, []);
  end;

  with dmFichaTecnica do
  begin
    cdsFichaTecnicaLote.Close;
    sqlFichaTecnicaLote.Params[0].AsInteger := dmFichaTecnica.cdsFichaCODCOLIGADA.AsInteger;
    sqlFichaTecnicaLote.Params[1].AsInteger := dmFichaTecnica.cdsFichaCODCOLIGADA.AsInteger;
    sqlFichaTecnicaLote.Params[2].AsInteger := dmFichaTecnica.cdsFichaIDFICHATECNICA.AsInteger;
    cdsFichaTecnicaLote.Open;
  end;

  with dmFichaTecnicaLote do
  begin
    cdsFichaTecnicaLote.Close;
    sqlFichaTecnicaLote.Params[0].AsInteger := dmFichaTecnica.cdsFichaCODCOLIGADA.AsInteger;
    cdsFichaTecnicaLote.Open;

    cdsFichaTecnicaLote2.Close;
    sqlFichaTecnicaLote2.Params[0].AsInteger := dmFichaTecnica.cdsFichaCODCOLIGADA.AsInteger;
    sqlFichaTecnicaLote2.Params[1].AsInteger := dmFichaTecnica.cdsFichaCODCOLIGADA.AsInteger;
    sqlFichaTecnicaLote2.Params[2].AsInteger := dmFichaTecnica.cdsFichaIDFICHATECNICA.AsInteger;
    cdsFichaTecnicaLote2.Open;
  end;


  pRegistros;

  dmFichaTecnica.cdsFicha.AfterScroll := dmFichaTecnica.cdsFichaAfterScroll;
  dmFichaTecnica.cdsFichaAfterScroll(Nil);
end;

procedure TfrmVisaoFichaTecnica.pSetaDireitos;
begin
  inherited;
  btnAdicionar.Enabled := frmPrincipal.A061301.Enabled;
  btnEditar.Enabled := frmPrincipal.A061303.Enabled;
  dmFichaTecnica.dsFicha.AutoEdit := frmPrincipal.A061303.Enabled;
  btnExcluir.Enabled := frmPrincipal.A061304.Enabled;
  btnAtualizar.Enabled := frmPrincipal.A061305.Enabled;
  Panel1.Enabled := frmPrincipal.A061306.Enabled;
end;

end.
