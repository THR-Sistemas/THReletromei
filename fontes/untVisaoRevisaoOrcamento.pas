unit untVisaoRevisaoOrcamento;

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
  TfrmVisaoRevisaoOrcamento = class(TfrmBaseVisao)
    cxGrid1DBTableView1CODCOLIGADA: TcxGridDBColumn;
    cxGrid1DBTableView1IDREVISAOORCAMENTO: TcxGridDBColumn;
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
  frmVisaoRevisaoOrcamento: TfrmVisaoRevisaoOrcamento;

implementation

{$R *.dfm}

uses untCadRevisaoOrcamento, udmRevisaoOrcamento, untFuncoes, untPrincipal;

{ TfrmVisaoRevisaoOrcamento }

procedure TfrmVisaoRevisaoOrcamento.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  if frmCadRevisaoOrcamento <> nil then
    frmCadRevisaoOrcamento.Close;

  frmVisaoRevisaoOrcamento := nil;
  FreeAndNil(dmRevisaoOrcamento);
end;

procedure TfrmVisaoRevisaoOrcamento.FormCreate(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TdmRevisaoOrcamento, dmRevisaoOrcamento);
  cdsPad := dmRevisaoOrcamento.cdsRevisaoOrcamento;
  sqlPad := dmRevisaoOrcamento.sqlRevisaoOrcamento;
  Tabela := 'CRMREVISAOORCAMENTO';
end;

procedure TfrmVisaoRevisaoOrcamento.FormShow(Sender: TObject);
begin
  inherited;
  pRefresh;
end;

procedure TfrmVisaoRevisaoOrcamento.pAbrirTela;
begin
  if frmCadRevisaoOrcamento <> nil then
    frmCadRevisaoOrcamento.Show
  else
  begin
    Application.CreateForm(TfrmCadRevisaoOrcamento, frmCadRevisaoOrcamento);
    frmCadRevisaoOrcamento.Show;
  end;
end;

procedure TfrmVisaoRevisaoOrcamento.pEditar;
begin
  inherited;
  if (dmRevisaoOrcamento.cdsRevisaoOrcamento.RecNo <= 0) then
    Exit;

  pAbrirTela;

  if dmRevisaoOrcamento.cdsRevisaoOrcamento.State <> dsBrowse then
    frmCadRevisaoOrcamento.btnCancelarClick(self);
end;

procedure TfrmVisaoRevisaoOrcamento.pExcluir;
var
  txt :string;
begin
  inherited;
  with dmRevisaoOrcamento do
  begin
    Try
      txt := ' DELETE FROM CRMREVISAOORCAMENTO ' +
             '  WHERE ((CODCOLIGADA = ' + inttostr(fGetColigada)+') OR (CODCOLIGADA = 0)) '+
             '    AND IDREVISAOORCAMENTO = ' + IntToStr(cdsRevisaoOrcamentoIDREVISAOORCAMENTO.AsInteger);
      pExec(txt);

      btnAtualizarClick(Nil);
    Except
    End;
  end;
end;

procedure TfrmVisaoRevisaoOrcamento.pNovo;
begin
  inherited;
  pAbrirTela;
end;

procedure TfrmVisaoRevisaoOrcamento.pRefresh;
var
  chv : integer;
begin
  inherited;

  chv := -1;

  with dmRevisaoOrcamento do
  begin
    if Active then
      chv := cdsRevisaoOrcamento.FieldByName('IDREVISAOORCAMENTO').AsInteger;

    cdsRevisaoOrcamento.Close;
    cdsRevisaoOrcamento.Params.ParamByName('PCOLIGADA').AsInteger := fGetColigada;
    cdsRevisaoOrcamento.Open;

    if (chv > -1) then
      cdsRevisaoOrcamento.Locate('IDREVISAOORCAMENTO', chv, []);
  end;

  pRegistros;
end;

procedure TfrmVisaoRevisaoOrcamento.pSetaDireitos;
begin
  inherited;
  btnAdicionar.Enabled := frmPrincipal.A060301.Enabled;
  btnEditar.Enabled := frmPrincipal.A060303.Enabled;
  dmRevisaoOrcamento.dtsRevisaoOrcamento.AutoEdit := frmPrincipal.A060303.Enabled;
  btnExcluir.Enabled := frmPrincipal.A060304.Enabled;
  btnAtualizar.Enabled := frmPrincipal.A060305.Enabled;
  Panel1.Enabled := frmPrincipal.A060306.Enabled;
end;

end.
