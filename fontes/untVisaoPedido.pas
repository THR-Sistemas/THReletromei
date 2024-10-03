unit untVisaoPedido;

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
  JvExControls, JvXPCore, JvXPButtons, JvLabel, Vcl.ExtCtrls, Vcl.ImgList,
  cxImageComboBox, cxContainer, cxTextEdit, cxMaskEdit, cxDropDownEdit,
  Vcl.Mask, JvExMask, JvToolEdit, Vcl.Menus, JvDialogs, JvComponentBase,
  JvDBGridExport, Winapi.ActiveX, Winapi.ShlObj, System.Win.ComObj, Vcl.FileCtrl,
  Vcl.Buttons,StrUtils, dxSkinMetropolis, dxSkinMetropolisDark,
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, System.ImageList, frxClass, frxExportPDF,
  Data.FMTBcd, Data.SqlExpr;

type
  TfrmVisaoPedido = class(TfrmBaseVisao)
    cxGrid1DBTableView1CODCOLIGADA: TcxGridDBColumn;
    cxGrid1DBTableView1IDMOV: TcxGridDBColumn;
    cxGrid1DBTableView1STATUS: TcxGridDBColumn;
    cxGrid1DBTableView1IDTIPOPEDIDO: TcxGridDBColumn;
    cxGrid1DBTableView1DATAEMISSAO: TcxGridDBColumn;
    cxGrid1DBTableView1DATAENTREGA: TcxGridDBColumn;
    cxGrid1DBTableView1PRAZOENTREGA: TcxGridDBColumn;
    cxGrid1DBTableView1CODFILIAL: TcxGridDBColumn;
    cxGrid1DBTableView1CODCFO: TcxGridDBColumn;
    cxGrid1DBTableView1CODCOLCFO: TcxGridDBColumn;
    cxGrid1DBTableView1CODLOC: TcxGridDBColumn;
    cxGrid1DBTableView1IDNAT: TcxGridDBColumn;
    cxGrid1DBTableView1CODCPG: TcxGridDBColumn;
    cxGrid1DBTableView1NUMPEDIDO: TcxGridDBColumn;
    cxGrid1DBTableView1CODRPR: TcxGridDBColumn;
    cxGrid1DBTableView1IDREVISAOORCAMENTO: TcxGridDBColumn;
    cxGrid1DBTableView1CONTATOORCAMENTO: TcxGridDBColumn;
    cxGrid1DBTableView1TIPOFRETE: TcxGridDBColumn;
    cxGrid1DBTableView1CODTRA: TcxGridDBColumn;
    cxGrid1DBTableView1HISTORICO: TcxGridDBColumn;
    cxGrid1DBTableView1USUARIOCRIACAO: TcxGridDBColumn;
    cxGrid1DBTableView1DATACRIACAO: TcxGridDBColumn;
    cxGrid1DBTableView1USUARIOALTERACAO: TcxGridDBColumn;
    cxGrid1DBTableView1DATAALTERACAO: TcxGridDBColumn;
    cxGrid1DBTableView1VALORBRUTO: TcxGridDBColumn;
    cxGrid1DBTableView1VALORLIQUIDO: TcxGridDBColumn;
    cxGrid1DBTableView1VALORIPI: TcxGridDBColumn;
    cxGrid1DBTableView1VALORST: TcxGridDBColumn;
    cxGrid1DBTableView1COMISSAO: TcxGridDBColumn;
    cxGrid1DBTableView1INTEGRADO: TcxGridDBColumn;
    cxGrid1DBTableView1IDMOTIVO: TcxGridDBColumn;
    cxGrid1DBTableView1CODTMV: TcxGridDBColumn;
    cxGrid1DBTableView1SERIE: TcxGridDBColumn;
    cxGrid1DBTableView1STATUSORIGINAL: TcxGridDBColumn;
    cxGrid1DBTableView1MOTIVOBLOQUEIO: TcxGridDBColumn;
    cxGrid1DBTableView1MOTIVODESBLOQUEIO: TcxGridDBColumn;
    cxGrid1DBTableView1USUARIODESBLOQUEIO: TcxGridDBColumn;
    cxGrid1DBTableView1DATADESBLOQUEIO: TcxGridDBColumn;
    cxGrid1DBTableView1USUARIOBLOQUEIO: TcxGridDBColumn;
    cxGrid1DBTableView1DATABLOQUEIO: TcxGridDBColumn;
    cxGrid1DBTableView1USUARIOINTEGRACAO: TcxGridDBColumn;
    cxGrid1DBTableView1DATAINTEGRACAO: TcxGridDBColumn;
    cxGrid1DBTableView1IDMOVGERADO: TcxGridDBColumn;
    cxGrid1DBTableView1NORDEMGERADO: TcxGridDBColumn;
    cxGrid1DBTableView1USUARIOESTORNO: TcxGridDBColumn;
    cxGrid1DBTableView1DATAESTORNO: TcxGridDBColumn;
    cxGrid1DBTableView1OBS: TcxGridDBColumn;
    cxGrid1DBTableView1DESCONTO: TcxGridDBColumn;
    cxGrid1DBTableView1comentario: TcxGridDBColumn;
    cxGrid1DBTableView1IDFOLLOWUP: TcxGridDBColumn;
    cxGrid1DBTableView1DATAFOLLOWUP: TcxGridDBColumn;
    cxGrid1DBTableView1NOMECLIENTE: TcxGridDBColumn;
    cxGrid1DBTableView1CNPJCLIENTE: TcxGridDBColumn;
    cxGrid1DBTableView1NOMETRANSP: TcxGridDBColumn;
    cxGrid1DBTableView1DESCRICAOTIPOPEDIDO: TcxGridDBColumn;
    cxGrid1DBTableView1NOMEFILIAL: TcxGridDBColumn;
    cxGrid1DBTableView1NOMELOCALESTOQUE: TcxGridDBColumn;
    cxGrid1DBTableView1NOMENATUREZA: TcxGridDBColumn;
    cxGrid1DBTableView1CODNATUREZA: TcxGridDBColumn;
    cxGrid1DBTableView1DESCRICAOCPG: TcxGridDBColumn;
    cxGrid1DBTableView1NOMEREPRESENTANTE: TcxGridDBColumn;
    cxGrid1DBTableView1DESCRICAOREVISAO: TcxGridDBColumn;
    cxGrid1DBTableView1DESCRICAOMOTIVO: TcxGridDBColumn;
    cxGrid1DBTableView1FRETE: TcxGridDBColumn;
    cmbFiltro2: TcxImageComboBox;
    cmbFiltro1: TcxImageComboBox;
    btnImprimir: TJvXPButton;
    btIntegrar: TJvXPButton;
    btnEstornar: TJvXPButton;
    btnCopiar: TJvXPButton;
    btnExportar: TJvXPButton;
    cmbData: TcxImageComboBox;
    Label2: TLabel;
    deDataInicial: TJvDateEdit;
    Label3: TLabel;
    deDataFinal: TJvDateEdit;
    pImprimeGrid: TPopupMenu;
    MarcarTodos1: TMenuItem;
    DesmarcarTodos1: TMenuItem;
    N1: TMenuItem;
    BloquearPedido1: TMenuItem;
    Desbloquearpedido1: TMenuItem;
    N2: TMenuItem;
    VerificarMotivoBloqueio1: TMenuItem;
    VerificarMotivoDesbloqueio1: TMenuItem;
    N3: TMenuItem;
    N4: TMenuItem;
    mnuRastrear: TMenuItem;
    N6: TMenuItem;
    VisualizarTotalSelecioando1: TMenuItem;
    N7: TMenuItem;
    FollowUp1: TMenuItem;
    JvSaveDialog1: TJvSaveDialog;
    pmRelatorios: TPopupMenu;
    PedidoCompleto1: TMenuItem;
    PedidoProduo1: TMenuItem;
    N5: TMenuItem;
    FollowUp2: TMenuItem;
    FileListBox1: TFileListBox;
    PedidoCompletoCAcessrios1: TMenuItem;
    cxGrid1DBTableView1DESCRICAOSTATUS: TcxGridDBColumn;
    cxGrid1DBTableView1DESCRICAOINTEGRADO: TcxGridDBColumn;
    cxGrid1DBTableView1CIDADE: TcxGridDBColumn;
    cxGrid1DBTableView1CODETD: TcxGridDBColumn;
    cxGrid1DBTableView1DESCRICAOFOLLOWUP: TcxGridDBColumn;
    cxGrid1DBTableView1NUMEROMOV: TcxGridDBColumn;
    ImageList2: TImageList;
    Engenharia1: TMenuItem;
    Planejamento1: TMenuItem;
    Expedio1: TMenuItem;
    cxGrid1DBTableView1STATUSENG: TcxGridDBColumn;
    cxGrid1DBTableView1EMBALAGEM: TcxGridDBColumn;
    cxGrid1DBTableView1VOLUME: TcxGridDBColumn;
    cxGrid1DBTableView1PESOLIQUIDO: TcxGridDBColumn;
    cxGrid1DBTableView1PESOBRUTO: TcxGridDBColumn;
    Rastreamento1: TMenuItem;
    cmbfiltro3: TcxImageComboBox;
    cxGrid1DBTableView1DATAFECHAMENTO: TcxGridDBColumn;
    mnuSolicitacao: TMenuItem;
    cxGrid1DBTableView1IDMOVSOL: TcxGridDBColumn;
    cxGrid1DBTableView1DTPREVLIBERACAO: TcxGridDBColumn;
    cxGrid1DBTableView1CODUSUPROJETISTA: TcxGridDBColumn;
    cxGrid1DBTableView1DTSOLICITACAO: TcxGridDBColumn;
    PaineldePlanejamento2: TMenuItem;
    PaineldeEngenharia2: TMenuItem;
    cxGrid1DBTableView1INICIOPROJETO: TcxGridDBColumn;
    cxGrid1DBTableView1TEMPOPROJETO: TcxGridDBColumn;
    cxGrid1DBTableView1FIMPROJETO: TcxGridDBColumn;
    frxPDFExport1: TfrxPDFExport;
    cxGrid1DBTableView1TEMSOLICITACAO: TcxGridDBColumn;
    OrdemdeCorteeDobra1: TMenuItem;
    OrdemdeFabricaoPintura1: TMenuItem;
    OrdemdeFabricaoSolda1: TMenuItem;
    OrdemdeMontagemFinal1: TMenuItem;
    EtiquetadeExpedio1: TMenuItem;
    EtiquetadeQualidade1: TMenuItem;
    EtiquetadeExpedio21: TMenuItem;
    GerarReposiodeEstoqueFicha1: TMenuItem;
    EmpenharEstoque1: TMenuItem;
    OrdemdeProgramao1: TMenuItem;
    Montagem1: TMenuItem;
    sp_VERIFICA_EXPEDICAO: TSQLStoredProc;
    cxGrid1DBTableView1GERAEXPEDICAO: TcxGridDBColumn;
    sp_VERIFICA_EXPEDICAO_EMISSAO: TSQLStoredProc;
    CheckBox1: TCheckBox;
    Panel5: TPanel;
    JvLabel4: TJvLabel;
    JvXPButton6: TJvXPButton;
    JvXPButton7: TJvXPButton;
    JvXPButton8: TJvXPButton;
    JvXPButton9: TJvXPButton;
    Panel6: TPanel;
    Panel8: TPanel;
    JvLabel5: TJvLabel;
    JvXPButton10: TJvXPButton;
    JvXPButton11: TJvXPButton;
    JvXPButton12: TJvXPButton;
    JvXPButton13: TJvXPButton;
    pnlItem: TPanel;
    Panel4: TPanel;
    JvLabel3: TJvLabel;
    JvXPButton2: TJvXPButton;
    JvXPButton3: TJvXPButton;
    JvXPButton4: TJvXPButton;
    JvXPButton5: TJvXPButton;
    Panel7: TPanel;
    Panel9: TPanel;
    cxGrid2: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridDBColumn1: TcxGridDBColumn;
    cxGridDBColumn2: TcxGridDBColumn;
    cxGrid1DBTableView1NSEQITEM: TcxGridDBColumn;
    cxGrid1DBTableView1IDPRD: TcxGridDBColumn;
    cxGrid1DBTableView1CODUND: TcxGridDBColumn;
    cxGrid1DBTableView1DESCRICAO: TcxGridDBColumn;
    cxGrid1DBTableView1QUANTIDADE: TcxGridDBColumn;
    cxGrid1DBTableView1SELECAOPRECO: TcxGridDBColumn;
    cxGrid1DBTableView1VALORUNITARIO: TcxGridDBColumn;
    cxGrid1DBTableView1VALORTOTAL: TcxGridDBColumn;
    cxGridDBColumn3: TcxGridDBColumn;
    cxGrid1DBTableView1PERCENTUALDESCONTO: TcxGridDBColumn;
    cxGrid1DBTableView1VALORDESCONTO: TcxGridDBColumn;
    cxGrid1DBTableView1DESENHO: TcxGridDBColumn;
    cxGridDBColumn4: TcxGridDBColumn;
    cxGrid1DBTableView1BASEICMS: TcxGridDBColumn;
    cxGrid1DBTableView1ALIQUOTAICMS: TcxGridDBColumn;
    cxGrid1DBTableView1VALORICMS: TcxGridDBColumn;
    cxGrid1DBTableView1BASEIPI: TcxGridDBColumn;
    cxGrid1DBTableView1ALIQUOTAIPI: TcxGridDBColumn;
    cxGridDBColumn5: TcxGridDBColumn;
    cxGrid1DBTableView1BASEST: TcxGridDBColumn;
    cxGrid1DBTableView1ALIQUOTAST: TcxGridDBColumn;
    cxGridDBColumn6: TcxGridDBColumn;
    cxGrid1DBTableView1CODGRUPO: TcxGridDBColumn;
    cxGrid1DBTableView1CODSUBGRUPO: TcxGridDBColumn;
    cxGrid1DBTableView1VALORQUILO: TcxGridDBColumn;
    cxGrid1DBTableView1VALORUNITORIGINAL: TcxGridDBColumn;
    cxGrid1DBTableView1MEDIDAS: TcxGridDBColumn;
    cxGrid1DBTableView1valormanual: TcxGridDBColumn;
    cxGrid1DBTableView1obsOPC: TcxGridDBColumn;
    cxGrid1DBTableView1obsDigitada: TcxGridDBColumn;
    cxGridDBColumn7: TcxGridDBColumn;
    cxGrid1DBTableView1CODIGOPRD: TcxGridDBColumn;
    cxGrid1DBTableView1NOMEFANTASIA: TcxGridDBColumn;
    cxGrid1DBTableView1CODIGOAUXILIAR: TcxGridDBColumn;
    cxGrid1DBTableView1DESCRICAOGRUPO: TcxGridDBColumn;
    cxGrid1DBTableView1DESCRICAOSUBGRUPO: TcxGridDBColumn;
    cxGridLevel1: TcxGridLevel;
    cxGrid1DBTableView1Column1: TcxGridDBColumn;
    cxGrid1DBTableView1Column2: TcxGridDBColumn;
    ValidaoTcnica1: TMenuItem;
    OrdemdeProgramaoLantek1: TMenuItem;
    OrdemdeFabricaodeInjeodeBorracha1: TMenuItem;
    OrdemdeMontagemdeGavetas1: TMenuItem;
    cxGrid1DBTableView1Column3: TcxGridDBColumn;
    cxGrid1DBTableView1Column4: TcxGridDBColumn;
    OrdemdePecasGalvanizadas1: TMenuItem;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure MarcarTodos1Click(Sender: TObject);
    procedure DesmarcarTodos1Click(Sender: TObject);
    procedure BloquearPedido1Click(Sender: TObject);
    procedure Desbloquearpedido1Click(Sender: TObject);
    procedure VerificarMotivoBloqueio1Click(Sender: TObject);
    procedure VerificarMotivoDesbloqueio1Click(Sender: TObject);
    procedure pImprimeGridChange(Sender: TObject; Source: TMenuItem;
      Rebuild: Boolean);
    procedure btIntegrarClick(Sender: TObject);
    procedure btnEstornarClick(Sender: TObject);
    procedure cmbFiltro2Click(Sender: TObject);
    procedure cmbFiltro1Click(Sender: TObject);
    procedure btnCopiarClick(Sender: TObject);
    procedure VisualizarTotalSelecioando1Click(Sender: TObject);
    procedure FollowUp1Click(Sender: TObject);
    procedure PedidodeVenda1Click(Sender: TObject);
    procedure mnuRastrearClick(Sender: TObject);
    procedure btnImprimirClick(Sender: TObject);
    procedure btnExportarClick(Sender: TObject);
    procedure FollowUp2Click(Sender: TObject);
    procedure PedidoProduo1Click(Sender: TObject);
    procedure PedidoCompleto1Click(Sender: TObject);
    procedure PedidoCompletoCAcessrios1Click(Sender: TObject);
    procedure Engenharia1Click(Sender: TObject);
    procedure Planejamento1Click(Sender: TObject);
    procedure Expedio1Click(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure Rastreamento1Click(Sender: TObject);
    procedure cmbfiltro3Click(Sender: TObject);
    procedure pmRelatoriosChange(Sender: TObject; Source: TMenuItem;
      Rebuild: Boolean);
    procedure mnuSolicitacaoClick(Sender: TObject);
    procedure PaineldeEngenharia1Click(Sender: TObject);
    procedure PaineldePlanejamento2Click(Sender: TObject);
    procedure PaineldeEngenharia2Click(Sender: TObject);
    procedure OrdemdeCorteeDobra1Click(Sender: TObject);
    procedure OrdemdeFabricaoPintura1Click(Sender: TObject);
    procedure OrdemdeFabricaoSolda1Click(Sender: TObject);
    procedure OrdemdeMontagemFinal1Click(Sender: TObject);
    procedure EtiquetadeQualidade1Click(Sender: TObject);
    procedure EtiquetadeExpedio1Click(Sender: TObject);
    procedure EtiquetadeExpedio21Click(Sender: TObject);
    procedure Corte1Click(Sender: TObject);
    procedure GerarReposiodeEstoqueFicha1Click(Sender: TObject);
    procedure EmpenharEstoque1Click(Sender: TObject);
    function  GeraSequencial (idmov :integer): Integer;
    procedure OrdemdeProgramao1Click(Sender: TObject);
    procedure Montagem1Click(Sender: TObject);
    procedure cmbDataPropertiesChange(Sender: TObject);
    procedure CheckBox1Click(Sender: TObject);
    procedure JvXPButton5Click(Sender: TObject);
    procedure JvXPButton3Click(Sender: TObject);
    procedure JvXPButton2Click(Sender: TObject);
    procedure JvXPButton4Click(Sender: TObject);
    procedure ConfiguraColunasGrid;
    procedure ConfiguraBloqueio;
    procedure ValidaoTcnica1Click(Sender: TObject);
    procedure OrdemdeProgramaoLantek1Click(Sender: TObject);
    procedure OrdemdePecasGalvanizadas1Click(Sender: TObject);
  private
    { Private declarations }
    dataemissao, data : TDateTime;
    ValidacaoFicha : Boolean;

    function GetFileListDataObject(const Directory: string; Files: TStrings): IDataObject;
    procedure EnviarEmail;
    procedure EscondeValores;
    procedure CopiaDescFichaTecnica(idmovorig,idmovdest :Integer; tipo :String; iditemorig,iditemdest,iditmseq :Integer);
    procedure EstornaPedido(idmov :Integer);
  public
    { Public declarations }
    NPedido,sFiltro : String;
    bIntegra :Boolean;
    filtro, integrado,engenharia: integer;
    bPerfilEng :Boolean;
    procedure pSetaDireitos; override;
    procedure pNovo; override;
    procedure pEditar; override;
    procedure pExcluir; override;
    procedure pRefresh; override;
    procedure pAbrirTela;
  end;

var
  frmVisaoPedido: TfrmVisaoPedido;

implementation

{$R *.dfm}

uses untCadPedido, untFuncoes, untPrincipal, udmPrincipal, udmPedido,
  untTelaGeralModalBloqueioPedido, untTelaGeralModalIntegracao,
  udmTelaGeralModalIntegracao, untTotalPedidoSelecionado, untCadFollowUp,
  untRastreamentoMovimento, untRelFollowUp,untCadPedido2,untCopiaPedido,
  untRastreamento, untSolicitacaoCompra, untPainelEngenharia,
  udmPainelEngenharia, udmPainelPlanejamento, untPainelPlanejamento,
  untCadRepoEstoqueFicha,untIntegraItensRM, System.DateUtils, untColunasGrid,
  untSelecaoVendedor;

{ TfrmVisaoPedido }

procedure TfrmVisaoPedido.BitBtn1Click(Sender: TObject);
var
  cid :String;
  chv,i: Integer;

begin
  inherited;
  if cxGrid1DBTableView1.Controller.SelectedRowCount = 0 then
  begin
   Application.MessageBox(' Aviso: Nenhum Registro Selecionado !', 'CRMi', MB_ICONEXCLAMATION or MB_OK);
   exit;
  end;

  for i:= 0 to cxGrid1DBTableView1.Controller.SelectedRowCount - 1 do
  begin
    chv := cxGrid1DBTableView1.Controller.SelectedRecords[i].Values[cxGrid1DBTableView1IDMOV.Index];
    dmPedido.cdsPedido.Locate('IDMOV', chv, []);

    if CID <> '' then
      CID := CID + ',';

    CID := CID + INTTOSTR( dmPedido.cdsPedidoIDMOV.AsInteger );
  end;

  if CID <> '' then
  begin
    with dmPrincipal.sqlAux1 do
    begin
      Close;
      CommandText := ' SELECT * FROM CRMMOVIMENTO ' +
                     ' WHERE IDMOV IN ( ' + CID + ' ) ' +
                     ' AND INTEGRADO = ''S'' ';
      Open;

      if not ( IsEmpty ) then
      begin
        Application.MessageBox( 'Existe movimento já integrado na Seleção. Atualize a visão!', 'CRMi', MB_ICONWARNING );
        exit;
      end;
    end;
  end;
end;

procedure TfrmVisaoPedido.BloquearPedido1Click(Sender: TObject);
begin
  inherited;
  if cxGrid1DBTableView1.Controller.SelectedRowCount = 0 then
  begin
    Application.MessageBox(' Aviso: Nenhum Registro Selecionado !', 'CRMi', MB_ICONEXCLAMATION or MB_OK);
    exit;
  end;

  if dmPedido.cdsPedido.FieldByName( 'INTEGRADO' ).AsString = 'S'  then
  begin
     Application.MessageBox('Aviso: Movimento Integrado, Impossível Bloquear !','CRMi', MB_OK+MB_ICONINFORMATION);
     Exit;
  end;

  Application.CreateForm( TfrmTelaGeralModalBloqueioPedido, frmTelaGeralModalBloqueioPedido );
  frmTelaGeralModalBloqueioPedido.idMovBloq := dmPedido.cdsPedidoIDMOV.AsInteger;
  frmTelaGeralModalBloqueioPedido.vBloq := 1;
  frmTelaGeralModalBloqueioPedido.Bloquear := true;
  frmTelaGeralModalBloqueioPedido.ShowModal;
  pRefresh;
end;

procedure TfrmVisaoPedido.Desbloquearpedido1Click(Sender: TObject);
begin
  inherited;
  if cxGrid1DBTableView1.Controller.SelectedRowCount = 0 then
  begin
    Application.MessageBox(' Aviso: Nenhum Registro Selecionado !', 'CRMi', MB_ICONEXCLAMATION or MB_OK);
    exit;
  end;

  Application.CreateForm( TfrmTelaGeralModalBloqueioPedido, frmTelaGeralModalBloqueioPedido );
  frmTelaGeralModalBloqueioPedido.idMovBloq := dmPedido.cdsPedidoIDMOV.AsInteger;
  frmTelaGeralModalBloqueioPedido.vBloq := 1;
  frmTelaGeralModalBloqueioPedido.Bloquear := false;
  frmTelaGeralModalBloqueioPedido.ShowModal;
  pRefresh;
end;

procedure TfrmVisaoPedido.DesmarcarTodos1Click(Sender: TObject);
begin
  inherited;
  cxGrid1DBTableView1.Controller.ClearSelection;
end;

procedure TfrmVisaoPedido.EmpenharEstoque1Click(Sender: TObject);
var qAux,qAux2,qAux3,qAux4,qInsert,qUpdate, qMovimento, qFicha, qExclusao :TSQLQuery;
    iQtdeItem, iEstoqueItem, iQtde,chv,idmovorig :Integer;
    sSQL :String;
    ExisteEstoque, MostraTelaReposicao :Boolean;

  procedure AtualizaFicha(iQtdeItem :Integer);
    var iQtdeTotal,iQtdeBaixada,iQtdeEstoque :Integer;
  var Movimentacao, PontoPedido : Real;
  begin
    iQtdeBaixada :=  iQtdeItem;

    Movimentacao := SQLExecuteRetornoNumerico(' SELECT ESTOQUE FROM CRMFICHATECNICA WHERE CODCOLIGADA = ' + IntToStr(fGetColigada) + ' AND IDFICHATECNICA = ' + IntToStr(qAux3.FieldByName('IDFICHATECNICA').AsInteger), 'ESTOQUE') - iQtdeBaixada;

    PontoPedido := qAux3.FieldByName('PONTOPEDIDO').AsFloat;

    if (Movimentacao > PontoPedido) and (Movimentacao <> 0)  {******** 27/09/2022 } then //and (PontoPedido <> 0) {******** 27/09/2022 } then
    begin
      SQLExecute(' UPDATE CRMITEMFICHAMOVIMENTO SET QTDEBAIXADA = QTDEBAIXADA + ' + IntToStr(iQtdeBaixada) +
                 ' WHERE IDFICHATECNICA =  ' + qAux3.FieldByName('IDFICHATECNICA').AsString +
                 ' AND IDMOV = ' + dmPedido.cdsPedidoIDMOV.AsString);

      Exit;
    end;

    CriaQuery(qAux4);
    qAux4.SQL.Text := ' SELECT QTDE FROM  CRMITEMFICHAMOVIMENTO (NOLOCK) WHERE IDFICHATECNICA = :IDFICHA '+
                     ' AND IDMOV = :IDMOV ';
    qAux4.ParamByName('IDFICHA').AsInteger :=  qAux3.FieldByName('IDFICHATECNICA').AsInteger;
    qAux4.ParamByName('IDMOV').AsInteger :=  dmPedido.cdsPedidoIDMOV.AsInteger;
    qAux4.Open;

    if not qAux4.IsEmpty then
     iQtdeEstoque := iQtdeBaixada + qAux4.fieldbyname('QTDE').AsInteger
    else
     iQtdeEstoque :=  iQtdeBaixada;

    iQtdeTotal := iQtdeBaixada;

    if not qAux4.IsEmpty then
    begin
     qUpdate.ParamByName('IDFICHA').AsInteger := qAux3.FieldByName('IDFICHATECNICA').AsInteger;
     qUpdate.ParamByName('IDMOV').AsInteger := dmPedido.cdsPedidoIDMOV.AsInteger;
     qUpdate.ParamByName('QTDE').AsInteger := iQtdeTotal;
     qUpdate.ParamByName('QTDEBAIXADA').AsInteger := iQTDEBaixada;
     qUpdate.ParamByName('ESTOQUEANTERIOR').AsFLoat := Movimentacao;
     qUpdate.ExecSQL();
    end
    else
    begin
     qInsert.ParamByName('CODCOLIGADA').AsInteger := fGetColigada;
     qInsert.ParamByName('IDITEM').AsInteger := GeraCodigo('IDITEM','C');
     qInsert.ParamByName('IDFICHATECNICA').AsInteger := qAux3.FieldByName('IDFICHATECNICA').AsInteger;
     qInsert.ParamByName('IDMOV').AsInteger := dmPedido.cdsPedidoIDMOV.AsInteger;
     qInsert.ParamByName('QTDE').AsInteger := iQtdeTotal;
     qInsert.ParamByName('QTDEBAIXADA').AsInteger := iQTDEBaixada;
     qInsert.ParamByName('ESTOQUEANTERIOR').AsFloat := Movimentacao;
     qInsert.ExecSQL();
    end;

    SQLExecute(' UPDATE CRMFICHATECNICA SET ESTOQUE = ESTOQUE + ' + IntToStr(iQtdeTotal)  +
              ' WHERE IDFICHATECNICA = ' + qAux3.FieldByName('IDFICHATECNICA').AsString);

    qAux4.Close;
    qAux4.SQL.Clear;
    qAux4.SQL.Text := ' SELECT ESTOQUE FROM CRMFICHATECNICA (NOLOCK) ' +
                      ' WHERE IDFICHATECNICA = ' + qAux3.FieldByName('IDFICHATECNICA').AsString;
    qAux4.Open;

    if qAux4.FieldByName('ESTOQUE').AsFloat <= 0 then
      SQLExecute(' UPDATE CRMFICHATECNICA SET ESTOQUEMANUAL = ''N'' '  +
                 ' WHERE IDFICHATECNICA = ' + qAux3.FieldByName('IDFICHATECNICA').AsString);

    FreeAndNil(qAux4);
  end;

  procedure VerificaFicha(iQtdeItem :Integer);
    var iQtdeTotal,iQtdeBaixada,iQtdeEstoque :Integer;
  var Movimentacao, PontoPedido : Real;
  begin
    iQtdeBaixada :=  iQtdeItem;

//    Movimentacao :=  qAux3.FieldByName('ESTOQUE').AsInteger - iQtdeBaixada;
    Movimentacao := SQLExecuteRetornoNumerico(' SELECT ESTOQUE FROM CRMFICHATECNICA WHERE CODCOLIGADA = ' + IntToStr(fGetColigada) + ' AND IDFICHATECNICA = ' + IntToStr(qAux3.FieldByName('IDFICHATECNICA').AsInteger), 'ESTOQUE') - iQtdeBaixada;

    PontoPedido := qAux3.FieldByName('PONTOPEDIDO').AsFloat;

    if (Movimentacao > PontoPedido) and (Movimentacao <> 0)  then
      Exit;

    ValidacaoFicha := True;
  end;

  procedure BaixaEstoque(Qtde,IdFicha:Integer);
  var qEstoque :TSQLQuery;
  begin
    SQLExecute(' UPDATE CRMFICHATECNICA SET ESTOQUE = ESTOQUE - ' + IntToStr(Qtde)  +
               ' WHERE IDFICHATECNICA = ' + IntToStr(IdFicha));

    CriaQuery(qEstoque);
    qEstoque.Close;
    qEstoque.SQL.Clear;
    qEstoque.SQL.Text := ' SELECT ESTOQUE FROM CRMFICHATECNICA (NOLOCK) ' +
                      ' WHERE IDFICHATECNICA = ' + IntToStr(IdFicha);
    qEstoque.Open;

    if qEstoque.FieldByName('ESTOQUE').AsFloat <= 0 then
      SQLExecute(' UPDATE CRMFICHATECNICA SET ESTOQUEMANUAL = ''N'' '  +
                 ' WHERE IDFICHATECNICA = ' + IntToStr(IdFicha));

    FreeAndNil(qEstoque);
  end;
var idmovs, numeromov: string;
    idMovRepo: Integer;

begin
  inherited;

  CriaQuery(qAux);
  CriaQuery(qAux2);
  CriaQuery(qAux3);
  CriaQuery(qInsert);
  CriaQuery(qUpdate);

  chv := dmPedido.cdsPedidoIDMOV.AsInteger;
  idmovorig := dmPedido.RetornaPedidoOriginal(dmPedido.cdsPedidoNUMEROMOV.AsString);

  ExisteEstoque := ExisteEstoqueFicha(chv);

  try
  begin

//****************************************************************************

    ValidacaoFicha := False;

    qAux3.Close;
    qAux3.SQL.Text := 'SELECT NUMEROMOV FROM CRMMOVIMENTO (NOLOCK) WHERE IDMOV = ' + IntToStr(chv);
    qAux3.Open;
    numeromov := qAux3.FieldByName('NUMEROMOV').AsString;
    qAux3.Close;

    // Verifica as Fichas dos Itens Principais dos Acessorios e Extras  padráo
    qAux3.SQL.Text :=
      'SELECT IDFICHATECNICA, SUM(QTDITEM) AS QTDITEM, ESTOQUE, ESTOQUEMINIMO, PONTOPEDIDO FROM ( ' +
      '  SELECT I.IDFICHATECNICA,Z.NSEQITEM itmseq, (I.QTDE*Z.QUANTIDADE) AS QTDITEM,F.ESTOQUE,F.ESTOQUEMINIMO,F.PONTOPEDIDO ' +
      '  FROM CRMITEMMOVIMENTO Z (NOLOCK) ' +
      '     INNER JOIN CRMITMFICHATECNICA (NOLOCK) I ON I.CODCOLIGADA = Z.CODCOLIGADA AND I.IDPRD = Z.IDPRD ' +
      '     INNER JOIN CRMFICHATECNICA F ON F.IDFICHATECNICA = I.IDFICHATECNICA AND ((F.ESTOQUEROTATIVO = ''S'') OR (F.ESTOQUEMANUAL = ''S'')) ' +
//      '     INNER JOIN CRMFICHATECNICA F ON F.IDFICHATECNICA = I.IDFICHATECNICA AND ((F.ESTOQUEROTATIVO = ''S'')) ' +
      '  WHERE Z.IDMOV = ' + IntToStr(chv) + ' AND Z.ENVIADO IN (0,2) ' +

      ' UNION  ' +

      '  SELECT I.IDFICHATECNICA,C.NSEQITEM ITMSEQ,SUM(I.QTDE*Z.QTDE) AS QTDITEM,F.ESTOQUE,F.ESTOQUEMINIMO,F.PONTOPEDIDO ' +
      '  FROM CRMESTRUVENDAPRODUTOS  (NOLOCK) Z  ' +
      '     INNER JOIN CRMITMFICHATECNICA I (NOLOCK) ON Z.IDPRD = I.IDPRD  AND Z.IDMOV = ' + IntToStr(chv) +
      '     INNER JOIN crmPedItemAcess A ON A.codcoligada = Z.CODCOLIGADA AND A.idmov = Z.IDMOV AND A.nseqitem = Z.NSEQITMMOV AND A.id_crmEstruVenda = Z.ID AND A.ENVIADO IN (0,2) ' +
      '     INNER JOIN CRMITEMMOVIMENTO C ON C.CODCOLIGADA = Z.CODCOLIGADA AND C.IDMOV = Z.IDMOV AND C.NSEQITEM = Z.NSEQITMMOV AND C.ENVIADO IN (0,2) ' +
      '     INNER JOIN CRMFICHATECNICA (NOLOCK) F ON F.IDFICHATECNICA = I.IDFICHATECNICA ' +
      '  WHERE ((F.ESTOQUEROTATIVO = ''S'') OR (F.ESTOQUEMANUAL = ''S'')) ' +
//      '  WHERE ((F.ESTOQUEROTATIVO = ''S'')) ' +
      '  GROUP BY I.IDFICHATECNICA,C.NSEQITEM,F.ESTOQUE,F.ESTOQUEMINIMO,F.PONTOPEDIDO ' +

      ' UNION ' +

      '  SELECT I.IDFICHATECNICA,I.IDITMSEQ ITMSEQ,SUM(I.QTDE*Z.qtde) as QTDITEM,F.ESTOQUE,F.ESTOQUEMINIMO,F.PONTOPEDIDO ' +
      '  FROM CRMITMFICHATECNICA (NOLOCK) I ' +
      '	    INNER JOIN CRMFICHATECNICA (NOLOCK) F ON F.IDFICHATECNICA = I.IDFICHATECNICA AND F.CODCOLIGADA = I.CODCOLIGADA AND ((F.ESTOQUEROTATIVO = ''S'') OR (F.ESTOQUEMANUAL = ''S'')) ' +
//      '	    INNER JOIN CRMFICHATECNICA (NOLOCK) F ON F.IDFICHATECNICA = I.IDFICHATECNICA AND F.CODCOLIGADA = I.CODCOLIGADA AND ((F.ESTOQUEROTATIVO = ''S'')) ' +
      '	    INNER JOIN crmPedItemAcess2 (NOLOCK) Z ON Z.IDMOV = ' + IntToStr(chv) + ' AND Z.ENVIADO IN (0,2) ' +
      '	    LEFT JOIN CRMITMFICHATECNICADESC (NOLOCK) D ON D.CODCOLIGADA = I.CODCOLIGADA AND D.IDFICHATECNICA = I.IDFICHATECNICA AND D.IDMOV = ' + IntToStr(RetornaPedidoOriginal(numeromov)) + ' AND D.TIPO = ''E'' AND D.IDITEM = Z.IDPEDIDO ' +
      '  WHERE I.CODCOLIGADA = 1 ' +
      '    AND COALESCE(Z.INCLUSAOPC, '''') <> ''2'' ' + {*********ADICIONADO 19/02/19 ************}
//      '	   AND ((I.IDPRD = Z.IDPRD) OR (I.IDEXTRA = Z.IDPEDIDO))  AND (F.UTILIZAITEMEXTRA <> 1 OR I.INCLUSAOMANUAL = 1) ' +
      '     AND  ((I.IDPRD = Z.IDPRD) OR (IDEXTRA = Z.IDPEDIDO)) AND ((D.IDITMSEQ IS NOT NULL) OR (D.IDITMSEQ IS NULL AND D.INCLUSAOPC IS NOT NULL)) ' + {*********ADICIONADO 19/02/19 ************}
      '  GROUP BY I.IDFICHATECNICA,I.IDITMSEQ,F.ESTOQUE,F.ESTOQUEMINIMO,F.PONTOPEDIDO ' +


      ' UNION ' +

      '  SELECT I.IDFICHATECNICA,I.IDITMSEQ ITMSEQ,SUM(I.QTDE*Z.qtde) as QTDITEM,F.ESTOQUE,F.ESTOQUEMINIMO,F.PONTOPEDIDO ' +
      '  FROM CRMITMFICHATECNICA (NOLOCK) I ' +
      '	    INNER JOIN CRMFICHATECNICA (NOLOCK) F ON F.IDFICHATECNICA = I.IDFICHATECNICA AND F.CODCOLIGADA = I.CODCOLIGADA AND ((F.ESTOQUEROTATIVO = ''S'') OR (F.ESTOQUEMANUAL = ''S'')) ' +
//      '	    INNER JOIN CRMFICHATECNICA (NOLOCK) F ON F.IDFICHATECNICA = I.IDFICHATECNICA AND F.CODCOLIGADA = I.CODCOLIGADA AND ((F.ESTOQUEROTATIVO = ''S'')) ' +
      '	    INNER JOIN crmPedItemAcess2 (NOLOCK) Z ON Z.IDMOV = ' + IntToStr(chv) + ' AND Z.ENVIADO IN (0,2) ' +
      '	    LEFT JOIN CRMITMFICHATECNICADESC (NOLOCK) D ON D.CODCOLIGADA = I.CODCOLIGADA AND D.IDFICHATECNICA = I.IDFICHATECNICA AND D.IDMOV = ' + IntToStr(RetornaPedidoOriginal(numeromov)) + ' AND D.TIPO = ''E'' AND D.IDITEM = Z.IDPEDIDO ' +
      '  WHERE I.CODCOLIGADA = 1 ' +
      '    AND COALESCE(Z.INCLUSAOPC, '''') = ''2'' ' + {*********ADICIONADO 19/02/19 ************}
//      '	   AND ((I.IDEXTRA = Z.IDPEDIDO))  AND (F.UTILIZAITEMEXTRA <> 1 OR I.INCLUSAOMANUAL = 1) ' +
      '   AND (IDEXTRA = Z.IDPEDIDO) AND ((D.IDITMSEQ IS NOT NULL) OR (D.IDITMSEQ IS NULL AND D.INCLUSAOPC IS NOT NULL)) ' + {*********ADICIONADO 19/02/19 ************}
      '  GROUP BY I.IDFICHATECNICA,I.IDITMSEQ,F.ESTOQUE,F.ESTOQUEMINIMO,F.PONTOPEDIDO ' +

      ') AS Z GROUP BY IDFICHATECNICA, ESTOQUE,ESTOQUEMINIMO,PONTOPEDIDO';

    qAux3.Open;

    while not qAux3.eof do
    begin
      VerificaFicha(iQtdeItem);
      qAux3.Next;
    end;

//****************************************************************************
                                                 {*******************}
    if (not ExisteEstoque) and (ExisteFicha(chv)) then // and (ValidacaoFicha) then
    begin                                        {*******************}
       dmPedido.cdsPedido.Append;
       dmPedido.cdsPedidoSTATUS.AsString := 'Reposição de Estoque';
       dmPedido.cdsPedidoSTATUSENG.AsString := 'Aguardando';

       idMovRepo := dmPedido.cdsPedido.FieldByName('IDMOV').AsInteger;
       dmPedido.cdsItemPedido.Close;
       dmPedido.cdsItemPedido.Params.ParamByName('IDMOV').AsInteger := dmPedido.cdsPedido.FieldByName('IDMOV').AsInteger;
       dmPedido.cdsItemPedido.Params.ParamByName('CODCOLIGADA').AsInteger := dmPedido.cdsPedido.FieldByName('CODCOLIGADA').AsInteger;
       dmPedido.cdsItemPedido.Open;

       dmpedido.cdsPedido.Post;
       dmpedido.cdsPedido.ApplyUpdates(0);
       if (dmpedido.cdsPedido.ApplyUpdates(0) > 0) then
         raise Exception.Create('Erro ao incluir registro');
    end;

    sSQL := ' INSERT INTO CRMITEMFICHAMOVIMENTO(CODCOLIGADA,IDITEM,IDFICHATECNICA,IDMOV,QTDE,QTDEBAIXADA, ESTOQUEANTERIOR)  ' +
             ' VALUES (:CODCOLIGADA,:IDITEM,:IDFICHATECNICA,:IDMOV,:QTDE,:QTDEBAIXADA, :ESTOQUEANTERIOR) ';
    qInsert.SQL.Text := sSQL;

    sSQL := ' UPDATE CRMITEMFICHAMOVIMENTO SET QTDE = QTDE + :QTDE, QTDEBAIXADA = QTDEBAIXADA + :QTDEBAIXADA, ESTOQUEANTERIOR = :ESTOQUEANTERIOR  ' +
            ' WHERE IDFICHATECNICA = :IDFICHA AND IDMOV = :IDMOV   ';
    qUpdate.SQL.Text := sSQL;

    // início - processamento dos dados de estoque dos itens do pedido

    qAux3.Close;
    qAux3.SQL.Text := 'SELECT NUMEROMOV FROM CRMMOVIMENTO (NOLOCK) WHERE IDMOV = ' + IntToStr(chv);
    qAux3.Open;
    numeromov := qAux3.FieldByName('NUMEROMOV').AsString;
    qAux3.Close;

    // Verifica as Fichas dos Itens Principais dos Acessorios e Extras  padráo
    qAux3.SQL.Text :=
      'SELECT IDFICHATECNICA, SUM(QTDITEM) AS QTDITEM, ESTOQUE, ESTOQUEMINIMO, PONTOPEDIDO, ESTOQUEMANUAL FROM ( ' +


      '  SELECT I.IDFICHATECNICA,Z.NSEQITEM itmseq, (I.QTDE*Z.QUANTIDADE) AS QTDITEM,F.ESTOQUE,F.ESTOQUEMINIMO,F.PONTOPEDIDO, F.ESTOQUEMANUAL ' +
      '  FROM CRMITEMMOVIMENTO Z (NOLOCK) ' +
      '     INNER JOIN CRMITMFICHATECNICA (NOLOCK) I ON I.CODCOLIGADA = Z.CODCOLIGADA AND I.IDPRD = Z.IDPRD ' +
      '     INNER JOIN CRMFICHATECNICA F ON F.IDFICHATECNICA = I.IDFICHATECNICA AND ((F.ESTOQUEROTATIVO = ''S'') OR (F.ESTOQUEMANUAL = ''S'')) ' +
//      '     INNER JOIN CRMFICHATECNICA F ON F.IDFICHATECNICA = I.IDFICHATECNICA AND ((F.ESTOQUEROTATIVO = ''S'')) ' +


'			LEFT JOIN CRMFICHATECNICALOTEVINCULO V ON V.CODCOLIGADA = I.CODCOLIGADA AND V.IDLOTE = (SELECT MAX(IDLOTE) FROM CRMFICHATECNICALOTEVINCULO WHERE CODCOLIGADA = I.CODCOLIGADA AND IDFICHA = I.IDFICHATECNICA) ' +
'			LEFT JOIN CRMFICHATECNICA J ON J.CODCOLIGADA = V.CODCOLIGADA AND J.IDFICHATECNICA = V.IDFICHA ' +



      '  WHERE Z.IDMOV = ' + IntToStr(chv) + ' AND Z.ENVIADO IN (0,2) ' +

      ' UNION  ' +

      '  SELECT I.IDFICHATECNICA,C.NSEQITEM ITMSEQ,SUM(I.QTDE*Z.QTDE) AS QTDITEM,F.ESTOQUE,F.ESTOQUEMINIMO,F.PONTOPEDIDO, F.ESTOQUEMANUAL ' +
      '  FROM CRMESTRUVENDAPRODUTOS  (NOLOCK) Z  ' +
      '     INNER JOIN CRMITMFICHATECNICA I (NOLOCK) ON Z.IDPRD = I.IDPRD  AND Z.IDMOV = ' + IntToStr(chv) +
      '     INNER JOIN crmPedItemAcess A ON A.codcoligada = Z.CODCOLIGADA AND A.idmov = Z.IDMOV AND A.nseqitem = Z.NSEQITMMOV AND A.id_crmEstruVenda = Z.ID AND A.ENVIADO IN (0,2) ' +
      '     INNER JOIN CRMITEMMOVIMENTO C ON C.CODCOLIGADA = Z.CODCOLIGADA AND C.IDMOV = Z.IDMOV AND C.NSEQITEM = Z.NSEQITMMOV AND C.ENVIADO IN (0,2) ' +
      '     INNER JOIN CRMFICHATECNICA (NOLOCK) F ON F.IDFICHATECNICA = I.IDFICHATECNICA ' +

'			LEFT JOIN CRMFICHATECNICALOTEVINCULO V ON V.CODCOLIGADA = I.CODCOLIGADA AND V.IDLOTE = (SELECT MAX(IDLOTE) FROM CRMFICHATECNICALOTEVINCULO WHERE CODCOLIGADA = I.CODCOLIGADA AND IDFICHA = I.IDFICHATECNICA) ' +
'			LEFT JOIN CRMFICHATECNICA J ON J.CODCOLIGADA = V.CODCOLIGADA AND J.IDFICHATECNICA = V.IDFICHA ' +


      '  WHERE ((F.ESTOQUEROTATIVO = ''S'') OR (F.ESTOQUEMANUAL = ''S'')) ' +
//      '  WHERE ((F.ESTOQUEROTATIVO = ''S'')) ' +
      '  GROUP BY I.IDFICHATECNICA,C.NSEQITEM,F.ESTOQUE,F.ESTOQUEMINIMO,F.PONTOPEDIDO, F.ESTOQUEMANUAL ' +
'       ,V.IDFICHA, J.DESCRICAO, J.ESTOQUE, J.ESTOQUEMINIMO, J.PONTOPEDIDO, J.ESTOQUEMANUAL ' +

      ' UNION ' +

      '  SELECT I.IDFICHATECNICA,I.IDITMSEQ ITMSEQ,SUM(I.QTDE*Z.qtde) as QTDITEM,F.ESTOQUE,F.ESTOQUEMINIMO,F.PONTOPEDIDO, F.ESTOQUEMANUAL ' +
      '  FROM CRMITMFICHATECNICA (NOLOCK) I ' +
      '	    INNER JOIN CRMFICHATECNICA (NOLOCK) F ON F.IDFICHATECNICA = I.IDFICHATECNICA AND F.CODCOLIGADA = I.CODCOLIGADA AND ((F.ESTOQUEROTATIVO = ''S'') OR (F.ESTOQUEMANUAL = ''S'')) ' +
//      '	    INNER JOIN CRMFICHATECNICA (NOLOCK) F ON F.IDFICHATECNICA = I.IDFICHATECNICA AND F.CODCOLIGADA = I.CODCOLIGADA AND ((F.ESTOQUEROTATIVO = ''S'')) ' +
      '	    INNER JOIN crmPedItemAcess2 (NOLOCK) Z ON Z.IDMOV = ' + IntToStr(chv) + ' AND Z.ENVIADO IN (0,2) ' +
      '	    LEFT JOIN CRMITMFICHATECNICADESC (NOLOCK) D ON D.CODCOLIGADA = I.CODCOLIGADA AND D.IDFICHATECNICA = I.IDFICHATECNICA AND D.IDMOV = ' + IntToStr(RetornaPedidoOriginal(numeromov)) + ' AND D.TIPO = ''E'' AND D.IDITEM = Z.IDPEDIDO ' +


'			LEFT JOIN CRMFICHATECNICALOTEVINCULO V ON V.CODCOLIGADA = I.CODCOLIGADA AND V.IDLOTE = (SELECT MAX(IDLOTE) FROM CRMFICHATECNICALOTEVINCULO WHERE CODCOLIGADA = I.CODCOLIGADA AND IDFICHA = I.IDFICHATECNICA) ' +
'			LEFT JOIN CRMFICHATECNICA J ON J.CODCOLIGADA = V.CODCOLIGADA AND J.IDFICHATECNICA = V.IDFICHA ' +


      '  WHERE I.CODCOLIGADA = 1 ' +
      '    AND COALESCE(Z.INCLUSAOPC, '''') <> ''2'' ' +
//      '	   AND ((I.IDPRD = Z.IDPRD) OR (I.IDEXTRA = Z.IDPEDIDO))  AND (F.UTILIZAITEMEXTRA <> 1 OR I.INCLUSAOMANUAL = 1) ' +
      '     AND  ((I.IDPRD = Z.IDPRD) OR (IDEXTRA = Z.IDPEDIDO)) AND ((D.IDITMSEQ IS NOT NULL) OR (D.IDITMSEQ IS NULL AND D.INCLUSAOPC IS NOT NULL)) ' +
      '  GROUP BY I.IDFICHATECNICA,I.IDITMSEQ,F.ESTOQUE,F.ESTOQUEMINIMO,F.PONTOPEDIDO, F.ESTOQUEMANUAL ' +
'       ,V.IDFICHA, J.DESCRICAO, J.ESTOQUE, J.ESTOQUEMINIMO, J.PONTOPEDIDO, J.ESTOQUEMANUAL ' +


      ' UNION ' +






   {*             '  SELECT ' +
                '	          CASE' +
                '			    WHEN I.IDFICHATECNICA = V.IDFICHA THEN F.DESCRICAO ' +
                '				ELSE J.DESCRICAO ' +
                '			  END AS DESCRICAO, ' +
                '	          CASE ' +
                '			    WHEN I.IDFICHATECNICA = V.IDFICHA THEN I.IDFICHATECNICA ' +
                '				ELSE V.IDFICHA ' +
                '			  END AS IDFICHATECNICA, ' +
                '			  I.IDITMSEQ ITMSEQ, ' +
                '			  SUM(I.QTDE*Z.qtde) as QTDITEM, ' +
                '	          CASE ' +
                '			    WHEN I.IDFICHATECNICA = V.IDFICHA THEN F.ESTOQUE ' +
                '				ELSE J.ESTOQUE ' +
                '			  END AS ESTOQUE, ' +
                '	          CASE ' +
                '			    WHEN I.IDFICHATECNICA = V.IDFICHA THEN F.ESTOQUEMINIMO ' +
                '				ELSE J.ESTOQUEMINIMO ' +
                '			  END AS ESTOQUEMINIMO, ' +
                '	          CASE ' +
                '			    WHEN I.IDFICHATECNICA = V.IDFICHA THEN F.PONTOPEDIDO ' +
                '				ELSE J.PONTOPEDIDO ' +
                '			  END AS PONTOPEDIDO, ' +
                '	          CASE ' +
                '			    WHEN I.IDFICHATECNICA = V.IDFICHA THEN F.ESTOQUEMANUAL ' +
                '				ELSE J.ESTOQUEMANUAL ' +
                '			  END AS ESTOQUEMANUAL ' +
                //	   , V.IDFICHA IDFICHAVINCULO, J.DESCRICAO DESCRICAOVINCULO, J.ESTOQUE ESTOQUEVINCULO, J.ESTOQUEMINIMO ESTOQUEMINIMOVINCULO, J.PONTOPEDIDO PONTOPEDIDOVINCULO, J.ESTOQUEMANUAL ESTOQUEMANUALVINCULO
                '       FROM CRMITMFICHATECNICA (NOLOCK) I ' +
                '      	    INNER JOIN CRMFICHATECNICA (NOLOCK) F ON F.IDFICHATECNICA = I.IDFICHATECNICA AND F.CODCOLIGADA = I.CODCOLIGADA AND ((F.ESTOQUEROTATIVO = ''S'') OR (F.ESTOQUEMANUAL = ''S'')) ' +
                '      	    INNER JOIN crmPedItemAcess2 (NOLOCK) Z ON Z.IDMOV =  ' + IntToStr(chv) + '  AND Z.ENVIADO IN (0,2) ' +
                '      	    LEFT JOIN CRMITMFICHATECNICADESC (NOLOCK) D ON D.CODCOLIGADA = I.CODCOLIGADA AND D.IDFICHATECNICA = I.IDFICHATECNICA AND D.IDMOV =  ' + IntToStr(RetornaPedidoOriginal(numeromov)) + '  AND D.TIPO = ''E'' AND D.IDITEM = Z.IDPEDIDO ' +

                '			LEFT JOIN CRMFICHATECNICALOTEVINCULO V ON V.CODCOLIGADA = I.CODCOLIGADA AND V.IDLOTE = (SELECT MAX(IDLOTE) FROM CRMFICHATECNICALOTEVINCULO WHERE CODCOLIGADA = I.CODCOLIGADA AND IDFICHA = I.IDFICHATECNICA) ' +
                '			INNER JOIN CRMFICHATECNICA J ON J.CODCOLIGADA = V.CODCOLIGADA AND J.IDFICHATECNICA = V.IDFICHA ' +

                '       WHERE I.CODCOLIGADA = 1 ' +
                '         AND COALESCE(Z.INCLUSAOPC, '''') = ''2'' ' +
                '        AND (IDEXTRA = Z.IDPEDIDO) AND ((D.IDITMSEQ IS NOT NULL) OR (D.IDITMSEQ IS NULL AND D.INCLUSAOPC IS NOT NULL)) ' +
                '       GROUP BY F.DESCRICAO, I.IDFICHATECNICA,I.IDITMSEQ,F.ESTOQUE,F.ESTOQUEMINIMO,F.PONTOPEDIDO, F.ESTOQUEMANUAL ' +
                '       ,V.IDFICHA, J.DESCRICAO, J.ESTOQUE, J.ESTOQUEMINIMO, J.PONTOPEDIDO, J.ESTOQUEMANUAL ' +*}


      '  SELECT I.IDFICHATECNICA,I.IDITMSEQ ITMSEQ,SUM(I.QTDE*Z.qtde) as QTDITEM,F.ESTOQUE,F.ESTOQUEMINIMO,F.PONTOPEDIDO, F.ESTOQUEMANUAL ' +
      '  FROM CRMITMFICHATECNICA (NOLOCK) I ' +
      '	    INNER JOIN CRMFICHATECNICA (NOLOCK) F ON F.IDFICHATECNICA = I.IDFICHATECNICA AND F.CODCOLIGADA = I.CODCOLIGADA AND ((F.ESTOQUEROTATIVO = ''S'') OR (F.ESTOQUEMANUAL = ''S'')) ' +
