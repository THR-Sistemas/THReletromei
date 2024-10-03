unit untTelaGeralModalLimiteCredito;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, untBaseTelaGeralModal, dxGDIPlusClasses,
  JvExControls, JvXPCore, JvXPButtons, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.DBCtrls,
  Vcl.Mask, JvExMask, JvToolEdit, Vcl.StdCtrls, JvSpeedButton, cxGraphics,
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
  cxNavigator, Data.DB, cxDBData, cxGridLevel, cxClasses, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid,
  JvExStdCtrls, JvEdit, JvValidateEdit, cxContainer, cxTextEdit, cxMaskEdit,
  cxDropDownEdit, cxImageComboBox, Vcl.Imaging.jpeg, JvLabel, System.DateUtils,
  dxSkinMetropolis, dxSkinMetropolisDark, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light;

type
  TfrmTelaGeralModalLimiteCredito = class(TfrmBaseTelaGeralModal)
    PageControl1: TPageControl;
    tsIdentificacao: TTabSheet;
    TabSheet2: TTabSheet;
    TabSheet3: TTabSheet;
    TabSheet4: TTabSheet;
    TabSheet5: TTabSheet;
    TabSheet6: TTabSheet;
    TabSheet7: TTabSheet;
    TabSheet8: TTabSheet;
    GroupBox1: TGroupBox;
    dbSerasa: TDBMemo;
    Panel1: TPanel;
    sbPesquisa: TJvSpeedButton;
    Label1: TLabel;
    Label2: TLabel;
    deDataInicial: TJvDateEdit;
    deDataFinal: TJvDateEdit;
    Label3: TLabel;
    DBText1: TDBText;
    DBText2: TDBText;
    DBText3: TDBText;
    DBText4: TDBText;
    DBText5: TDBText;
    DBText6: TDBText;
    DBText7: TDBText;
    DBText8: TDBText;
    DBText9: TDBText;
    DBText10: TDBText;
    DBText18: TDBText;
    DBText17: TDBText;
    DBText16: TDBText;
    DBText15: TDBText;
    DBText14: TDBText;
    DBText13: TDBText;
    DBText12: TDBText;
    DBText11: TDBText;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    Label17: TLabel;
    Label18: TLabel;
    Label19: TLabel;
    Label20: TLabel;
    Label21: TLabel;
    tsFollowUp: TTabSheet;
    Panel2: TPanel;
    sbFiltroMov: TJvSpeedButton;
    sbPesquisa1: TJvSpeedButton;
    Label22: TLabel;
    Label23: TLabel;
    sbAlterarItens: TJvSpeedButton;
    deDataInicial1: TJvDateEdit;
    deDataFinal1: TJvDateEdit;
    cbPesquisaMov: TComboBox;
    ePesquisaMov: TEdit;
    Panel3: TPanel;
    lbMensagem: TLabel;
    rbEmAberto: TRadioButton;
    rbFinalizado: TRadioButton;
    rbTodos: TRadioButton;
    pMovimento: TPanel;
    Pane: TPanel;
    Label24: TLabel;
    Label25: TLabel;
    sbConfirmaMov: TJvSpeedButton;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid2: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridLevel1: TcxGridLevel;
    cxGrid3: TcxGrid;
    cxGridDBTableView2: TcxGridDBTableView;
    cxGridLevel2: TcxGridLevel;
    Panel4: TPanel;
    Label26: TLabel;
    Label27: TLabel;
    Label28: TLabel;
    Label29: TLabel;
    Label30: TLabel;
    Label31: TLabel;
    lMesAno: TLabel;
    lClienteLim: TLabel;
    edVlUltCompra: TJvValidateEdit;
    edMaiorCompra: TJvValidateEdit;
    edMaiorAcumulo: TJvValidateEdit;
    edQtdeTot: TJvValidateEdit;
    edDataCadastro: TJvDateEdit;
    edDataUltcompra: TJvDateEdit;
    rgFiltro: TRadioGroup;
    GroupBox2: TGroupBox;
    lMensagem1: TLabel;
    Label32: TLabel;
    lbLimite: TLabel;
    veTotal: TJvValidateEdit;
    cxGrid4: TcxGrid;
    cxGridDBTableView3: TcxGridDBTableView;
    cxGridLevel3: TcxGridLevel;
    GroupBox4: TGroupBox;
    Label33: TLabel;
    Label34: TLabel;
    Label43: TLabel;
    Label44: TLabel;
    Label45: TLabel;
    Label46: TLabel;
    DBText19: TDBText;
    DBText20: TDBText;
    DBText21: TDBText;
    Shape1: TShape;
    Label47: TLabel;
    Label48: TLabel;
    Label49: TLabel;
    DBText22: TDBText;
    Label50: TLabel;
    Label51: TLabel;
    Label52: TLabel;
    Label53: TLabel;
    Label54: TLabel;
    Label55: TLabel;
    Label56: TLabel;
    Label58: TLabel;
    DBText23: TDBText;
    DBText24: TDBText;
    DBText26: TDBText;
    DBText27: TDBText;
    DBText28: TDBText;
    lblLimiteDisp: TLabel;
    GroupBox3: TGroupBox;
    Label35: TLabel;
    Label36: TLabel;
    Label37: TLabel;
    Label38: TLabel;
    Label39: TLabel;
    Label40: TLabel;
    Label41: TLabel;
    Label42: TLabel;
    Label57: TLabel;
    DBText25: TDBText;
    DBText29: TDBText;
    DBText30: TDBText;
    DBText31: TDBText;
    DBText32: TDBText;
    DBText33: TDBText;
    Label59: TLabel;
    Label60: TLabel;
    DBText34: TDBText;
    lblValorTotalDup: TLabel;
    lblQtdeTotalDup: TLabel;
    lblMediaAtrasoDias: TLabel;
    lNomeCliente: TLabel;
    GroupBox5: TGroupBox;
    Label62: TLabel;
    DBText35: TDBText;
    vAlteraLimite1: TJvValidateEdit;
    btAtualizarLimites: TJvXPButton;
    lClientePorCNPJ: TLabel;
    cxGrid5: TcxGrid;
    cxGridDBTableView4: TcxGridDBTableView;
    cxGridLevel4: TcxGridLevel;
    Panel5: TPanel;
    lGrupoCF: TLabel;
    cxGrid6: TcxGrid;
    cxGridDBTableView5: TcxGridDBTableView;
    cxGridLevel5: TcxGridLevel;
    Panel6: TPanel;
    lContatoPrincipal: TLabel;
    cxGrid7: TcxGrid;
    cxGridDBTableView6: TcxGridDBTableView;
    cxGridLevel6: TcxGridLevel;
    Panel7: TPanel;
    Label63: TLabel;
    Label64: TLabel;
    dtInicial: TJvDateEdit;
    dtFinal: TJvDateEdit;
    cmbFiltro1: TcxImageComboBox;
    btnFiltrar: TJvXPButton;
    Label65: TLabel;
    dbTOTALGERAL: TDBEdit;
    cxGrid8: TcxGrid;
    cxGridDBTableView7: TcxGridDBTableView;
    cxGridLevel7: TcxGridLevel;
    Panel8: TPanel;
    cxGrid9: TcxGrid;
    cxGridDBTableView8: TcxGridDBTableView;
    cxGridDBTableView1ATIVOPASSIVO: TcxGridDBColumn;
    cxGridDBTableView1CONTATO: TcxGridDBColumn;
    cxGridDBTableView1DESCRICAO: TcxGridDBColumn;
    cxGridDBTableView1DATA: TcxGridDBColumn;
    cxGridDBTableView1IDMOVPEDIDO: TcxGridDBColumn;
    cxGridLevel8: TcxGridLevel;
    btInserirFollowUp: TJvXPButton;
    btEditarFollowUp: TJvXPButton;
    btExcluirFollowUp: TJvXPButton;
    btnAtualizarFollowUp: TJvXPButton;
    Panel9: TPanel;
    JvLabel1: TJvLabel;
    btnSalvarGrid: TJvXPButton;
    btnCarregarGrid: TJvXPButton;
    btnGridPadrao: TJvXPButton;
    btnColunas: TJvXPButton;
    cxGridDBTableView3COLIGADA: TcxGridDBColumn;
    cxGridDBTableView3DUPLICATAS: TcxGridDBColumn;
    cxGridDBTableView3REF: TcxGridDBColumn;
    cxGridDBTableView3EMISSAO: TcxGridDBColumn;
    cxGridDBTableView3DATAVENCIMENTO: TcxGridDBColumn;
    cxGridDBTableView3DATABAIXA: TcxGridDBColumn;
    cxGridDBTableView3DIAS: TcxGridDBColumn;
    cxGridDBTableView3LIQUIDO: TcxGridDBColumn;
    cxGridDBTableView3PAGO: TcxGridDBColumn;
    cxGridDBTableView3HISTORICO: TcxGridDBColumn;
    cxGridDBTableView4CODCFO: TcxGridDBColumn;
    cxGridDBTableView4NOME: TcxGridDBColumn;
    cxGridDBTableView4LIMITECREDITO: TcxGridDBColumn;
    cxGridDBTableView4A_VENCER: TcxGridDBColumn;
    cxGridDBTableView4VENCIDO: TcxGridDBColumn;
    cxGridDBTableView4SALDO: TcxGridDBColumn;
    cxGridDBTableView5CODCFO: TcxGridDBColumn;
    cxGridDBTableView5GRUPOCF: TcxGridDBColumn;
    cxGridDBTableView5NOMEFANTASIA: TcxGridDBColumn;
    cxGridDBTableView5LIMITECREDITO: TcxGridDBColumn;
    cxGridDBTableView5AVENCER: TcxGridDBColumn;
    cxGridDBTableView5VENCIDO: TcxGridDBColumn;
    cxGridDBTableView5SALDOGERAL: TcxGridDBColumn;
    cxGridDBTableView5CONSIGNADO: TcxGridDBColumn;
    cxGridDBTableView6CODCOLIGADA: TcxGridDBColumn;
    cxGridDBTableView6CODCFO: TcxGridDBColumn;
    cxGridDBTableView6IDCONTATO: TcxGridDBColumn;
    cxGridDBTableView6NOME: TcxGridDBColumn;
    cxGridDBTableView6EMAIL: TcxGridDBColumn;
    cxGridDBTableView6TELEFONE: TcxGridDBColumn;
    cxGridDBTableView6RAMAL: TcxGridDBColumn;
    cxGridDBTableView6FAX: TcxGridDBColumn;
    cxGridDBTableView6FUNCAO: TcxGridDBColumn;
    cxGridDBTableView6OBSERVACAO: TcxGridDBColumn;
    cxGridDBTableView6CODUSUARIO: TcxGridDBColumn;
    cxGridDBTableView6RUA: TcxGridDBColumn;
    cxGridDBTableView6NUMERO: TcxGridDBColumn;
    cxGridDBTableView6COMPLEMENTO: TcxGridDBColumn;
    cxGridDBTableView6BAIRRO: TcxGridDBColumn;
    cxGridDBTableView6CIDADE: TcxGridDBColumn;
    cxGridDBTableView6CODETD: TcxGridDBColumn;
    cxGridDBTableView6CEP: TcxGridDBColumn;
    cxGridDBTableView6PAIS: TcxGridDBColumn;
    cxGridDBTableView6USUARIOALTERACAO: TcxGridDBColumn;
    cxGridDBTableView6DATAALTERACAO: TcxGridDBColumn;
    cxGridDBTableView6ATIVO: TcxGridDBColumn;
    cxGridDBTableView6DATANASCIMENTO: TcxGridDBColumn;
    cxGridDBTableView6DEFAUTPARAEMAIL: TcxGridDBColumn;
    cxGridDBTableView6CODAPLIC: TcxGridDBColumn;
    cxGridDBTableView6CODMUNICIPIO: TcxGridDBColumn;
    cxGridDBTableView6LOCALIDADE: TcxGridDBColumn;
    cxGridDBTableView6CODUSUARIOACESSO: TcxGridDBColumn;
    cxGridDBTableView6RECCREATEDBY: TcxGridDBColumn;
    cxGridDBTableView6RECCREATEDON: TcxGridDBColumn;
    cxGridDBTableView6RECMODIFIEDBY: TcxGridDBColumn;
    cxGridDBTableView6RECMODIFIEDON: TcxGridDBColumn;
    cxGridDBTableView6IDINTEGRACAO: TcxGridDBColumn;
    cxGridDBTableView7DESCRICAO: TcxGridDBColumn;
    cxGridDBTableView7QUANTIDADE: TcxGridDBColumn;
    cxGridDBTableView7VALORUNITARIO: TcxGridDBColumn;
    cxGridDBTableView7VALORTOTAL: TcxGridDBColumn;
    cxGridDBTableView7CODIGOAUXILIAR: TcxGridDBColumn;
    cxGridDBTableView7DATAEMISSAO: TcxGridDBColumn;
    cxGridDBTableView7DATAFECHAMENTO: TcxGridDBColumn;
    cxGridDBTableView7NUMEROMOV: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure btnFiltrarClick(Sender: TObject);
    procedure btnColunasClick(Sender: TObject);
    procedure btnSalvarGridClick(Sender: TObject);
    procedure btnCarregarGridClick(Sender: TObject);
    procedure btnGridPadraoClick(Sender: TObject);
    procedure btAtualizarClick(Sender: TObject);
    procedure rgFiltroClick(Sender: TObject);
    procedure btAtualizarLimitesClick(Sender: TObject);
    procedure sbPesquisaClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btInserirFollowUpClick(Sender: TObject);
    procedure btEditarFollowUpClick(Sender: TObject);
    procedure btExcluirFollowUpClick(Sender: TObject);
    procedure btnAtualizarFollowUpClick(Sender: TObject);
    procedure cxGridDBTableView8DblClick(Sender: TObject);
    procedure tsFollowUpShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure cxGridDBTableView7DblClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    codcolcfo, flag: integer;
    codcfo, cgc, tipoCliente: string;
  end;

