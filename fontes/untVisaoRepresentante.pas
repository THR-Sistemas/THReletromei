unit untVisaoRepresentante;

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
  TfrmVisaoRepresentante = class(TfrmBaseVisao)
    cxGrid1DBTableView1IDREPRESENTANTE: TcxGridDBColumn;
    cxGrid1DBTableView1DESCRICAO: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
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
  frmVisaoRepresentante: TfrmVisaoRepresentante;

implementation

{$R *.dfm}
uses udmRepresentante, untPrincipal,untCadRepresentante,untFuncoes;

procedure TfrmVisaoRepresentante.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  if frmCadRepresentante <> nil then
    frmCadRepresentante.Close;
  frmVisaoRepresentante := nil;
  DmRepresentante.Free;
end;


procedure TfrmVisaoRepresentante.FormCreate(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TdmRepresentante, dmRepresentante);
  cdsPad := DmRepresentante.cdsRepresentante;
  sqlPad := DmRepresentante.sqlRepresentante;
  Tabela := 'CRMRepresentante';
end;

procedure TfrmVisaoRepresentante.FormShow(Sender: TObject);
begin
  inherited;
  pRefresh;
  btnFiltrar.Visible := false;
end;


procedure TfrmVisaoRepresentante.pAbrirTela;
begin
   pAbreCadastro(TfrmCadRepresentante,frmCadRepresentante);
end;

procedure TfrmVisaoRepresentante.pEditar;
begin
  inherited;
  if (DmRepresentante.cdsRepresentante.RecNo <= 0) then
    Exit;

  pAbrirTela;
end;

procedure TfrmVisaoRepresentante.pExcluir;
begin
  inherited;
  with DmRepresentante.cdsRepresentante do
  begin
    Delete;
    if ApplyUpdates(0) > 0 then
      raise Exception.Create('Erro ao Excluir Registro.');
  end;
end;



procedure TfrmVisaoRepresentante.pNovo;
begin
  inherited;
  pAbrirTela;
end;

procedure TfrmVisaoRepresentante.pRefresh;
var
  chv :Integer;
begin
  inherited;
  chv := -1;
  with DmRepresentante.cdsRepresentante do
  begin
    if Active then
      chv := FieldByName('IDRepresentante').AsInteger;

    Close;
    Params[0].Value := fGetColigada;
    Open;
    if (chv > -1) then
      Locate('IDRepresentante', chv, []);
  end;
  pRegistros;
end;

procedure TfrmVisaoRepresentante.pSetaDireitos;
begin
  inherited;
  btnAdicionar.Enabled := frmprincipal.A070402.Enabled;
  btnEditar.Enabled := frmprincipal.A070403.Enabled;
  DmRepresentante.DsRepresentante.AutoEdit := frmprincipal.A070403.Enabled;
  btnExcluir.Enabled := frmprincipal.A070404.Enabled;
  panel1.Enabled := frmprincipal.A070405.Enabled;
end;

end.