//      '	    INNER JOIN CRMFICHATECNICA (NOLOCK) F ON F.IDFICHATECNICA = I.IDFICHATECNICA AND F.CODCOLIGADA = I.CODCOLIGADA AND ((F.ESTOQUEROTATIVO = ''S'')) ' +
      '	    INNER JOIN crmPedItemAcess2 (NOLOCK) Z ON Z.IDMOV = ' + IntToStr(chv) + ' AND Z.ENVIADO IN (0,2) ' +
      '	    LEFT JOIN CRMITMFICHATECNICADESC (NOLOCK) D ON D.CODCOLIGADA = I.CODCOLIGADA AND D.IDFICHATECNICA = I.IDFICHATECNICA AND D.IDMOV = ' + IntToStr(RetornaPedidoOriginal(numeromov)) + ' AND D.TIPO = ''E'' AND D.IDITEM = Z.IDPEDIDO ' +
      '  WHERE I.CODCOLIGADA = 1 ' +
      '    AND COALESCE(Z.INCLUSAOPC, '''') = ''2'' ' + {*********ADICIONADO 19/02/19 ************}
//      '	   AND ((I.IDEXTRA = Z.IDPEDIDO))  AND (F.UTILIZAITEMEXTRA <> 1 OR I.INCLUSAOMANUAL = 1) ' +
      '   AND (IDEXTRA = Z.IDPEDIDO) AND ((D.IDITMSEQ IS NOT NULL) OR (D.IDITMSEQ IS NULL AND D.INCLUSAOPC IS NOT NULL)) ' + {*********ADICIONADO 19/02/19 ************}
      '  GROUP BY I.IDFICHATECNICA,I.IDITMSEQ,F.ESTOQUE,F.ESTOQUEMINIMO,F.PONTOPEDIDO, F.ESTOQUEMANUAL ' +

      ') AS Z GROUP BY IDFICHATECNICA, ESTOQUE,ESTOQUEMINIMO,PONTOPEDIDO,ESTOQUEMANUAL';

    qAux3.Open;

    while not qAux3.eof do
    begin
      iQtdeItem := qAux3.fieldbyname('QTDITEM').AsInteger;
      iEstoqueItem := qAux3.fieldbyname('ESTOQUE').AsInteger;

      if qAux3.fieldbyname('ESTOQUEMANUAL').AsString <> 'S' then
        AtualizaFicha(iQtdeItem)
      else
        AtualizaFicha(iQtdeItem - iEstoqueItem);

      BaixaEstoque(iQtdeItem,qAux3.FieldByName('IDFICHATECNICA').AsInteger);
      qAux3.Next;
    end;

    // fim - processamento dos dados de estoque dos itens do pedido

    qAux.Close;
    qAux.SQL.Text := ' SELECT IDITEM,QTDE,F.ESTOQUEMINIMO,I.IDFICHATECNICA,F.PONTOPEDIDO,F.ESTOQUE FROM CRMITEMFICHAMOVIMENTO (nolock) I ' +
                     ' INNER JOIN CRMFICHATECNICA F ON F.IDFICHATECNICA = I.IDFICHATECNICA  ' +
                     ' WHERE IDMOV = ' +  dmPedido.cdsPedidoIDMOV.AsString;// +  ' AND F.ESTOQUEMANUAL <> ''S'' ';
    qAux.Open;

    MostraTelaReposicao := False;

    while not qAux.Eof do
    begin
      if ((qAux.FieldByName('ESTOQUE').AsInteger - qAux.FieldByName('QTDE').AsInteger) <= qAux.FieldByName('PONTOPEDIDO').AsInteger) then
      begin
        MostraTelaReposicao := True;

        SQLExecute (' UPDATE CRMITEMFICHAMOVIMENTO SET QTDE = QTDE + ' + qAux.FieldByName('ESTOQUEMINIMO').AsString +
                   ',' + ' QTDEBAIXADA = QTDEBAIXADA + ' + qAux.FieldByName('ESTOQUEMINIMO').AsString +
                   ' WHERE IDITEM = ' + qAux.FieldByName('IDITEM').AsString);

        BaixaEstoqueFicha(qAux.FieldByName('IDFICHATECNICA').AsInteger,qAux.FieldByName('QTDE').AsInteger);
//        RetornaEstoqueFicha(qAux.FieldByName('IDFICHATECNICA').AsInteger,qAux.FieldByName('ESTOQUEMINIMO').AsInteger + qAux.FieldByName('QTDE').AsInteger); 14/09/22
      end;

      qAux.Next;
    end;

    //Verifica
    if MostraTelaReposicao then
    begin
      SQLExecute('INSERT INTO CRMMOVRELAC (CODCOLORIGEM,IDMOVORIGEM,CODCOLDESTINO,IDMOVDESTINO) ' +
                 ' VALUES (1,' + IntToStr(chv) + ',1,' + dmPedido.cdsPedidoIDMOV.AsString + ')');
//      dmPedido.sqlItemFicha.CommandText := dmPedido.sqlReposicao;
//      dmPedido.sqlItemFichaLote.CommandText := dmPedido.sqlReposicaoLote;

      if frmCadRepoEstoqueFicha <> nil then
        frmCadRepoEstoqueFicha.Show
      else
      begin
        Application.CreateForm(TfrmCadRepoEstoqueFicha,frmCadRepoEstoqueFicha);
        frmCadRepoEstoqueFicha.ShowModal;
      end;
    end;

    dmPedido.cdsPedido.Locate('IDMOV', chv, []);

    if not (dmPedido.cdsPedido.State in [dsEdit]) then
    dmPedido.cdsPedido.Edit;

    dmPedido.cdsPedidoSTATUSENG.AsString := 'Executando';

    dmPedido.cdsItemPedido.Close;
    dmPedido.cdsItemPedido.Params.ParamByName('IDMOV').AsInteger := dmPedido.cdsPedido.FieldByName('IDMOV').AsInteger;
    dmPedido.cdsItemPedido.Params.ParamByName('CODCOLIGADA').AsInteger := dmPedido.cdsPedido.FieldByName('CODCOLIGADA').AsInteger;
    dmPedido.cdsItemPedido.Open;

    dmPedido.cdsPedido.Post;
    dmPedido.cdsPedido.ApplyUpdates(0);

    //**************************************************************************

    CriaQuery(qMovimento);
    CriaQuery(qFicha);
    CriaQuery(qExclusao);

    qMovimento.SQL.Text := ' SELECT * FROM CRMMOVIMENTO WHERE CODCOLIGADA = ' + IntToStr(dmPedido.cdsPedido.FieldByName('CODCOLIGADA').AsInteger) + ' AND IDMOV = ' + IntToStr(IdMovRepo);
    qMovimento.Open;

    qFicha.SQL.Text := ' SELECT * FROM CRMITEMFICHAMOVIMENTO WHERE CODCOLIGADA = ' + IntToStr(dmPedido.cdsPedido.FieldByName('CODCOLIGADA').AsInteger) + ' AND IDMOV = ' + IntToStr(IdMovRepo);
    qFicha.Open;

    if (not qMovimento.isEmpty) and (qFicha.IsEmpty) then
    begin
       qExclusao.SQL.Text := ' DELETE FROM CRMMOVIMENTO WHERE CODCOLIGADA = ' + IntToStr(dmPedido.cdsPedido.FieldByName('CODCOLIGADA').AsInteger) + ' AND IDMOV = ' + IntToStr(IdMovRepo);
       qExclusao.ExecSQL;
    end;

    FreeAndNil(qMovimento);
    FreeAndNil(qFicha);
    FreeAndNil(qExclusao);
    //**************************************************************************

    Application.MessageBox('Estoque de Planejamento empenhado com Sucesso !!','CRM',mb_ok + mb_iconInformation);
  end;
  Except
    on E: Exception do
    begin
      Application.MessageBox(PChar('Ocorreu um erro ao tentar empenhar o Estoque !! ' + E.Message),'CRM',mb_ok + MB_ICONERROR);
    end;
  end;

  FreeAndNil(qAux);
  FreeAndNil(qAux2);
  FreeAndNil(qAux3);
  FreeAndNil(qInsert);
end;

procedure TfrmVisaoPedido.Engenharia1Click(Sender: TObject);
var CID, txt,sIdMov :string;
    i, chv,idmov : Integer;
    ErroDataEmissao  : Boolean;
begin
  inherited;
  if cxGrid1DBTableView1.Controller.SelectedRowCount = 0 then
  begin
   Application.MessageBox(' Aviso: Nenhum Registro Selecionado !', 'CRMi', MB_ICONEXCLAMATION or MB_OK);
   exit;
  end;

  ErroDataEmissao := False;

  for i:= 0 to cxGrid1DBTableView1.Controller.SelectedRowCount - 1 do
  begin
    chv := cxGrid1DBTableView1.Controller.SelectedRecords[i].Values[cxGrid1DBTableView1IDMOV.Index];
    dmPedido.cdsPedido.Locate('IDMOV', chv, []);

    if dmPedido.cdsPedidoDATAENTREGA.AsDateTime < dmPedido.cdsPedidoDATAEMISSAO.AsDateTime then
    begin
      ErroDataEmissao := True;
      Break;
    end;
  end;

  if ErroDataEmissao then
  begin
   Application.MessageBox(' Aviso: Existe pedido com Data de Entrega anterior à Data de Emissão! !', 'CRMi', MB_ICONEXCLAMATION or MB_OK);
   exit;
  end;

  if (dmPedido.cdsPedidoSTATUSENG.AsString = '') and (SQLExecuteRetornoString('SELECT STATUSENG FROM CRMMOVIMENTO WHERE CODCOLIGADA = ' + dmPedido.cdsPedidoCODCOLIGADA.AsString + ' AND IDMOV = ' + dmPedido.cdsPedidoIDMOV.AsString, 'STATUSENG') <> '' ) then
  begin
   Application.MessageBox(' Aviso: Movimento alterado por outro usuário, favor atualizar a pesquisa antes de prosseguir!', 'CRMi', MB_ICONEXCLAMATION or MB_OK);
   exit;
  end;

  for i:= 0 to cxGrid1DBTableView1.Controller.SelectedRowCount - 1 do
  begin
    chv := cxGrid1DBTableView1.Controller.SelectedRecords[i].Values[cxGrid1DBTableView1IDMOV.Index];
    dmPedido.cdsPedido.Locate('IDMOV', chv, []);

    if CID <> '' then
      CID := CID + ',';

    CID := CID + INTTOSTR( dmPedido.cdsPedidoIDMOV.AsInteger );
  end;

  if CID <> '' then
  begin
    with dmPrincipal.sqlAux1 do
    begin
      Close;
      CommandText := ' SELECT * FROM CRMMOVIMENTO ' +
                     ' WHERE IDMOV IN ( ' + CID + ' ) ' +
                     ' AND INTEGRADO = ''S'' ';
      Open;

      if not ( IsEmpty ) then
      begin
        Application.MessageBox( 'Existe movimento já integrado na Seleção. Atualize a visão!', 'CRMi', MB_ICONWARNING );
        exit;
      end;
    end;
  end;

  if (dmPedido.cdsPedidoFINALIDADE.AsString = '') and (dmPedido.cdsPedidoSTATUS.AsString = 'Pedido de Venda') then
  begin
    Application.MessageBox( 'Finalidade do movimento não informada. Atualize o cadastro!', 'CRMi', MB_ICONWARNING );
    exit;
  end;

  if (Application.MessageBox('Deseja Gerar Movimento(s) de Engenharia através dos Pedido(s) Selecionado(s) ?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
  begin
    for i:= 0 to cxGrid1DBTableView1.Controller.SelectedRowCount - 1 do
    begin
      chv := cxGrid1DBTableView1.Controller.SelectedRecords[i].Values[cxGrid1DBTableView1IDMOV.Index];
      dmPedido.cdsPedido.Locate('IDMOV', chv, []);

      idmov :=  CopiaPedidoStatus(dmPedido.cdsPedidoIDMOV.AsInteger,0,'Engenharia',dmPedido.cdsPedidoSTATUS.AsString,false,true,
                                  dmPedido.cdsPedidoNUMEROMOV.AsString);

      if idmov > 0 then
      begin
        if (sIdMov = '') then
          sIdMov := IntToStr(idmov)
        else
          sIdMov := sIdMov + ',' + IntToStr(idmov);

        dmPedido.cdsPedido.Edit;
        dmPedido.cdsPedidoSTATUSENG.AsString := 'Concluído';

        if dmPedido.cdsPedidoDATAFECHAMENTO.IsNull then
          dmPedido.cdsPedidoDATAFECHAMENTO.AsDateTime := Date;

        if (Trim(dmPedido.cdsPedidoUSUARIOVALIDADOR.AsString) = '') then
        begin
          dmPedido.cdsPedidoUSUARIOVALIDADOR.AsString := fGetNomeUsuario;
          dmPedido.cdsPedidoDATAVALIDADOR.AsDateTime := Now;
        end;

//        dmPedido.cdsPedidoUSUARIOVALIDADORALT.AsString := fGetNomeUsuario;
//        dmPedido.cdsPedidoDATAVALIDADORALT.AsDateTime := Now;

        dmPedido.cdsItemPedido.Close;
        dmPedido.cdsItemPedido.Params.ParamByName('IDMOV').AsInteger := dmPedido.cdsPedido.FieldByName('IDMOV').AsInteger;
        dmPedido.cdsItemPedido.Params.ParamByName('CODCOLIGADA').AsInteger := dmPedido.cdsPedido.FieldByName('CODCOLIGADA').AsInteger;
        dmPedido.cdsItemPedido.Open;

        dmPedido.SalvaLogAuditoria := False;
        dmPedido.cdsPedido.Post;
        dmPedido.cdsPedido.ApplyUpdates(0);
        dmPedido.SalvaLogAuditoria := True;
      end;

    end;

    if (sIdMov <> '') then
      Application.MessageBox(PChar('Movimento(s) ' + sIdMov + ' de Engenharia Criado(s) com Sucesso !!'),'CRM',mb_ok + MB_ICONINFORMATION)
    else
      Application.MessageBox('Erro na Geração do Movimento de Engenharia.','CRM',mb_ok + MB_ICONERROR);

    btnAtualizarClick( SENDER );
  end;

end;

procedure TfrmVisaoPedido.EnviarEmail;
var
  SelFileList: TStrings;
  I: Integer;
  DataObject: IDataObject;
  Effect: Integer;
  CLSID_SendMail: TGUID;
  DT: IDropTarget;
  P: TPoint;
begin
  CLSID_SendMail := StringToGUID('{9E56BE60-C50F-11CF-9A2C-00A0C90A90CE}');

  with FileListBox1 do
  begin
    SelFileList := TStringList.Create;
    try
      SelFileList.Capacity := SelCount;
      for i := 0 to FileListBox1.Items.Count - 1 do
        if Selected[i] then
          SelFileList.Add(Items[i]);
      DataObject := GetFileListDataObject(Directory, SelFileList);
    finally
      SelFileList.Free;
    end;
    Effect := DROPEFFECT_NONE;
    CoCreateInstance(CLSID_SendMail, nil, CLSCTX_ALL, IDropTarget, DT);
    DT.DragEnter(DataObject, MK_LBUTTON, P, Effect);
    DT.Drop(DataObject, MK_LBUTTON, P, Effect);
  end;
end;

procedure TfrmVisaoPedido.EscondeValores;
begin
  cxGrid1DBTableView1VALORBRUTO.Visible := False;
  cxGrid1DBTableView1VALORLIQUIDO.Visible := False;
  cxGrid1DBTableView1VALORIPI.Visible := False;
  cxGrid1DBTableView1VALORST.Visible := False;
  cxGrid1DBTableView1COMISSAO.Visible := False;
  cxGrid1DBTableView1DESCONTO.Visible := False;
end;

procedure TfrmVisaoPedido.EstornaPedido(idmov: Integer);
var status, txt :String;
begin
   with dmPrincipal do
    begin
      sqlAux1.Close;
      sqlAux1.CommandText := ' SELECT STATUS FROM TMOV WHERE IDMOV = ' + INTTOSTR( idmov ) +
                             ' AND CODCOLIGADA = ' + IntToStr( dmPedido.cdsPedido.FieldByName( 'CODCOLIGADA' ).AsInteger );
      sqlAux1.Open;

      if sqlAux1.FieldByName('STATUS').VALUE = 'A' THEN
      begin

        sqlAux1.Close;
        sqlAux1.CommandText := ' delete ttrbmov where codcoligada = ' + IntToStr( dmPedido.cdsPedido.FieldByName( 'CODCOLIGADA' ).AsInteger ) +
                               ' and idmov = ' + INTTOSTR( idmov );
        sqlAux1.ExecSQL;

        sqlAux1.Close;
        sqlAux1.CommandText := ' delete titmmovhistorico where codcoligada = ' + IntToStr( dmPedido.cdsPedido.FieldByName( 'CODCOLIGADA' ).AsInteger ) +
                               ' and idmov = ' + INTTOSTR( idmov );
        sqlAux1.ExecSQL;

        sqlAux1.Close;
        sqlAux1.CommandText := ' SELECT * FROM CRMDADOSPEDIDOINTEGRADO (NOLOCK) where CODCOLIGADADESTINO = ' + IntToStr( dmPedido.cdsPedido.FieldByName( 'CODCOLIGADA' ).AsInteger ) +
                               ' and IDMOVDESTINO = ' + INTTOSTR( idmov );
        sqlAux1.Open;
        while not sqlAux1.eof do
        begin
          txt := 'UPDATE CRMITEMMOVIMENTO SET QTDEBAIXADA = QTDEBAIXADA - ' + sqlAux1.FieldByName('QUANTIDADE').AsString +
            ' where codcoligada = ' + sqlAux1.FieldByName('CODCOLIGADAORIGEM').AsString +
            ' and idmov = ' +  sqlAux1.FieldByName('IDMOVORIGEM').AsString + ' AND NSEQITEM = ' + sqlAux1.FieldByName('NSEQITMMOVORIGEM').AsString;
          SQLExecute(txt);
          sqlAux1.Next;
        end;


        sqlAux1.Close;
        sqlAux1.CommandText := ' delete titmmov where codcoligada = ' + IntToStr( dmPedido.cdsPedido.FieldByName( 'CODCOLIGADA' ).AsInteger ) +
                               ' and idmov = ' + INTTOSTR( idmov );
        sqlAux1.ExecSQL;

        sqlAux1.Close;
        sqlAux1.CommandText := ' delete tmovfiscal where codcoligada = ' + IntToStr( dmPedido.cdsPedido.FieldByName( 'CODCOLIGADA' ).AsInteger ) +
                               ' and idmov = ' + INTTOSTR( idmov );
        sqlAux1.ExecSQL;

        sqlAux1.Close;
        sqlAux1.CommandText := ' delete tmovhistorico where codcoligada = ' + IntToStr( dmPedido.cdsPedido.FieldByName( 'CODCOLIGADA' ).AsInteger ) +
                               ' and idmov = ' + INTTOSTR( idmov );
        sqlAux1.ExecSQL;

        sqlAux1.Close;
        sqlAux1.CommandText := ' delete crmmovrelacrm where codcoldestino = ' + IntToStr( dmPedido.cdsPedido.FieldByName( 'CODCOLIGADA' ).AsInteger ) +
                               ' and idmovdestino = ' + INTTOSTR( idmov );
        sqlAux1.ExecSQL;

        sqlAux1.Close;
        sqlAux1.CommandText := ' delete tmov where codcoligada = ' + IntToStr( dmPedido.cdsPedido.FieldByName( 'CODCOLIGADA' ).AsInteger ) +
                               ' and idmov = ' + INTTOSTR( idmov );
        sqlAux1.ExecSQL;

        sqlAux1.Close;
        sqlAux1.CommandText := ' delete CRMDADOSPEDIDOINTEGRADO where CODCOLIGADADESTINO = ' + IntToStr( dmPedido.cdsPedido.FieldByName( 'CODCOLIGADA' ).AsInteger ) +
                               ' and IDMOVDESTINO = ' + INTTOSTR( idmov );
        sqlAux1.ExecSQL;

        sqlAux1.Close;
        sqlAux1.CommandText := ' SELECT * FROM CRMITEMMOVIMENTO where codcoligada = ' + IntToStr( dmPedido.cdsPedido.FieldByName( 'CODCOLIGADA' ).AsInteger ) +
                               ' and idmov = ' + INTTOSTR( idmov ) + ' AND QTDEBAIXADA > 0 ';
        sqlAux1.Open;

        if sqlAux1.IsEmpty then
          status := 'N'
        else
          status := 'P';

        sqlAux1.Close;
        sqlAux1.CommandText := ' UPDATE CRMMOVIMENTO SET INTEGRADO = ' + QuotedStr(status) + ', IDMOVGERADO = null ' +
                               ' , NORDEMGERADO = null,STATUSENG = ''Aguardando'' ' +
                               ' , USUARIOESTORNO = ''' + fGetUsuario + '''' +
                               ' , DATAESTORNO = ' + QuotedStr(FormatDateTime('MM/DD/YYYY', trunc(NOW))) +
                               ' WHERE IDMOV = ' + IntToStr(dmPedido.cdsPedido.FieldByName( 'IDMOV' ).Value);
        sqlAux1.ExecSQL;

        sqlAux2.Close;
        sqlAux2.CommandText := ' SELECT ULTIMODESMEMBRAMENTO, IDMOVCOMPOSICAOEXPEDICAO ' +
                               ' FROM CRMMOVIMENTO ' +
                               ' WHERE CODCOLIGADA = ' + IntToStr( dmPedido.cdsPedido.FieldByName('CODCOLIGADA').AsInteger ) +
                               '   AND IDMOV = ' + IntToStr( dmPedido.cdsPedido.FieldByName('IDMOV').AsInteger );
        sqlAux2.Open;
        if ((sqlAux2.FieldByName('ULTIMODESMEMBRAMENTO').AsInteger = 1) and (sqlAux2.FieldByName('IDMOVCOMPOSICAOEXPEDICAO').AsString <> '')) then
        begin
          sqlAux1.Close;
          sqlAux1.CommandText := 'UPDATE CRMMOVIMENTO SET IDMOVINTEGRACAOPAI = NULL, INTEGRADO = ' + QuotedStr(status) + ', STATUSENG = ''Aguardando'' ' ;
          sqlAux1.CommandText := sqlAux1.CommandText + ' WHERE CODCOLIGADA = 1 AND IDMOV IN (' + sqlAux2.FieldByName('IDMOVCOMPOSICAOEXPEDICAO').AsString + ')' ;
          sqlAux1.CommandText := sqlAux1.CommandText + ' AND STATUS = ' + QuotedStr('Expedição');
          sqlAux1.ExecSQL;
        end;

        sqlAux1.Close;
        sqlAux1.CommandText := '   UPDATE CRMMOVIMENTO SET STATUSEMAIL = 1, STATUSENG = ''Aguardando'' ' ;
        sqlAux1.CommandText := sqlAux1.CommandText + ' WHERE CODCOLIGADA = 1 AND IDMOV = ' + IntToStr( dmPedido.cdsPedido.FieldByName('IDMOV').AsInteger );
        sqlAux1.CommandText := sqlAux1.CommandText + ' AND STATUS = ' + QuotedStr('Expedição');
        sqlAux1.ExecSQL;
       end;
    end;
end;

procedure TfrmVisaoPedido.EtiquetadeExpedio1Click(Sender: TObject);
begin
  inherited;
  CarregaRelatorio('Etiqueta Expedição',['IDMOV'],[dmPedido.cdsPedidoIDMOV.AsString]);
end;

procedure TfrmVisaoPedido.EtiquetadeExpedio21Click(Sender: TObject);
begin
  inherited;
  CarregaRelatorio('Etiqueta Fragil',[],[]);
end;

procedure TfrmVisaoPedido.EtiquetadeQualidade1Click(Sender: TObject);
begin
  inherited;
  CarregaRelatorio('Etiqueta Qualidade',['IDMOV'],[dmPedido.cdsPedidoIDMOV.AsString]);
end;

procedure TfrmVisaoPedido.Expedio1Click(Sender: TObject);
var CID, txt,sIdMov, NovoIdMovComposicao :string;
    i, chv,idmov,idmovorigempedido : Integer;
begin
  inherited;
  if cxGrid1DBTableView1.Controller.SelectedRowCount = 0 then
  begin
   Application.MessageBox(' Aviso: Nenhum Registro Selecionado !', 'CRMi', MB_ICONEXCLAMATION or MB_OK);
   exit;
  end;

  for i:= 0 to cxGrid1DBTableView1.Controller.SelectedRowCount - 1 do
  begin
    chv := cxGrid1DBTableView1.Controller.SelectedRecords[i].Values[cxGrid1DBTableView1IDMOV.Index];
    dmPedido.cdsPedido.Locate('IDMOV', chv, []);

    if CID <> '' then
      CID := CID + ',';

    CID := CID + INTTOSTR( dmPedido.cdsPedidoIDMOV.AsInteger );
  end;

  if CID <> '' then
  begin
    with dmPrincipal.sqlAux1 do
    begin
      Close;
      CommandText := ' SELECT * FROM CRMMOVIMENTO ' +
                     ' WHERE IDMOV IN ( ' + CID + ' ) ' +
                     ' AND INTEGRADO = ''S'' ';
      Open;

      if not ( IsEmpty ) then
      begin
        Application.MessageBox( 'Existe movimento já integrado na Seleção. Atualize a visão!', 'CRMi', MB_ICONWARNING );
        exit;
      end;
    end;
  end;

  if (Application.MessageBox('Deseja Gerar Movimento(s) de Expedição através dos Pedido(s) Selecionado(s) ?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
  begin
    for i:= 0 to cxGrid1DBTableView1.Controller.SelectedRowCount - 1 do
    begin
      chv := cxGrid1DBTableView1.Controller.SelectedRecords[i].Values[cxGrid1DBTableView1IDMOV.Index];
      dmPedido.cdsPedido.Locate('IDMOV', chv, []);

      dmPrincipal.sqlAux1.Close;
      dmPrincipal.sqlAux1.CommandText := 'SELECT isnull(ULTIMODESMEMBRAMENTO, 0) ULTIMODESMEMBRAMENTO FROM CRMMOVIMENTO (NOLOCK) WHERE IDMOV = ' + IntToStr(dmPedido.cdsPedidoIDMOV.AsInteger);
      dmPrincipal.sqlAux1.Open;

      idmovorigempedido := RetornaPedidoOriginal(Copy(dmPedido.cdsPedidoNUMEROMOV.AsString,1,6));

      idmov :=  CopiaPedidoStatus(dmPedido.cdsPedidoIDMOV.AsInteger, idmovorigempedido,'Expedição',dmPedido.cdsPedidoSTATUS.AsString,false,true,
                dmPedido.cdsPedidoNUMEROMOV.AsString);

      dmPrincipal.sqlAux1.Close;

      if idmov > 0 then
      begin
        if (sIdMov = '') then
          sIdMov := IntToStr(idmov)
        else
          sIdMov := sIdMov + ',' + IntToStr(idmov);

        if dmPedido.cdsPedidoSTATUS.AsString = 'Pedido de Venda' then
        begin
          dmPedido.cdsPedido.Edit;
          dmPedido.cdsPedidoSTATUSENG.AsString := 'Concluído';

          if dmPedido.cdsPedidoDATAFECHAMENTO.IsNull then
            dmPedido.cdsPedidoDATAFECHAMENTO.AsDateTime := Date;

          dmPedido.cdsItemPedido.Close;
          dmPedido.cdsItemPedido.Params.ParamByName('IDMOV').AsInteger := dmPedido.cdsPedido.FieldByName('IDMOV').AsInteger;
          dmPedido.cdsItemPedido.Params.ParamByName('CODCOLIGADA').AsInteger := dmPedido.cdsPedido.FieldByName('CODCOLIGADA').AsInteger;
          dmPedido.cdsItemPedido.Open;

          dmPedido.cdsPedido.Post;
          dmPedido.cdsPedido.ApplyUpdates(0);
        end
        else
        begin

          txt := 'SELECT CRMITEMMOVIMENTO.NSEQITEM, CRMITEMMOVIMENTO.GERAEXPEDICAO, CRMMOVIMENTO.ULTIMODESMEMBRAMENTO ' +
                 ' FROM CRMITEMMOVIMENTO ' +
	               ' INNER JOIN CRMMOVIMENTO ON CRMMOVIMENTO.CODCOLIGADA = CRMITEMMOVIMENTO.CODCOLIGADA AND CRMMOVIMENTO.IDMOV = CRMITEMMOVIMENTO.IDMOV ' +
                 ' WHERE CRMITEMMOVIMENTO.CODCOLIGADA = 1 AND CRMITEMMOVIMENTO.IDMOV = ' + dmPedido.cdsPedidoIDMOV.AsString;
          with dmPrincipal do
          begin
            sqlAux3.Close;
            sqlAux3.CommandText := txt;
            sqlAux3.Open;
            while not sqlAux3.EOF do
            begin
              txt := 'UPDATE CRMITEMMOVIMENTO SET ENVIADO = ' + iif(sqlAux3.FieldByName('GERAEXPEDICAO').AsInteger = 1, '1', '3') +
                ' WHERE CODCOLIGADA = 1 AND IDMOV = ' + IntToStr(idmov) +
                '   AND NSEQITEM = ' + sqlAux3.FieldByName('NSEQITEM').AsString;
              pExec(txt);

              txt := 'UPDATE crmPedItemAcess SET ENVIADO = ' + iif(sqlAux3.FieldByName('GERAEXPEDICAO').AsInteger = 1, '1', '3') +
                ' WHERE CODCOLIGADA = 1 AND IDMOV = ' + IntToStr(idmov) +
                '   AND nseqitem = ' + sqlAux3.FieldByName('NSEQITEM').AsString;
              pExec(txt);

              txt := 'UPDATE crmPedItemAcess2 SET ENVIADO = ' + iif(sqlAux3.FieldByName('GERAEXPEDICAO').AsInteger = 1, '1', '3') +
                ' WHERE CODCOLIGADA = 1 AND IDMOV = ' + IntToStr(idmov) +
                '   AND nseqitem = ' + sqlAux3.FieldByName('NSEQITEM').AsString;
              pExec(txt);

              sqlAux3.Next
            end;
          end;

          NovoIdMovComposicao := '';

          txt := 'SELECT IDMOVCOMPOSICAO ' +
                 ' FROM CRMMOVIMENTO ' +
                 ' WHERE CODCOLIGADA = 1 AND IDMOV = ' + dmPedido.cdsPedidoIDMOV.AsString;

          with dmPrincipal do
          begin
            sqlAux3.Close;
            sqlAux3.CommandText := txt;
            sqlAux3.Open;

            sqlAux4.Close;
            sqlAux4.CommandText := ' SELECT IDMOV FROM  CRMMOVIMENTO  '  +
                   ' WHERE IDMOV IN ( SELECT IDMOV FROM CRMITEMMOVIMENTO ' +
            ' WHERE IDMOV IN ( ' + sqlAux3.FieldByName('IDMOVCOMPOSICAO').AsString  + ' ) ' +
            '   AND IDMOV <> ' + dmPedido.cdsPedidoIDMOV.AsString +
            ' 	AND GERAEXPEDICAO IS NULL ' +
            '   AND ENVIADO = 1 ) ' +


            ' AND IDMOV NOT IN ( SELECT IDMOV FROM CRMITEMMOVIMENTO ' +
            ' WHERE IDMOV IN ( ' + sqlAux3.FieldByName('IDMOVCOMPOSICAO').AsString  + ' ) ' +
            '   AND IDMOV <> ' + dmPedido.cdsPedidoIDMOV.AsString +
            ' 	AND GERAEXPEDICAO = 1 ' +
            '   AND ENVIADO = 1 ) ' +
            '   AND STATUS = ''Montagem'' AND CODCOLIGADA = ' + IntToStr(fGetColigada);
            sqlAux4.Open;

            while not sqlAux4.Eof do
            begin
              if NovoIdMovComposicao = '' then
                NovoIdMovComposicao := sqlAux4.FieldByName('IDMOV').AsString
              else
                NovoIdMovComposicao := NovoIdMovComposicao + ', ' + sqlAux4.FieldByName('IDMOV').AsString;

              sqlAux4.Next;
            end;

            if Trim(NovoIdMovComposicao) = '' then
              NovoIdMovComposicao :=  dmPedido.cdsPedidoIDMOV.AsString
            else
              NovoIdMovComposicao := NovoIdMovComposicao + ', ' + dmPedido.cdsPedidoIDMOV.AsString;

//            sqlAux4.Close;
//            sqlAux4.CommandText := ' SELECT IDPRD, ENVIADO FROM CRMITEMMOVIMENTO ' +
//                                   ' WHERE IDMOV IN ( ' + dmPedido.cdsPedidoIDMOV.AsString  + ' ) ' +
//                                 //  ' AND DESCRICAO NOT LIKE ''CAIXA%'' ' +
//                                   ' AND CODCOLIGADA = ' + IntToStr(fGetColigada) +
//                                   ' ORDER BY ENVIADO DESC ';
//            sqlAux4.Open;

//            if sqlAux4.FieldByName('ENVIADO').AsString = '3' then
//            begin
//              txt := ' UPDATE CRMMOVIMENTO SET STATUSENG = ''Concluído'' '  +
//                     ' WHERE IDMOV IN ( ' + sqlAux3.FieldByName('IDMOVCOMPOSICAO').AsString  + ' ) ' +
//                     ' AND IDMOV IN (SELECT IDMOV FROM CRMITEMMOVIMENTO WHERE IDMOV IN (' + sqlAux3.FieldByName('IDMOVCOMPOSICAO').AsString  + ') AND CODCOLIGADA = ' + IntToStr(fGetColigada) + ' AND ENVIADO <> 1 ' + ')' +
//
////                     ' AND IDMOV NOT IN ( SELECT A.IDMOV FROM CRMITEMMOVIMENTO A INNER JOIN CRMITEMMOVIMENTO B ON ((A.IDMOV IN (' + sqlAux3.FieldByName('IDMOVCOMPOSICAO').AsString  + ')) AND (A.IDMOV <> ' + dmPedido.cdsPedidoIDMOV.AsString  + ')) AND B.IDMOV IN (' + dmPedido.cdsPedidoIDMOV.AsString  + ') AND A.IDPRD = B.IDPRD AND A.NSEQITEM = B.NSEQITEM AND A.ENVIADO <> B.ENVIADO ' + ' ) ' +
//
//                     ' AND STATUS = ''Montagem'' AND CODCOLIGADA = ' + IntToStr(fGetColigada);
//            end
//            else if sqlAux4.FieldByName('ENVIADO').AsString = '1' then
//            begin
//              txt := ' UPDATE CRMMOVIMENTO SET STATUSENG = ''Concluído'' '  +
//                     ' WHERE IDMOV IN ( ' + sqlAux3.FieldByName('IDMOVCOMPOSICAO').AsString  + ' ) ' +
//                     ' AND IDMOV IN (SELECT IDMOV FROM CRMITEMMOVIMENTO WHERE IDMOV IN (' + sqlAux3.FieldByName('IDMOVCOMPOSICAO').AsString  + ') AND CODCOLIGADA = ' + IntToStr(fGetColigada) + ' AND ENVIADO = 1 ' + ')' +
//
////                     ' AND IDMOV NOT IN ( SELECT A.IDMOV FROM CRMITEMMOVIMENTO A INNER JOIN CRMITEMMOVIMENTO B ON ((A.IDMOV IN (' + sqlAux3.FieldByName('IDMOVCOMPOSICAO').AsString  + ')) AND (A.IDMOV <> ' + dmPedido.cdsPedidoIDMOV.AsString  + ')) AND B.IDMOV IN (' + dmPedido.cdsPedidoIDMOV.AsString  + ') AND A.IDPRD = B.IDPRD AND A.NSEQITEM = B.NSEQITEM AND A.ENVIADO <> B.ENVIADO ' + ' ) ' +
//
//                     ' AND STATUS = ''Montagem'' AND CODCOLIGADA = ' + IntToStr(fGetColigada);
//            end
//            else
//            begin
//              txt := ' UPDATE CRMMOVIMENTO SET STATUSENG = ''Concluído'' '  +
//                     ' WHERE IDMOV IN ( ' + dmPedido.cdsPedidoIDMOV.AsString  + ' ) ' +
//                     ' AND STATUS = ''Montagem'' AND CODCOLIGADA = ' + IntToStr(fGetColigada);
//            end;

            txt := ' UPDATE CRMMOVIMENTO SET IDMOVCOMPOSICAO = ' + QuotedStr(NovoIdmovComposicao) + ', STATUSENG = ''Concluído'' '  +
                   ' WHERE IDMOV IN ( SELECT IDMOV FROM CRMITEMMOVIMENTO ' +
            ' WHERE IDMOV IN ( ' + sqlAux3.FieldByName('IDMOVCOMPOSICAO').AsString  + ' ) ' +
            '   AND IDMOV <> ' + dmPedido.cdsPedidoIDMOV.AsString +
            ' 	 AND GERAEXPEDICAO IS NULL ' +
            '   AND ENVIADO = 1 ) ' +


            ' AND IDMOV NOT IN ( SELECT IDMOV FROM CRMITEMMOVIMENTO ' +
            ' WHERE IDMOV IN ( ' + sqlAux3.FieldByName('IDMOVCOMPOSICAO').AsString  + ' ) ' +
            '   AND IDMOV <> ' + dmPedido.cdsPedidoIDMOV.AsString +
            ' 	 AND GERAEXPEDICAO = 1 ' +
            '   AND ENVIADO = 1 ) ' +
                   ' AND STATUS = ''Montagem'' AND CODCOLIGADA = ' + IntToStr(fGetColigada);

            pExec(txt);

            txt := ' UPDATE CRMMOVIMENTO SET IDMOVCOMPOSICAO = ' + QuotedStr(NovoIdmovComposicao) + ', STATUSENG = ''Concluído'' '  +
                   ' WHERE IDMOV IN ( ' + dmPedido.cdsPedidoIDMOV.AsString  + ' ) ' +
                   ' AND STATUS = ''Montagem'' AND CODCOLIGADA = ' + IntToStr(fGetColigada);

            pExec(txt);
          end;

          sp_VERIFICA_EXPEDICAO_EMISSAO.ParamByName('@CODCOLIGADA').AsInteger := fGetColigada;
          sp_VERIFICA_EXPEDICAO_EMISSAO.ParamByName('@NUMEROMOV').AsString  := Copy(dmPedido.cdsPedidoNUMEROMOV.AsString, 1, 6);
          sp_VERIFICA_EXPEDICAO_EMISSAO.Prepared := true;
          sp_VERIFICA_EXPEDICAO_EMISSAO.ExecProc;
        end;
      end;


      if (sIdMov <> '') then
      begin
        with dmPedido do
        begin
//          sqlAux1.Close;
//          sqlAux1.CommandText := ' UPDATE CRMMOVIMENTO SET USUARIOVALIDADRALT = ' + QuotedStr(fGetUsuario) +
//                                 ' , DATAVALIDADORALT = ' + QuotedStr(FormatDateTime('MM/DD/YYYY HH:NN:SS', NOW)) +
//                                 ' WHERE IDMOV IN (' + SIdMov + ')';
//          sqlAux1.ExecSQL;
        end;

        Application.MessageBox(PChar('Movimento(s) ' + sIdMov + ' de Expedição Criado(s) com Sucesso !!'),'CRM',mb_ok + MB_ICONINFORMATION)
      end
      else
        Application.MessageBox('Erro na Geração do Movimento de Expedição.','CRM',mb_ok + MB_ICONERROR);

      btnAtualizarClick( SENDER );
    end;
  end;
end;



procedure TfrmVisaoPedido.FollowUp1Click(Sender: TObject);
begin
  inherited;
//  if (dmPedido.cdsPedidoIDFOLLOWUP.AsInteger <> 0) and (Application.MessageBox('Deseja inserir um novo Follow-Up?', 'CRMi', MB_YESNO+MB_ICONQUESTION) = id_yes) then
//    frmCadFollowUp := TfrmCadFollowUp.Create(Application, dmPedido.cdsPedidoCODCOLCFO.AsInteger, 0, dmPedido.cdsPedidoIDMOV.AsInteger, dmPedido.cdsPedidoCODCFO.AsString, true)
//  else
    frmCadFollowUp := TfrmCadFollowUp.Create(Application, dmPedido.cdsPedidoCODCOLCFO.AsInteger, dmPedido.cdsPedidoIDFOLLOWUP.AsInteger, dmPedido.cdsPedidoIDMOV.AsInteger, dmPedido.cdsPedidoCODCFO.AsString, true);

  frmCadFollowUp.ShowModal;
end;

procedure TfrmVisaoPedido.FollowUp2Click(Sender: TObject);
begin
  inherited;
  if frmRelFollowUp = nil then
    Application.CreateForm(TfrmRelFollowUp, frmRelFollowUp);
  frmRelFollowUp.ShowModal;
end;

procedure TfrmVisaoPedido.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  frmVisaoPedido := nil;
  FreeAndNil(dmPedido);
end;

procedure TfrmVisaoPedido.FormCreate(Sender: TObject);
begin
  inherited;
  dmPedido := TdmPedido.Create(Self, false);
  cdsPad := dmPedido.cdsPedido;
  sqlPad := dmPedido.sqlPedido;
  bPerfilEng := False;
  Tabela := 'CRMMOVIMENTO';
end;

procedure TfrmVisaoPedido.FormShow(Sender: TObject);
var
  lista :TStringList;
  i: Integer;

begin
  inherited;
  deDataInicial.Date := StartOfTheMonth(Now);
  deDataFinal.Date := EndOfTheMonth(Now);
  integrado := 0;
  engenharia := 0;
  sFiltro := '';
  Filtro := 0;

  if (frmPrincipal.A060411.Enabled) and (not frmPrincipal.A060421.Enabled) then
  begin
    //cmbFiltro2.Enabled := false;
    if cmbFiltro2.Properties.Items.Count = 4 then
    begin
      cmbFiltro2.Properties.Items.Delete(1);
    end;

    EscondeValores;
    bPerfilEng := True;
    Panel1.Enabled := False;
    sFiltro := '4';
  end;

  if (frmPrincipal.A060412.Enabled) and (not frmPrincipal.A060421.Enabled) then
  begin
    //cmbFiltro2.Enabled := false;
    if cmbFiltro2.Properties.Items.Count = 4 then
    begin
      cmbFiltro2.Properties.Items.Delete(1);
    end;

    EscondeValores;
    bPerfilEng := True;
    Panel1.Enabled := False;

    if (sFiltro = '') then
      sFiltro := '5'
    else
      sFiltro := sFiltro + ',' + '5';
  end;


  if (frmPrincipal.A060413.Enabled) and (not frmPrincipal.A060421.Enabled) then
  begin
    //cmbFiltro2.Enabled := false;
    if cmbFiltro2.Properties.Items.Count = 4 then
    begin
      cmbFiltro2.Properties.Items.Delete(1);
    end;

    EscondeValores;
    bPerfilEng := True;
    Panel1.Enabled := False;

    if (sFiltro = '') then
      sFiltro := '6'
    else
      sFiltro := sFiltro + ',' + '6';
  end;

  if (frmPrincipal.A060414.Enabled) and (not frmPrincipal.A060421.Enabled) then
  begin
    //cmbFiltro2.Enabled := false;
    if cmbFiltro2.Properties.Items.Count = 4 then
    begin
      cmbFiltro2.Properties.Items.Delete(1);
    end;

    EscondeValores;
    bPerfilEng := True;
    Panel1.Enabled := False;

    if (sFiltro = '') then
      sFiltro := '7'
    else
      sFiltro := sFiltro + ',' + '7';
  end;

  if (frmPrincipal.A060415.Enabled) and (not frmPrincipal.A060421.Enabled) then
  begin
    //cmbFiltro2.Enabled := false;
    if cmbFiltro2.Properties.Items.Count = 4 then
    begin
      cmbFiltro2.Properties.Items.Delete(1);
    end;

    EscondeValores;
    bPerfilEng := True;
    Panel1.Enabled := False;

    if (sFiltro = '') then
      sFiltro := '8'
    else
      sFiltro := sFiltro + ',' + '8';
  end;

  if (frmPrincipal.A060417.Enabled) and (not frmPrincipal.A060421.Enabled) then
  begin
    //cmbFiltro2.Enabled := false;
    if cmbFiltro2.Properties.Items.Count = 4 then
    begin
      cmbFiltro2.Properties.Items.Delete(1);
    end;

    EscondeValores;
    bPerfilEng := True;
    Panel1.Enabled := False;

    if (sFiltro = '') then
      sFiltro := '9'
    else
      sFiltro := sFiltro + ',' + '9';
  end;

  if cmbFiltro2.Properties.Items.Count = 3 then
  begin
    cmbFiltro2.Enabled := false;
    cmbFiltro2.ItemIndex := 2;
  end;

  if frmPrincipal.A060418.Enabled then
    cmbData.ItemIndex := 4;

  if (sFiltro <> '') then
  begin
    for I := 1 to 9 do
    begin
      if (I <> 2) and (not sFiltro.Contains(IntToStr(i))) then
        cmbFiltro1.Properties.Items.Delete(cmbFiltro1.Properties.FindItemByValue(i).Index);
    end;
  end
  else
  if not (frmPrincipal.A060416.Enabled) then
  begin
    if  (not frmPrincipal.A060421.Enabled) then
    begin
     cmbFiltro1.Properties.Items.Delete(cmbFiltro1.Properties.FindItemByValue(4).Index);
     cmbFiltro1.Properties.Items.Delete(cmbFiltro1.Properties.FindItemByValue(5).Index);
     cmbFiltro1.Properties.Items.Delete(cmbFiltro1.Properties.FindItemByValue(6).Index);
     cmbFiltro1.Properties.Items.Delete(cmbFiltro1.Properties.FindItemByValue(7).Index);
     cmbFiltro1.Properties.Items.Delete(cmbFiltro1.Properties.FindItemByValue(9).Index);
    end;

     cmbFiltro1.Properties.Items.Delete(cmbFiltro1.Properties.FindItemByValue(8).Index);
  end;

  btnCopiar.Enabled := frmPrincipal.A060422.Enabled;

  if (frmPrincipal.A0604.Enabled) and
     (not frmPrincipal.A060411.Enabled) and
     (not frmPrincipal.A060412.Enabled) and
     (not frmPrincipal.A060413.Enabled) and
     (not frmPrincipal.A060414.Enabled) and
     (not frmPrincipal.A060415.Enabled) and
     (not frmPrincipal.A060417.Enabled) then
  begin
    deDataInicial.Date := Now;
    deDataFinal.Date := Now;
    cmbData.ItemIndex := 0;
  end;

  pRefresh;

  JvXPButton3Click(Nil);
end;

procedure TfrmVisaoPedido.GerarReposiodeEstoqueFicha1Click(Sender: TObject);
begin
  inherited;
  if dmPedido.cdsPedido.State in [dsInsert,dsEdit] then
    dmPedido.cdsPedido.Cancel;

  dmPedido.cdsPedido.Append;
  dmPedido.cdsPedidoSTATUS.AsString := 'Reposição de Estoque';

  if frmCadRepoEstoqueFicha <> nil then
    frmCadRepoEstoqueFicha.Show
  else
  begin
    Application.CreateForm(TfrmCadRepoEstoqueFicha,frmCadRepoEstoqueFicha);
    frmCadRepoEstoqueFicha.Show;
  end;
end;

function TfrmVisaoPedido.GetFileListDataObject(const Directory: string;
  Files: TStrings): IDataObject;
type
  PArrayOfPItemIDList = ^TArrayOfPItemIDList;
  TArrayOfPItemIDList = array[0..0] of PItemIDList;
var
  Malloc: IMalloc;
  Root: IShellFolder;
  FolderPidl: PItemIDList;
  Folder: IShellFolder;
  p: PArrayOfPItemIDList;
  chEaten: ULONG;
  dwAttributes: ULONG;
  FileCount: Integer;
  i: Integer;
begin
  Result := nil;
  if Files.Count = 0 then
    Exit;
  OleCheck(SHGetMalloc(Malloc));
  OleCheck(SHGetDesktopFolder(Root));
  OleCheck(Root.ParseDisplayName(0, nil,
    PWideChar(WideString(Directory)),
    chEaten, FolderPidl, dwAttributes));
  try
    OleCheck(Root.BindToObject(FolderPidl, nil, IShellFolder,
      Pointer(Folder)));
    FileCount := Files.Count;
    p := AllocMem(SizeOf(PItemIDList) * FileCount);
    try
      for i := 0 to FileCount - 1 do
      begin
        OleCheck(Folder.ParseDisplayName(0, nil,
          PWideChar(WideString(Files[i])), chEaten, p^[i],
          dwAttributes));
      end;
      OleCheck(Folder.GetUIObjectOf(0, FileCount, p^[0], IDataObject,
        nil,
        Pointer(Result)));
    finally
      FreeMem(p);
    end;
  finally
    Malloc.Free(FolderPidl);
  end;
end;


procedure TfrmVisaoPedido.JvXPButton2Click(Sender: TObject);
begin
  SalvarGrid(cxGridDBTableView1,self.Name);
end;

procedure TfrmVisaoPedido.JvXPButton3Click(Sender: TObject);
begin

  CarregarGrid(cxGridDBTableView1,self.Name);

end;

procedure TfrmVisaoPedido.JvXPButton4Click(Sender: TObject);
begin
  CarregarGridPadrao(cxGridDBTableView1);
end;

procedure TfrmVisaoPedido.JvXPButton5Click(Sender: TObject);
begin
  Application.CreateForm(TfrmColunasGrid, frmColunasGrid);
  frmColunasGrid.grid := cxGridDBTableView1;
  frmColunasGrid.ShowModal;
end;

procedure TfrmVisaoPedido.cmbDataPropertiesChange(Sender: TObject);
begin
  inherited;
  deDataInicial.Enabled := cmbData.ItemIndex <> 4;
  deDataFinal.Enabled := cmbData.ItemIndex <> 4;
end;

procedure TfrmVisaoPedido.cmbFiltro1Click(Sender: TObject);
begin
  inherited;
  filtro := cmbFiltro1.Properties.Items.Items[cmbFiltro1.ItemIndex].Value;
  btnAtualizarClick(Sender);
end;

procedure TfrmVisaoPedido.cmbFiltro2Click(Sender: TObject);
begin
  inherited;
  integrado := cmbFiltro2.Properties.Items.Items[cmbFiltro2.ItemIndex].Value;
  btnAtualizarClick(Sender);
end;

procedure TfrmVisaoPedido.cmbfiltro3Click(Sender: TObject);
begin
  inherited;
  engenharia := cmbFiltro3.Properties.Items.Items[cmbFiltro3.ItemIndex].Value;
  btnAtualizarClick(Sender);
end;

procedure TfrmVisaoPedido.ConfiguraBloqueio;
begin
  VisualizarTotalSelecioando1.Enabled := not ((dmpedido.cdsPedidoSTATUS.AsString = 'Engenharia') or (dmpedido.cdsPedidoSTATUS.AsString = 'Planejamento') or (dmpedido.cdsPedidoSTATUS.AsString = 'Corte') or
       (dmpedido.cdsPedidoSTATUS.AsString = 'Montagem') or (dmpedido.cdsPedidoSTATUS.AsString = 'Expedição'));
end;

procedure TfrmVisaoPedido.ConfiguraColunasGrid;
var i : Integer;
begin
  JvXPButton3Click(Nil);

  for I := 0 to cxGridDBTableView1.ColumnCount - 1 do
  begin
    if cxGridDBTableView1.Columns[i].Visible then

    cxGridDBTableView1.Columns[i].Visible := not (((dmpedido.cdsPedidoSTATUS.AsString = 'Engenharia') or (dmpedido.cdsPedidoSTATUS.AsString = 'Planejamento') or (dmpedido.cdsPedidoSTATUS.AsString = 'Corte') or
       (dmpedido.cdsPedidoSTATUS.AsString = 'Montagem') or (dmpedido.cdsPedidoSTATUS.AsString = 'Expedição')) and (cxGridDBTableView1.Columns[i].tag = 1));

  end;
end;

procedure TfrmVisaoPedido.CopiaDescFichaTecnica (idmovorig,idmovdest :Integer; tipo :String;
iditemorig,iditemdest,iditmseq :Integer);
var
  qAux :TSQLQuery;
  txt :String;
begin
   CriaQuery(qAux);
   qAux.Close;

   if tipo = 'I' then
   begin
     qAux.SQL.Text :=  ' SELECT CODCOLIGADA,IDFICHATECNICA,IDMOV,TIPO,IDITEM,DESCRICAO,   ' +
                       ' ACABAMENTO,CHAPA,DESENHO,INCLUSAOPC, DIMENSAO                    ' +
                       ' FROM CRMITMFICHATECNICADESC  (NOLOCK)                            ' +
                       ' WHERE IDMOV = :IDMOV                                             ' +
                       ' AND CODCOLIGADA = :CODCOLIGADA                                   ' +
                       ' AND TIPO = :TIPO                                                 ' ;

     qAux.ParamByName('IDMOV').AsInteger := idmovorig;
     qAux.ParamByName('CODCOLIGADA').AsInteger := fGetColigada;
     qAux.ParamByName('TIPO').AsString := tipo;
     qAux.Open;

   end
   else
   begin
     qAux.SQL.Text := ' SELECT CODCOLIGADA,IDFICHATECNICA,IDMOV,TIPO,IDITEM,DESCRICAO,   ' +
                      ' ACABAMENTO,CHAPA,DESENHO,INCLUSAOPC, DIMENSAO, MATERIAL, PROCESSO                    ' +
                      ' FROM CRMITMFICHATECNICADESC  (NOLOCK)                            ' +
                      ' WHERE IDMOV = :IDMOV                                             ' +
                      ' AND CODCOLIGADA = :CODCOLIGADA                                   ' +
                      ' AND TIPO = :TIPO                                                 ' +
                      ' AND IDITEM = :IDITEM                                     ' ;

     qAux.ParamByName('IDMOV').AsInteger := idmovorig;
     qAux.ParamByName('CODCOLIGADA').AsInteger := fGetColigada;
     qAux.ParamByName('TIPO').AsString := tipo;
     qAux.ParamByName('IDITEM').AsInteger := iditemorig;
     qAux.Open;
   end;

   While not qAux.Eof do
   begin
     txt := ' INSERT INTO CRMITMFICHATECNICADESC (CODCOLIGADA,IDFICHATECNICA,IDMOV,TIPO,IDITEM,DESCRICAO,' +
            ' ACABAMENTO,CHAPA,DESENHO,INCLUSAOPC,IDITMSEQ, DIMENSAO, MATERIAL, PROCESSO)                               ' +
            ' VALUES ( ' +  qAux.fieldbyname('CODCOLIGADA').AsString + ',' +
                       qAux.FieldByName('IDFICHATECNICA').AsString + ',' +
                       IntToStr(idmovdest) + ',' +
                       QuotedStr(tipo) + ', '+
                       iif(tipo = 'I', qAux.FieldByName('IDITEM').AsString, IntToStr(iditemdest)) +', '+
                    //   IntToStr(iditemdest)  + ','+
                       QuotedStr(qAux.FieldByName('DESCRICAO').AsString)               + ','+
                       QuotedStr(qAux.FieldByName('ACABAMENTO').AsString)              + ',' +
                       FormataFloatSQL(qAux.FieldByName('CHAPA').AsFloat)              + ',' +
                       QuotedStr(qAux.FieldByName('DESENHO').AsString) +', '+
                       IntToStr(qAux.FieldByName('INCLUSAOPC').AsInteger) +', '+
                       iif(iditmseq = 0, 'NULL', IntToStr(iditmseq)) +', '+
                       QuotedStr(qAux.FieldByName('DIMENSAO').AsString) +   ', '+
                       QuotedStr(qAux.FieldByName('MATERIAL').AsString) +    ', '+
                       QuotedStr(qAux.FieldByName('PROCESSO').AsString) +
             ')';

     dmPrincipal.sqlAux2.Close;
     dmPrincipal.sqlAux2.CommandText := txt;
     dmPrincipal.sqlAux2.ExecSQL;

     qAux.Next;
   end;

   FreeAndNil(qAux);
end;

procedure TfrmVisaoPedido.Corte1Click(Sender: TObject);
var CID,sIdMov,nummov,sSQL :string;
    i, chv,idmov,iQtde,iQtdeItem : Integer;
    qAux,qAux2,qInsert :TSQLQuery;
begin
  inherited;
  if cxGrid1DBTableView1.Controller.SelectedRowCount = 0 then
  begin
   Application.MessageBox(' Aviso: Nenhum Registro Selecionado !', 'CRMi', MB_ICONEXCLAMATION or MB_OK);
   exit;
  end;

  for i:= 0 to cxGrid1DBTableView1.Controller.SelectedRowCount - 1 do
  begin
    chv := cxGrid1DBTableView1.Controller.SelectedRecords[i].Values[cxGrid1DBTableView1IDMOV.Index];
    dmPedido.cdsPedido.Locate('IDMOV', chv, []);

    if CID <> '' then
      CID := CID + ',';

    CID := CID + INTTOSTR( dmPedido.cdsPedidoIDMOV.AsInteger );
  end;

  if CID <> '' then
  begin
    with dmPrincipal.sqlAux1 do
    begin
      Close;
      CommandText := ' SELECT * FROM CRMMOVIMENTO ' +
                     ' WHERE IDMOV IN ( ' + CID + ' ) ' +
                     ' AND INTEGRADO = ''S'' ';
      Open;

      if not ( IsEmpty ) then
      begin
        Application.MessageBox( 'Existe movimento já integrado na Seleção. Atualize a visão!', 'CRMi', MB_ICONWARNING );
        exit;
      end;
    end;
  end;

  if (Application.MessageBox('Deseja Gerar Movimento(s) de Corte através dos Planejamento(s) Selecionado(s) ?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
  begin
    for i:= 0 to cxGrid1DBTableView1.Controller.SelectedRowCount - 1 do
    begin
      chv := cxGrid1DBTableView1.Controller.SelectedRecords[i].Values[cxGrid1DBTableView1IDMOV.Index];
      nummov := cxGrid1DBTableView1.Controller.SelectedRecords[i].Values[cxGrid1DBTableView1NUMEROMOV.Index];

      dmPedido.cdsPedido.Locate('IDMOV', chv, []);

      idmov :=  CopiaPedidoStatus(dmPedido.cdsPedidoIDMOV.AsInteger,0,'Corte',dmPedido.cdsPedidoSTATUS.AsString,false,true,
                                  dmPedido.cdsPedidoNUMEROMOV.AsString,'Aguardando');

      if idmov > 0 then
      begin
        if (sIdMov = '') then
          sIdMov := IntToStr(idmov)
        else
          sIdMov := sIdMov + ',' + IntToStr(idmov);

        dmPedido.cdsPedido.Edit;
        dmPedido.cdsPedidoSTATUSENG.AsString := 'Concluído';

        if dmPedido.cdsPedidoDATAFECHAMENTO.IsNull then
          dmPedido.cdsPedidoDATAFECHAMENTO.AsDateTime := Date;

        dmPedido.cdsItemPedido.Close;
        dmPedido.cdsItemPedido.Params.ParamByName('IDMOV').AsInteger := dmPedido.cdsPedido.FieldByName('IDMOV').AsInteger;
        dmPedido.cdsItemPedido.Params.ParamByName('CODCOLIGADA').AsInteger := dmPedido.cdsPedido.FieldByName('CODCOLIGADA').AsInteger;
        dmPedido.cdsItemPedido.Open;

        dmPedido.cdsPedido.Post;
        dmPedido.cdsPedido.ApplyUpdates(0);
      end;

    end;

    if (sIdMov <> '') then
      Application.MessageBox(PChar('Movimento(s) ' + sIdMov + ' de Corte Criado(s) com Sucesso !!'),'CRM',mb_ok + MB_ICONINFORMATION)
    else
      Application.MessageBox('Erro na Geração do Movimento de Corte.','CRM',mb_ok + MB_ICONERROR);

    btnAtualizarClick( SENDER );
  end;
end;


procedure TfrmVisaoPedido.btIntegrarClick(Sender: TObject);
var
  CID, codtmv, codtmvf, integraMov, integraMovF, movPedido, numeronf,status, txt, Erro: string;
  i, chv, seq, seqf, idmov, iseq: integer;
  bparcial :Boolean;
  ValorTotalBruto,ValorTotalLiquido,ValorTotalItem, ValorIPI,ValorST :Double;
begin
  inherited;
  CID := '';
  codtmv := '';
  codtmvf := '';
  integraMov := '';
  integraMovF := '';

  if not ( cxGrid1DBTableView1.Controller.SelectedRowCount > 0 ) then
  begin
     Application.MessageBox('Aviso: Nenhum Item Selecionado !','CRMi', MB_OK+MB_ICONINFORMATION);
     Exit;
  end;

  for i := 0 to Pred(cxGrid1DBTableView1.Controller.SelectedRowCount) do
  begin
    chv := cxGrid1DBTableView1.Controller.SelectedRecords[i].Values[cxGrid1DBTableView1IDMOV.Index];
    dmPedido.cdsPedido.Locate('IDMOV', chv, []);









  if  (dmPedido.cdsPedidoSTATUS.AsString = 'Expedição') then
  begin
    if dmPedido.cdsPedidoEMBALAGEM.AsString = '' then
      Erro := Erro + 'Embalagem' + #13;

    if dmPedido.cdsPedidoVOLUME.AsString = '' then
      Erro := Erro + 'Volume' + #13;

    if dmPedido.cdsPedidoPESOLIQUIDO.AsString = '' then
      Erro := Erro + 'Peso Líquido' + #13;

    if dmPedido.cdsPedidoPESOBRUTO.AsString = '' then
      Erro := Erro + 'Peso Bruto' + #13;
  end;

  if dmPedido.cdsPedidoSTATUS.AsString = 'Expedição' then
  begin
    dmPedido.cdsItemPedido.DisableControls;
    dmPedido.cdsItemPedido.First;

    while not dmPedido.cdsItemPedido.Eof do
    begin
      if ((dmPedido.cdsItemPedido.FieldByName('ENVIADO').AsInteger = 1) or (dmPedido.cdsItemPedido.FieldByName('ENVIADO').AsInteger = 4)) then
      begin
        if (dmPedido.cdsItemPedidoVOLUME.AsString = '') then
        begin
          Erro := Erro + 'Itens com Volume em Branco' + #13;
          break;
        end;

        if not (dmPedido.cdsItemPedidoPesoLiquido.AsFloat > 0) then
        begin
          Erro := Erro + 'Itens com Peso Liq. Vazio' + #13;
          break;
        end;
      end;

      dmPedido.cdsItemPedido.Next;
    end;

    dmPedido.cdsItemPedido.First;
    dmPedido.cdsItemPedido.EnableControls;
  end;

  if  (dmPedido.cdsPedidoSTATUS.AsString = 'Expedição') then
  begin
    if (dmPedido.cdsPedidoLOTERAL7032.AsString = '') and (dmPedido.cdsPedidoLOTERAL7035.AsString = '') and
    (dmPedido.cdsPedidoLOTEPRETORAL9011.AsString = '') and (dmPedido.cdsPedidoLOTEMUNSELLN65.AsString = '') and
    (dmPedido.cdsPedidoLOTELARANJAMUNSELL25.AsString = '') and (dmPedido.cdsPedidoESPECIALLOTE.AsString = '') then
      Erro := Erro + 'Preencher pelo menos um campo em Lotes de Cores' + #13;

    if (dmPedido.cdsPedidoINSPECAOFINAL.AsString = '') then
      Erro := Erro + 'Inspeção Final' + #13;
  end;

  if Trim(Erro) <> '' then
  begin
    Application.MessageBox(PChar('Atenção, campos obrigatórios:' + #13 + #13 + Erro), 'CRMi', MB_ICONWARNING);
    Exit;
  end;


















    if CID <> '' then CID := CID + ',';

    CID := CID + INTTOSTR( dmPedido.cdsPedidoIDMOV.AsInteger );
  end;

  if CID <> '' THEN
  begin
    with dmPrincipal do
    begin
      sqlAux1.Close;
      sqlAux1.CommandText := ' SELECT IDMOV FROM CRMMOVIMENTO ' +
                             ' WHERE IDMOV IN ( ' + CID + ' ) ' +
                             '   AND INTEGRADO = ''S'' ';
      sqlAux1.Open;

      if not ( sqlAux1.IsEmpty ) then
      begin
        Application.MessageBox( 'Existe movimento já integrado na Seleção. Atualize a visão!', 'CRMi', MB_ICONWARNING );
        exit;
      end;

      sqlAux1.Close;
      sqlAux1.CommandText := ' SELECT IDMOV FROM CRMMOVIMENTO ' +
                             ' WHERE IDMOV IN ( ' + CID + ' ) ' +
                             '   AND STATUSENG = ''Concluído''';
      sqlAux1.Open;

      if not ( sqlAux1.IsEmpty ) then
      begin
        Application.MessageBox( 'Existe movimento já Concluído na Seleção. Atualize a visão!', 'CRMi', MB_ICONWARNING );
        exit;
      end;




      sqlAux1.Close;
      sqlAux1.CommandText := ' SELECT IDMOV FROM CRMMOVIMENTO ' +
                             ' WHERE IDMOV IN ( ' + CID + ' ) ' +
                             '   AND STATUS = ''Bloqueado'' ';
      sqlAux1.Open;

      if not ( sqlAux1.IsEmpty ) then
      begin
        Application.MessageBox( 'Existe Pedido/Orçamento Bloqueado na Seleção. Atualize a visão!', 'CRMi', MB_ICONWARNING );
        exit;
      end;

      sqlAux1.Close;
      sqlAux1.CommandText := ' SELECT IDMOV FROM CRMMOVIMENTO ' +
                             ' WHERE IDMOV IN ( ' + CID + ' ) ' +
                             '   AND STATUS = ''Orçamento Perdido'' ';
      sqlAux1.Open;

      if not ( sqlAux1.IsEmpty ) then
      begin
        Application.MessageBox( 'Existe Orçamento Perdido na Seleção. Atualize a visão!', 'CRMi', MB_ICONWARNING );
        exit;
      end;

      sqlAux1.Close;
      sqlAux1.CommandText := ' SELECT IDMOV FROM CRMMOVIMENTO ' +
                             ' WHERE IDMOV IN ( ' + CID + ' ) ' +
                             '   AND STATUS = ''Orçamento/Compra'' ';
      sqlAux1.Open;

      if not ( sqlAux1.IsEmpty ) then
      begin
        Application.MessageBox( 'Existe Orçamento/Compra na Seleção. Atualize a visão!', 'CRMi', MB_ICONWARNING );
        exit;
      end;

      sqlAux1.Close;
      sqlAux1.CommandText := ' SELECT IDMOV FROM CRMMOVIMENTO ' +
                             ' WHERE IDMOV IN ( ' + CID + ' ) ' +
                             '   AND STATUS = ''Cancelado'' ';
      sqlAux1.Open;

      if not ( sqlAux1.IsEmpty ) then
      begin
        Application.MessageBox( 'Existe Cancelamentos na Seleção. Atualize a visão!', 'CRMi', MB_ICONWARNING );
        exit;
      end;

      sqlAux1.Close;
      sqlAux1.CommandText := ' SELECT * FROM CRMMOVIMENTO ' +
                             ' WHERE IDMOV IN ( ' + CID + ' ) ' +
                             '   AND STATUS = ''Orçamento'' ';
      sqlAux1.Open;

      if not ( sqlAux1.IsEmpty ) then
      begin
        Application.MessageBox( 'Existe Orçamento na Seleção. Atualize a visão!', 'CRMi', MB_ICONWARNING );
        exit;
      end;

      sqlAux1.Close;
      sqlAux1.CommandText := ' SELECT * FROM CRMMOVIMENTO ' +
                             ' WHERE IDMOV IN ( ' + CID + ' ) ' +
                             '   AND STATUS = ''Pedido de Venda'' ';
      sqlAux1.Open;

      if not ( sqlAux1.IsEmpty ) then
      begin
        Application.MessageBox( 'Existe Pedido de Venda na Seleção. Atualize a visão!', 'CRMi', MB_ICONWARNING );
        exit;
      end;

      sqlAux1.Close;
      sqlAux1.CommandText := ' SELECT * FROM CRMMOVIMENTO ' +
                             ' WHERE IDMOV IN ( ' + CID + ' ) ' +
                             '   AND STATUS = ''Engenharia'' ';
      sqlAux1.Open;

      if not ( sqlAux1.IsEmpty ) then
      begin
        Application.MessageBox( 'Existe Engenharia na Seleção. Atualize a visão!', 'CRMi', MB_ICONWARNING );
        exit;
      end;

      sqlAux1.Close;
      sqlAux1.CommandText := ' SELECT * FROM CRMMOVIMENTO ' +
                             ' WHERE IDMOV IN ( ' + CID + ' ) ' +
                             '   AND STATUS = ''Planejamento'' ';
      sqlAux1.Open;

      if not ( sqlAux1.IsEmpty ) then
      begin
        Application.MessageBox( 'Existe Planejamento na Seleção. Atualize a visão!', 'CRMi', MB_ICONWARNING );
        exit;
      end;

      sqlAux1.Close;
      sqlAux1.CommandText := ' SELECT IDMOV FROM CRMMOVIMENTO ' +
                             ' WHERE IDMOV IN ( ' + CID + ' ) ' +
                             '   AND STATUS = ''Expedição'' ' +
                             '   AND IDMOV IN (SELECT IDMOVORIGEM FROM CRMMOVRELAC) ';

      sqlAux1.Open;

      if not ( sqlAux1.IsEmpty ) then
      begin
        Application.MessageBox( 'Existe Expedição que foi desmembrada na Seleção. Atualize a visão!', 'CRMi', MB_ICONWARNING );
        exit;
      end;


      sqlAux1.Close;
      sqlAux1.CommandText := ' SELECT IDMOV FROM CRMMOVIMENTO ' +
                             ' WHERE IDMOV IN ( ' + CID + ' ) ' +
                             '   AND ((EMBALAGEM IS NULL) OR ' +
                             '  (VOLUME IS NULL) OR' +
                             '  (PESOLIQUIDO IS NULL) OR' +
                             '  (PESOBRUTO IS NULL)) ';
      sqlAux1.Open;

      if not ( sqlAux1.IsEmpty ) then
      begin
        Application.MessageBox( 'Existe Movimento com Campo Obrigatório sem Preenchimento. Atualize a visão!', 'CRMi', MB_ICONWARNING );
        exit;
      end;
    end;
  end;

  for i := 0 to Pred(cxGrid1DBTableView1.Controller.SelectedRowCount) do
  begin
    chv := cxGrid1DBTableView1.Controller.SelectedRecords[i].Values[cxGrid1DBTableView1IDMOV.Index];
    dmPedido.cdsPedido.Locate('IDMOV', chv, []);

    with dmPrincipal do
    begin
      sqlAux1.Close;
      sqlAux1.CommandText := ' SELECT IDMOV FROM CRMITEMMOVIMENTO WHERE CODCOLIGADA = ' + IntToStr( dmPedido.cdsPedido.FieldByName( 'CODCOLIGADA' ).AsInteger ) +
                             ' AND IDMOV = ' + IntToStr(dmPedido.cdsPedido.FieldByName( 'IDMOV' ).Value);
      sqlAux1.Open;

      IF sqlAux1.IsEmpty then
      begin
        Application.MessageBox('Aviso: Nenhum Item Selecionado !', 'CRMi', MB_ICONEXCLAMATION or MB_OK);
        exit;
      end;
    end;
  end;

  NPedido := '';
  data := 0;
  dataemissao := 0;
  seq  := 1;
  seqf := 1;
  bParcial := False;

  if cxGrid1DBTableView1.Controller.SelectedRowCount = 1 then
  begin
      Application.CreateForm( TfrmIntegraItensRM,frmIntegraItensRM );
      dmPedido.cdsItensRM.Close;
      dmPedido.sqlItensRM.ParamByName('CODCOLIGADA').AsInteger := fgetColigada;
      dmPedido.sqlItensRM.ParamByName('IDMOV').AsInteger := dmPedido.cdsPedido.FieldByName( 'IDMOV' ).Value;
      dmPedido.cdsItensRM.Open;

      frmIntegraItensRM.ShowModal;

      if not bIntegra then
        Exit;


      Application.CreateForm( TfrmTelaGeralModalIntegracao, frmTelaGeralModalIntegracao );
      frmPrincipal.codcfo := dmPedido.cdsPedido.FieldByName( 'CODCFO' ).Value ;
      dmTelaGeralModalIntegracao.cdsCliente.Close;
      dmTelaGeralModalIntegracao.cdsCliente.Params[0].AsInteger := dmPedido.cdsPedido.FieldByName( 'CODCOLCFO' ).AsInteger;
      dmTelaGeralModalIntegracao.sqlCliente.CommandText := dmTelaGeralModalIntegracao.sqlPadraoCliente + ' AND FCFO.CODCFO = ''' + dmPedido.cdsPedido.FieldByName( 'CODCFO' ).AsString + '''';
      dmTelaGeralModalIntegracao.cdsCliente.Open;
      frmPrincipal.fora := 1;
      frmTelaGeralModalIntegracao.ShowModal;
  end
  else
      NPedido := 'sim';

  if (NPedido = '') then
    Exit;

  data := dmPedido.cdsPedido.FieldByName( 'DATAENTREGA' ).AsDateTime ;
  dataemissao := dmPedido.cdsPedido.FieldByName( 'DATAEMISSAO' ).AsDateTime ;
  movPedido := dmPedido.cdsPedido.FieldByName( 'IDMOV' ).AsString;

  with dmPrincipal do
  begin
    sqlAux1.Close;
    sqlAux1.CommandText := ' SELECT ISNULL(MAX(VALAUTOINC),0) + 1 ULTIMO ' +
                           ' FROM GAUTOINC ' +
                           ' WHERE CODCOLIGADA = ' + IntToStr( dmPedido.cdsPedido.FieldByName('CODCOLIGADA').AsInteger ) +
                           '   AND CODAUTOINC = ''IDMOV'' AND ' +
                           '       CODSISTEMA = ''T'' ';
    sqlAux1.Open;

    idmov := sqlAux1.FieldByName('ULTIMO').AsInteger;

    sqlAux1.Close;
    sqlAux1.CommandText := ' UPDATE GAUTOINC SET VALAUTOINC = ' + IntToStr( idmov ) +
                           ' WHERE CODCOLIGADA = ' + IntToStr( dmPedido.cdsPedido.FieldByName('CODCOLIGADA').AsInteger ) +
                           '       AND CODAUTOINC = ''IDMOV'' AND ' +
                           '       CODSISTEMA = ''T'' ';
    sqlAux1.ExecSQL;


    dmPedido.cdsItensRM.First;
    ValorTotalBruto := 0;
    ValorTotalLiquido := 0;
    ValorIPI := 0;
    ValorST := 0;
    ValorTotalItem := 0;

    while not dmPedido.cdsItensRm.Eof do
    begin
       ValorTotalItem := dmPedido.cdsItensRMQTDEBAIXAR.AsFloat * dmPedido.cdsItensRMVALORUNITARIO.AsFloat;
       ValorTotalBruto := ValorTotalBruto + ValorTotalItem;
       ValorIPI := ValorTotalItem * (dmPedido.cdsItensRMALIQUOTAIPI.AsFloat / 100);
       ValorST :=  ValorTotalItem * (dmPedido.cdsItensRMALIQUOTAST.AsFloat / 100);

       ValorTotalLiquido := ValorTotalLiquido + ValorTotalItem +  ValorIPI + ValorST;

       if dmPedido.cdsItensRMQTDEBAIXAR.Value <> dmPedido.cdsItensRMQTDETOTAL.Value then
          bparcial := true;

       dmPedido.cdsItensRm.Next;
    end;


    iSeq := GeraSequencial(dmPedido.cdsPedido.FieldByName( 'IDMOV' ).AsInteger);

    if bparcial then
       numeronf :=  dmPedido.cdsPedido.FieldByName( 'NUMEROMOV' ).AsString + '.' + IntToStr(iseq + 1)
    else
    if iSeq > 0 then
       numeronf :=  dmPedido.cdsPedido.FieldByName( 'NUMEROMOV' ).AsString + '.' + IntToStr(iseq + 1)
    else
       numeronf := dmPedido.cdsPedido.FieldByName( 'NUMEROMOV' ).AsString;

    InsertMov('TMOV',
                       'CODCOLIGADA;IDMOV;CODFILIAL;CODCFO;NUMEROMOV;SERIE;CODTMV;TIPO;STATUS;DATAEMISSAO;NORDEM;CODCPG;VALORBRUTO;' +
                       'VALORLIQUIDO;FRETECIFOUFOB;CODTRA;CODUSUARIO;DATAENTREGA;USUARIOCRIACAO;DATACRIACAO;CODCOLCFO;DATAMOVIMENTO;' +
                       'INTEGRAAPLICACAO;IDNAT;VALOROUTROS;CODRPR;DATASAIDA;CODLOC;' +
                       'MOVIMPRESSO;CODLOCDESTINO;DOCIMPRESSO;FATIMPRESSA;CODMOEVALORLIQUIDO;CODFILIALDESTINO;CODCOLCXA;CODCOLCFOAUX;' +
                       'USARATEIOVALORFIN;DATALANCAMENTO;HORARIOEMISSAO;INTEGRADOAUTOMACAO;VALORSEGURO;PERCENTUALDESC;CODCFOAUX;' +
                       'STATUSEXPORTCONT;HORULTIMAALTERACAO;INDUSOOBJ;INTEGRADOBONUM;VALORBRUTOINTERNO;RECIBONFESTATUS;CAMPOLIVRE1;' +
//                       observacao;'+
                       'dataextra1;ESPECIE;QUANTIDADE;PESOLIQUIDO;PESOBRUTO' ,
                       VarArrayOf( [  dmPedido.cdsPedido.FieldByName( 'CODCOLIGADA' ).AsInteger, idmov,
                                      dmPedido.cdsPedido.FieldByName( 'CODFILIAL' ).AsString,
                                      dmPedido.cdsPedido.FieldByName( 'CODCFO' ).AsString, numeronf,
                                      dmPedido.cdsPedido.FieldByName( 'SERIE' ).AsString,
                                      dmPedido.cdsPedido.FieldByName( 'CODTMV' ).AsString, 'A', 'A',
                                      FormatDateTime('MM/DD/YYYY', trunc(now)), dmPedido.cdsPedido.FieldByName( 'NUMPEDIDO' ).AsString,
                                      dmPedido.cdsPedido.FieldByName( 'CODCPG' ).AsString,
                                      StringReplace(StringReplace(FloatToStr(ValorTotalBruto), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                      StringReplace(StringReplace(FloatToStr(ValorTotalLiquido), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                      dmPedido.cdsPedido.FieldByName( 'TIPOFRETE' ).AsInteger, dmPedido.cdsPedido.FieldByName( 'CODTRA' ).AsString,
                                      fGetUsuario, FormatDateTime('MM/DD/YYYY', trunc(data)), fGetUsuario, FormatDateTime('MM/DD/YYYY', trunc(data)), dmPedido.cdsPedido.FieldByName( 'CODCOLCFO' ).AsInteger,
                                      FormatDateTime('MM/DD/YYYY', trunc(now)), 'T',
                                      dmPedido.cdsPedido.FieldByName( 'IDNAT' ).Value,
                                      StringReplace(StringReplace(FloatToStr(ValorTotalBruto), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                      dmPedido.cdsPedido.FieldByName( 'CODRPR' ).Value, FormatDateTime('MM/DD/YYYY', trunc(data)), dmPedido.cdsPedido.FieldByName( 'CODLOC' ).AsString,
                                      0, dmPedido.cdsPedido.FieldByName( 'CODLOC' ).AsString, 0, 0, 'R$', dmPedido.cdsPedido.FieldByName( 'CODFILIAL' ).AsString, dmPedido.cdsPedido.FieldByName( 'CODCOLIGADA' ).AsInteger, 0, 0,
                                      FormatDateTime('MM/DD/YYYY', trunc(dataemissao)), FormatDateTime('MM/DD/YYYY', trunc(now)), 0, 0, 0, dmPedido.cdsPedido.FieldByName( 'CODCFO' ).AsString, 0, FormatDateTime('MM/DD/YYYY', trunc(now)),
                                      0, 0,
                                      StringReplace(StringReplace(FloatToStr(ValorTotalBruto), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                      0, movPedido,
//                                      copy( dmPedido.cdsPedido.FieldByName('obs').AsString,1,60),
                                      FormatDateTime('MM/DD/YYYY', trunc(NOW)),dmPedido.cdsPedidoEMBALAGEM.AsString,
                                      dmPedido.cdsPedidoVOLUME.AsInteger,
                                      StringReplace(StringReplace(FloatToStr(dmPedido.cdsPedido.FieldByName( 'PESOLIQUIDO' ).AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                      StringReplace(StringReplace(FloatToStr(dmPedido.cdsPedido.FieldByName( 'PESOBRUTO' ).AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase])
                                   ] ) );
    InsertMov('TMOVHISTORICO', 'CODCOLIGADA;IDMOV;HISTORICOLONGO', VarArrayOf( [ dmPedido.cdsPedido.FieldByName( 'CODCOLIGADA' ).AsInteger, idmov, dmPedido.cdsPedido.FieldByName( 'HISTORICO' ).Value] ));

    InsertMov('TMOVFISCAL', 'CODCOLIGADA;IDMOV;CONTRIBUINTECREDENCIADO', VarArrayOf( [ dmPedido.cdsPedido.FieldByName( 'CODCOLIGADA' ).AsInteger, idmov, 1 ] ));

    InsertMov('TMOVCOMPL', 'CODCOLIGADA;IDMOV;OBS', VarArrayOf( [ dmPedido.cdsPedido.FieldByName( 'CODCOLIGADA' ).AsInteger, idmov, dmPedido.cdsPedido.FieldByName('obs').AsString ] ));

    sqlAux1.Close;
    sqlAux1.CommandText := ' SELECT A.*,CASE WHEN A.IDPRD IN (SELECT IDPRDOLD FROM TPRD_1140 (NOLOCK) WHERE CODCOLIGADA = A.CODCOLIGADA) THEN                    ' +
                           ' (SELECT PR.IDPRD FROM TPRD_1140 PR (NOLOCK) WHERE PR.CODCOLIGADA = A.CODCOLIGADA AND PR.IDPRDOLD = A.IDPRD)                         ' +
                           ' ELSE A.IDPRD END IDPRD2,CASE WHEN A.IDPRD  IN (SELECT IDPRDOLD FROM TPRD_1140 (NOLOCK) WHERE CODCOLIGADA = A.CODCOLIGADA) THEN      ' +
                           ' (SELECT PR.CODUNDCONTROLE FROM TPRD_1140 PR (NOLOCK) WHERE PR.CODCOLIGADA = A.CODCOLIGADA AND PR.IDPRDOLD = A.IDPRD)                ' +
                           '  ELSE (SELECT B.CODUNDCONTROLE FROM TPRD B (NOLOCK) WHERE B.CODCOLIGADA = A.CODCOLIGADA AND B.IDPRD = A.IDPRD) END CODUNDCONTROLE2  ' +
                           ' FROM CRMITEMMOVIMENTO A (NOLOCK) , CRMMOVIMENTO C (NOLOCK)                                                                                  ' +
                           ' WHERE A.CODCOLIGADA = ' + IntToStr( dmPedido.cdsPedido.FieldByName( 'CODCOLIGADA' ).AsInteger )                              +
                           '   AND A.IDMOV = ' + IntToStr(dmPedido.cdsPedido.FieldByName( 'IDMOV' ).Value)                                                +
                           '   AND A.ENVIADO = 1 AND A.CODCOLIGADA = C.CODCOLIGADA AND A.IDMOV = C.IDMOV                                                                  ' +
                           ' ORDER BY A.NSEQITEM                                                                                                        ';

    sqlAux1.Open;

    dmPedido.cdsItensRM.First;

    while not dmPedido.cdsItensRM.Eof do
    begin
      if ((dmPedido.cdsItensRMENVIADO.AsInteger = 1) or (dmPedido.cdsItensRMENVIADO.AsInteger = 4)) then
      begin
        ValorTotalItem :=   dmPedido.cdsItensRM.FieldByName('VALORUNITARIO').AsFloat *  dmPedido.cdsItensRM.FieldByName('QTDEBAIXAR').AsFloat;

        if ValorTotalItem < 0 then
          ValorTotalItem := 0;

        InsertMov('TITMMOV',
                                'CODCOLIGADA;IDMOV;NSEQITMMOV;NUMEROSEQUENCIAL;IDPRD;QUANTIDADE;QUANTIDADEORIGINAL;PRECOUNITARIO;CODUND;VALORTOTALITEM;CODRPR;COMISSAOREPRES;' +
                                'PRECOTABELA;DATAEMISSAO;CODFILIAL;PRECOEDITADO;QTDEVOLUMEUNITARIO;CST;RATEIOFRETE;RATEIOSEGURO;' +
                                'RATEIODESC;RATEIODESP;RATEIOEXTRA1;RATEIOEXTRA2;VALSERVICONFE;VALORLIQUIDO;FLAGREFATURAMENTO;QUANTIDADEARECEBER;CODTB2FAT;CODTB3FAT' ,
                                VarArrayOf( [ dmPedido.cdsItensRM.FieldByName('CODCOLIGADA').AsInteger, idmov, seq, seq, dmPedido.cdsItensRM.FieldByName('IDPRD').AsInteger,
                                              StringReplace(StringReplace(FloatToStr(dmPedido.cdsItensRM.FieldByName('QTDEBAIXAR').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                              StringReplace(StringReplace(FloatToStr(dmPedido.cdsItensRM.FieldByName('QTDEBAIXAR').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                              StringReplace(StringReplace(FloatToStr(dmPedido.cdsItensRM.FieldByName('VALORUNITARIO').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                              dmPedido.cdsItensRM.FieldByName('CODUND').AsString,
                                              StringReplace(StringReplace(FloatToStr(ValorTotalItem), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                              dmPedido.cdsPedido.FieldByName( 'CODRPR' ).Value,
                                              StringReplace(StringReplace(FloatToStr(dmPedido.cdsPedido.FieldByName( 'COMISSAO' ).AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                              0, FormatDateTime('MM/DD/YYYY', trunc(now)), dmPedido.cdsPedido.FieldByName( 'CODFILIAL' ).AsString, 1, 1, '000', 0, 0, 0, 0, 0, 0, 0,
                                              StringReplace(StringReplace(FloatToStr(ValorTotalItem), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                              0,
                                              StringReplace(StringReplace(FloatToStr(dmPedido.cdsItensRM.FieldByName('QTDEBAIXAR').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                              dmPedido.cdsItensRM.FieldByName('CODGRUPO').AsString, dmPedido.cdsItensRM.FieldByName('CODSUBGRUPO').AsString
                                              ] ) );

        txt := 'INSERT INTO CRMDADOSPEDIDOINTEGRADO VALUES ( ' +
                  dmPedido.cdsItensRM.FieldByName('CODCOLIGADA').AsString + ',' + dmPedido.cdsItensRM.FieldByName('IDMOV').AsString + ',' + dmPedido.cdsItensRM.FieldByName('NSEQITEM').AsString + ',' +
                  dmPedido.cdsItensRM.FieldByName('CODCOLIGADA').AsString + ',' + IntToStr(idmov) + ',' + IntToStr(seq) + ',' +
                  StringReplace(StringReplace(FloatToStr(dmPedido.cdsItensRM.FieldByName('QTDEBAIXAR').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) + ')';
        pExec(txt);

        InsertMov('TITMMOVHISTORICO', 'CODCOLIGADA;IDMOV;NSEQITMMOV;HISTORICOLONGO', VarArrayOf( [ dmPedido.cdsItensRM.FieldByName('CODCOLIGADA').AsInteger, idmov, seq, dmPedido.cdsItensRM.FieldByName('HISTORICO').Value ] ));

        InsertMov('TTRBMOV', 'CODCOLIGADA;IDMOV;NSEQITMMOV;CODTRB;BASEDECALCULO;BASEDECALCULOCALCULADA;ALIQUOTA;EDITADO;VALOR',
                              VarArrayOf( [ dmPedido.cdsItensRM.FieldByName('CODCOLIGADA').AsInteger, idmov, seq, 'IPI',
                                            StringReplace(StringReplace(FloatToStr(ValorTotalItem), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                            StringReplace(StringReplace(FloatToStr(ValorTotalItem), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                            StringReplace(StringReplace(FloatToStr(dmPedido.cdsItensRM.FieldByName('ALIQUOTAIPI').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                            0,
                                            StringReplace(StringReplace(FloatToStr(ValorTotalItem * (dmPedido.cdsItensRM.FieldByName('ALIQUOTAIPI').AsFloat/100)), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase])
                                            ] )  );

        InsertMov('TTRBMOV', 'CODCOLIGADA;IDMOV;NSEQITMMOV;CODTRB;BASEDECALCULO;BASEDECALCULOCALCULADA;ALIQUOTA;EDITADO;VALOR',
                              VarArrayOf( [ dmPedido.cdsItensRM.FieldByName('CODCOLIGADA').AsInteger, idmov, seq, 'ICMS',
                                            StringReplace(StringReplace(FloatToStr(ValorTotalItem), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                            StringReplace(StringReplace(FloatToStr(ValorTotalItem), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                            StringReplace(StringReplace(FloatToStr(dmPedido.cdsItensRM.FieldByName('ALIQUOTAICMS').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                            0,
                                            StringReplace(StringReplace(FloatToStr(ValorTotalItem * (dmPedido.cdsItensRM.FieldByName('ALIQUOTAICMS').AsFloat)/100), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase])
                                            ] )  );

        InsertMov('TTRBMOV', 'CODCOLIGADA;IDMOV;NSEQITMMOV;CODTRB;BASEDECALCULO;BASEDECALCULOCALCULADA;ALIQUOTA;EDITADO;VALOR',
                              VarArrayOf( [ dmPedido.cdsItensRM.FieldByName('CODCOLIGADA').AsInteger, idmov, seq, 'ICM-ST',
                                            StringReplace(StringReplace(FloatToStr(ValorTotalItem), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                            StringReplace(StringReplace(FloatToStr(ValorTotalItem), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                            StringReplace(StringReplace(FloatToStr(dmPedido.cdsItensRM.FieldByName('ALIQUOTAST').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                            0,
                                            StringReplace(StringReplace(FloatToStr(ValorTotalItem * (dmPedido.cdsItensRM.FieldByName('ALIQUOTAST').AsFloat/100)), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase])
                                            ] )  );


        SQLExecute('UPDATE CRMITEMMOVIMENTO SET QTDEBAIXADA = ISNULL(QTDEBAIXADA,0) +' +
                    StringReplace(StringReplace(FloatToStr(dmPedido.cdsItensRM.FieldByName('QTDEBAIXAR').AsFloat), '.', '',
                    [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) +
                    ' WHERE IDMOV  = ' + dmPedido.cdsPedidoIDMOV.AsString +
                    ' AND NSEQITEM = ' + dmPedido.cdsItensRMNSEQITEM.AsString);

        seq := seq + 1;
      end;

      dmPedido.cdsItensRM.Next;
    end;


 {   sqlAux1.Close;
    sqlAux1.CommandText := ' SELECT * FROM CRMITEMMOVIMENTO WHERE QTDEBAIXADA < QUANTIDADE ';
    sqlAux1.CommandText := sqlAux1.CommandText + ' AND IDMOV = ' + IntToStr(dmPedido.cdsPedido.FieldByName( 'IDMOV' ).Value) ;
    sqlAux1.Open;   }

    if not bParcial then
      status := 'S'
    else
      status := 'P';

    sqlAux1.Close;
    sqlAux1.CommandText := '   UPDATE CRMMOVIMENTO SET INTEGRADO = ' + QuotedStr(status) + ' , IDMOVGERADO = ' + IntToStr(idmov) +
                           ' , NORDEMGERADO = ' +  QuotedStr(numeronf)  + ',STATUSENG = ' + quotedStr(iif(status = 'P','Aguardando','Concluído')) +
                           ' , USUARIOINTEGRACAO = ''' + fGetUsuario + '''';
     if not (dmPedido.cdsPedido.FieldByName( 'DATAINTEGRACAO' ).AsDateTime > 0) then
       sqlAux1.CommandText := sqlAux1.CommandText + ' , DATAINTEGRACAO = ' + QuotedStr(FormatDateTime('MM/DD/YYYY', trunc(NOW)));

     sqlAux1.CommandText := sqlAux1.CommandText + ' WHERE IDMOV = ' + IntToStr(dmPedido.cdsPedido.FieldByName( 'IDMOV' ).Value) ;
     sqlAux1.ExecSQL;

     sqlAux1.Close;
     sqlAux1.CommandText := ' INSERT INTO CRMMOVRELACRM (CODCOLORIGEM,IDMOVORIGEM,CODCOLDESTINO,IDMOVDESTINO) '  +
                            ' VALUES (:CODCOLIGADA,:IDMOVORIGEM,:CODCOLIGADA,:IDMOVDESTINO) ';

     sqlAux1.ParamByName('CODCOLIGADA').AsInteger := fGetColigada;
     sqlAux1.ParamByName('IDMOVORIGEM').AsInteger := dmPedido.cdsPedidoIDMOV.AsInteger;
     sqlAux1.ParamByName('IDMOVDESTINO').AsInteger := idmov;
     sqlAux1.ExecSQL;

     sp_VERIFICA_EXPEDICAO_EMISSAO.ParamByName('@CODCOLIGADA').AsInteger := fGetColigada;
     sp_VERIFICA_EXPEDICAO_EMISSAO.ParamByName('@NUMEROMOV').AsString  := Copy(dmPedido.cdsPedidoNUMEROMOV.AsString, 1, 6);
     sp_VERIFICA_EXPEDICAO_EMISSAO.Prepared := true;
     sp_VERIFICA_EXPEDICAO_EMISSAO.ExecProc;


    sqlAux2.Close;
    sqlAux2.CommandText := ' SELECT ULTIMODESMEMBRAMENTO, IDMOVCOMPOSICAOEXPEDICAO ' +
                           ' FROM CRMMOVIMENTO ' +
                           ' WHERE CODCOLIGADA = ' + IntToStr( dmPedido.cdsPedido.FieldByName('CODCOLIGADA').AsInteger ) +
                           '   AND IDMOV = ' + IntToStr( dmPedido.cdsPedido.FieldByName('IDMOV').AsInteger );
    sqlAux2.Open;
    if ((sqlAux2.FieldByName('ULTIMODESMEMBRAMENTO').AsInteger = 1) and (sqlAux2.FieldByName('IDMOVCOMPOSICAOEXPEDICAO').AsString <> '')) then
    begin
      sqlAux1.Close;
      sqlAux1.CommandText := 'UPDATE CRMMOVIMENTO SET IDMOVINTEGRACAOPAI = ' + IntToStr(dmPedido.cdsPedido.FieldByName('IDMOV').AsInteger) + ',INTEGRADO = ' + quotedStr(status) + ', STATUSENG = ' + quotedStr(iif(status = 'P','Aguardando','Concluído'));
      sqlAux1.CommandText := sqlAux1.CommandText + ' WHERE CODCOLIGADA = 1 AND IDMOV IN (' + sqlAux2.FieldByName('IDMOVCOMPOSICAOEXPEDICAO').AsString + ')' ;
      sqlAux1.CommandText := sqlAux1.CommandText + ' AND STATUS = ' + QuotedStr('Expedição');
      sqlAux1.ExecSQL;
    end;

    sqlAux1.Close;
    sqlAux1.CommandText := 'UPDATE CRMMOVIMENTO SET STATUSEMAIL = 0, STATUSENG = ' + quotedStr(iif(status = 'P','Aguardando','Concluído'));
    sqlAux1.CommandText := sqlAux1.CommandText + ' WHERE CODCOLIGADA = 1 AND IDMOV = ' + IntToStr( dmPedido.cdsPedido.FieldByName('IDMOV').AsInteger );
    sqlAux1.CommandText := sqlAux1.CommandText + ' AND STATUS = ' + QuotedStr('Expedição');
    sqlAux1.ExecSQL;


     Application.MessageBox('Aviso: Movimento Integrado com Sucesso !', 'CRMi', MB_OK);
     //integrado := 1;
     btnAtualizarClick( SENDER );

  end;

end;

procedure TfrmVisaoPedido.btnCopiarClick(Sender: TObject);
var
  txt  :string;
  idMov, ID, iditmseq :integer;
  qAux :TSQLQuery;

begin
  inherited;

  CriaQuery(qAux);

  if MatchText(dmPedido.cdsPedidoSTATUS.AsString, ['Expedição','Engenharia','Planejamento']) then
  begin
    Application.MessageBox('Status não permitido para cópia !!','CRM',mb_ok + MB_ICONWARNING);
    Exit;
  end;

  txt := '';

  ID := GeraCodigo('PVP000000', 'T');
  idMov := id;

  txt := 'INSERT INTO CRMMOVIMENTO '+
                        '(CODCOLIGADA, '+
                         'IDMOV, '+
                         'STATUS, '+
                         'IDTIPOPEDIDO, '+
                         'DATAEMISSAO, '+
                         'DATAENTREGA, '+
                         'PRAZOENTREGA, '+
                         'CODFILIAL, '+
                         'CODCFO, '+
                         'CODCOLCFO, '+
                         'CODLOC, '+
                         'IDNAT, '+
                         'CODCPG, '+
                         'NUMPEDIDO, '+
                         'CODRPR, '+
                         'IDREVISAOORCAMENTO, '+
                         'CONTATOORCAMENTO, '+
                         'TIPOFRETE, '+
                         'CODTRA, '+
                         'HISTORICO, '+
                         'USUARIOCRIACAO, '+
                         'DATACRIACAO, '+
                         'USUARIOALTERACAO, '+
                         'DATAALTERACAO, '+
                         'VALORBRUTO, '+
                         'VALORLIQUIDO, '+
                         'VALORIPI, '+
                         'VALORST, '+
                         'COMISSAO, '+
                         'INTEGRADO, '+
                         'IDMOTIVO, '+
                         'CODTMV, '+
                         'SERIE, '+
                         'STATUSORIGINAL, '+
                         'MOTIVOBLOQUEIO, '+
                         'MOTIVODESBLOQUEIO, '+
                         'USUARIODESBLOQUEIO, '+
                         'DATADESBLOQUEIO, '+
                         'USUARIOBLOQUEIO, '+
                         'DATABLOQUEIO, '+
                         'USUARIOINTEGRACAO, '+
                         'DATAINTEGRACAO, '+
                         'IDMOVGERADO, '+
                         'NORDEMGERADO, '+
                         'USUARIOESTORNO, '+
                         'DATAESTORNO, '+
                         'OBS, '+
                         'USUARIOPVAPROVADO, ' +
                         'DATAPVAPROVADO, ' +
                         'PINTURAEXTINT,			' +
                         'PLACAMONTAGEM,			' +
                         'BASESOLEIRA,			' +
                         'ESPECIALPINTURAEXTINT, ' +
                         'ESPECIALPLACAMONTAGEM, ' +
                         'ESPECIALBASESOLEIRA,   ' +
                         'CAMADAMEDIATEMPO,      ' +
                         'CAMADAMEDIAABRIGADO,   ' +
                         'CAMADAMEDIA,           ' +
                         'LOTERAL7032,           ' +
                         'LOTEMUNSELLN65,        ' +
                         'LOTERAL7035,           ' +
                         'LOTELARANJAMUNSELL25,  ' +
                         'LOTEPRETORAL9011,      ' +
                         'FUNDOPRIMER,           ' +
                         'ESPECIALPINTURAEXTINT2,' +
                         'CAMADAENCONTRADA1,  ' +
                         'CAMADAENCONTRADA2,  ' +
                         'ESPECIALLOTE,       ' +
                         'DESCONTO, '   +
                         'ATIVIDADE, '   +
                         'VALIDADEATIVIDADE, '   +
                         'PEDIDOCOPIADO, ' +
                         'GRAUPROTECAO, ' +
                         'ACESSOPINTURA, ' +
                         'ACESSOMANUTENCAO, ' +
                         'ALIMENTACAOENTRADA, ' +
                         'USUARIOVALIDADOR, ' +
                         'DATAVALIDADOR, ' +
                         'USUARIOVALIDADORALT, ' +
                         'DATAVALIDADORALT, ' +
                         'CLIENTEFINAL, ' +
                         'TENSAONOMINAL, ' +
                         'MODELODISJUNTOR, ' +
                         'DISJUNTORENTRADA, ' +
                         'LATERALPERSONALIZADA, ' +
                          'POLODISJUNTORENTRADA, ' +
                           'POLODISJUNTORALIMENTADOR, ' +
                           'TERMINALDISJUNTORENTRADA, ' +
                           'TERMINALALIMENTADORRENTRADA, ' +
                           'DATAREPROGRAMACAO, ' +
                          'CORRENTECC, ' +
                         'CORRENTENOMINAL, ' +

                         'NUMEROMOV)'   +
                '(SELECT CODCOLIGADA, '+
                        INTTOSTR(ID)+', '+
                        'STATUS, '+
                        'IDTIPOPEDIDO, '+
                        'dateadd(dd,0, datediff(dd,0, getDate())), '+
                        'DATAENTREGA, '+
                        'PRAZOENTREGA, '+
                        'CODFILIAL, '+
                        'CODCFO, '+
                        'CODCOLCFO, '+
                        'CODLOC, '+
                        'IDNAT, '+
                        'CODCPG, '+
                        'NUMPEDIDO, '+
                        'CODRPR, '+
                        'IDREVISAOORCAMENTO, '+
                        'CONTATOORCAMENTO, '+
                        'TIPOFRETE, '+
                        'CODTRA, '+
                        'HISTORICO, '''+
                        fGetUsuario +''', '+
                        'dateadd(dd,0, datediff(dd,0, getDate())), '+
                        'NULL, '+
                        'NULL, '+
                        'VALORBRUTO, '+
                        'VALORLIQUIDO, '+
                        'VALORIPI, '+
                        'VALORST, '+
                        'COMISSAO, '+
                        '''N'', '+
                        'IDMOTIVO, '+
                        '''2.1.32'', '+
                        'SERIE, '+
                        'STATUSORIGINAL, '+
                        'null, '+
                        'null, '+
                        'null, '+
                        'null, '+
                        'null, '+
                        'null, '+
                        'null, '+
                        'null, '+
                        'NULL, '+
                        'NULL, '+
                        'NULL, '+
                        'NULL, '+
                        'OBS, '''+
                        fGetUsuario+''', '+
                        'getDate(), '+
                        'PINTURAEXTINT,		    	' +
                        'PLACAMONTAGEM,		    	' +
                        'BASESOLEIRA,			      ' +
                        'ESPECIALPINTURAEXTINT, ' +
                        'ESPECIALPLACAMONTAGEM, ' +
                        'ESPECIALBASESOLEIRA,   ' +
                        'CAMADAMEDIATEMPO,      ' +
                        'CAMADAMEDIAABRIGADO,   ' +
                        'CAMADAMEDIA,           ' +
                        'LOTERAL7032,           ' +
                        'LOTEMUNSELLN65,        ' +
                        'LOTERAL7035,           ' +
                        'LOTELARANJAMUNSELL25,  ' +
                        'LOTEPRETORAL9011,      ' +
                        'FUNDOPRIMER,           ' +
                        'ESPECIALPINTURAEXTINT2,' +
                        'CAMADAENCONTRADA1,  ' +
                        'CAMADAENCONTRADA2,  ' +
                        'ESPECIALLOTE,       ' +
                        'DESCONTO, '+
                        'ATIVIDADE, '   +
                        'VALIDADEATIVIDADE, '   +
                        '1, ' +
                        'GRAUPROTECAO, ' +
                        'ACESSOPINTURA, ' +
                        'ACESSOMANUTENCAO, ' +
                        'ALIMENTACAOENTRADA, ' +
                         'USUARIOVALIDADOR, ' +
                         'DATAVALIDADOR, ' +
                         'USUARIOVALIDADORALT, ' +
                         'DATAVALIDADORALT, ' +
                         'CLIENTEFINAL, ' +
                         'TENSAONOMINAL, ' +
                         'MODELODISJUNTOR, ' +
                         'DISJUNTORENTRADA, ' +
                         'LATERALPERSONALIZADA, ' +
                          'POLODISJUNTORENTRADA, ' +
                           'POLODISJUNTORALIMENTADOR, ' +
                           'TERMINALDISJUNTORENTRADA, ' +
                           'TERMINALALIMENTADORRENTRADA, ' +
                           'DATAREPROGRAMACAO, ' +
                          'CORRENTECC, ' +
                         'CORRENTENOMINAL, ' +

                        QuotedStr(Format('%6.6d',[idmov]))   +
                   'FROM CRMMOVIMENTO '+
                  'WHERE IDMOV = '+IntToStr(dmPedido.cdsPedidoIDMOV.AsInteger)+' '+
                    'AND CODCOLIGADA = '+IntToStr(dmPedido.cdsPedidoCODCOLIGADA.AsInteger)+') ';


  pExec(txt);

  txt := 'INSERT INTO CRMITEMMOVIMENTO (CODCOLIGADA, '+
                   'IDMOV, '+
                   'NSEQITEM, '+
                   'IDPRD, '+
                   'CODUND, '+
                   'DESCRICAO, '+
                   'QUANTIDADE, '+
                   'SELECAOPRECO, '+
                   'OBSERVACAO, ' +
                   'VALORUNITARIO, '+
                   'VALORTOTAL, '+
                   'VALORMANUAL,' +
                   'DATAENTREGA, '+
                   'PERCENTUALDESCONTO, '+
                   'VALORDESCONTO, '+
                   'DESENHO, '+
                   'HISTORICO, '+
                   'BASEICMS, '+
                   'ALIQUOTAICMS, '+
                   'VALORICMS, '+
                   'BASEIPI, '+
                   'ALIQUOTAIPI, '+
                   'VALORIPI, '+
                   'BASEST, '+
                   'ALIQUOTAST, '+
                   'VALORST, '+
                   'CODSUBGRUPO, '+
                   'VALORQUILO, '+
                   'VALORUNITORIGINAL, '+
                   'DESCONTOACESSORIOS, ' +
                   'DESCONTOBARRAMENTOS, ' +
                   'obsDigitada, '+
                   'TAG, ' +
                   'obsOPC, IDMOVORIGEMCOPIA ) '+
            '(SELECT A.CODCOLIGADA, '+
                    INTTOSTR(ID)+', '+
                   'A.NSEQITEM, '+
                   'A.IDPRD, '+
                   'A.CODUND, '+
                   'A.DESCRICAO, '+
                   'A.QUANTIDADE, '+
                   'A.SELECAOPRECO, '+
                   'A.OBSERVACAO, ' +
                   'A.VALORUNITARIO, '+
                   'A.VALORTOTAL, '+
                   'A.VALORMANUAL,' +
                   'A.DATAENTREGA, '+
                   'A.PERCENTUALDESCONTO, '+
                   'A.VALORDESCONTO, '+
                   'A.DESENHO, '+
                   'A.HISTORICO, '+
                   'A.BASEICMS, '+
                   'A.ALIQUOTAICMS, '+
                   'A.VALORICMS, '+
                   'A.BASEIPI, '+
                   'A.ALIQUOTAIPI, '+
                   'A.VALORIPI, '+
                   'A.BASEST, '+
                   'A.ALIQUOTAST, '+
                   'A.VALORST, '+
                   'A.CODSUBGRUPO, '+
                   'A.VALORQUILO, '+
                   'A.VALORUNITORIGINAL, '+
                   'A.DESCONTOACESSORIOS, ' +
                   'A.DESCONTOBARRAMENTOS, ' +
                   'A.obsDigitada, '+
                   'A.TAG, ' +
                   'A.obsOPC, '+ dmPedido.cdsPedidoIDMOV.AsString +
              'FROM CRMITEMMOVIMENTO A, '+
              'CRMMOVIMENTO B '+
              'WHERE A.CODCOLIGADA = B.CODCOLIGADA AND A.IDMOV = B.IDMOV '+
              'AND A.IDMOV = '+IntToStr(dmPedido.cdsPedidoIDMOV.AsInteger)+' '+
               'AND A.CODCOLIGADA = '+IntToStr(dmPedido.cdsPedidoCODCOLIGADA.AsInteger)+') ';

  pExec(txt);

  CopiaDescFichaTecnica(dmPedido.cdsPedidoIDMOV.AsInteger,idmov,'I',0,0,0);

  with dmPrincipal.sqlAux1 do
  begin
    txt := 'select id,'+
                  'codcoligada,'+
                  'idmov,'+
                  'nseqitem,'+
                  'id_crmEstruVenda,'+
                  'valor, '+
                  'valorOriginal, '+
                  'qtde '+
             'from crmPedItemAcess '+
            'where codcoligada = '+IntToStr(dmPedido.cdsPedidoCODCOLIGADA.AsInteger)+' '+
              'and idmov = '+IntToStr(dmPedido.cdsPedidoIDMOV.AsInteger)+' ';
    Close;
    CommandText := txt;
    Open;

    while not(eof) do
    begin
      id := GeraCodigo('IDPedI_EV', 'C');
      txt := 'insert into crmPedItemAcess(id, '+
                                         'id_crmEstruVenda, '+
                                         'valor, '+
                                         'valorOriginal, '+
                                         'qtde, '+
                                         'codcoligada, '+
                                         'idmov, '+
                                         'nseqitem) '+
                                 'values('+inttostr(id)+', '+
                                          fieldbyname('id_crmEstruVenda').AsString+', '+
                                          StringReplace(fieldbyname('valor').AsString,',','.', [rfReplaceAll,rfIgnoreCase])+', '+
                                          StringReplace(fieldbyname('valorOriginal').AsString,',','.', [rfReplaceAll,rfIgnoreCase])+', '+
                                          StringReplace(fieldbyname('qtde').AsString,',','.', [rfReplaceAll,rfIgnoreCase])+', '+
                                          fieldbyname('codcoligada').AsString+', '+
                                          inttostr(idmov)+', '+
                                          fieldbyname('NSEQITEM').AsString+') ';
      //
      dmPrincipal.sqlAux2.Close;
      dmPrincipal.sqlAux2.CommandText := txt;
      dmPrincipal.sqlAux2.ExecSQL;
      //

      CopiaDescFichaTecnica(dmPedido.cdsPedidoIDMOV.AsInteger,idmov,'P',fieldbyname('id').AsInteger,id,0);

      Next;
    end;

    // estrutura
    txt := 'select codcoligada,'+
                  'NSEQITMMOV,'+
                  'CODCOLPRD,'+
                  'IDPRD,'+
                  'valor,'+
                  'valorOriginal,'+
                  'qtde '+
             'from CRMESTRUVENDAPRODUTOS '+
            'where codcoligada = '+IntToStr(dmPedido.cdsPedidoCODCOLIGADA.AsInteger)+' '+
              'and idmov = '+IntToStr(dmPedido.cdsPedidoIDMOV.AsInteger)+' ';
    Close;
    CommandText := txt;
    Open;

    while not(eof) do
    begin
      id := GeraCodigo( 'IDESTRUVENDAPRODUTOS', 'C' );

      txt := ' INSERT INTO CRMESTRUVENDAPRODUTOS ( '+
                 '             CODCOLIGADA,        '+
                 '             IDMOV,              '+
                 '             NSEQITMMOV,         '+
                 '							ID,                '+
                 '							CODCOLPRD,         '+
                 '							IDPRD,             '+
                 '							VALOR,             '+
                 '              VALORORIGINAL,     '+
                 '							QTDE)              '+
                 '			 VALUES (                  '+
                  IntToStr(FieldByName('codcoligada').AsInteger) +
                  ',' + IntToStr(idMov) +
                  ',' + IntToStr(FieldByName('NSEQITMMOV').AsInteger) +
                  ',' + IntToStr(id) +
                  ',' + IntToStr(FieldByName('CODCOLPRD').AsInteger) +
                  ',' + IntToStr(FieldByName('IDPRD').AsInteger) +
                  ','+ StringReplace(
                    StringReplace( FloatToStr(FieldByName('valor').AsFloat),
                    '.', '', [rfReplaceAll, rfIgnoreCase])
                  , ',', '.', [rfReplaceAll, rfIgnoreCase]) +
                  ','+ StringReplace(
                    StringReplace( FloatToStr(FieldByName('valorOriginal').AsFloat),
                    '.', '', [rfReplaceAll, rfIgnoreCase])
                  , ',', '.', [rfReplaceAll, rfIgnoreCase]) +
                  ',' + StringReplace(
                    StringReplace( FloatToStr(FieldByName('qtde').AsFloat),
                    '.', '', [rfReplaceAll, rfIgnoreCase])
                  , ',', '.', [rfReplaceAll, rfIgnoreCase])  +
                  ')';

      //
      dmPrincipal.sqlAux2.Close;
      dmPrincipal.sqlAux2.CommandText := txt;
      dmPrincipal.sqlAux2.ExecSQL;
      //
      Next;
    end;

    txt := 'select id, '+
                  'codcoligada, '+
                  'idmov, '+
                  'nseqitem, '+
                  'descricao, '+
                  'valor, '+
                  'valorOriginal, '+
                  'qtde, '+
                  'idprd, INCLUSAOPC ' +
             'from crmPedItemAcess2 '+
            'where codcoligada = '+IntToStr(dmPedido.cdsPedidoCODCOLIGADA.AsInteger)+' '+
              'and idmov = '+IntToStr(dmPedido.cdsPedidoIDMOV.AsInteger)+' ';
    Close;
    CommandText := txt;
    Open;


    while not(eof) do
    begin
      // Copia os Itens da Ficha Técnica
      qAux.Close;
      qAux.SQL.Text := ' SELECT DISTINCT I.CODCOLIGADA,IDITMSEQ,I.IDFICHATECNICA, I.INCLUSAOMANUAL,     '    +
                       ' I.IDPRD,I.QTDE,I.IDMOV,IDEXTRA, I.DATACRIACAO, I.USUARIOCRIACAO, I.DATAALTERACAO, I.USUARIOALTERACAO FROM CRMITMFICHATECNICA I' +
                       ' INNER JOIN crmPedItemAcess2 A ON A.id = I.IDEXTRA '       +
                       ' WHERE I.IDMOV = :IDMOV                                  ' +
                       ' AND I.CODCOLIGADA = :CODCOLIGADA                        ' +
                       ' AND A.DESCRICAO = :DESCRICAO                            ' +
                       ' AND A.NSEQITEM = :NSEQITEM ';

      qAux.ParamByName('IDMOV').AsInteger := dmPedido.cdsPedidoIDMOV.AsInteger;
      qAux.ParamByName('CODCOLIGADA').AsInteger := fieldbyname('CODCOLIGADA').AsInteger;
      qAux.ParamByName('DESCRICAO').AsString := fieldbyname('DESCRICAO').AsString;
      qAux.ParamByName('NSEQITEM').AsInteger := fieldbyname('NSEQITEM').AsInteger;
      qAux.Open;

      id := GeraCodigo('IDPedI_EV2', 'C');
      txt := 'insert into crmPedItemAcess2(id, '+
                                          'codcoligada, '+
                                          'idmov, '+
                                          'nseqitem, '+
                                          'descricao, '+
                                          'valor, '+
                                          'valorOriginal, '+
                                          'INCLUSAOPC, COPIADO, ' +
                                          'qtde, '+
                                          'idprd )'+
                                  'values('+inttostr(id)+', '+
                                           fieldbyname('CODCOLIGADA').AsString+', '+
                                           inttostr(idmov)+', '+
                                           fieldbyname('NSEQITEM').AsString+', '''+
                                           fieldbyname('Descricao').AsString+''', '+
                                           StringReplace(fieldbyname('Valor').AsString,',','.', [rfReplaceAll,rfIgnoreCase])+', '+
                                           StringReplace(fieldbyname('ValorOriginal').AsString,',','.', [rfReplaceAll,rfIgnoreCase])+', '+
                                           IntToStr(fieldbyname('INCLUSAOPC').AsInteger) + ', 1, ' +
                                           StringReplace(fieldbyname('qtde').AsString,',','.', [rfReplaceAll,rfIgnoreCase]);

      if (fieldbyname('idprd').AsString = '') then
        txt := txt + ',null) '
      else
        txt := txt + ',' +  fieldbyname('idprd').AsString +')';

      //
      dmPrincipal.sqlAux2.Close;
      dmPrincipal.sqlAux2.CommandText := txt;
      dmPrincipal.sqlAux2.ExecSQL;
      //

      // Percorre os Itens da Ficha Técnica e inclui
      While not qAux.Eof do
      begin
        iditmseq := GeraCodigo('CRMITMFICHATECNICA', 'Z', 1);

        txt := ' INSERT INTO CRMITMFICHATECNICA (CODCOLIGADA,IDITMSEQ,IDFICHATECNICA, ' +
               ' IDPRD,QTDE,IDMOV,INCLUSAOMANUAL, IDEXTRA) ' +
               ' VALUES ( ' +  fieldbyname('CODCOLIGADA').AsString + ',' + IntToStr(iditmseq) + ', ' +
                               qAux.FieldByName('IDFICHATECNICA').AsString + ',' +
                               'NULL,' +
                               StringReplace(qAux.fieldbyname('QTDE').AsString,',','.', [rfReplaceAll,rfIgnoreCase]) + ', '+
                               inttostr(idmov)+', '+
                               iif(qAux.FieldByName('INCLUSAOMANUAL').AsString = '', 'NULL', qAux.FieldByName('INCLUSAOMANUAL').AsString) + ', ' +

                                     QuotedStr(FormatDateTime('YYYY-MM-DD HH:NN:SS', qAux.FieldByName('DATACRIACAO').AsDateTime)) + ',' +
                                     QuotedStr(qAux.FieldByName('USUARIOCRIACAO').AsString) + ',' +
                                     QuotedStr(FormatDateTime('YYYY-MM-DD HH:NN:SS', qAux.FieldByName('DATAALTERACAO').AsDateTime)) + ',' +
                                     QuotedStr(qAux.FieldByName('USUARIOALTERACAO').AsString) + ',' +

                               inttostr(id) + ')';

         dmPrincipal.sqlAux2.Close;
         dmPrincipal.sqlAux2.CommandText := txt;
         dmPrincipal.sqlAux2.ExecSQL;

         qAux.Next;
      end;

      CopiaDescFichaTecnica(dmPedido.cdsPedidoIDMOV.AsInteger,idmov,'E',dmprincipal.sqlaux1.fieldbyname('id').AsInteger,id,0);

      Next;
    end;

    // barramento
    txt := ' select codcoligada,' +
           '        nseqitem,' +
           '        descricao,' +
           '        valor,' +
           '        valorOriginal,'+
           '        qtde,' +
           '        sel ' +
           ' from crmPedItemAcessBARRAMENTOS ' +
           ' where codcoligada = ' + IntToStr(dmPedido.cdsPedidoCODCOLIGADA.AsInteger)+' '+
           '   and idmov = ' + IntToStr(dmPedido.cdsPedidoIDMOV.AsInteger)+' ';
    Close;
    CommandText := txt;
    Open;
    while not(eof) do
    begin
      id := GeraCodigo('IDPedI_BARRAMENTO', 'C');
      txt := 'insert into crmPedItemAcessBARRAMENTOS(id, '+
                                                    'codcoligada, '+
                                                    'idmov, '+
                                                    'nseqitem, '+
                                                    'descricao, '+
                                                    'valor, '+
                                                    'valorOriginal, '+
                                                    'qtde,  '+
                                                    'sel )  '+
                                            'values('+inttostr(id)+', '+
                                                     fieldbyname('CODCOLIGADA').AsString+', '+
                                                     inttostr(idmov)+', '+
                                                     fieldbyname('NSEQITEM').AsString+', '''+
                                                     fieldbyname('Descricao').AsString+''', '+
                                                     StringReplace(fieldbyname('Valor').AsString,',','.', [rfReplaceAll,rfIgnoreCase])+','+
                                                     StringReplace(fieldbyname('ValorOriginal').AsString,',','.', [rfReplaceAll,rfIgnoreCase])+','+
                                                     StringReplace(fieldbyname('qtde').AsString,',','.', [rfReplaceAll,rfIgnoreCase])+','+
                                                     IntToStr(fieldbyname('sel').AsInteger) +
                                             ') ';
      //
      dmPrincipal.sqlAux2.Close;
      dmPrincipal.sqlAux2.CommandText := txt;
      dmPrincipal.sqlAux2.ExecSQL;
      //
      Next;
    end;

    Application.MessageBox(PChar('Pedido Copiado!'+#13+
               'Novo Pedido gerado Com o Identificador No. '+inttostr(ID)), 'CRMi', MB_OK);
    btnAtualizarClick(self);

  end;

end;

procedure TfrmVisaoPedido.btnEstornarClick(Sender: TObject);
var
  qAux :TSQLQuery;
  bUnico :Boolean;
begin
  inherited;
  bUnico := false;

  if not ( cxGrid1DBTableView1.Controller.SelectedRowCount > 0 ) then
  begin
     Application.MessageBox('Aviso: Nenhum item Selecionado !','CRMi', MB_OK+MB_ICONINFORMATION);
     Exit;
  end;



  if ( dmPedido.cdsPedido.FieldByName('INTEGRADO').AsString = 'N' ) then
  begin
     Application.MessageBox('Aviso: Movimento não Integrado! !','CRMi', MB_OK+MB_ICONINFORMATION);
     Exit;
  end;

  if ( dmPedido.cdsPedido.FieldByName('IDMOVINTEGRACAOPAI').AsInteger <> 0 ) then
  begin
     Application.MessageBox(PChar('Aviso: Movimento Integrado no Registro Identificador = ' + dmPedido.cdsPedido.FieldByName('IDMOVINTEGRACAOPAI').AsString + ', favor desintegrar por ele!'),'CRMi', MB_OK+MB_ICONINFORMATION);
     Exit;
  end;

  if ( Application.MessageBox('Aviso: Confirma o Estorno ?','CRMi', MB_YESNO+MB_ICONQUESTION)= mryes ) then
  begin
    CriaQuery(qAux);

    qAux.SQL.Text := ' SELECT IDMOVDESTINO FROM CRMMOVRELACRM WHERE IDMOVORIGEM = ' + dmPedido.cdsPedidoIDMOV.AsString;
    qAux.Open;

    try
      begin
        if qAux.IsEmpty then
        begin
          bUnico := True;
          EstornaPedido(dmPedido.cdsPedidoIDMOVGERADO.Value);
        end
        else
        begin
          while not qAux.Eof do
          begin
            EstornaPedido(qAux.FieldByName('IDMOVDESTINO').AsInteger);
            qAux.Next;
          end;
        end;

        qAux.Close;
        qAux.SQL.Text := ' SELECT IDMOVDESTINO FROM CRMMOVRELACRM WHERE IDMOVORIGEM = ' + dmPedido.cdsPedidoIDMOV.AsString;
        qAux.Open;

        sp_VERIFICA_EXPEDICAO_EMISSAO.ParamByName('@CODCOLIGADA').AsInteger := fGetColigada;
        sp_VERIFICA_EXPEDICAO_EMISSAO.ParamByName('@NUMEROMOV').AsString  := Copy(dmPedido.cdsPedidoNUMEROMOV.AsString, 1, 6);
        sp_VERIFICA_EXPEDICAO_EMISSAO.Prepared := true;
        sp_VERIFICA_EXPEDICAO_EMISSAO.ExecProc;

        if (qAux.IsEmpty or bUnico) then
           Application.MessageBox('Pedido Estornado com Sucesso!!','CRM',mb_ok + MB_ICONINFORMATION)
        else
           Application.MessageBox('Uma ou mais notas não puderam ser estornadas pois já foram faturadas!!','CRM',mb_ok + MB_ICONINFORMATION);

        FreeAndNil(qAux);
      end;
    Except
      Application.MessageBox('Não foi possível estornar o Pedido.','CRM',mb_ok + MB_ICONERROR);
      FreeAndNil(qAux);
    end;

    //integrado := 0;

    btnAtualizarClick( Sender );

  end;
end;

procedure TfrmVisaoPedido.btnExportarClick(Sender: TObject);
begin
  inherited;
  ExportarGrid(cxGrid1);
  ShowMessage('Aviso: Dados Exportados com Sucesso !');
end;

procedure TfrmVisaoPedido.btnImprimirClick(Sender: TObject);
begin
  inherited;
  pmRelatorios.Popup(Mouse.CursorPos.X,Mouse.CursorPos.Y);
end;

procedure TfrmVisaoPedido.CheckBox1Click(Sender: TObject);
begin
  inherited;
  pnlItem.Visible := CheckBox1.Checked;

    with dmPedido do
    begin
      cdsItemPedido.Close;
      cdsItemPedido.Params.ParamByName('IDMOV').AsInteger := cdsPedido.FieldByName('IDMOV').AsInteger;
      cdsItemPedido.Params.ParamByName('CODCOLIGADA').AsInteger := cdsPedido.FieldByName('CODCOLIGADA').AsInteger;
      cdsItemPedido.Open;
    end;

  ConfiguraColunasGrid;
end;

procedure TfrmVisaoPedido.MarcarTodos1Click(Sender: TObject);
begin
  inherited;
  cxGrid1DBTableView1.Controller.SelectAll;
end;

procedure TfrmVisaoPedido.mnuRastrearClick(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TfrmRastreamentoMovimento, frmRastreamentoMovimento);
  frmRastreamentoMovimento.RestricaoColunas := ((dmpedido.cdsPedidoSTATUS.AsString = 'Engenharia') or (dmpedido.cdsPedidoSTATUS.AsString = 'Planejamento') or (dmpedido.cdsPedidoSTATUS.AsString = 'Corte') or
       (dmpedido.cdsPedidoSTATUS.AsString = 'Montagem') or (dmpedido.cdsPedidoSTATUS.AsString = 'Expedição'));

  frmRastreamentoMovimento.ShowModal;
end;

procedure TfrmVisaoPedido.mnuSolicitacaoClick(Sender: TObject);
var
  sSQL :String;
begin
  inherited;
  sSQL := ' SELECT IDMOVSOL FROM CRMMOVIMENTO WHERE CODCOLIGADA = ' + IntToStr(fGetColigada) +
          ' AND NUMEROMOV = ' + QuotedStr(dmPedido.cdsPedidoNUMEROMOV.AsString) +
          ' AND IDMOVSOL IS NOT NULL ';


  if RetornaResultado(sSQL) then
    Application.MessageBox('Já existe uma solicitação lançada pra este numero de movimento.Verifique!','CRM',mb_ok + mb_iconwarning)
  else
  begin
    Application.CreateForm(TfrmSolicitacaoCompra,frmSolicitacaoCompra);
    frmSolicitacaoCompra.ShowModal;
  end;
end;

procedure TfrmVisaoPedido.Montagem1Click(Sender: TObject);
var CID, txt,sIdMov, sNseqItm :string;
    i, chv,idmov, idmovorigempedido : Integer;
    ErroDataEmissao :Boolean;
begin
  inherited;
  if cxGrid1DBTableView1.Controller.SelectedRowCount = 0 then
  begin
   Application.MessageBox(' Aviso: Nenhum Registro Selecionado !', 'CRMi', MB_ICONEXCLAMATION or MB_OK);
   exit;
  end;

(*  ErroDataEmissao := False;
  for i:= 0 to cxGrid1DBTableView1.Controller.SelectedRowCount - 1 do
  begin
    chv := cxGrid1DBTableView1.Controller.SelectedRecords[i].Values[cxGrid1DBTableView1IDMOV.Index];
    dmPedido.cdsPedido.Locate('IDMOV', chv, []);

    if dmPedido.cdsPedidoDATAENTREGA.AsDateTime < dmPedido.cdsPedidoDATAEMISSAO.AsDateTime then
    begin
      ErroDataEmissao := True;
      Break;
    end;
  end;

  if ErroDataEmissao then
  begin
   Application.MessageBox(' Aviso: Existe pedido com Data de Entrega anterior à Data de Emissão! !', 'CRMi', MB_ICONEXCLAMATION or MB_OK);
   exit;
  end; *)

  for i:= 0 to cxGrid1DBTableView1.Controller.SelectedRowCount - 1 do
  begin
    chv := cxGrid1DBTableView1.Controller.SelectedRecords[i].Values[cxGrid1DBTableView1IDMOV.Index];
    dmPedido.cdsPedido.Locate('IDMOV', chv, []);

    if CID <> '' then
      CID := CID + ',';

    CID := CID + INTTOSTR( dmPedido.cdsPedidoIDMOV.AsInteger );
  end;

  if CID <> '' then
  begin
    with dmPrincipal.sqlAux1 do
    begin
      Close;
      CommandText := ' SELECT * FROM CRMMOVIMENTO ' +
                     ' WHERE IDMOV IN ( ' + CID + ' ) ' +
                     ' AND INTEGRADO = ''S'' ';
      Open;

      if not ( IsEmpty ) then
      begin
        Application.MessageBox( 'Existe movimento já integrado na Seleção. Atualize a visão!', 'CRMi', MB_ICONWARNING );
        exit;
      end;
    end;
  end;

  if (dmPedido.cdsPedidoFINALIDADE.AsString = '') and (dmPedido.cdsPedidoSTATUS.AsString = 'Pedido de Venda') then
  begin
    Application.MessageBox( 'Finalidade do movimento não informada. Atualize o cadastro!', 'CRMi', MB_ICONWARNING );
    exit;
  end;

  if (Application.MessageBox('Deseja Gerar Movimento(s) de Montagem através dos Pedido(s) Selecionado(s) ?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
  begin
    for i:= 0 to cxGrid1DBTableView1.Controller.SelectedRowCount - 1 do
    begin
      chv := cxGrid1DBTableView1.Controller.SelectedRecords[i].Values[cxGrid1DBTableView1IDMOV.Index];
      dmPedido.cdsPedido.Locate('IDMOV', chv, []);

      idmovorigempedido := RetornaPedidoOriginal(Copy(dmPedido.cdsPedidoNUMEROMOV.AsString,1,6));

      idmov := CopiaPedidoStatus(dmPedido.cdsPedidoIDMOV.AsInteger, idmovorigempedido,'Montagem',dmPedido.cdsPedidoSTATUS.AsString,false,true,dmPedido.cdsPedidoNUMEROMOV.AsString);

      dmPrincipal.sqlAux1.Close;

      if idmov > 0 then
      begin
        if (sIdMov = '') then
          sIdMov := IntToStr(idmov)
        else
          sIdMov := sIdMov + ',' + IntToStr(idmov);

        if dmPedido.cdsPedidoSTATUS.AsString = 'Pedido de Venda' then
        begin
          dmPedido.cdsPedido.Edit;
          dmPedido.cdsPedidoSTATUSENG.AsString := 'Concluído';

          if dmPedido.cdsPedidoDATAFECHAMENTO.IsNull then
            dmPedido.cdsPedidoDATAFECHAMENTO.AsDateTime := Date;

          if (Trim(dmPedido.cdsPedidoUSUARIOVALIDADOR.AsString) = '') then
          begin
            dmPedido.cdsPedidoUSUARIOVALIDADOR.AsString := fGetNomeUsuario;
            dmPedido.cdsPedidoDATAVALIDADOR.AsDateTime := Now;
          end;

//          dmPedido.cdsPedidoUSUARIOVALIDADORALT.AsString := fGetNomeUsuario;
//          dmPedido.cdsPedidoDATAVALIDADORALT.AsDateTime := Now;

          dmPedido.cdsItemPedido.Close;
          dmPedido.cdsItemPedido.Params.ParamByName('IDMOV').AsInteger := dmPedido.cdsPedido.FieldByName('IDMOV').AsInteger;
          dmPedido.cdsItemPedido.Params.ParamByName('CODCOLIGADA').AsInteger := dmPedido.cdsPedido.FieldByName('CODCOLIGADA').AsInteger;
          dmPedido.cdsItemPedido.Open;

          dmPedido.SalvaLogAuditoria := False;
          dmPedido.cdsPedido.Post;
          dmPedido.cdsPedido.ApplyUpdates(0);
          dmPedido.SalvaLogAuditoria := True;

          txt := 'UPDATE CRMITEMMOVIMENTO SET ENVIADO = 1 WHERE CODCOLIGADA = 1 AND IDMOV = ' + inttostr(idmov);
          dmPrincipal.sqlAux2.Close;
          dmPrincipal.sqlAux2.CommandText := txt;
          dmPrincipal.sqlAux2.ExecSQL;

          txt := 'UPDATE crmPedItemAcess SET ENVIADO = 1 WHERE CODCOLIGADA = 1 AND IDMOV = ' + inttostr(idmov);
          dmPrincipal.sqlAux2.Close;
          dmPrincipal.sqlAux2.CommandText := txt;
          dmPrincipal.sqlAux2.ExecSQL;

          txt := 'UPDATE crmPedItemAcess2 SET ENVIADO = 1 WHERE CODCOLIGADA = 1 AND IDMOV = ' + inttostr(idmov);
          dmPrincipal.sqlAux2.Close;
          dmPrincipal.sqlAux2.CommandText := txt;
          dmPrincipal.sqlAux2.ExecSQL;


        end
        else
        begin
          txt := ' UPDATE CRMMOVIMENTO SET STATUSENG = ''Concluído'' '  +
                 ' WHERE IDMOV = ' + dmPedido.cdsPedidoIDMOV.AsString +
                 ' AND CODCOLIGADA = ' + IntToStr(fGetColigada);
          pExec(txt);
        end;
      end;

      sp_VERIFICA_EXPEDICAO.ParamByName('@CODCOLIGADA').AsInteger := fGetColigada;
      sp_VERIFICA_EXPEDICAO.ParamByName('@IDMOV').AsInteger := idmov;
      sp_VERIFICA_EXPEDICAO.ParamByName('@NUMEROMOV').AsString  := Copy(dmPedido.cdsPedidoNUMEROMOV.AsString, 1, 6);
      sp_VERIFICA_EXPEDICAO.Prepared := true;
      sp_VERIFICA_EXPEDICAO.ExecProc;


      if (sIdMov <> '') then
      begin
        with dmPedido do
        begin
//          sqlAux1.Close;
//          sqlAux1.CommandText := ' UPDATE CRMMOVIMENTO SET USUARIOVALIDADRALT = ' + QuotedStr(fGetUsuario) +
//                                 ' , DATAVALIDADORALT = ' + QuotedStr(FormatDateTime('MM/DD/YYYY HH:NN:SS', NOW)) +
//                                 ' WHERE IDMOV IN (' + SIdMov + ')';
//          sqlAux1.ExecSQL;
        end;

        Application.MessageBox(PChar('Movimento(s) ' + sIdMov + ' de Montagem Criado(s) com Sucesso !!'),'CRM',mb_ok + MB_ICONINFORMATION)
      end
      else
        Application.MessageBox('Erro na Geração do Movimento de Montagem.','CRM',mb_ok + MB_ICONERROR);

      btnAtualizarClick( SENDER );
    end;
  end;
end;

procedure TfrmVisaoPedido.OrdemdeCorteeDobra1Click(Sender: TObject);
begin
  inherited;
  CarregaRelatorio('Ordem de Corte e Dobra',['IDMOV'],[dmPedido.cdsPedidoIDMOV.AsString]);
end;

procedure TfrmVisaoPedido.OrdemdeFabricaoPintura1Click(Sender: TObject);
begin
  inherited;
  CarregaRelatorio('Ordem de Fabricação Pintura',['IDMOV'],[dmPedido.cdsPedidoIDMOV.AsString]);
end;

procedure TfrmVisaoPedido.OrdemdeFabricaoSolda1Click(Sender: TObject);
begin
  inherited;
  CarregaRelatorio('Ordem de Fabricação Solda',['IDMOV'],[dmPedido.cdsPedidoIDMOV.AsString]);
end;

procedure TfrmVisaoPedido.OrdemdeMontagemFinal1Click(Sender: TObject);
begin
  inherited;
  CarregaRelatorio('Ordem de Montagem Final',['IDMOV'],[dmPedido.cdsPedidoIDMOV.AsString]);
end;

procedure TfrmVisaoPedido.OrdemdePecasGalvanizadas1Click(Sender: TObject);
begin
  inherited;
  CarregaRelatorio('Ordem de Peças Galvanizadas',['IDMOV'],[dmPedido.cdsPedidoIDMOV.AsString]);
end;

procedure TfrmVisaoPedido.OrdemdeProgramao1Click(Sender: TObject);
begin
  inherited;
  CarregaRelatorio('Ordem de Programação',['IDMOV'],[dmPedido.cdsPedidoIDMOV.AsString]);
end;

procedure TfrmVisaoPedido.OrdemdeProgramaoLantek1Click(Sender: TObject);
begin
  inherited;
  CarregaRelatorio('Ordem de Programação (Lantek)',['IDMOV'],[dmPedido.cdsPedidoIDMOV.AsString]);
end;

procedure TfrmVisaoPedido.pAbrirTela;
begin
  if (dmPedido.cdsPedidoSTATUS.AsString = 'Engenharia') or (dmPedido.cdsPedidoSTATUS.AsString = 'Planejamento') or
     (dmPedido.cdsPedidoSTATUS.AsString = 'Expedição')  or (dmPedido.cdsPedidoSTATUS.AsString = 'Corte') or (dmPedido.cdsPedidoSTATUS.AsString = 'Montagem')then
  begin
     Application.CreateForm(TfrmCadPedido2, frmCadPedido2);
     frmCadPedido2.ShowModal;

     if dmPedido.BloqueioEdicao then
     begin
    //   Application.MessageBox('Movimento em edição por outro usuário!', 'CRMi', MB_ICONWARNING);
       Exit;
     end;

     if (dmPedido.cdsPedidoSTATUS.AsString = 'Engenharia') or (dmPedido.cdsPedidoSTATUS.AsString = 'Planejamento') then
       dmPedido.cdsPedido.Edit;
  end
  else
  if (dmPedido.cdsPedidoSTATUS.AsString = 'Reposição de Estoque') then
  begin
    dmPedido.sqlItemFicha.CommandText := dmPedido.sqlReposicaoPadrao;

    Application.CreateForm(TfrmCadRepoEstoqueFicha, frmCadRepoEstoqueFicha);
    frmCadRepoEstoqueFicha.ShowModal;
   end
  else
  begin
    frmCadPedido := TfrmCadPedido.Create(Self, false);
    frmCadPedido.ShowModal;
  end;

  pRefresh;
end;

procedure TfrmVisaoPedido.PaineldeEngenharia1Click(Sender: TObject);
begin
  inherited;
  if dmPainelEngenharia <> nil then
    FreeAndNil(dmPainelEngenharia);

  Application.CreateForm(TdmPainelEngenharia,dmPainelEngenharia);
  dmPainelEngenharia.cdsMov.Close;
  dmPainelEngenharia.cdsMov.Open;
  pAbreVisao(TfrmPainelEngenharia,frmPainelEngenharia);
end;

procedure TfrmVisaoPedido.PaineldeEngenharia2Click(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TdmPainelEngenharia,dmPainelEngenharia);
  dmPainelEngenharia.cdsMov.Close;
  dmPainelEngenharia.cdsMov.Open;
  pAbreVisao(TfrmPainelEngenharia,frmPainelEngenharia);
end;

procedure TfrmVisaoPedido.PaineldePlanejamento2Click(Sender: TObject);
begin
  inherited;
  if dmPainelPlanejamento <> nil then
    FreeAndNil(dmPainelPlanejamento);

  Application.CreateForm(TdmPainelPlanejamento,dmPainelPlanejamento);
  dmPainelPlanejamento.cdsMov.Close;
  dmPainelPlanejamento.cdsMov.Open;

  dmPainelPlanejamento.cdsGeral.Close;
  dmPainelPlanejamento.cdsGeral.Open;
  pAbreVisao(TfrmPainelPlanejamento,frmPainelPlanejamento);
end;

procedure TfrmVisaoPedido.PedidoCompleto1Click(Sender: TObject);
var
   i: integer;
   cID, Message: String;
   chv: integer;
   frxReport :TFrxReport;
begin
  inherited;
  {
  with dmPedido do
  begin
    if not ( cxGrid1DBTableView1.Controller.SelectedRowCount > 0 ) then
    begin
       Application.MessageBox('Aviso: Nenhum item Selecionado !','CRMi', MB_OK+MB_ICONINFORMATION);
       Exit;
    end;

    for i := 0 to cxGrid1DBTableView1.Controller.SelectedRowCount - 1 do
    begin
      chv := cxGrid1DBTableView1.Controller.SelectedRecords[i].Values[cxGrid1DBTableView1IDMOV.Index];
      dmPedido.cdsPedido.Locate('IDMOV', chv, []);

      if cID <> '' then cID := cID + ' , ';
      cId := cId + cdsPedido.FieldByName('IDMOV').AsString;

    end;

    qRelMov.Close;
    qRelMov.SQL.Clear;

    qRelMov.SQL.Add(sqlPadraoRelMov);
    qRelMov.SQL.Add(' WHERE A.IDMOV IN ( ' + cID + ' ) ');

    qRelMov.Open;

    //imprime relatório
    //ppReport1.PrinterSetup.DocumentName := qRelMovNUMPEDIDO.AsString;
    //ppReport1.EmailSettings.FileName := qRelMovNUMPEDIDO.AsString;
    frxPedidoCompleto.Variables['valores'] := QuotedStr('N');
    frxPedidoCompleto.ShowReport;

    if (Application.MessageBox('Aviso: Deseja Enviar Relatório por E-mail?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
    begin
      for I := 0 to FileListBox1.Items.Count - 1 do
        FileListBox1.Items.Clear;

      frxPDFExport1.FileName := ExtractFilePath(Application.ExeName) + cID +'.PDF';
      frxPDFExport1.ShowDialog := False;
      frxPDFExport1.ShowProgress := False;
      frxPDFExport1.OverwritePrompt := False;
      frxPDFExport1.PrintOptimized := true;
      frxPedidoCompleto.PrepareReport();
      frxPedidoCompleto.Export(frxPDFExport1);

      FileListBox1.Items.Add(cID +'.PDF');
      FileListBox1.SelectAll;

      EnviarEmail;
    end;
  end;   }

   cID :=  dmPedido.cdsPedidoIDMOV.AsString;
   frxReport := CarregaRelatorio('Pedido Completo',['IDMOV'],[dmPedido.cdsPedidoIDMOV.AsString]);

   if (frxReport <> nil) and (Application.MessageBox('Aviso: Deseja Enviar Relatório por E-mail?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
   begin
      for I := 0 to FileListBox1.Items.Count - 1 do
        FileListBox1.Items.Clear;

      frxPDFExport1.FileName := ExtractFilePath(Application.ExeName) + cID + '.PDF';
      frxPDFExport1.ShowDialog := False;
      frxPDFExport1.ShowProgress := False;
      frxPDFExport1.OverwritePrompt := False;
      frxPDFExport1.PrintOptimized := true;
     { frxPedidoProducao.PrepareReport();
      frxPedidoProducao.Export(frxPDFExport1);  }
      //frxReport.PrepareReport();
      frxReport.Export(frxPDFExport1);

      FileListBox1.Items.Add(cID +'.PDF');
      FileListBox1.SelectAll;

      EnviarEmail;
   end;
end;

procedure TfrmVisaoPedido.PedidoCompletoCAcessrios1Click(Sender: TObject);
var
   i: integer;
   cID, Message: String;
   chv: integer;
   frxReport :TFrxReport;
begin
  inherited;
{  with dmPedido do
  begin
    if not ( cxGrid1DBTableView1.Controller.SelectedRowCount > 0 ) then
    begin
       Application.MessageBox('Aviso: Nenhum item Selecionado !','CRMi', MB_OK+MB_ICONINFORMATION);
       Exit;
    end;

    for i := 0 to cxGrid1DBTableView1.Controller.SelectedRowCount - 1 do
    begin
      chv := cxGrid1DBTableView1.Controller.SelectedRecords[i].Values[cxGrid1DBTableView1IDMOV.Index];
      dmPedido.cdsPedido.Locate('IDMOV', chv, []);

      if cID <> '' then cID := cID + ' , ';
      cId := cId + cdsPedido.FieldByName('IDMOV').AsString;

    end;

    qRelMov.Close;
    qRelMov.SQL.Clear;

    qRelMov.SQL.Add(sqlPadraoRelMov);
    qRelMov.SQL.Add(' WHERE A.IDMOV IN ( ' + cID + ' ) ');

    qRelMov.Open;

    //imprime relatório
    //ppReport1.PrinterSetup.DocumentName := qRelMovNUMPEDIDO.AsString;
    //ppReport1.EmailSettings.FileName := qRelMovNUMPEDIDO.AsString;
    frxPedidoCompleto.Variables['valores'] := QuotedStr('S');
    frxPedidoCompleto.ShowReport;

    if (Application.MessageBox('Aviso: Deseja Enviar Relatório por E-mail?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
    begin
      for I := 0 to FileListBox1.Items.Count - 1 do
        FileListBox1.Items.Clear;

      frxPDFExport1.FileName := ExtractFilePath(Application.ExeName) + cID +'.PDF';
      frxPDFExport1.ShowDialog := False;
      frxPDFExport1.ShowProgress := False;
      frxPDFExport1.OverwritePrompt := False;
      frxPDFExport1.PrintOptimized := true;
      frxPedidoCompleto.PrepareReport();
      frxPedidoCompleto.Export(frxPDFExport1);

      FileListBox1.Items.Add(cID +'.PDF');
      FileListBox1.SelectAll;

      EnviarEmail;
    end;
  end;   }

   cID :=  dmPedido.cdsPedidoIDMOV.AsString;
   frxReport := CarregaRelatorio('Pedido Completo (C/ Acessorios)',['IDMOV'],[dmPedido.cdsPedidoIDMOV.AsString]);

   if (frxReport <> nil) and (Application.MessageBox('Aviso: Deseja Enviar Relatório por E-mail?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
   begin
      for I := 0 to FileListBox1.Items.Count - 1 do
        FileListBox1.Items.Clear;

      frxPDFExport1.FileName := ExtractFilePath(Application.ExeName) + cID + '.PDF';
      frxPDFExport1.ShowDialog := False;
      frxPDFExport1.ShowProgress := False;
      frxPDFExport1.OverwritePrompt := False;
      frxPDFExport1.PrintOptimized := true;
     { frxPedidoProducao.PrepareReport();
      frxPedidoProducao.Export(frxPDFExport1);  }
     // frxReport.PrepareReport();
      frxReport.Export(frxPDFExport1);

      FileListBox1.Items.Add(cID +'.PDF');
      FileListBox1.SelectAll;

      EnviarEmail;
   end;
end;

procedure TfrmVisaoPedido.PedidodeVenda1Click(Sender: TObject);
var CID, txt :string;
    i, chv : Integer;
    dtFinal :TDateTime;
begin
  inherited;
  if cxGrid1DBTableView1.Controller.SelectedRowCount = 0 then
  begin
   Application.MessageBox(' Aviso: Nenhum Registro Selecionado !', 'CRMi', MB_ICONEXCLAMATION or MB_OK);
   exit;
  end;

  for i:= 0 to cxGrid1DBTableView1.Controller.SelectedRowCount - 1 do
  begin
    chv := cxGrid1DBTableView1.Controller.SelectedRecords[i].Values[cxGrid1DBTableView1IDMOV.Index];
    dmPedido.cdsPedido.Locate('IDMOV', chv, []);

    if CID <> '' then
      CID := CID + ',';

    CID := CID + INTTOSTR( dmPedido.cdsPedidoIDMOV.AsInteger );
  end;

  if CID <> '' then
  begin
    with dmPrincipal.sqlAux1 do
    begin
      Close;
      CommandText := ' SELECT * FROM CRMMOVIMENTO ' +
                     ' WHERE IDMOV IN ( ' + CID + ' ) ' +
                     ' AND INTEGRADO = ''S'' ';
      Open;

      if not ( IsEmpty ) then
      begin
        Application.MessageBox( 'Existe movimento já integrado na Seleção. Atualize a visão!', 'CRMi', MB_ICONWARNING );
        exit;
      end;
    end;
  end;

  if (Application.MessageBox('Aviso: Deseja Transformar o(s) Orçamento(s) selecionado(s) em Pedido de Venda ?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
  begin
    for i:= 0 to cxGrid1DBTableView1.Controller.SelectedRowCount - 1 do
    begin
      chv := cxGrid1DBTableView1.Controller.SelectedRecords[i].Values[cxGrid1DBTableView1IDMOV.Index];
      dmPedido.cdsPedido.Locate('IDMOV', chv, []);
     // dtfinal := Datafinal(date,dmPedido.cdsPedidoPRAZOENTREGA.AsInteger);

      txt := 'UPDATE CRMMOVIMENTO '+
                'SET STATUS = ''Pedido de Venda'', '+
                    'USUARIOALTERACAO = '''+fGetUsuario+''', '+
                    'DATAALTERACAO = '+QuotedStr(FormatDateTime('MM/DD/YYYY', trunc(NOW)))+', '+
                    'idmotivo = null, '+
                    'DATAEMISSAO = '+QuotedStr(FormatDateTime('YYYY-MM-DD', trunc(DATE))) + //+', '+
               //     'dataentrega = ' + QuotedStr(FormatDateTime('YYYY-MM-DD',dtFinal)) +

              'WHERE IDMOV = '+IntToStr(dmPedido.cdsPedido.FieldByName( 'IDMOV' ).Value);

      pExec(txt);

    end;

    Application.MessageBox('Aviso: Processo Realizado com Sucesso !', 'CRMi',  MB_ICONINFORMATION or MB_OK);
    filtro := 2;
    btnAtualizarClick( SENDER );
  end;

end;

procedure TfrmVisaoPedido.PedidoProduo1Click(Sender: TObject);
var
   i, chv: integer;
   cID: String;
   frxReport :TFrxReport;
begin
  inherited;
{  with dmPedido do
  begin

    if not ( cxGrid1DBTableView1.Controller.SelectedRowCount > 0 ) then
    begin
       Application.MessageBox('Aviso: Nenhum item Selecionado !','CRMi', MB_OK+MB_ICONINFORMATION);
       Exit;
    end;

    for i := 0 to cxGrid1DBTableView1.Controller.SelectedRowCount - 1 do
    begin
      chv := cxGrid1DBTableView1.Controller.SelectedRecords[i].Values[cxGrid1DBTableView1IDMOV.Index];
      dmPedido.cdsPedido.Locate('IDMOV', chv, []);

      if cID <> '' then cID := cID + ' , ';
        cId := cId + cdsPedido.FieldByName('IDMOV').AsString;
    end;

    sqlColigada.Close;
    sqlColigada.Open;

    qRelMov.Close;
    qRelMov.SQL.Clear;

    qRelMov.SQL.Add(sqlPadraoRelMov);
    qRelMov.SQL.Add(' WHERE A.IDMOV IN ( ' + cID + ' ) ');

    qRelMov.Open;

    //imprime relatório
    //ppReport2.PrinterSetup.DocumentName := qRelMovNUMPEDIDO.AsString;
    //ppReport2.EmailSettings.FileName := qRelMovNUMPEDIDO.AsString;
    frxPedidoProducao.ShowReport;   }

   cID :=  dmPedido.cdsPedidoIDMOV.AsString;
   frxReport := CarregaRelatorio('Pedido de Produção',['IDMOV'],[dmPedido.cdsPedidoIDMOV.AsString]);

   if (frxReport <> nil) and (Application.MessageBox('Aviso: Deseja Enviar Relatório por E-mail?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
   begin
      for I := 0 to FileListBox1.Items.Count - 1 do
        FileListBox1.Items.Clear;

      frxPDFExport1.FileName := ExtractFilePath(Application.ExeName) + cID + '.PDF';
      frxPDFExport1.ShowDialog := False;
      frxPDFExport1.ShowProgress := False;
      frxPDFExport1.OverwritePrompt := False;
      frxPDFExport1.PrintOptimized := true;
     { frxPedidoProducao.PrepareReport();
      frxPedidoProducao.Export(frxPDFExport1);  }
     // frxReport.PrepareReport();
      frxReport.Export(frxPDFExport1);

      FileListBox1.Items.Add(cID +'.PDF');
      FileListBox1.SelectAll;

      EnviarEmail;
   end;
 // end;
end;

procedure TfrmVisaoPedido.pEditar;
var Registro: TBookMark;
begin
  dmPedido.BloqueioEdicao := PedidoBloqueadoEdicao(fGetColigada, dmPedido.cdsPedidoIDMOV.AsInteger, fGetUsuario);

  if dmPedido.BloqueioEdicao = False then
    BloqueiaEdicaoPedido(fGetColigada, dmPedido.cdsPedidoIDMOV.AsInteger, fGetUsuario, 'B');

  if (dmPedido.BloqueioEdicao = False) and (dmPedido.cdsPedidoBLOQUEIOEDICAO.AsString <> '') then
  begin
    Application.MessageBox('Atenção o sistema irá atualizar a pesquisa devido à alterações realizadas no movimento por outro usuário!' , 'CRMi', MB_ICONINFORMATION);

    Registro := dmPedido.cdsPedido.GetBookmark;

    btnAtualizarClick(Nil);

    dmPedido.cdsPedido.GotoBookmark(Registro);
  end;

  inherited;
  if (dmPedido.cdsPedido.RecNo <= 0) then
    Exit;


  if dmPedido.cdsPedido.State <> dsBrowse then
  begin
    if frmCadPedido <> nil then
      frmCadPedido.btnCancelarClick(self)
    else
    if frmCadPedido2 <> nil then
      frmCadPedido2.btnCancelarClick(self);
  end;

   pAbrirTela;
end;

procedure TfrmVisaoPedido.pExcluir;
var
  txt :string;
  CID: string;
  i, chv: integer;
begin
  inherited;
  CID := '';
  with dmPedido do
  begin
    try
      if cdsPedidoINTEGRADO.AsString = 'S' then
      begin
        Application.MessageBox('Pedido Integrado! Não pode excluído!','CRMi', MB_ICONWARNING);
        Abort;
      end;

      cdsPedido.DisableControls;
      try
        for i := 0 to Pred(cxGrid1DBTableView1.Controller.SelectedRowCount) do
        begin
          chv := cxGrid1DBTableView1.Controller.SelectedRecords[i].Values[cxGrid1DBTableView1IDMOV.Index];
          dmPedido.cdsPedido.Locate('IDMOV', chv, []);

          if CID <> '' then CID := CID + ',';
          CID := CID + INTTOSTR( cdsPedidoIDMOV.AsInteger );

        end;

        if CID <> '' then
        begin
          with dmPrincipal do
          begin
            sqlAux1.Close;
            sqlAux1.CommandText := ' SELECT * FROM CRMMOVIMENTO ' +
                                   ' WHERE IDMOV IN ( ' + CID + ' ) ' +
                                   '   AND INTEGRADO = ''S'' ';
            sqlAux1.Open;

            if not ( sqlAux1.IsEmpty ) then
            begin
              Application.MessageBox( 'Existe movimento já integrado na Seleção. Atualize a visão!', 'CRMi', MB_ICONWARNING );
              exit;
            end;
          end;
        end
        else
        begin
          Application.MessageBox('Nenhum Pedido Selecionado!', 'CRMi', MB_ICONWARNING);
          exit;
        end;

      if not ValidaExclusao(cid) then
        Exit;

      if cdsPedidoSTATUS.AsString = 'Planejamento' then
      begin
        dmprincipal.sqlAux1.Close;
        dmprincipal.sqlAux1.CommandText := ' SELECT IDMOVDESTINO FROM CRMMOVRELAC R ' +
                                           ' INNER JOIN CRMMOVIMENTO M ON M.IDMOV = R.IDMOVDESTINO ' +
                                           ' WHERE M.STATUS = ''Reposição de Estoque'' ' +
                                           ' AND IDMOVORIGEM = ' + cdsPedido.FieldByName('IDMOV').AsString ;

        dmprincipal.sqlAux1.Open;

        if not(dmPrincipal.sqlAux1.IsEmpty) then
        begin
          SQLExecute('DELETE FROM CRMMOVRELAC WHERE IDMOVDESTINO = ' +
                     dmPrincipal.sqlAux1.Fields[0].AsString);
        end;
      end;



      if cdsPedidoSTATUS.AsString = 'Reposição de Estoque' then
      begin
        dmprincipal.sqlAux1.Close;
        dmprincipal.sqlAux1.CommandText := ' SELECT * FROM CRMMOVRELAC (NOLOCK) ' +
                                           ' WHERE IDMOVDESTINO = ' +
                                            cdsPedido.FieldByName('IDMOV').AsString ;

        dmprincipal.sqlAux1.Open;

        if not dmPrincipal.sqlAux1.IsEmpty then
        begin
          Application.MessageBox('Reposição não pode ser excluída pois existe um movimento relacionado!', 'CRMi', MB_ICONWARNING);
          exit;
        end;

        if cdsPedidoSTATUSENG.AsString = 'Concluído' then
        begin
          sqlItemFicha.CommandText := dmPedido.sqlReposicao;
          sqlItemFichaLote.CommandText := dmPedido.sqlReposicaoLote;
        end
        else
        begin
          sqlItemFicha.CommandText := dmPedido.sqlReposicaoZerado;
          sqlItemFichaLote.CommandText := dmPedido.sqlReposicaoLoteZerado;
        end;

        cdsItemFicha.Close;
        sqlItemFicha.Params[0].AsInteger := cdsPedido.FieldByName('CODCOLIGADA').AsInteger;
        sqlItemFicha.Params[1].AsInteger := cdsPedido.FieldByName('IDMOV').AsInteger;
        cdsItemFicha.Open;

        cdsItemFichaLote.Close;
        sqlItemFichaLote.ParamByName('CODCOLIGADA').AsInteger := cdsPedido.FieldByName('CODCOLIGADA').AsInteger;
        sqlItemFichaLote.ParamByName('IDMOV').AsInteger := cdsPedido.FieldByName('IDMOV').AsInteger;
        cdsItemFichaLote.Open;

        while not cdsItemFicha.Eof do
        begin
          txt := ' DELETE FROM CRMITEMFICHAMOVIMENTO '+
                 ' WHERE IDITEM = ' + IntToStr(cdsItemFichaIDITEM.AsInteger);
          pExec(txt);

          BaixaEstoqueFicha(cdsItemFichaIDFICHATECNICA.AsInteger,(cdsItemFichaQTDE.AsInteger));
          cdsItemFicha.Next;
        end;

        txt := ' UPDATE CRMMOVIMENTO SET STATUSENG = ''Programação'' '+
               ' WHERE CODCOLIGADA = ' + IntToStr(cdsPedidoCODCOLIGADA.AsInteger)+' '+
               ' AND IDMOV = (SELECT IDMOVORIGEM FROM CRMMOVRELAC WHERE IDMOVDESTINO = ' +
               cdsPedidoIDMOV.AsString + ')';

        pExec(txt);

      end;

      txt := 'delete from CRMESTRUVENDAPRODUTOS '+
               'where codcoligada = ' + IntToStr(cdsPedidoCODCOLIGADA.AsInteger)+' '+
                 'and idmov IN ( ' + CID + ' ) ';
      pExec(txt);


      txt := 'delete from CRMPEDITEMACESS '+
               'where codcoligada = ' + IntToStr(cdsPedidoCODCOLIGADA.AsInteger)+' '+
                 'and idmov IN ( ' + CID + ' ) ';
      pExec(txt);

      txt := 'delete from CRMPEDITEMACESS2 '+
               'where codcoligada = ' + IntToStr(cdsPedidoCODCOLIGADA.AsInteger)+' '+
                 'and idmov IN ( ' + CID + ' ) ';
      pExec(txt);

      txt := 'delete from CRMPEDITEMACESS2 '+
               'where codcoligada = ' + IntToStr(cdsPedidoCODCOLIGADA.AsInteger)+' '+
                 'and idmov IN ( ' + CID + ' ) ';
      pExec(txt);

       txt := 'DELETE FROM CRMMOVRELAC '+
               'WHERE CODCOLDESTINO = ' + IntToStr(cdsPedidoCODCOLIGADA.AsInteger)+' '+
                 'AND IDMOVDESTINO IN ( ' + CID + ' ) ';
      pExec(txt);

      txt := 'delete from crmPedItemAcessBARRAMENTOS '+
               'where codcoligada = ' + IntToStr(cdsPedidoCODCOLIGADA.AsInteger)+' '+
                 'and idmov IN ( ' + CID + ' ) ';
      pExec(txt);

       txt := ' DELETE CRMLOGSTATUS ' +
                 ' WHERE IDMOV IN ( ' + CID + ' ) ';
       pExec(txt);

       txt := ' DELETE CRMMOVMAQUINA ' +
                 ' WHERE IDMOV IN ( ' + CID + ' ) ';
       pExec(txt);

       if dmPedido.cdsPedidoSTATUS.AsString = 'Pedido de Venda' then
       begin
        txt := ' DELETE CRMITMFICHATECNICA ' +
                 ' WHERE IDMOV IN ( ' + CID + ' ) ';
        pExec(txt);

        txt := ' DELETE CRMITMFICHATECNICADESC ' +
                 ' WHERE IDMOV IN ( ' + CID + ' ) ';
        pExec(txt);
       end;


       txt := ' DELETE CRMMOVCHAPA ' +
                 ' WHERE IDMOV IN ( ' + CID + ' ) ';
       pExec(txt);

       txt := ' DELETE CRMITEMMOVIMENTO ' +
                 ' WHERE IDMOV IN ( ' + CID + ' ) ';
       pExec(txt);

       txt := ' DELETE CRMMOVIMENTOCOMPOSICAO ' +
                 ' WHERE IDMOV IN ( ' + CID + ' ) ';
       pExec(txt);

       txt := ' DELETE CRMMOVRELAC ' +
                 ' WHERE IDMOVORIGEM IN ( ' + CID + ' ) ';
       pExec(txt);

       txt := ' DELETE CRMMOVIMENTO ' +
                 ' WHERE IDMOV IN ( ' + CID + ' ) ';
       pExec(txt);

       if cdsPedidoSTATUS.AsString = 'Montagem' then
       begin
         sp_VERIFICA_EXPEDICAO.ParamByName('@CODCOLIGADA').AsInteger := fGetColigada;
         sp_VERIFICA_EXPEDICAO.ParamByName('@IDMOV').AsInteger := 0;
         sp_VERIFICA_EXPEDICAO.ParamByName('@NUMEROMOV').AsString  := Copy(dmPedido.cdsPedidoNUMEROMOV.AsString, 1, 6);
         sp_VERIFICA_EXPEDICAO.Prepared := true;
         sp_VERIFICA_EXPEDICAO.ExecProc;
       end
       else if cdsPedidoSTATUS.AsString = 'Expedição' then
       begin
          sp_VERIFICA_EXPEDICAO_EMISSAO.ParamByName('@CODCOLIGADA').AsInteger := fGetColigada;
          sp_VERIFICA_EXPEDICAO_EMISSAO.ParamByName('@NUMEROMOV').AsString  := Copy(dmPedido.cdsPedidoNUMEROMOV.AsString, 1, 6);
          sp_VERIFICA_EXPEDICAO_EMISSAO.Prepared := true;
          sp_VERIFICA_EXPEDICAO_EMISSAO.ExecProc;
       end;

       btnAtualizarClick(Nil);
      Except
      End;
    finally
      cdsPedido.EnableControls;
    end;
  end;
end;

procedure TfrmVisaoPedido.pImprimeGridChange(Sender: TObject; Source: TMenuItem;
  Rebuild: Boolean);
begin
  inherited;
  if dmPedido <> nil then
  begin
    if frmPrincipal.A060409.Enabled then
    begin
      if dmPedido.cdsPedidoSTATUS.AsString <> 'Bloqueado' then
      begin
        BloquearPedido1.Enabled := True;
        Desbloquearpedido1.Enabled := False;
        VerificarMotivoBloqueio1.Enabled := False;
      end
      else
      begin
        BloquearPedido1.Enabled := False;
        Desbloquearpedido1.Enabled := True;
        VerificarMotivoBloqueio1.Enabled := True;
      end;
    end;

    if frmPrincipal.A060410.Enabled then
    begin
      if dmPedido.cdsPedidoSTATUS.AsString = 'Bloqueado' then
      begin
        BloquearPedido1.Enabled := False;
        Desbloquearpedido1.Enabled := True;
        VerificarMotivoBloqueio1.Enabled := True;
      end
      else
      begin
        BloquearPedido1.Enabled := True;
        Desbloquearpedido1.Enabled := False;
        VerificarMotivoBloqueio1.Enabled := False;
      end;
    end;

    if ( dmPedido.cdsPedidoMOTIVOBLOQUEIO.Value <> '' ) and ( dmPedido.cdsPedidoSTATUS.AsString <> 'Bloqueado' ) then
       VerificarMotivoDesbloqueio1.Enabled := True
    else
       VerificarMotivoDesbloqueio1.Enabled := False;

 {   if ( dmPedido.cdsPedidoSTATUS.Value = 'Orçamento' ) or ( dmPedido.cdsPedidoSTATUS.AsString = 'Orçamento/Compra' ) then
       PedidodeVenda1.Enabled := True
    else
       PedidodeVenda1.Enabled := False;
                                            }

    Engenharia1.Enabled := (dmPedido.cdsPedidoSTATUS.Value = 'Pedido de Venda') and (dmPedido.cdsPedidoSTATUSENG.Value <> 'Concluído') ;
    Planejamento1.Enabled :=  (dmPedido.cdsPedidoSTATUS.Value = 'Pedido de Venda') and (dmPedido.cdsPedidoSTATUSENG.Value <> 'Concluído') ;

    {Expedio1.Enabled := ((dmPedido.cdsPedidoSTATUS.Value = 'Pedido de Venda') and (dmPedido.cdsPedidoSTATUSENG.Value <> 'Concluído')) or
                         ((dmPedido.cdsPedidoSTATUS.Value = 'Corte') and (dmPedido.cdsPedidoSTATUSENG.Value <> 'Concluído'));  }

    Expedio1.Enabled := (dmPedido.cdsPedidoGERAEXPEDICAO.AsInteger = 1) and
                         (((dmPedido.cdsPedidoSTATUS.Value = 'Pedido de Venda') and (dmPedido.cdsPedidoSTATUSENG.Value <> 'Concluído')) or
                         ((dmPedido.cdsPedidoSTATUS.Value = 'Montagem') and (dmPedido.cdsPedidoSTATUSENG.Value <> 'Concluído')));

    Montagem1.Enabled := ((dmPedido.cdsPedidoSTATUS.Value = 'Pedido de Venda') and (dmPedido.cdsPedidoSTATUSENG.Value <> 'Concluído')) or
                         ((dmPedido.cdsPedidoSTATUS.Value = 'Corte') and (dmPedido.cdsPedidoSTATUSENG.Value <> 'Concluído'));

    EmpenharEstoque1.Enabled := (dmPedido.cdsPedidoSTATUS.AsString = 'Planejamento') and (dmPedido.cdsPedidoSTATUSENG.AsString = 'Programação');
    mnuSolicitacao.Visible := ((dmPedido.cdsPedidoSTATUS.Value = 'Engenharia') or (dmPedido.cdsPedidoSTATUS.Value = 'Planejamento'))
                               and (dmPedido.cdsPedidoIDMOVSOL.IsNull);

  end;
end;

procedure TfrmVisaoPedido.Planejamento1Click(Sender: TObject);
var CID,sIdMov :string;
    i, chv,idmov : Integer;
    ErroDataEmissao  : Boolean;
begin
  inherited;
  if cxGrid1DBTableView1.Controller.SelectedRowCount = 0 then
  begin
   Application.MessageBox(' Aviso: Nenhum Registro Selecionado !', 'CRMi', MB_ICONEXCLAMATION or MB_OK);
   exit;
  end;

  ErroDataEmissao := False;

  for i:= 0 to cxGrid1DBTableView1.Controller.SelectedRowCount - 1 do
  begin
    chv := cxGrid1DBTableView1.Controller.SelectedRecords[i].Values[cxGrid1DBTableView1IDMOV.Index];
    dmPedido.cdsPedido.Locate('IDMOV', chv, []);

    if dmPedido.cdsPedidoDATAENTREGA.AsDateTime < dmPedido.cdsPedidoDATAEMISSAO.AsDateTime then
    begin
      ErroDataEmissao := True;
      Break;
    end;
  end;

  if ErroDataEmissao then
  begin
   Application.MessageBox(' Aviso: Existe pedido com Data de Entrega anterior à Data de Emissão! !', 'CRMi', MB_ICONEXCLAMATION or MB_OK);
   exit;
  end;

  for i:= 0 to cxGrid1DBTableView1.Controller.SelectedRowCount - 1 do
  begin
    chv := cxGrid1DBTableView1.Controller.SelectedRecords[i].Values[cxGrid1DBTableView1IDMOV.Index];
    dmPedido.cdsPedido.Locate('IDMOV', chv, []);

    if CID <> '' then
      CID := CID + ',';

    CID := CID + INTTOSTR( dmPedido.cdsPedidoIDMOV.AsInteger );
  end;

  if CID <> '' then
  begin
    with dmPrincipal.sqlAux1 do
    begin
      Close;
      CommandText := ' SELECT * FROM CRMMOVIMENTO ' +
                     ' WHERE IDMOV IN ( ' + CID + ' ) ' +
                     ' AND INTEGRADO = ''S'' ';
      Open;

      if not ( IsEmpty ) then
      begin
        Application.MessageBox( 'Existe movimento já integrado na Seleção. Atualize a visão!', 'CRMi', MB_ICONWARNING );
        exit;
      end;
    end;
  end;

  if (dmPedido.cdsPedidoFINALIDADE.AsString = '') and (dmPedido.cdsPedidoSTATUS.AsString = 'Pedido de Venda') then
  begin
    Application.MessageBox( 'Finalidade do movimento não informada. Atualize o cadastro!', 'CRMi', MB_ICONWARNING );
    exit;
  end;

  if (Application.MessageBox('Deseja Gerar Movimento(s) de Planejamento através dos Pedido(s) Selecionado(s) ?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
  begin
    for i:= 0 to cxGrid1DBTableView1.Controller.SelectedRowCount - 1 do
    begin
      chv := cxGrid1DBTableView1.Controller.SelectedRecords[i].Values[cxGrid1DBTableView1IDMOV.Index];
      dmPedido.cdsPedido.Locate('IDMOV', chv, []);

      idmov :=  CopiaPedidoStatus(dmPedido.cdsPedidoIDMOV.AsInteger,0,'Planejamento',dmPedido.cdsPedidoSTATUS.AsString,false,true,
                                  dmPedido.cdsPedidoNUMEROMOV.AsString,'Aguardando');

      if idmov > 0 then
      begin
        if (sIdMov = '') then
          sIdMov := IntToStr(idmov)
        else
          sIdMov := sIdMov + ',' + IntToStr(idmov);

        dmPedido.cdsPedido.Edit;
        dmPedido.cdsPedidoSTATUSENG.AsString := 'Concluído';

        if dmPedido.cdsPedidoDATAFECHAMENTO.IsNull then
          dmPedido.cdsPedidoDATAFECHAMENTO.AsDateTime := Date;

        if (Trim(dmPedido.cdsPedidoUSUARIOVALIDADOR.AsString) = '') then
        begin
          dmPedido.cdsPedidoUSUARIOVALIDADOR.AsString := fGetNomeUsuario;
          dmPedido.cdsPedidoDATAVALIDADOR.AsDateTime := Now;
        end;

//        dmPedido.cdsPedidoUSUARIOVALIDADORALT.AsString := fGetNomeUsuario;
//        dmPedido.cdsPedidoDATAVALIDADORALT.AsDateTime := Now;

        dmPedido.cdsItemPedido.Close;
        dmPedido.cdsItemPedido.Params.ParamByName('IDMOV').AsInteger := dmPedido.cdsPedido.FieldByName('IDMOV').AsInteger;
        dmPedido.cdsItemPedido.Params.ParamByName('CODCOLIGADA').AsInteger := dmPedido.cdsPedido.FieldByName('CODCOLIGADA').AsInteger;
        dmPedido.cdsItemPedido.Open;


        dmPedido.SalvaLogAuditoria := False;
        dmPedido.cdsPedido.Post;
        dmPedido.cdsPedido.ApplyUpdates(0);
        dmPedido.SalvaLogAuditoria := True;
      end;

    end;

    with dmPedido do
    begin
//      sqlAux1.Close;
//      sqlAux1.CommandText := ' UPDATE CRMMOVIMENTO SET USUARIOVALIDADRALT = ' + QuotedStr(fGetUsuario) +
//                             ' , DATAVALIDADORALT = ' + QuotedStr(FormatDateTime('MM/DD/YYYY HH:NN:SS', NOW)) +
//                             ' WHERE IDMOV IN (' + SIdMov + ')';
//      sqlAux1.ExecSQL;
    end;


    if (sIdMov <> '') then
      Application.MessageBox(PChar('Movimento(s) ' + sIdMov + ' de Planejamento Criado(s) com Sucesso !!'),'CRM',mb_ok + MB_ICONINFORMATION)
    else
      Application.MessageBox('Erro na Geração do Movimento de Planejamento.','CRM',mb_ok + MB_ICONERROR);

    btnAtualizarClick( SENDER );
  end;

end;

procedure TfrmVisaoPedido.pmRelatoriosChange(Sender: TObject; Source: TMenuItem;
  Rebuild: Boolean);
begin
  inherited;
  PedidoCompleto1.Enabled := not bPerfilEng;
  PedidoCompletoCAcessrios1.Enabled := not bPerfilEng;
  ValidaoTcnica1.Enabled := not bPerfilEng;
  FollowUp2.Enabled := not bPerfilEng;
end;

procedure TfrmVisaoPedido.pNovo;
begin
  inherited;
  pAbrirTela;
end;

procedure TfrmVisaoPedido.pRefresh;
var
  chv:integer;
  strSQL: string;
  sStatus :string;
  Reposicao: Boolean;
begin
  inherited;

  chv := -1;

  with dmPedido do
  begin
    if Active then
      chv := cdsPedido.FieldByName('IDMOV').AsInteger;

    cdsPedido.Close;
    //cdsPedido.Params.ParamByName('PCOLIGADA').AsInteger := fGetColigada;
    if scriptFiltro <> '' then
    begin
      strSQL := ' SELECT * FROM ( ' +  scriptFiltro +  ' ) X ' ;

      strSQL := strSQL + ' WHERE 1 = 1 ';

      if cmbFiltro1.Text = 'Todos' then
      begin

        if (frmPrincipal.A060415.Enabled) and (not frmPrincipal.A060416.Enabled) then
        begin
          if (Pos('STATUSENG', scriptFiltro) = 0)  then
            strSQL := strSQL + ' AND ((STATUS IN (''Reposição de Estoque'')) AND (STATUSENG = ''Aguardando'')) OR (STATUS <> ''Reposição de Estoque'') '
          else
            Reposicao := True
//            strSQL := strSQL + ' AND STATUS IN (''Reposição de Estoque'') '
        end
        else if (not frmPrincipal.A060416.Enabled) then
          strSQL := strSQL + ' AND STATUS NOT IN (''Reposição de Estoque'') ';

      end;
    end
    else
    begin
      strSQL := ' SELECT * FROM ( ' + sqlPadrao +  ' ) X ';

      strSQL := strSQL + ' WHERE 1 = 1 ';

      if cmbFiltro1.Text = 'Todos' then
      begin

        if (frmPrincipal.A060415.Enabled) and (not frmPrincipal.A060416.Enabled) then
          strSQL := strSQL + ' AND ((STATUS IN (''Reposição de Estoque'')) AND (STATUSENG = ''Aguardando'')) OR (STATUS <> ''Reposição de Estoque'') '
        else if (not frmPrincipal.A060416.Enabled) then
          strSQL := strSQL + ' AND STATUS NOT IN (''Reposição de Estoque'') ';

      end;
    end;


//        strSQL := strSQL + ' AND DATAEMISSAO >= ' + QuotedStr(FormatDateTime('MM/DD/YYYY', trunc(deDataInicial.Date))) +
//                           '   AND DATAEMISSAO <= ' + QuotedStr(FormatDateTime('MM/DD/YYYY', trunc(deDataFinal.Date))) ;
    if cmbData.ItemIndex <> 4 then
    begin
      If (cmbData.ItemIndex = 0) then
      begin
        strSQL := strSQL + ' AND DATAEMISSAO >= ' + QuotedStr(FormatDateTime('MM/DD/YYYY', trunc(deDataInicial.Date))) +
                           '   AND DATAEMISSAO <= ' + QuotedStr(FormatDateTime('MM/DD/YYYY', trunc(deDataFinal.Date))) ;
      end
      else If (cmbData.ItemIndex = 1) then
      begin
        strSQL := strSQL + ' AND dataintegracao >= ' + QuotedStr(FormatDateTime('MM/DD/YYYY', trunc(deDataInicial.Date))) +
                           '   AND dataintegracao <= ' + QuotedStr(FormatDateTime('MM/DD/YYYY', trunc(deDataFinal.Date)));
      end
      else If (cmbData.ItemIndex = 2) then
      begin
        strSQL := strSQL + ' AND DATAFOLLOWUP >= ' + QuotedStr(FormatDateTime('MM/DD/YYYY', trunc(deDataInicial.Date))) +
                           '   AND DATAFOLLOWUP <= ' + QuotedStr(FormatDateTime('MM/DD/YYYY', trunc(deDataFinal.Date)));
      end
      else If (cmbData.ItemIndex = 3) then
      begin
        strSQL := strSQL + ' AND DATAFECHAMENTO >= ' + QuotedStr(FormatDateTime('MM/DD/YYYY', trunc(deDataInicial.Date))) +
                           '   AND DATAFECHAMENTO <= ' + QuotedStr(FormatDateTime('MM/DD/YYYY', trunc(deDataFinal.Date)));
      end;
    end;

    strSQL := strSQL + ' AND STATUS NOT IN(''Orçamento'',''Orçamento Perdido'',''Orçamento/Compra'') ';

    if filtro = 1 then
      strSQL := strSQL + ' AND STATUS = ''Pedido de Venda'' '
    else if filtro = 2 then
      strSQL := strSQL + ' AND STATUS = ''Bloqueado'' '
    else if filtro = 3 then
      strSQL := strSQL + ' AND STATUS = ''Cancelado'' '
    else if filtro = 4 then
      strSQL := strSQL + ' AND STATUS = ''Engenharia'' '
    else if filtro = 5 then
      strSQL := strSQL + ' AND STATUS = ''Planejamento'' '
    else if filtro = 6 then
      strSQL := strSQL + ' AND STATUS = ''Expedição'' '
    else if filtro = 7 then
      strSQL := strSQL + ' AND STATUS = ''Corte'' '
    else if filtro = 8 then
//      strSQL := strSQL + ' AND STATUS = ''Reposição de Estoque'' AND STATUSENG = ''Aguardando'' '
      strSQL := strSQL + ' AND STATUS = ''Reposição de Estoque''  '
    else if filtro = 9 then
      strSQL := strSQL + ' AND STATUS = ''Montagem'' '
    else
    if (filtro = 0) and (sFiltro <> '') then
    begin
      if (sFiltro.Contains('4')) then
          sStatus := QuotedStr('Engenharia');

      if (sFiltro.Contains('5')) then
      begin
          if (sstatus = '') then
            sStatus := QuotedStr('Planejamento')
          else
            sStatus := sStatus + ',' + QuotedStr('Planejamento');
      end;

      if (sFiltro.Contains('6')) then
      begin
          if (sstatus = '') then
            sStatus := QuotedStr('Expedição')
          else
            sStatus := sStatus + ',' + QuotedStr('Expedição');
      end;

       if (sFiltro.Contains('7')) then
      begin
          if (sstatus = '') then
            sStatus := QuotedStr('Corte')
          else
            sStatus := sStatus + ',' + QuotedStr('Corte');
      end;

      if (sFiltro.Contains('8')) then
      begin
          if (sstatus = '') then
            sStatus := QuotedStr('Reposição de Estoque')
          else
            sStatus := sStatus + ',' + QuotedStr('Reposição de Estoque');
      end;

      if (sFiltro.Contains('9')) then
      begin
          if (sstatus = '') then
            sStatus := QuotedStr('Montagem')
          else
            sStatus := sStatus + ',' + QuotedStr('Montagem');
      end;

      if (sFiltro <> '') then
        strSQL := strSQL + ' AND STATUS in (' + sStatus + ')' ;

    end
    else if (filtro = 0) and (not frmPrincipal.A060416.Enabled) and (not frmPrincipal.A060421.Enabled) then
    begin
       strSQL := strSQL + ' AND STATUS NOT IN (''Engenharia'',''Planejamento'',''Expedição'',''Corte'',''Reposição de Estoque'',''Montagem'',''Cancelado'') '
    end
    else if (filtro = 0) and (not frmPrincipal.A060416.Enabled) and (frmPrincipal.A060421.Enabled) then
    begin
       if Reposicao then
         strSQL := strSQL + ' AND STATUS IN (''Pedido de Venda'', ''Engenharia'',''Planejamento'',''Expedição'',''Corte'',''Montagem'',''Cancelado'', ''Reposição de Estoque'') '
       else
         strSQL := strSQL + ' AND STATUS IN (''Pedido de Venda'', ''Engenharia'',''Planejamento'',''Expedição'',''Corte'',''Montagem'',''Cancelado'') '
    end

    //*************************************** NOV/22
    else if (frmPrincipal.A060415.Enabled) and (not frmPrincipal.A060416.Enabled) then
    begin
      if (Pos('STATUSENG', scriptFiltro) = 0)  then
        strSQL := strSQL + ' AND ((STATUS IN (''Reposição de Estoque'')) AND (STATUSENG = ''Aguardando'')) OR (STATUS <> ''Reposição de Estoque'') '
      else
        strSQL := strSQL + ' AND STATUS IN (''Reposição de Estoque'') '
    end;
    //*************************************** NOV/22


    if (not frmPrincipal.A060427.Enabled) then
        strSQL := strSQL + ' AND STATUS NOT IN (''Em Cancelamento'') ';


  //*************************************
//    end else if (filtro = 0) and (not frmPrincipal.A060415.Enabled)  then
//    begin
//       strSQL := strSQL + ' AND ((STATUS IN (''Reposição de Estoque'')) AND (STATUSENG = ''Aguardando'')) '
//    end;
  //*************************************

    if integrado = 0 then
      strSQL := strSQL + ' AND INTEGRADO = ''N'' '
    else if integrado = 1 then
      strSQL := strSQL +  ' AND INTEGRADO = ''S'' '
    else if integrado = 2 then
      strSQL := strSQL +  ' AND INTEGRADO = ''P'' ';

    if (engenharia = 0) and (bPerfilEng) then
      strSQL := strSQL + ' AND (STATUSENG <> ''Concluído'' or STATUSENG IS NULL) '
    else
    if engenharia = 1 then
      strSQL := strSQL + ' AND STATUSENG = ''Aguardando'' '
    else if engenharia = 2 then
      strSQL := strSQL + ' AND STATUSENG = ''Executando'' '
    else if engenharia = 3 then
      strSQL := strSQL + ' AND STATUSENG = ''Ag.Aprovação Cliente'' '
    else if engenharia = 4 then
      strSQL := strSQL + ' AND STATUSENG = ''Concluído'' '
    else if engenharia = 5 then
      strSQL := strSQL + ' AND STATUSENG = ''Programação'' '
    else if engenharia = 6 then
      strSQL := strSQL + ' AND STATUSENG = ''Pausa'' '
    else if engenharia = 7 then
      strSQL := strSQL + ' AND STATUSENG = ''Dobra'' ' ;



    sqlPedido.CommandText := strSQL;
  //  end
   // else
  //    sqlPedido.CommandText := scriptFiltro;

    cdsPedido.Open;

    if (chv > -1) then
      cdsPedido.Locate('IDMOV', chv, []);
  end;

  pRegistros;
end;

procedure TfrmVisaoPedido.pSetaDireitos;
begin
  inherited;
  btnAdicionar.Enabled := frmPrincipal.A060401.Enabled;
  btnEditar.Enabled := frmPrincipal.A060403.Enabled;
  dmPedido.dtsPedido.AutoEdit := frmPrincipal.A060403.Enabled;
  btnExcluir.Enabled := frmPrincipal.A060404.Enabled;
  btnAtualizar.Enabled := frmPrincipal.A060405.Enabled;
  Panel1.Enabled := frmPrincipal.A060406.Enabled;
  BloquearPedido1.Enabled := frmPrincipal.A060409.Enabled;
  Desbloquearpedido1.Enabled := frmPrincipal.A060410.Enabled;
end;

procedure TfrmVisaoPedido.Rastreamento1Click(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TfrmRastreamento,frmRastreamento);
  frmRastreamento.numeromov := dmPedido.cdsPedidoNUMEROMOV.AsString;
  frmRastreamento.ShowModal;
end;

procedure TfrmVisaoPedido.ValidaoTcnica1Click(Sender: TObject);
begin
  inherited;
  CarregaRelatorio('Validação Técnica',['IDMOV'],[dmPedido.cdsPedidoIDMOV.AsString]);
end;

procedure TfrmVisaoPedido.VerificarMotivoBloqueio1Click(Sender: TObject);
begin
  inherited;
  if cxGrid1DBTableView1.Controller.SelectedRowCount = 0 then
  begin
    Application.MessageBox(' Aviso: Nenhum Registro Selecionado !', 'CRMi', MB_ICONEXCLAMATION or MB_OK);
    exit;
  end;

  Application.CreateForm( TfrmTelaGeralModalBloqueioPedido, frmTelaGeralModalBloqueioPedido );
  frmTelaGeralModalBloqueioPedido.Bloquear := true;
  frmTelaGeralModalBloqueioPedido.idMovBloq := dmPedido.cdsPedidoIDMOV.AsInteger;
  frmTelaGeralModalBloqueioPedido.vBloq := 0;
  frmTelaGeralModalBloqueioPedido.btOK.Visible := False;
  frmTelaGeralModalBloqueioPedido.ShowModal;
end;

procedure TfrmVisaoPedido.VerificarMotivoDesbloqueio1Click(Sender: TObject);
begin
  inherited;
  if cxGrid1DBTableView1.Controller.SelectedRowCount = 0 then
  begin
    Application.MessageBox(' Aviso: Nenhum Registro Selecionado !', 'CRMi', MB_ICONEXCLAMATION or MB_OK);
    exit;
  end;

  Application.CreateForm( TfrmTelaGeralModalBloqueioPedido, frmTelaGeralModalBloqueioPedido );
  frmTelaGeralModalBloqueioPedido.Bloquear := true;
  frmTelaGeralModalBloqueioPedido.idMovBloq := dmPedido.cdsPedidoIDMOV.AsInteger;
  frmTelaGeralModalBloqueioPedido.vBloq := 0;
  frmTelaGeralModalBloqueioPedido.btOK.Visible := False;
  frmTelaGeralModalBloqueioPedido.ShowModal;
end;

procedure TfrmVisaoPedido.VisualizarTotalSelecioando1Click(Sender: TObject);
var i, chv: Integer;
    total: extended;
begin
  inherited;
  total := 0;

  for i:= 0 to cxGrid1DBTableView1.Controller.SelectedRowCount - 1 do
  begin
    chv := cxGrid1DBTableView1.Controller.SelectedRecords[i].Values[cxGrid1DBTableView1IDMOV.Index];
    dmPedido.cdsPedido.Locate('IDMOV', chv, []);
    total := total + dmPedido.cdsPedidoVALORBRUTO.AsFloat;
  end;

  frmTotalPedidoSelecionado := TfrmTotalPedidoSelecionado.Create(i, total);
  frmTotalPedidoSelecionado.ShowModal;

end;

function TfrmVisaoPedido.GeraSequencial (idmov :integer): Integer;
var
  qAux :TSQLQuery;
  iSeq :Integer;
begin
  CriaQuery(qAux);
  qAux.SQL.Text := ' SELECT COUNT(IDMOVORIGEM) FROM CRMMOVRELACRM (NOLOCK) ' +
                   ' WHERE IDMOVORIGEM = ' + IntToStr(idmov) +
                   ' AND CODCOLORIGEM = ' + IntToStr(fGetColigada);

  qAux.Open;
  iSeq := qAux.Fields[0].AsInteger;
  FreeAndNil(qAux);

  result := iSeq;
end;

end.




