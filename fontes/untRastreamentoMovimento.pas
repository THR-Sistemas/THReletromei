unit untRastreamentoMovimento;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, untBase, Vcl.ComCtrls, cxGraphics,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles, dxSkinsCore,
  dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit,
  cxNavigator, Data.DB, cxDBData, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid,
  Vcl.ExtCtrls, dxGDIPlusClasses, JvExControls, JvXPCore, JvXPButtons,SQLExpr,
  dxSkinMetropolis, dxSkinMetropolisDark, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light;

type
  TfrmRastreamentoMovimento = class(TfrmBase)
    Panel1: TPanel;
    cxGrid1: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridDBTableView1TIPO: TcxGridDBColumn;
    cxGridDBTableView1MOV: TcxGridDBColumn;
    cxGridDBTableView1PEDIDO: TcxGridDBColumn;
    cxGridDBTableView1DATAEMISSAO: TcxGridDBColumn;
    cxGridDBTableView1CRIACAO: TcxGridDBColumn;
    cxGridDBTableView1VALORLIQUIDO: TcxGridDBColumn;
    cxGridLevel1: TcxGridLevel;
    btnSair: TJvXPButton;
    procedure btnSairClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    RestricaoColunas: Boolean;
  end;

var
  frmRastreamentoMovimento: TfrmRastreamentoMovimento;

implementation

{$R *.dfm}

uses udmPedido,untFuncoes;

procedure TfrmRastreamentoMovimento.btnSairClick(Sender: TObject);
begin
  inherited;
  Close;
end;

procedure TfrmRastreamentoMovimento.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  dmPedido.cdsRastrear.Close;
  frmRastreamentoMovimento := nil;
end;

procedure TfrmRastreamentoMovimento.FormShow(Sender: TObject);
var
  qAux :TSQLQuery;
  idmov :Integer;
begin
  inherited;

  CriaQuery(qAux);


  with dmPedido do
  begin
    qAux.SQL.Text := ' SELECT IDMOV FROM CRMMOVIMENTO WHERE NUMEROMOV = ' + QuotedStr(cdsPedidoNUMEROMOV.AsString) +
                     ' AND INTEGRADO = ''S''  AND CODCOLIGADA = ' + cdsPedidoCODCOLIGADA.AsString +
                     ' AND STATUS = ''Expedição'' ';

    qAux.Open;

    if qAux.IsEmpty then
      idmov := cdsPedidoIDMOV.AsInteger
    else
      idmov := qAux.Fields[0].AsInteger;

    cdsRastrear.Close;
    cdsRastrear.Params.ParamByName('pIDMOV').AsInteger := idmov;
    cdsRastrear.Params.ParamByName('pCodColigada').AsInteger := cdsPedidoCODCOLIGADA.AsInteger;
    cdsRastrear.Open;
    FreeAndNil(qAux);
  end;

  cxGridDBTableView1VALORLIQUIDO.Visible := not RestricaoColunas;
end;

end.