var
  frmTelaGeralModalLimiteCredito: TfrmTelaGeralModalLimiteCredito;

implementation

{$R *.dfm}

uses udmPrincipal, untFuncoes, udmTelaGeralModalLimiteCredito, untColunasGrid,
  untPrincipal, untCadFollowUp, untCadPedido, udmPedido;

procedure TfrmTelaGeralModalLimiteCredito.btAtualizarClick(Sender: TObject);
var I : integer;
    DupQuit1, DupQuit2, MediaComp, LimiteDisp : Real;
begin
  inherited;

  with dmTelaGeralModalLimiteCredito do
  begin

    cdsDadosCliente.Close;
    cdsDadosCliente.Params[0].Value := codcolcfo;
    cdsDadosCliente.Params[1].Value := codcfo;
    cdsDadosCliente.Open;

    with dmPrincipal.sqlAux1 do
    begin
      Close;
      CommandText := ' SELECT COUNT(*) CONTADOR, SUM(VALORORIGINAL) VL FROM FLAN WHERE CODCOLIGADA = ' + IntToStr(fGetColigada) +
                     ' AND PAGREC = 1 AND STATUSLAN = 0 AND DATAVENCIMENTO < GETDATE()-1 ' +
                     ' AND CODCOLCFO = ' + IntToStr(codcolcfo) +
                     ' AND CODCFO = ' + QuotedStr(codcfo) +
                     ' AND NFOUDUP <> 1 ';
      Open;

      if FieldByName('CONTADOR').AsInteger > 0 then
      begin
        lbMensagem.Caption := ' Cliente com ' + FieldByName('CONTADOR').AsString + ' Parcelas em Atraso no Valor de R$ ' + FloatToStrF(FieldByName('VL').AsFloat, ffNumber, 15, 2);
        lMensagem1.Caption := ' Cliente com ' + FieldByName('CONTADOR').AsString + ' Parcelas em Atraso no Valor de R$ ' + FloatToStrF(FieldByName('VL').AsFloat, ffNumber, 15, 2);
      end
      else
      begin
        lbMensagem.Caption := '';
        lMensagem1.Caption := '';
      end;
    end;

    edDataCadastro.Date := DateOf(cdsDadosClienteDATACRIACAO.AsDateTime);

    cdsUltCompra.Close;
    cdsUltCompra.Params[0].AsInteger := codcolcfo;
    cdsUltCompra.Params[1].AsString := codcfo;
    cdsUltCompra.Params[2].AsString := FormatDateTime('MM/DD/YYYY', deDataInicial.Date);
    cdsUltCompra.Params[3].AsString := FormatDateTime('MM/DD/YYYY', deDataFinal.Date);
    cdsUltCompra.Open;

    edVlUltCompra.AsFloat := cdsUltCompraLIQUIDO.AsFloat;

    cdsMCompra.Close;
    cdsMCompra.Params[0].AsInteger := codcolcfo;
    cdsMCompra.Params[1].AsString := codcfo;
    cdsMCompra.Params[2].AsString := FormatDateTime('MM/DD/YYYY', deDataInicial.Date);
    cdsMCompra.Params[3].AsString := FormatDateTime('MM/DD/YYYY', deDataFinal.Date);
    cdsMCompra.Open;

    edMaiorCompra.AsFloat := cdsMCompraLIQUIDO.AsFloat;

    cdsMAcumulo.Close;
    cdsMAcumulo.Params.ParamByName('P_CODCFO').AsString := codcfo;
    cdsMAcumulo.Params.ParamByName('P_CODCOLCFO').AsInteger := codcolcfo;
    cdsMAcumulo.Params.ParamByName('P_CODCOLIGADA').AsInteger := fGetColigada;
    cdsMAcumulo.Open;

    lMesAno.Caption := IntToStr(cdsMAcumuloMES.Value) + '/' + IntToStr(cdsMAcumuloANO.Value);
    edMaiorAcumulo.AsFloat := cdsMAcumuloVALORLIQUIDO.AsFloat;

    cdsQtdeTotal.Close;
    cdsQtdeTotal.Params.ParamByName('P_CODCFO').AsString := codcfo;
    cdsQtdeTotal.Params.ParamByName('P_CODCOLCFO').AsInteger := codcolcfo;
    cdsQtdeTotal.Params.ParamByName('P_CODCOLIGADA').AsInteger := fGetColigada;
    cdsQtdeTotal.Open;

    edQtdeTot.AsFloat := cdsQtdeTotalQTDETOTAL.AsFloat;

    cdsDataUltCompra.Close;
    cdsDataUltCompra.Params[0].AsInteger := codcolcfo;
    cdsDataUltCompra.Params[1].AsString := codcfo;

    cdsDataUltCompra.Open;

    edDataUltcompra.Date := DateOf(cdsDataUltCompraDATAEMISSAO.AsDateTime);

    cdsDupQuitVal.Close;
    cdsDupQuitVal.Params[0].AsInteger := codcolcfo;
    cdsDupQuitVal.Params[1].AsString := codcfo;
    cdsDupQuitVal.Params[2].AsString := FormatDateTime('MM/DD/YYYY', deDataInicial.Date);
    cdsDupQuitVal.Params[3].AsString := FormatDateTime('MM/DD/YYYY', deDataFinal.Date);
    cdsDupQuitVal.Open;

    cdsDupVencida.Close;
    cdsDupVencida.Params[0].AsInteger := codcolcfo;
    cdsDupVencida.Params[1].AsString := codcfo;
    cdsDupVencida.Params[2].AsString := FormatDateTime('MM/DD/YYYY', deDataInicial.Date);
    cdsDupVencida.Params[3].AsString := FormatDateTime('MM/DD/YYYY', deDataFinal.Date);
    cdsDupVencida.Open;

    cdsDupVencer.Close;
    cdsDupVencer.Params[0].AsInteger := codcolcfo;
    cdsDupVencer.Params[1].AsString := codcfo;
    cdsDupVencer.Params[2].AsString := FormatDateTime('MM/DD/YYYY', deDataInicial.Date);
    cdsDupVencer.Params[3].AsString := FormatDateTime('MM/DD/YYYY', deDataFinal.Date);
    cdsDupVencer.Open;

    DupQuit1 := cdsDupQuitVal.FieldByName('QUITADAS').AsFloat + cdsDupVencida.FieldByName('VENCIDAS').AsFloat + cdsDupVencer.FieldByName('AVENCER').AsFloat;
    DupQuit2 := cdsDupQuitVal.FieldByName('QTDE').AsFloat + cdsDupVencida.FieldByName('QTDE').AsFloat + cdsDupVencer.FieldByName('QTDE').AsFloat;

    lblValorTotalDup.Caption := FloatToStrF(DupQuit1,ffNumber, 14,2);
    lblQtdeTotalDup.Caption := FloatToStr(DupQuit2);

    cdsMediaAtraso1.Close;
    cdsMediaAtraso1.Params[0].AsString := codcfo;
    cdsMediaAtraso1.Params[1].AsString := FormatDateTime('MM/DD/YYYY', deDataInicial.Date);
    cdsMediaAtraso1.Params[2].AsString := FormatDateTime('MM/DD/YYYY', deDataFinal.Date);

    cdsMediaAtraso1.Open;

    cdsMediaComp.Close;
    cdsMediaComp.Params[0].AsString := codcfo;
    cdsMediaComp.Params[1].AsString := FormatDateTime('MM/DD/YYYY', deDataInicial.Date);
    cdsMediaComp.Params[2].AsString := FormatDateTime('MM/DD/YYYY', deDataFinal.Date);

    cdsMediaComp.Open;

    cdsPrimeiraCompra.Close;
    cdsPrimeiraCompra.Params[0].AsInteger := codcolcfo;
    cdsPrimeiraCompra.Params[1].AsString := codcfo;
    cdsPrimeiraCompra.Params[2].AsString := FormatDateTime('MM/DD/YYYY', deDataInicial.Date);
    cdsPrimeiraCompra.Params[3].AsString := FormatDateTime('MM/DD/YYYY', deDataFinal.Date);
    cdsPrimeiraCompra.Open;

    cdsMaiorCompra.Close;
    cdsMaiorCompra.Params[0].AsInteger := codcolcfo;
    cdsMaiorCompra.Params[1].AsString := codcfo;
    cdsMaiorCompra.Params[2].AsString := FormatDateTime('MM/DD/YYYY', deDataInicial.Date);
    cdsMaiorCompra.Params[3].AsString := FormatDateTime('MM/DD/YYYY', deDataFinal.Date);
    cdsMaiorCompra.Open;

    cdsUltimaCompra.Close;
    cdsUltimaCompra.Params[0].AsInteger := codcolcfo;
    cdsUltimaCompra.Params[1].AsString := codcfo;
    cdsUltimaCompra.Params[2].AsString := FormatDateTime('MM/DD/YYYY', deDataInicial.Date);
    cdsUltimaCompra.Params[3].AsString := FormatDateTime('MM/DD/YYYY', deDataFinal.Date);
    cdsUltimaCompra.Open;

    cdsPedidosPendentes.Close;
    cdsPedidosPendentes.Params[0].AsString := codcfo;
    cdsPedidosPendentes.Open;

    cdsLimite.Close;
    cdsLimite.Params[0].AsString := codcfo;
    cdsLimite.Open;

    cdsLimite1.Close;
    cdsLimite1.Params[0].AsString := codcfo;
    cdsLimite1.Open;

    vAlteraLimite1.AsFloat := cdsLimite1.FieldByName('LIMITE1').AsFloat;

    LimiteDisp := cdsLimite.FieldByName('LIMITE').AsFloat - cdsPedidosPendentes.FieldByName('VALOR').AsFloat - cdsDupVencida.FieldByName('VENCIDAS').AsFloat - cdsDupVencer.FieldByName('AVENCER').AsFloat;

    lblLimiteDisp.Caption := FloatToStrF(LimiteDisp,ffNumber, 14,2);

    rgFiltroClick( sender );

    cdsCliPorCNPJ.Close;
    if tipoCliente = 'J' then
      sqlCliPorCNPJ.CommandText := sqlPadraoCliPorCNPJ + 'AND FC.CGCCFO LIKE ''' + copy(cgc, 1, 10) + '%''' + sqlPadraoCliPorCNPJ_final
    else
      sqlCliPorCNPJ.CommandText := sqlPadraoCliPorCNPJ + 'AND FC.CGCCFO = ' + QuotedStr(cgc) + sqlPadraoCliPorCNPJ_final;

    cdsCliPorCNPJ.Open;

    //tsGrupo
    cdsGrupoCliente.Close;
    cdsGrupoCliente.Params.ParamByName('P_CODCOLIGADA').AsInteger := fGetColigada;
    cdsGrupoCliente.Params.ParamByName('P_CODCOLCFO').AsInteger := codcolcfo;
    cdsGrupoCliente.Params.ParamByName('P_CODCFO').AsString := codcfo;
    cdsGrupoCliente.Open;

    //tsContatos
    cdsContato.Close;
    cdsContato.Params[0].AsInteger := codcolcfo;
    cdsContato.Params[1].AsString := codcfo;
    cdsContato.Open;

    with dmPrincipal.sqlAux1 do
    begin
      Close;
      CommandText := ' SELECT * FROM TGRUPOCF WHERE CODCOLIGADA = ' + IntToStr( fGetColigada ) +
                     ' AND GRUPOCF = ' + QuotedStr(cdsGrupoClienteGRUPOCF.AsString) ;
      Open;

      lGrupoCF.Caption := FieldByName('GRUPOCF').AsString + ' - ' + FieldByName('DESCRICAO').AsString;
    end;

  end;
