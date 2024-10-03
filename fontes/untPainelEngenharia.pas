unit untPainelEngenharia;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, untBase, Vcl.ComCtrls, cxGraphics,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles, dxSkinsCore,
  dxSkinBlack, dxSkinOffice2013White, dxSkinTheAsphaltWorld, dxSkinscxPCPainter,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator, Data.DB,
  cxDBData, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid, Vcl.ExtCtrls,
  dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinPumpkin, dxSkinSeven,
  dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver,
  dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinXmas2008Blue, cxContainer, dxCore, cxDateUtils, dxGDIPlusClasses,
  JvExControls, JvXPCore, JvXPButtons, cxDropDownEdit, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox, cxCalendar, cxTextEdit, cxMaskEdit,
  cxSpinEdit, cxTimeEdit, Vcl.StdCtrls, VclTee.TeeGDIPlus, VCLTee.TeEngine,
  VCLTee.Series, VCLTee.TeeProcs, VCLTee.Chart, VCLTee.DBChart, Vcl.DBCtrls,
  VCLTee.GanttCh;

type
  TfrmPainelEngenharia = class(TfrmBase)
    Panel1: TPanel;
    Panel2: TPanel;
    Panel3: TPanel;
    Panel4: TPanel;
    Panel5: TPanel;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1DBTableView1DATAENTREGA: TcxGridDBColumn;
    cxGrid1DBTableView1NOMEFANTASIA: TcxGridDBColumn;
    cxGrid1DBTableView1NUMEROMOV: TcxGridDBColumn;
    cxGrid1DBTableView1CODUSUPROJETISTA: TcxGridDBColumn;
    cxGrid1DBTableView1INICIOPROJETO: TcxGridDBColumn;
    cxGrid1DBTableView1FIMPROJETO: TcxGridDBColumn;
    cxGrid1DBTableView1TEMPOPROJETO: TcxGridDBColumn;
    cxGrid1Level1: TcxGridLevel;
    cxGrid2: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridLevel1: TcxGridLevel;
    pnlTitulo: TPanel;
    cxGridDBTableView1STATUS: TcxGridDBColumn;
    cxGridDBTableView1DATA: TcxGridDBColumn;
    cxGridDBTableView1USUARIO: TcxGridDBColumn;
    Panel6: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    timeinicioprojeto: TcxTimeEdit;
    dtinicioprojeto: TcxDateEdit;
    dtfimprojeto: TcxDateEdit;
    timefimprojeto: TcxTimeEdit;
    lblProjetista: TLabel;
    cbProjetista: TcxLookupComboBox;
    cbStatus: TcxComboBox;
    Label3: TLabel;
    btnAtualizar: TJvXPButton;
    dbGrafico: TDBChart;
    Series1: THorizBarSeries;
    Panel7: TPanel;
    DBMemo1: TDBMemo;
    Series2: TGanttSeries;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnAtualizarClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmPainelEngenharia: TfrmPainelEngenharia;

implementation

{$R *.dfm}

uses udmPainelEngenharia;

procedure TfrmPainelEngenharia.btnAtualizarClick(Sender: TObject);
var
  sSQLWhere :String;
begin
  inherited;
  With dmPainelEngenharia do
  begin
    cdsMov.Close;

    if dtinicioprojeto.Date > 0 then
      sSQLWhere :=  ' AND INICIOPROJETO >= ' + QuotedStr( FormatDateTime('YYYY-MM-DD HH:mm:ss',dtinicioprojeto.Date + timeinicioprojeto.Time));

    if dtfimprojeto.Date > 0 then
      sSQLWhere := sSQLWhere + ' AND FIMPROJETO <= ' + QuotedStr(FormatDateTime('YYYY-MM-DD HH:mm:ss',dtfimprojeto.Date + timefimprojeto.Time));

    if (cbProjetista.Text <> '') then
      sSQLWhere := sSQLWhere + ' AND CODUSUPROJETISTA = ' + QuotedStr(cbProjetista.Text);

    if (cbStatus.Text <> '') then
      sSQLWhere := sSQLWhere + ' AND STATUSENG = ' + QuotedStr(cbStatus.Text)
    else
      sSQLWhere := sSQLWhere + ' AND STATUSENG <> ''Concluído'' ';

    sqlMov.CommandText := dmPainelEngenharia.sSQLMov + sSQLWhere;
    cdsMov.Open;


  end;
end;

procedure TfrmPainelEngenharia.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  FreeAndNil(dmPainelEngenharia);
  frmPainelEngenharia := nil;
end;

procedure TfrmPainelEngenharia.FormCreate(Sender: TObject);
begin
  inherited;
  if dmPainelEngenharia = nil then
    Application.CreateForm(TdmPainelEngenharia,dmPainelEngenharia);

   dbGrafico.BottomAxis.SetMinMax(date,date + 29);

end;

end.
