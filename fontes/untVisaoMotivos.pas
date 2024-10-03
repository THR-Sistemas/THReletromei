unit untVisaoMotivos;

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
  TfrmVisaoMotivos = class(TfrmBaseVisao)
    cxGrid1DBTableView1CODCOLIGADA: TcxGridDBColumn;
    cxGrid1DBTableView1IDMOTIVO: TcxGridDBColumn;
    cxGrid1DBTableView1DESCRICAO: TcxGridDBColumn;
    cxGrid1DBTableView1TIPO: TcxGridDBColumn;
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
  frmVisaoMotivos: TfrmVisaoMotivos;

implementation

{$R *.dfm}

uses untCadMotivos, udmMotivos, untFuncoes, untPrincipal;

procedure TfrmVisaoMotivos.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  if frmCadMotivos <> nil then
    frmCadMotivos.Close;

  frmVisaoMotivos := nil;
  FreeAndNil(dmMotivos);
end;

procedure TfrmVisaoMotivos.FormCreate(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TdmMotivos, dmMotivos);
  cdsPad := dmMotivos.cdsMotivos;
  sqlPad := dmMotivos.sqlMotivos;
  Tabela := 'CRMMOTIVOS';
end;

procedure TfrmVisaoMotivos.FormShow(Sender: TObject);
begin
  inherited;
  pRefresh;
end;

procedure TfrmVisaoMotivos.pAbrirTela;
begin
  if frmCadMotivos <> nil then
    frmCadMotivos.Show
  else
  begin
    Application.CreateForm(TfrmCadMotivos, frmCadMotivos);
    frmCadMotivos.Show;
  end;
end;

procedure TfrmVisaoMotivos.pEditar;
begin
  inherited;
  if (dmMotivos.cdsMotivos.RecNo <= 0) then
    Exit;

  pAbrirTela;

  if dmMotivos.cdsMotivos.State <> dsBrowse then
    frmCadMotivos.btnCancelarClick(self);
end;

procedure TfrmVisaoMotivos.pExcluir;
var
  txt :string;
begin
  inherited;
  with dmMotivos do
  begin
    Try
      txt := ' DELETE FROM CRMMOTIVOS ' +
             '  WHERE ((CODCOLIGADA = ' + inttostr(fGetColigada)+') OR (CODCOLIGADA = 0)) '+
             '    AND IDMOTIVO = ' + IntToStr(cdsMotivosIDMOTIVO.AsInteger);
      pExec(txt);

      btnAtualizarClick(Nil);
    Except
    End;

  end;
end;

procedure TfrmVisaoMotivos.pNovo;
begin
  inherited;
  pAbrirTela;
end;

procedure TfrmVisaoMotivos.pRefresh;
var
  chv: integer;
begin
  inherited;

  chv := -1;

  with dmMotivos do
  begin
    if Active then
      chv := cdsMotivos.FieldByName('IDMOTIVO').AsInteger;

    cdsMotivos.Close;
    cdsMotivos.Params.ParamByName('PCOLIGADA').AsInteger := fGetColigada;
    cdsMotivos.Open;

    if (chv > 0) then
      cdsMotivos.Locate('IDMOTIVO', chv, []);
  end;

  pRegistros;
end;

procedure TfrmVisaoMotivos.pSetaDireitos;
begin
  inherited;
  btnAdicionar.Enabled := frmPrincipal.A060901.Enabled;
  btnEditar.Enabled := frmPrincipal.A060903.Enabled;
  dmMotivos.dtsMotivos.AutoEdit := frmPrincipal.A060903.Enabled;
  btnExcluir.Enabled := frmPrincipal.A060904.Enabled;
  btnAtualizar.Enabled := frmPrincipal.A060905.Enabled;
  Panel1.Enabled := frmPrincipal.A060906.Enabled;
end;

end.