end;

procedure TfrmTelaGeralModalLimiteCredito.btAtualizarLimitesClick(
  Sender: TObject);
begin
  inherited;
  with dmPrincipal.sqlAux3 do
  begin
    Close;
    CommandText := ' UPDATE FCFO SET LIMITECREDITO = ' + StringReplace(StringReplace(FloatToStr(vAlteraLimite1.Value), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) +
                   ' WHERE CODCOLIGADA = 0 AND ' +
                   ' CODCFO = ''' + codcfo + '''';
    ExecSQL;

    Application.MessageBox('Aviso: Limite(s) Alterado(s) com Sucesso !', 'CRMi', MB_OK);

    dmTelaGeralModalLimiteCredito.cdsLimite1.Close;
    dmTelaGeralModalLimiteCredito.cdsLimite1.Params[0].Value := codcfo;
    dmTelaGeralModalLimiteCredito.cdsLimite1.Open;

    vAlteraLimite1.Value := dmTelaGeralModalLimiteCredito.cdsLimite1.FieldByName('LIMITE1').AsFloat;
  end;
end;

procedure TfrmTelaGeralModalLimiteCredito.btEditarFollowUpClick(
  Sender: TObject);
begin
  inherited;
  with dmTelaGeralModalLimiteCredito do
    frmCadFollowUp := TfrmCadFollowUp.Create(Application, cdsClienteCODCOLIGADA.AsInteger, cdsFollowUpIDFOLLOWUP.AsInteger, 0, cdsclienteCODCFO.AsString, false);
  frmCadFollowUp.ShowModal;
  btnAtualizarFollowUp.Click;
end;

procedure TfrmTelaGeralModalLimiteCredito.btExcluirFollowUpClick(
  Sender: TObject);
begin
  inherited;
  if Application.MessageBox('Deseja realmente apagar o item selecionado?', 'CRMi', MB_YESNO+MB_ICONQUESTION) = id_yes then
  begin
    dmTelaGeralModalLimiteCredito.cdsFollowUp.Delete;
    btnAtualizarFollowUp.Click;
  end;
end;

procedure TfrmTelaGeralModalLimiteCredito.btInserirFollowUpClick(
  Sender: TObject);
begin
  inherited;
  with dmTelaGeralModalLimiteCredito do
    frmCadFollowUp := TfrmCadFollowUp.Create(Application, cdsClienteCODCOLIGADA.AsInteger, 0, 0, cdsclienteCODCFO.AsString, false);
  frmCadFollowUp.ShowModal;
  btnAtualizarFollowUp.Click;
end;

procedure TfrmTelaGeralModalLimiteCredito.btnAtualizarFollowUpClick(Sender: TObject);
begin
  inherited;
  with dmTelaGeralModalLimiteCredito do
  begin
    cdsFollowUp.Close;
    cdsFollowUp.Params[0].AsInteger := cdsClienteCODCOLIGADA.AsInteger;
    cdsFollowUp.Params[1].AsString := cdsClienteCODCFO.AsString;
    cdsFollowUp.Open;

    btEditarFollowUp.Enabled := cdsFollowUp.RecordCount > 0;
    btExcluirFollowUp.Enabled := cdsFollowUp.RecordCount > 0;
  end;
end;

procedure TfrmTelaGeralModalLimiteCredito.btnCarregarGridClick(Sender: TObject);
begin
  inherited;
  CarregarGrid(cxGridDBTableView6,self.Name);
end;

procedure TfrmTelaGeralModalLimiteCredito.btnColunasClick(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TfrmColunasGrid, frmColunasGrid);
  frmColunasGrid.grid := cxGridDBTableView6;
  frmColunasGrid.ShowModal;
end;

procedure TfrmTelaGeralModalLimiteCredito.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  with dmTelaGeralModalLimiteCredito do
  begin
    cdsItemPedido.Close;
    cdsItemPedido.Params[0].AsInteger := fGetColigada;
    cdsItemPedido.Params[1].AsString := cmbFiltro1.Text;
    cdsItemPedido.Params[2].AsString := cmbFiltro1.Text;
    cdsItemPedido.Params[3].AsInteger := cdsClienteCODCOLIGADA.AsInteger;
    cdsItemPedido.Params[4].AsString := cdsClienteCODCFO.AsString;
    cdsItemPedido.Params[5].AsDateTime := dtInicial.Date;
    cdsItemPedido.Params[6].AsDateTime := dtFinal.Date;
    cdsItemPedido.Open;
  end;
end;

procedure TfrmTelaGeralModalLimiteCredito.btnGridPadraoClick(Sender: TObject);
begin
  inherited;
  CarregarGridPadrao(cxGridDBTableView6);
end;

procedure TfrmTelaGeralModalLimiteCredito.btnSalvarGridClick(Sender: TObject);
begin
  inherited;
  SalvarGrid(cxGridDBTableView6,self.Name);
end;

procedure TfrmTelaGeralModalLimiteCredito.cxGridDBTableView7DblClick(
  Sender: TObject);
begin
  inherited;
  if frmCadPedido = nil then
    Application.CreateForm(TfrmCadPedido, frmCadPedido);
  frmCadPedido.IdMovDefault := dmTelaGeralModalLimiteCredito.cdsItemPedidoIDMOV.AsInteger;
  frmCadPedido.pRefresh;
  frmCadPedido.ShowModal;
end;

procedure TfrmTelaGeralModalLimiteCredito.cxGridDBTableView8DblClick(
  Sender: TObject);
begin
  inherited;
  if btEditarFollowUp.Enabled then
    btEditarFollowUp.Click;
end;

procedure TfrmTelaGeralModalLimiteCredito.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  FreeAndNil(dmTelaGeralModalLimiteCredito);
  frmTelaGeralModalLimiteCredito := nil;
end;

procedure TfrmTelaGeralModalLimiteCredito.FormCreate(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TdmTelaGeralModalLimiteCredito, dmTelaGeralModalLimiteCredito);
end;

procedure TfrmTelaGeralModalLimiteCredito.FormKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if Key = VK_F5 then
     btAtualizarClick( sender );
end;

procedure TfrmTelaGeralModalLimiteCredito.FormShow(Sender: TObject);
begin
  inherited;
  with dmPrincipal do
  begin
    sqlAux1.Close;
    sqlAux1.CommandText := ' SELECT ALTERALIMITE FROM CRMUSUARIO WHERE CODUSUARIO = ''' + fGetUsuario + '''' ;
    sqlAux1.Open;

    btAtualizarLimites.Enabled := not (sqlAux1.FieldByName('ALTERALIMITE').AsInteger = 0);

    sqlAux1.Close;
    sqlAux1.CommandText := ' SELECT CODCFO + ''-'' + NOME + '' - '' + CGCCFO + '' /  FONE: '' + TELEFONE CLIENTE, CFOIMOB, LIMITECREDITO, CONTATO FROM FCFO ' +
                           ' WHERE CODCOLIGADA = ' + IntToStr(codcolcfo) +
                           ' AND CODCFO = ' + QuotedStr(codcfo);
    sqlAux1.Open;

    lNomeCliente.Caption := sqlAux1.FieldByName('CLIENTE').AsString;
    lClienteLim.Caption := sqlAux1.FieldByName('CLIENTE').AsString;
    lClientePorCNPJ.Caption := sqlAux1.FieldByName('CLIENTE').AsString;
    lbLimite.Caption := FloatToStrF( sqlAux1.FieldByName('LIMITECREDITO').AsFloat,ffNumber,18,2  );
    lContatoPrincipal.Caption := sqlAux1.FieldByName('CONTATO').AsString;
    Caption := sqlAux1.FieldByName('CLIENTE').AsString;
  end;

  with dmTelaGeralModalLimiteCredito do
  begin
    cdsCliente.Close;
    sqlCliente.CommandText := sqlPadraoCliente + ' and codcfo = ' + QuotedStr( codcfo );
    cdsCliente.Params[0].Value := codcolcfo;
    cdsCliente.Open;
  end;

  dtInicial.Date := now - 30;
  dtFinal.Date := now;
  btnFiltrar.Click;

  btOK.Visible := (flag = 1);

  btOK.Visible := false;
  btAtualizar.Visible := true;
  btAplicar.Visible := false;
  btPesquisar.Visible := true;

  PageControl1.ActivePage := tsIdentificacao;

  CarregarGridPadrao(cxGridDBTableView6); // grid de contatos

  if not flag = 1 then
    flag := 0;

  btAtualizarClick(Sender);

  PageControl1.Pages[0].TabVisible := (frmPrincipal.A050201.Enabled);
  PageControl1.Pages[2].TabVisible := (frmPrincipal.A050202.Enabled);
  PageControl1.Pages[3].TabVisible := (frmPrincipal.A050203.Enabled);
  PageControl1.Pages[4].TabVisible := (frmPrincipal.A050204.Enabled);
  PageControl1.Pages[5].TabVisible := (frmPrincipal.A050205.Enabled);
  PageControl1.Pages[6].TabVisible := (frmPrincipal.A050206.Enabled);

end;

procedure TfrmTelaGeralModalLimiteCredito.rgFiltroClick(Sender: TObject);
var
  sqlLanc : String;
begin
  inherited;
  with dmTelaGeralModalLimiteCredito do
  begin
    cdsFinanceiro.Close;

    if rgFiltro.ItemIndex = 0 then
    begin

      sqlLanc  := ' SELECT A.CODCOLIGADA COLIGADA, A.NUMERODOCUMENTO DUPLICATAS, A.IDLAN REF, ' +
                  ' A.DATAEMISSAO EMISSAO, A.DATAVENCIMENTO, A.DATABAIXA, ' +
                  ' DATEDIFF(D,A.DATAVENCIMENTO, GETDATE() ) DIAS, ' +
                  ' (A.VALORORIGINAL + A.VALORMULTA - A.VALORDESCONTO + A.VALORJUROS) LIQUIDO, ' +
                  ' A.VALORBAIXADO PAGO, A.HISTORICO ' +
                  ' FROM FLAN A ' +
                  ' WHERE A.PAGREC = 1 ' +
                  ' AND A.NFOUDUP <> 1 ' +
                  ' AND A.CODCOLCFO =:P_CODCOLIGADA ' +
                  ' AND A.CODCFO =:P_CODCFO ' +
                  ' AND A.DATAEMISSAO >=:P_DATAINICIAL ' +
                  ' AND A.DATAEMISSAO <=:P_DATAFINAL ' +
                  '  AND A.CODTDO NOT IN (''PRVC'',''PRVV'') ';

      sqlFinanceiro.CommandText := sqlLanc;

    end
    else if rgFiltro.ItemIndex = 1 then
    begin

      sqlLanc  := ' SELECT X.* FROM ( ' +
                  ' SELECT A.CODCOLIGADA COLIGADA, A.NUMERODOCUMENTO DUPLICATAS, A.IDLAN REF, ' +
                  ' A.DATAEMISSAO EMISSAO, A.DATAVENCIMENTO, A.DATABAIXA, ' +
                  ' DATEDIFF(D,A.DATAVENCIMENTO, GETDATE() ) DIAS, ' +
                  ' (A.VALORORIGINAL + A.VALORMULTA - A.VALORDESCONTO + A.VALORJUROS) LIQUIDO, ' +
                  ' A.VALORBAIXADO PAGO, A.HISTORICO ' +
                  ' FROM FLAN A ' +
                  ' WHERE A.PAGREC = 1 ' +
                  ' AND A.NFOUDUP <> 1 ' +
                  ' AND A.CODCOLCFO =:P_CODCOLIGADA ' +
                  ' AND A.CODCFO =:P_CODCFO ' +
                  ' AND A.DATAEMISSAO >=:P_DATAINICIAL ' +
                  ' AND A.DATAEMISSAO <=:P_DATAFINAL ' +
                  ' AND A.STATUSLAN = 0 ' +
                  '  AND A.CODTDO NOT IN (''PRVC'',''PRVV'') ' +
                  ' ) X WHERE X.DIAS <1 ' ;

       sqlFinanceiro.CommandText := sqlLanc;

    end
    else if rgFiltro.ItemIndex = 2 then
    begin

      sqlLanc  := ' SELECT X.* FROM ( ' +
                  ' SELECT A.CODCOLIGADA COLIGADA, A.NUMERODOCUMENTO DUPLICATAS, A.IDLAN REF, ' +
                  ' A.DATAEMISSAO EMISSAO, A.DATAVENCIMENTO, A.DATABAIXA, ' +
                  ' DATEDIFF(D,A.DATAVENCIMENTO, GETDATE() ) DIAS, ' +
                  ' (A.VALORORIGINAL + A.VALORMULTA - A.VALORDESCONTO + A.VALORJUROS) LIQUIDO, ' +
                  ' A.VALORBAIXADO PAGO, A.HISTORICO ' +
                  ' FROM FLAN A ' +
                  ' WHERE A.PAGREC = 1 ' +
                  ' AND A.NFOUDUP <> 1 ' +
                  ' AND A.CODCOLCFO =:P_CODCOLIGADA ' +
                  ' AND A.CODCFO =:P_CODCFO ' +
                  ' AND A.DATAEMISSAO >=:P_DATAINICIAL ' +
                  ' AND A.DATAEMISSAO <=:P_DATAFINAL ' +
                  ' AND A.STATUSLAN = 0 ' +
                  '  AND A.CODTDO NOT IN (''PRVC'',''PRVV'') ' +
                  ' ) X WHERE X.DIAS >0 ' ;

       sqlFinanceiro.CommandText := sqlLanc;

    end
    else if rgFiltro.ItemIndex = 3 then
    begin

      sqlLanc  := ' SELECT X.* FROM ( ' +
                  ' SELECT A.CODCOLIGADA COLIGADA, A.NUMERODOCUMENTO DUPLICATAS, A.IDLAN REF, ' +
                  ' A.DATAEMISSAO EMISSAO, A.DATAVENCIMENTO, A.DATABAIXA, ' +
                  ' DATEDIFF(D,A.DATAVENCIMENTO, DATABAIXA) DIAS, ' +
                  ' (A.VALORORIGINAL + A.VALORMULTA - A.VALORDESCONTO + A.VALORJUROS) LIQUIDO, ' +
                  ' A.VALORBAIXADO PAGO, A.HISTORICO ' +
                  ' FROM FLAN A ' +
                  ' WHERE A.PAGREC = 1 ' +
                  ' AND A.NFOUDUP <> 1 ' +
                  ' AND A.CODCOLCFO =:P_CODCOLIGADA ' +
                  ' AND A.CODCFO =:P_CODCFO ' +
                  ' AND A.DATAEMISSAO >=:P_DATAINICIAL ' +
                  ' AND A.DATAEMISSAO <=:P_DATAFINAL ' +
                  ' AND A.STATUSLAN = 1 ' +
                  '  AND A.CODTDO NOT IN (''PRVC'',''PRVV'') ' +
                  ' ) X WHERE X.DIAS >0 ' ;

      sqlFinanceiro.CommandText := sqlLanc;

    end
    else
    begin

      sqlLanc  := ' SELECT X.* FROM ( ' +
                  ' SELECT A.CODCOLIGADA COLIGADA, A.NUMERODOCUMENTO DUPLICATAS, A.IDLAN REF, ' +
                  ' A.DATAEMISSAO EMISSAO, A.DATAVENCIMENTO, A.DATABAIXA, ' +
                  ' DATEDIFF(D,A.DATAVENCIMENTO, DATABAIXA) DIAS, ' +
                  ' (A.VALORORIGINAL + A.VALORMULTA - A.VALORDESCONTO + A.VALORJUROS) LIQUIDO, ' +
                  ' A.VALORBAIXADO PAGO, A.HISTORICO ' +
                  ' FROM FLAN A ' +
                  ' WHERE A.PAGREC = 1 ' +
                  ' AND A.NFOUDUP <> 1 ' +
                  ' AND A.CODCOLCFO =:P_CODCOLIGADA ' +
                  ' AND A.CODCFO =:P_CODCFO ' +
                  ' AND A.DATAEMISSAO >=:P_DATAINICIAL ' +
                  ' AND A.DATAEMISSAO <=:P_DATAFINAL ' +
                  ' AND A.STATUSLAN = 1 ' +
                  '  AND A.CODTDO NOT IN (''PRVC'',''PRVV'') ' +
                  ' ) X ' ;

      sqlFinanceiro.CommandText := sqlLanc;

    end;

    cdsFinanceiro.Params[0].Value := codcolcfo;
    cdsFinanceiro.Params[1].Value := codcfo;
    cdsFinanceiro.Params[2].AsString := FormatDateTime('MM/DD/YYYY', deDataInicial.Date);
    cdsFinanceiro.Params[3].AsString := FormatDateTime('MM/DD/YYYY', deDataFinal.Date);

    cdsFinanceiro.Open;

  end; // with

end;

procedure TfrmTelaGeralModalLimiteCredito.sbPesquisaClick(Sender: TObject);
begin
  inherited;
  btAtualizarClick(sender);
end;

procedure TfrmTelaGeralModalLimiteCredito.tsFollowUpShow(Sender: TObject);
begin
  inherited;
  btnAtualizarFollowUp.Click;
end;

end.
