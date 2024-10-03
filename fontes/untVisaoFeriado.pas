unit untVisaoFeriado;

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
  JvExControls, JvXPCore, JvXPButtons, JvLabel, Vcl.ExtCtrls, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light;

type
  TfrmVisaoFeriado = class(TfrmBaseVisao)
    cxGrid1DBTableView1CODCOLIGADA: TcxGridDBColumn;
    cxGrid1DBTableView1IDTIPOPEDIDO: TcxGridDBColumn;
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
  frmVisaoFeriado: TfrmVisaoFeriado;

implementation

{$R *.dfm}

uses untCadFeriado, udmFeriado, untFuncoes, untPrincipal;

{ TfrmVisaoFeriado }

procedure TfrmVisaoFeriado.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  if frmCadFeriado <> nil then
    frmCadFeriado.Close;

  frmVisaoFeriado := nil;
  FreeAndNil(dmFeriado);
end;

procedure TfrmVisaoFeriado.FormCreate(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TdmFeriado, dmFeriado);
  cdsPad := dmFeriado.cdsFeriado;
  sqlPad := dmFeriado.sqlFeriado;
  Tabela := 'CRMFERIADO';
end;

procedure TfrmVisaoFeriado.FormShow(Sender: TObject);
begin
  inherited;
  pRefresh;
end;

procedure TfrmVisaoFeriado.pAbrirTela;
begin
  if frmCadFeriado <> nil then
    frmCadFeriado.Show
  else
  begin
    Application.CreateForm(TfrmCadFeriado, frmCadFeriado);
    frmCadFeriado.Show;
  end;
end;

procedure TfrmVisaoFeriado.pEditar;
begin
  inherited;
  if (dmFeriado.cdsFeriado.RecNo <= 0) then
    Exit;

  pAbrirTela;

  if dmFeriado.cdsFeriado.State <> dsBrowse then
    frmCadFeriado.btnCancelarClick(self);
end;

procedure TfrmVisaoFeriado.pExcluir;
var
  txt :string;
begin
  inherited;
  with dmFeriado do
  begin
    Try
      txt := ' DELETE FROM CRMFERIADO ' +
             '  WHERE ((CODCOLIGADA = ' + inttostr(fGetColigada)+') OR (CODCOLIGADA = 0)) '+
             '    AND DATA = ' + QuotedStr(FormatDateTime('YYYY-MM-DD', cdsFeriadoDATA.AsDateTime));
      pExec(txt);

      btnAtualizarClick(Nil);
    Except
    End;

  end;
end;

procedure TfrmVisaoFeriado.pNovo;
begin
  inherited;
  pAbrirTela;
end;

procedure TfrmVisaoFeriado.pRefresh;
var
  chv: String;
begin
  inherited;

  chv := '-1';

  with dmFeriado do
  begin
    if Active then
      chv := cdsFeriado.FieldByName('DATA').AsString;

    cdsFeriado.Close;
    cdsFeriado.Params.ParamByName('PCOLIGADA').AsInteger := fGetColigada;
    cdsFeriado.Open;

    if (chv <> '') then
      cdsFeriado.Locate('DATA', chv, []);
  end;

  pRegistros;
end;

procedure TfrmVisaoFeriado.pSetaDireitos;
begin
  inherited;
  btnAdicionar.Enabled := frmPrincipal.A061701.Enabled;
  btnEditar.Enabled := frmPrincipal.A061703.Enabled;
  dmFeriado.dsFeriado.AutoEdit := frmPrincipal.A061703.Enabled;
  btnExcluir.Enabled := frmPrincipal.A061704.Enabled;
  btnAtualizar.Enabled := frmPrincipal.A061705.Enabled;
  Panel1.Enabled := frmPrincipal.A061706.Enabled;
end;

end.
