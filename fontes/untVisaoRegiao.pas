unit untVisaoRegiao;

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
  JvExControls, JvXPCore, JvXPButtons, JvLabel, Vcl.ExtCtrls;

type
  TfrmVisaoRegiao = class(TfrmBaseVisao)
    cxGrid1DBTableView1CODREGIAO: TcxGridDBColumn;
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
  frmVisaoRegiao: TfrmVisaoRegiao;

implementation

{$R *.dfm}

uses untCadRegiao, udmRegiao, untFuncoes, untPrincipal;

procedure TfrmVisaoRegiao.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  if frmCadRegiao <> nil then
    frmCadRegiao.Close;

  frmVisaoRegiao := nil;
  FreeAndNil(dmRegiao);
end;

procedure TfrmVisaoRegiao.FormCreate(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TdmRegiao, dmRegiao);
  cdsPad := dmRegiao.cdsRegiao;
  sqlPad := dmRegiao.sqlRegiao;
  Tabela := 'CRMREGIAO';
end;

procedure TfrmVisaoRegiao.FormShow(Sender: TObject);
begin
  inherited;
  pRefresh;
end;



procedure TfrmVisaoRegiao.pAbrirTela;
begin
  if frmCadRegiao <> nil then
    frmCadRegiao.Show
  else
  begin
    Application.CreateForm(TfrmCadRegiao, frmCadRegiao);
    frmCadRegiao.Show;
  end;
end;

procedure TfrmVisaoRegiao.pEditar;
begin
  inherited;
  if (dmRegiao.cdsRegiao.RecNo <= 0) then
    Exit;

  pAbrirTela;

  if dmRegiao.cdsRegiao.State <> dsBrowse then
    frmCadRegiao.btnCancelarClick(self);
end;

procedure TfrmVisaoRegiao.pExcluir;
var
  txt :string;
begin
  inherited;
  with dmRegiao do
  begin
    Try
      txt := ' DELETE FROM CRMMUNICIPIOREGIAO ' +
             '  WHERE IDREGIAO = ' + IntToStr(cdsRegiaoIDRegiao.AsInteger);
      pExec(txt);

      with dmRegiao.cdsRegiao do
      begin
        Delete;
        if ApplyUpdates(0) > 0 then
          raise Exception.Create('Erro ao Excluir Registro.');
      end;

      btnAtualizarClick(Nil);
    Except
    End;

  end;
end;

procedure TfrmVisaoRegiao.pNovo;
begin
  inherited;
  pAbrirTela;
end;

procedure TfrmVisaoRegiao.pRefresh;
var
  chv: integer;
begin
  inherited;

  chv := -1;

  with dmRegiao do
  begin
    if Active then
      chv := cdsRegiao.FieldByName('IDREGIAO').AsInteger;

    cdsRegiao.Close;
    cdsRegiao.Open;

    if (chv > 0) then
      cdsRegiao.Locate('IDREGIAO', chv, []);
  end;

  pRegistros;
end;

procedure TfrmVisaoRegiao.pSetaDireitos;
begin
  inherited;
  btnAdicionar.Enabled := frmPrincipal.A061401.Enabled;
  btnEditar.Enabled := frmPrincipal.A061403.Enabled;
  dmRegiao.dtsRegiao.AutoEdit := frmPrincipal.A061403.Enabled;
  btnExcluir.Enabled := frmPrincipal.A061404.Enabled;
  btnAtualizar.Enabled := frmPrincipal.A061405.Enabled;
  Panel1.Enabled := frmPrincipal.A061406.Enabled;
end;

end.
