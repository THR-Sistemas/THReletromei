unit untOutrosProdutos;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, untBase, Vcl.ComCtrls, cxGraphics,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit,
  dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  Vcl.StdCtrls, cxTextEdit, cxMaskEdit, cxDropDownEdit, dxGDIPlusClasses,
  JvExControls, JvXPCore, JvXPButtons, Vcl.ExtCtrls, cxStyles,
  dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxNavigator, Data.DB, cxDBData, cxGridLevel, cxClasses, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid,
  dxSkinMetropolis, dxSkinMetropolisDark, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, udmPedido;

type
  TfrmOutrosProdutos = class(TfrmBase)
    Panel1: TPanel;
    ePesquisaProd: TEdit;
    btnPesquisar: TJvXPButton;
    cbPesquisaProd: TcxComboBox;
    Panel2: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    JvXPButton1: TJvXPButton;
    btok: TJvXPButton;
    Label4: TLabel;
    cxGrid1: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridLevel1: TcxGridLevel;
    cxGridDBTableView1IDPRD: TcxGridDBColumn;
    cxGridDBTableView1CODCOLIGADA: TcxGridDBColumn;
    cxGridDBTableView1VALOR: TcxGridDBColumn;
    cxGridDBTableView1CODIGOPRD: TcxGridDBColumn;
    cxGridDBTableView1NUMNOFABRIC: TcxGridDBColumn;
    cxGridDBTableView1DESPRD: TcxGridDBColumn;
    cxGridDBTableView1NOMEFANTASIA: TcxGridDBColumn;
    cxGridDBTableView1CODIGOAUXILIAR: TcxGridDBColumn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure JvXPButton1Click(Sender: TObject);
    procedure btnPesquisarClick(Sender: TObject);
    procedure ePesquisaProdKeyPress(Sender: TObject; var Key: Char);
    procedure btokClick(Sender: TObject);
  private
    TipoItem: Integer;
    procedure InserirItem;
  public
    { Public declarations }
    constructor Create(Awner: TComponent; ATipoItem: Integer); reintroduce; overload;
  end;

var
  frmOutrosProdutos: TfrmOutrosProdutos;

implementation

{$R *.dfm}

uses udmOutrosProdutos, untFuncoes, udmPrincipal;

constructor TfrmOutrosProdutos.Create(Awner: TComponent; ATipoItem: Integer);
begin
  Inherited Create(Awner);
  TipoItem := ATipoItem;
end;

procedure TfrmOutrosProdutos.btnPesquisarClick(Sender: TObject);
var cmp :string;
begin
  inherited;

  case cbPesquisaProd.ItemIndex of
    0: cmp := 'NUMNOFABRIC'; //Fabricante
    1: cmp := 'CODIGOPRD';   //Código
    2: cmp := 'NOMEFANTASIA';//Nome fantasia
    3: cmp := 'DESCRICAO';   //Descrição
    4: cmp := 'CODIGOAUXILIAR';//codigo auxiliar
  end;

  with dmOutrosProdutos do
  begin
    cdsProduto.Close;
    if (ePesquisaProd.Text <> '') then
      sqlProduto.SQL[15] := 'AND (upper(' + cmp + ')) like upper(' + quotedStr(ePesquisaProd.Text + '%') + ' )'
    else
      sqlProduto.SQL[15] := '';

    cdsProduto.Params.ParamByName('CODCOLIGADA').AsInteger := fGetColigada;
    cdsProduto.Open;
  end;
end;

procedure TfrmOutrosProdutos.btokClick(Sender: TObject);
var
  txt: String;
  i, ARowIndex,idestrutura :integer;
  ARowInfo :TcxRowInfo;
begin
  inherited;
  if (cxGridDBTableView1.DataController.GetSelectedCount > 0) then
    InserirItem
  else
  begin
    Application.MessageBox( 'Aviso: Nenhum registro selecionado !','CRMi', MB_OK or MB_ICONQUESTION );
    exit;
  end;
end;

procedure TfrmOutrosProdutos.InserirItem;
var i, ARowIndex: Integer;
  ARowInfo: TcxRowInfo;
begin
  with cxGridDBTableView1.DataController do
  begin
    for i := 0 to Pred(GetSelectedCount) do
    begin
      ARowIndex := GetSelectedRowIndex(i);
      ARowInfo  := GetRowInfo(ARowIndex);

      case TipoItem of
        0: begin //padroes
          dmPedido.cdsCRMESTRUVENDAPRODUTOS.Append;
          dmPedido.cdsCRMESTRUVENDAPRODUTOSCODCOLPRD.AsInteger := fGetColigada;
          dmPedido.cdsCRMESTRUVENDAPRODUTOSIDPRD.AsInteger := Values[ARowInfo.RecordIndex, cxGridDBTableView1IDPRD.Index];
          dmPedido.cdsCRMESTRUVENDAPRODUTOSNOMEFANTASIA.AsString := Values[ARowInfo.RecordIndex, cxGridDBTableView1NOMEFANTASIA.Index];
          dmPedido.cdsCRMESTRUVENDAPRODUTOSVALOR.AsFloat := Values[ARowInfo.RecordIndex, cxGridDBTableView1VALOR.Index];
          dmPedido.cdsCRMESTRUVENDAPRODUTOSVALORORIGINAL.AsFloat := Values[ARowInfo.RecordIndex, cxGridDBTableView1VALOR.Index];
          dmPedido.cdsCRMESTRUVENDAPRODUTOSQTDE.AsFloat := 1;
          dmPedido.cdsCRMESTRUVENDAPRODUTOS.Post;
        end;
        1: begin //extras
          dmPedido.cdsExtra.Append;
          dmPedido.cdsExtraIDPRD.AsInteger := Values[ARowInfo.RecordIndex, cxGridDBTableView1IDPRD.Index];
          dmPedido.cdsExtradescricao.AsString := Values[ARowInfo.RecordIndex, cxGridDBTableView1NOMEFANTASIA.Index];
          dmPedido.cdsExtraVALOR.AsFloat := Values[ARowInfo.RecordIndex, cxGridDBTableView1VALOR.Index];
          dmPedido.cdsExtraVALORORIGINAL.AsFloat := Values[ARowInfo.RecordIndex, cxGridDBTableView1VALOR.Index];
          dmPedido.cdsExtraQTDE.AsFloat := 1;
          dmPedido.cdsExtra.Post;
        end;
        2: begin //barramentos
          dmPedido.cdsBarramentos.Append;
          dmPedido.cdsBarramentosDescricao.AsString := VarToStr(Values[ARowInfo.RecordIndex, cxGridDBTableView1nomefantasia.index]);
          dmPedido.cdsBarramentosValor.AsFloat := Values[ARowInfo.RecordIndex, cxGridDBTableView1valor.index];
          dmPedido.cdsBarramentosValorOriginal.AsFloat := Values[ARowInfo.RecordIndex, cxGridDBTableView1valor.index];
          dmPedido.cdsBarramentosqtde.AsInteger := 1;
          dmPedido.cdsBarramentos.Post;
        end;
      end;
    end;
  end;
end;

procedure TfrmOutrosProdutos.ePesquisaProdKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if key = #13 then
  begin
    btnPesquisarClick(sender);
    cxGridDBTableView1.Controller.FocusedRecord.Selected := true;
    cxGrid1.SetFocus;
  end;
end;

procedure TfrmOutrosProdutos.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  frmOutrosProdutos := nil;
  FreeAndNil(dmOutrosProdutos);
end;

procedure TfrmOutrosProdutos.FormCreate(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TdmOutrosProdutos, dmOutrosProdutos);
end;

procedure TfrmOutrosProdutos.JvXPButton1Click(Sender: TObject);
begin
  inherited;
  Close;
end;

end.
