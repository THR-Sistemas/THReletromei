unit untCadFCFO;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, untBaseCad, JvExControls, JvLabel,
  dxGDIPlusClasses, JvXPCore, JvXPButtons, Vcl.StdCtrls, Vcl.ComCtrls,
  Vcl.ExtCtrls, Vcl.DBCtrls, Vcl.Mask, JvDBLookup, cxGraphics, cxControls,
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
  cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, cxContainer,
  cxGroupBox, cxRadioGroup, cxDBEdit;

type
  TfrmCadFCFO = class(TfrmBaseCad)
    PageControl2: TPageControl;
    tsIdentificacao: TTabSheet;
    Panel3: TPanel;
    tsEndereco: TTabSheet;
    Label3: TLabel;
    dbIdentificador: TDBEdit;
    lbultimo: TLabel;
    lbcliente: TLabel;
    lbUltinCl: TLabel;
    lbNumUltiF: TLabel;
    Label5: TLabel;
    dbNomeFantasia: TDBEdit;
    Label6: TLabel;
    dbNome: TDBEdit;
    rgClassificacao: TDBRadioGroup;
    rgCategoria: TDBRadioGroup;
    Label7: TLabel;
    dbCPFCGC: TDBEdit;
    dbCEI: TDBEdit;
    Label8: TLabel;
    Label9: TLabel;
    dbIE: TDBEdit;
    dbIM: TDBEdit;
    Label10: TLabel;
    Label11: TLabel;
    dbRG: TDBEdit;
    Label4: TLabel;
    cbAtivo: TDBCheckBox;
    cbBloqueado: TDBCheckBox;
    tsDados: TTabSheet;
    tsDefault: TTabSheet;
    tsCamposComplementares: TTabSheet;
    tsVinculaNatureza: TTabSheet;
    GroupBox1: TGroupBox;
    Label28: TLabel;
    Label29: TLabel;
    Label30: TLabel;
    Label31: TLabel;
    Label32: TLabel;
    lblTexto: TLabel;
    lblVlrAberto: TLabel;
    dbCampoLivre: TDBEdit;
    dbFunc: TDBEdit;
    dbValorFrete: TDBEdit;
    dbPatrimonio: TDBEdit;
    dbLimCredito: TDBEdit;
    GroupBox2: TGroupBox;
    btCliente: TButton;
    btFornecedor: TButton;
    Button1: TButton;
    GroupBox3: TGroupBox;
    Label35: TLabel;
    Label36: TLabel;
    Label37: TLabel;
    Label38: TLabel;
    dbDataCriacao: TDBEdit;
    dbUltMovimento: TDBEdit;
    dbDataAlteracao: TDBEdit;
    dbInicioAtividades: TDBEdit;
    Label39: TLabel;
    dbContribuinte: TDBCheckBox;
    Label40: TLabel;
    dbSuframa: TDBEdit;
    GroupBox4: TGroupBox;
    cbComercio: TCheckBox;
    cbIndustria: TCheckBox;
    cbServicos: TCheckBox;
    cbAssociacao: TCheckBox;
    cbProdutor: TCheckBox;
    Label41: TLabel;
    dbRevisaoCadatral: TDBMemo;
    dbe_CODTCF: TDBEdit;
    dbeTipo_DESCRICAO: TDBEdit;
    Label43: TLabel;
    dbe_CODRPR: TDBEdit;
    dbeRepres_NOME: TDBEdit;
    GroupBox5: TGroupBox;
    Panel5: TPanel;
    Panel6: TPanel;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    btInserirNatureza: TJvXPButton;
    btEditarNatureza: TJvXPButton;
    btExcluirNatureza: TJvXPButton;
    Panel7: TPanel;
    JvLabel1: TJvLabel;
    btnSalvarGridNatureza: TJvXPButton;
    btnCarregarGridNatureza: TJvXPButton;
    btnGridPadraoNatureza: TJvXPButton;
    btnColunasNatureza: TJvXPButton;
    cxGrid1DBTableView1NSEQ: TcxGridDBColumn;
    cxGrid1DBTableView1CODNAT: TcxGridDBColumn;
    cxGrid1DBTableView1NOMENAT: TcxGridDBColumn;
    PageControl3: TPageControl;
    TabSheet1: TTabSheet;
    Panel4: TPanel;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label18: TLabel;
    Label19: TLabel;
    Label20: TLabel;
    Label22: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    Label17: TLabel;
    Label21: TLabel;
    Label42: TLabel;
    dbCEP: TDBEdit;
    lcbTipoRua: TJvDBLookupCombo;
    dbRua: TDBEdit;
    dbNum: TDBEdit;
    dbComplemento: TDBEdit;
    dbBairro: TDBEdit;
    dbCP: TDBEdit;
    dbCEPCP: TDBEdit;
    eletronico: TGroupBox;
    Label24: TLabel;
    Label25: TLabel;
    dbEmail: TDBEdit;
    dbContato: TDBEdit;
    Fones: TGroupBox;
    Label23: TLabel;
    Label26: TLabel;
    Label27: TLabel;
    dbTelefone: TDBEdit;
    dbCelular: TDBEdit;
    bdFax: TDBEdit;
    DBCheckBox1: TDBCheckBox;
    lcbTipoBairro: TJvDBLookupCombo;
    dbe_IDPAIS: TDBEdit;
    dbePais_DESCRICAO: TDBEdit;
    dbe_CODETD: TDBEdit;
    dbeEstado_NOME: TDBEdit;
    dbe_CODMUNICIPIO: TDBEdit;
    dbe_NOMEMUNICIPIO: TDBEdit;
    TabSheet7: TTabSheet;
    TabSheet8: TTabSheet;
    Panel8: TPanel;
    GroupBox6: TGroupBox;
    Label44: TLabel;
    Label45: TLabel;
    dbTelPag: TDBEdit;
    dbFaxPag: TDBEdit;
    GroupBox7: TGroupBox;
    Label46: TLabel;
    Label47: TLabel;
    dbEmailPag: TDBEdit;
    dbContatoPag: TDBEdit;
    Label48: TLabel;
    dbCepPag: TDBEdit;
    cbTipoRuaPag: TJvDBLookupCombo;
    Label49: TLabel;
    Label50: TLabel;
    dbRuaPag: TDBEdit;
    dbNumPag: TDBEdit;
    Label51: TLabel;
    Label52: TLabel;
    dbComplPag: TDBEdit;
    Label53: TLabel;
    cbTipoBairPag: TJvDBLookupCombo;
    Label54: TLabel;
    dbBairroPag: TDBEdit;
    Label55: TLabel;
    dbePGTO_IDPAIS: TDBEdit;
    Label56: TLabel;
    dbePagto_CODETD: TDBEdit;
    Label57: TLabel;
    dbePGTO_CODMUNICIPIO: TDBEdit;
    Label58: TLabel;
    dbCPPag: TDBEdit;
    Panel9: TPanel;
    Label59: TLabel;
    dbCepEntrega: TDBEdit;
    cbTipoRuaEntrega: TJvDBLookupCombo;
    Label60: TLabel;
    dbRuaentrega: TDBEdit;
    Label61: TLabel;
    dbNumEntrega: TDBEdit;
    Label62: TLabel;
    dbComplEntrega: TDBEdit;
    cbTipoBairroEntrega: TJvDBLookupCombo;
    Label63: TLabel;
    dbBairroEntrega: TDBEdit;
    Label64: TLabel;
    Label65: TLabel;
    dbeENTREGA_IDPAIS: TDBEdit;
    Label66: TLabel;
    dbeENTREGA_CODETD: TDBEdit;
    Label67: TLabel;
    dbeENTREGA_CODMUNICIPIO: TDBEdit;
    Label68: TLabel;
    dbCPEntrega: TDBEdit;
    GroupBox8: TGroupBox;
    Label69: TLabel;
    Label70: TLabel;
    dbFoneEntrega: TDBEdit;
    dbFaxEntrega: TDBEdit;
    GroupBox9: TGroupBox;
    Label71: TLabel;
    Label72: TLabel;
    dbEmailEntrega: TDBEdit;
    dbContadoEntrega: TDBEdit;
    Label73: TLabel;
    dbePaisPgto_DESCRICAO: TDBEdit;
    dbeEstadoPgto_NOME: TDBEdit;
    dbePgto_NOMEMUNICIPIO: TDBEdit;
    dbeEstadoEntrega_NOME: TDBEdit;
    dbeEntrega_NOMEMUNICIPIO: TDBEdit;
    dbePaisEntrega_DESCRICAO: TDBEdit;
    btCopia: TJvXPButton;
    dbe_CODRECEITA: TDBEdit;
    dbeCodReceita_DESCRICAO: TDBEdit;
    cbGlobal: TCheckBox;
    cxDBRadioGroup1: TcxDBRadioGroup;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure dbe_CODTCFExit(Sender: TObject);
    procedure dbe_IDPAISExit(Sender: TObject);
    procedure dbe_CODETDExit(Sender: TObject);
    procedure dbe_CODMUNICIPIOExit(Sender: TObject);
    procedure dbe_CODRPRExit(Sender: TObject);
    procedure btnAdicionarClick(Sender: TObject);
    procedure dbePGTO_IDPAISExit(Sender: TObject);
    procedure dbeENTREGA_IDPAISExit(Sender: TObject);
    procedure dbePagto_CODETDExit(Sender: TObject);
    procedure dbeENTREGA_CODETDExit(Sender: TObject);
    procedure dbePGTO_CODMUNICIPIOExit(Sender: TObject);
    procedure dbeENTREGA_CODMUNICIPIOExit(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnPrimeiroClick(Sender: TObject);
    procedure btnAnteriorClick(Sender: TObject);
    procedure btnProximoClick(Sender: TObject);
    procedure btnUltimoClick(Sender: TObject);
    procedure btCopiaClick(Sender: TObject);
    procedure dbe_CODRECEITAExit(Sender: TObject);
    procedure btClienteClick(Sender: TObject);
    procedure btFornecedorClick(Sender: TObject);
    procedure PageControl2Change(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure rgCategoriaClick(Sender: TObject);
    procedure dbCEPExit(Sender: TObject);
    procedure dbCepPagExit(Sender: TObject);
    procedure dbCepEntregaExit(Sender: TObject);
    procedure dbNomeFantasiaExit(Sender: TObject);
    procedure btInserirNaturezaClick(Sender: TObject);
    procedure btEditarNaturezaClick(Sender: TObject);
    procedure btExcluirNaturezaClick(Sender: TObject);
    procedure cxGrid1DBTableView1DblClick(Sender: TObject);
    procedure btnColunasNaturezaClick(Sender: TObject);
    procedure btnSalvarGridNaturezaClick(Sender: TObject);
    procedure btnCarregarGridNaturezaClick(Sender: TObject);
    procedure btnGridPadraoNaturezaClick(Sender: TObject);
    procedure cbGlobalClick(Sender: TObject);
    procedure cbComercioClick(Sender: TObject);
  private
    { Private declarations }
    procedure VerificaRamoAtividade;
    procedure ObtemValorAberto;
  public
    { Public declarations }
    procedure pSetaDireitos; override;
    procedure pNovo; override;
    procedure pEditar; override;
    procedure pExcluir; override;
    procedure pRefresh; override;
    function fValidaCampos: boolean; override;
    function pGravar: boolean; override;
    procedure pCancelar; override;
  end;

var
  frmCadFCFO: TfrmCadFCFO;

implementation

{$R *.dfm}

uses udmFCFO, untFuncoes, untPrincipal, udmPrincipal, untDefaultsContabeis,
  udmDefaultsContabeis, untTelaGeralModalCadContaContabil,
  udmTelaGeralModalCadContaContabil, untCadFCFOVinculo, untColunasGrid;

{ TfrmCadFCFO }

procedure TfrmCadFCFO.dbeENTREGA_CODMUNICIPIOExit(Sender: TObject);
var
  sCodEstado: string;
begin
  inherited;
  if TDBEdit(Sender).Modified then
    with dmFCFO do
    begin
      sCodEstado := cdsFCFOCODETDENTREGA.AsString;
      Pesquisa(cdsFCFO, 'GMUNICIPIO','CODMUNICIPIOENTREGA',['CODMUNICIPIOENTREGA','CIDADEENTREGA'],['CODMUNICIPIO','NOMEMUNICIPIO'],['Código','Cidade'], ' AND ( CODETDMUNICIPIO = ' + QuotedStr(sCodEstado) + ' ) ', Sender, false, false);
    end;
  dbeEntrega_CODMUNICIPIO.Modified := false;
  dbeEntrega_NOMEMUNICIPIO.Modified := false;
end;

procedure TfrmCadFCFO.dbe_CODMUNICIPIOExit(Sender: TObject);
var
  sCodEstado: string;
begin
  inherited;
  if TDBEdit(Sender).Modified then
    with dmFCFO do
    begin
      sCodEstado := cdsFCFOCODETD.AsString;
      Pesquisa(cdsFCFO, 'GMUNICIPIO','CODMUNICIPIO',['CODMUNICIPIO','CIDADE'],['CODMUNICIPIO','NOMEMUNICIPIO'],['Código','Cidade'], ' AND ( CODETDMUNICIPIO = ' + QuotedStr(sCodEstado) + ' ) ', Sender, false, false);
    end;
  dbe_CODMUNICIPIO.Modified := false;
  dbe_NOMEMUNICIPIO.Modified := false;
end;

procedure TfrmCadFCFO.dbePGTO_CODMUNICIPIOExit(Sender: TObject);
var
  sCodEstado: string;
begin
  inherited;
  if TDBEdit(Sender).Modified then
    with dmFCFO do
    begin
      sCodEstado := cdsFCFOCODETDPGTO.AsString;
      Pesquisa(cdsFCFO, 'GMUNICIPIO','CODMUNICIPIOPGTO',['CODMUNICIPIOPGTO','CIDADEPGTO'],['CODMUNICIPIO','NOMEMUNICIPIO'],['Código','Cidade'], ' AND ( CODETDMUNICIPIO = ' + QuotedStr(sCodEstado) + ' ) ', Sender, false, false);
    end;
  dbePgto_CODMUNICIPIO.Modified := false;
  dbePgto_NOMEMUNICIPIO.Modified := false;
end;

procedure TfrmCadFCFO.dbe_CODRECEITAExit(Sender: TObject);
begin
  inherited;
  if TDBEdit(Sender).Modified then
    Pesquisa(dmFCFO.cdsFCFO, 'FIRRF','CODRECEITA',['CODRECEITA','DESCRICAOCODRECEITA'],['CODRECEITA','DESCRICAO'],['Código','Descrição'], '', Sender, false, false);

  dbe_CODRECEITA.Modified := false;
  dbeCODRECEITA_DESCRICAO.Modified := false;
end;

procedure TfrmCadFCFO.dbe_CODRPRExit(Sender: TObject);
var
  nColigada: integer;
begin
  inherited;
  if TDBEdit(Sender).Modified then
    with dmFCFO do
    begin
      nColigada := cdsFCFODEFCODCOLIGADA.AsInteger;
      Pesquisa(cdsFCFODEF, 'TRPR','CODRPR',['CODRPR','NOMEREPRESENTANTE'],['CODRPR','NOME'],['Código','Nome'], ' AND (CODCOLIGADA = ' + IntToStr(nColigada) + ' ) AND INATIVO = 0 ', Sender, false, false);
      if cdsFCFODEF.State in [dsInsert] then
      begin
        cdsFCFODEFCODCOLIGADA.Value := fGetColigada;
        cdsFCFODEFCODCFO.Value := cdsFCFOCODCFO.Value;
        cdsFCFODEFCODCOLCFO.Value := cdsFCFOCODCOLIGADA.Value;
      end;
    end;
  dbe_CODRPR.Modified := false;
  dbeRepres_NOME.Modified := false;
end;

procedure TfrmCadFCFO.dbe_CODTCFExit(Sender: TObject);
var
  nColigada: integer;
begin
  inherited;
  if TDBEdit(Sender).Modified then
    with dmFCFO do
    begin
      nColigada := cdsFCFOCODCOLIGADA.AsInteger;
      Pesquisa(cdsFCFO, 'FTCF','CODTCF',['CODTCF','TIPOCLIENTE_FORNECEDOR'],['CODTCF','DESCRICAO'],['Código','Descrição'], ' AND ((CODCOLIGADA = 0) OR (CODCOLIGADA = ' + IntToStr(nColigada) + ' )) ', Sender, false, false);
    end;
  dbe_CODTCF.Modified := false;
  dbeTIPO_DESCRICAO.Modified := false;
end;

procedure TfrmCadFCFO.btClienteClick(Sender: TObject);
begin
  inherited;
  if frmDefaultsContabeis = nil then
    try
      Application.CreateForm( TfrmDefaultsContabeis, frmDefaultsContabeis );
    except
    end;

  with dmDefaultsContabeis do
  begin
    cdsDebito.Close;
    sqlDebito.CommandText := ' SELECT A.IDCFOCONT, A.CODCONTA, B.REDUZIDO, B.DESCRICAO, A.PERCENTUAL, ' +
                             '  A.CODFILIAL, A.CODHISTP, A.CLASSCONTA ' +
                             ' FROM FCFOCONT A ' +
                             ' INNER JOIN CCONTA B ON A.CODCONTA = B.CODCONTA AND A.CODCOLCONTA = B.CODCOLIGADA ' +
                             ' WHERE  A.PAGREC = 1 ' +
                             '  AND A.TIPO = 1 ' +
                             '  AND A.CODCFO = ' + QuotedStr( dmFCFO.cdsFCFOCODCFO.AsString ) +
                             '  AND A.CODCOLCFO = ' + IntToStr( dmFCFO.cdsFCFOCODCOLIGADA.AsInteger );
    cdsDebito.Open;

    cdsCredito.Close;
    sqlCredito.CommandText := ' SELECT A.IDCFOCONT, A.CODCONTA, B.REDUZIDO, B.DESCRICAO, A.PERCENTUAL,' +
                              ' A.CODFILIAL, A.CODHISTP, A.CLASSCONTA ' +
                              ' FROM FCFOCONT A, CCONTA B ' +
                              ' WHERE A.CODCONTA = B.CODCONTA ' +
                              '   AND A.CODCOLCONTA = b.CODCOLIGADA ' +
                              '   AND A.PAGREC = 1 ' +
                              '   AND A.TIPO = 2 ' +
                              '   AND A.CODCFO = ' + QuotedStr( dmFCFO.cdsFCFOCODCFO.AsString ) +
                              '   AND A.CODCOLCFO = ' + intToStr( dmFCFO.cdsFCFOCODCOLIGADA.AsInteger );
    cdsCredito.Open;

  end;
  frmDefaultsContabeis.pagrec := 1;
  frmDefaultsContabeis.ShowModal;

end;

procedure TfrmCadFCFO.btCopiaClick(Sender: TObject);
begin
  inherited;
  if ( Application.MessageBox('Deseja Copiar os dados do Endereço principal para entrega e pagamento?','CRMi',MB_YESNO+MB_ICONQUESTION ) = mryes ) then
    dmFCFO.CopiaEndereco;
end;

procedure TfrmCadFCFO.btEditarNaturezaClick(Sender: TObject);
begin
  inherited;
  if (dmFCFO.cdsFCFO.IsEmpty) then
    Exit;

  if dmFCFO.cdsFCFO.State <> dsBrowse then
    if fValidaCampos then
      btnConfirmarClick(Nil)
    else
      Exit;

  dmFCFO.cdsFCFOVinculo.Edit;

  if frmCadFCFOVinculo <> nil then
    frmCadFCFOVinculo.ShowModal
  else
  begin
    Application.CreateForm(TfrmCadFCFOVinculo, frmCadFCFOVinculo);
    frmCadFCFOVinculo.ShowModal;
  end;

  if dmFCFO.cdsFCFOVinculo.State <> dsBrowse then
    dmFCFO.cdsFCFOVinculo.Cancel;
end;

procedure TfrmCadFCFO.btExcluirNaturezaClick(Sender: TObject);
var
  txt :string;
begin
  inherited;
  if (dmFCFO.cdsFCFOVinculo.IsEmpty) or
     (Application.MessageBox('Deseja Realmente Excluir Registro(s) Selecionado(s) ?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idNo) then
    Exit;

  with dmFCFO do
  begin
    try

     if (RetornaNaturezaMovimento(cdsFCFOVinculoCODCFO.AsString, cdsFCFOVinculoIDNAT.AsInteger) > 0) then
     begin
        Application.MessageBox('NÃO PODE APAGAR REGISTRO RELACIONADO !!!','CRMi', MB_ICONWARNING);
        exit;
     end;

     txt := ' DELETE FROM CRMVINCULANATUREZA' +
             '  WHERE ((CODCOLIGADA = ' + inttostr(fGetColigada)+') OR (CODCOLIGADA = 0)) ' +
             '    AND CODCFO = ' + QuotedStr(cdsFCFOVinculoCODCFO.AsString) +
             '    AND IDNAT = ' + IntToStr(cdsFCFOVinculoIDNAT.AsInteger) +
             '    AND NSEQ  = ' + IntToStr( cdsFCFOVinculoNSEQ.AsInteger );
     pExec(txt);

      pRefresh;
    except
    end;
  end;
end;

procedure TfrmCadFCFO.btFornecedorClick(Sender: TObject);
begin
  inherited;
  if frmDefaultsContabeis = nil then
    try
      Application.CreateForm( TfrmDefaultsContabeis, frmDefaultsContabeis );
    except
    end;

  with dmDefaultsContabeis do
  begin
    cdsDebito.Close;
    sqlDebito.CommandText :=  'SELECT A.IDCFOCONT, A.CODCONTA, B.REDUZIDO, B.DESCRICAO, A.PERCENTUAL,' +
                              ' A.CODFILIAL, A.CODHISTP, A.CLASSCONTA ' +
                              ' FROM FCFOCONT A, CCONTA B ' +
                              ' WHERE A.CODCONTA = B.CODCONTA ' +
                              '   AND A.CODCOLCONTA = b.CODCOLIGADA ' +
                              '   AND A.PAGREC = 2 ' +
                              '   AND A.TIPO = 1 ' +
                              '   AND A.CODCFO = ' + QuotedStr( dmFCFO.cdsFCFOCODCFO.AsString ) +
                              '   AND A.CODCOLCFO = ' + intToStr( dmFCFO.cdsFCFOCODCOLIGADA.AsInteger);
    cdsDebito.Open;

    cdsCredito.Close;
    sqlCredito.CommandText := 'SELECT A.IDCFOCONT, A.CODCONTA, B.REDUZIDO, B.DESCRICAO, A.PERCENTUAL,' +
                              ' A.CODFILIAL, A.CODHISTP, A.CLASSCONTA ' +
                              ' FROM FCFOCONT A, CCONTA B ' +
                              ' WHERE A.CODCONTA = B.CODCONTA ' +
                              '   AND A.CODCOLCONTA = b.CODCOLIGADA ' +
                              '   AND A.PAGREC = 2 ' +
                              '   AND A.TIPO = 2 ' +
                              '   AND A.CODCFO = ' + QuotedStr( dmFCFO.cdsFCFOCODCFO.AsString ) +
                              '   AND A.CODCOLCFO = ' + IntToStr( dmFCFO.cdsFCFOCODCOLIGADA.AsInteger ) ;
    cdsCredito.Open;

    frmDefaultsContabeis.Show;
  end;

  frmDefaultsContabeis.pagrec := 2;
end;

procedure TfrmCadFCFO.btInserirNaturezaClick(Sender: TObject);
begin
  inherited;
  if dmFCFO.cdsFCFO.State <> dsBrowse then
    if fValidaCampos then
      btnConfirmarClick(Nil)
    else
      Exit;

  dmFCFO.cdsFCFOVinculo.Insert;

  if frmCadFCFOVinculo <> nil then
    frmCadFCFOVinculo.ShowModal
  else
  begin
    Application.CreateForm(TfrmCadFCFOVinculo, frmCadFCFOVinculo);
    frmCadFCFOVinculo.ShowModal;
  end;
end;

procedure TfrmCadFCFO.btnAdicionarClick(Sender: TObject);
begin
  inherited;
  PageControl2.ActivePage := tsIdentificacao;
  cbComercio.Checked   := False;
  cbIndustria.Checked  := False;
  cbServicos.Checked   := False;
  cbProdutor.Checked   := False;
  cbAssociacao.Checked := False;

  dbNomeFantasia.SetFocus;
end;

procedure TfrmCadFCFO.btnAnteriorClick(Sender: TObject);
begin
  inherited;
  VerificaRamoAtividade;
  ObtemValorAberto;
  PageControl2Change(Sender);
  dmFCFO.AbreTabelas;
end;

procedure TfrmCadFCFO.btnCancelarClick(Sender: TObject);
begin
  inherited;
  VerificaRamoAtividade;
  ObtemValorAberto;
  dmFCFO.cdsFCFOVinculo.Close;
  dmFCFO.cdsFCFOVinculo.Open;
end;

procedure TfrmCadFCFO.btnCarregarGridNaturezaClick(Sender: TObject);
begin
  inherited;
  CarregarGrid(cxGrid1DBTableView1,self.Name);
end;

procedure TfrmCadFCFO.btnColunasNaturezaClick(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TfrmColunasGrid, frmColunasGrid);
  frmColunasGrid.grid := cxGrid1DBTableView1;
  frmColunasGrid.ShowModal;
end;

procedure TfrmCadFCFO.btnGridPadraoNaturezaClick(Sender: TObject);
begin
  inherited;
  CarregarGridPadrao(cxGrid1DBTableView1);
end;

procedure TfrmCadFCFO.btnPrimeiroClick(Sender: TObject);
begin
  inherited;
  VerificaRamoAtividade;
  ObtemValorAberto;
  PageControl2Change(Sender);
  dmFCFO.AbreTabelas;
end;

procedure TfrmCadFCFO.btnProximoClick(Sender: TObject);
begin
  inherited;
  VerificaRamoAtividade;
  ObtemValorAberto;
  PageControl2Change(Sender);
  dmFCFO.AbreTabelas;
end;

procedure TfrmCadFCFO.btnSalvarGridNaturezaClick(Sender: TObject);
begin
  inherited;
  SalvarGrid(cxGrid1DBTableView1,self.Name);
end;

procedure TfrmCadFCFO.btnUltimoClick(Sender: TObject);
begin
  inherited;
  VerificaRamoAtividade;
  ObtemValorAberto;
  PageControl2Change(Sender);
  dmFCFO.AbreTabelas;
end;

procedure TfrmCadFCFO.Button1Click(Sender: TObject);
begin
  inherited;
  Application.CreateForm( TfrmTelaGeralModalCadContaContabil, frmTelaGeralModalCadContaContabil );
  with dmTelaGeralModalCadContaContabil do
  begin
    cdsContaContabil.Close;
    cdsContaContabil.Open;

    cdsContaContabil.Append;

    if dmFCFO.cdsFCFOPAGREC.AsInteger = 1 then
      cdsContaContabilNATUREZA.AsInteger := 1
    else
      cdsContaContabilNATUREZA.Value := 0;
  end;
  frmTelaGeralModalCadContaContabil.LblCODCFO.Caption := dmFCFO.cdsFCFOCODCFO.AsString;

  frmTelaGeralModalCadContaContabil.ShowModal;
end;

procedure TfrmCadFCFO.cbComercioClick(Sender: TObject);
begin
  inherited;
  if not (dmFCFO.cdsFCFO.State in [dsInsert, dsEdit]) then dmFCFO.cdsFCFO.Edit;
end;

procedure TfrmCadFCFO.cbGlobalClick(Sender: TObject);
begin
  inherited;

  if not (dmFCFO.cdsFCFO.State in [dsInsert, dsEdit]) then
    dmFCFO.cdsFCFO.Edit;

  if not ( cbGlobal.Checked ) then
      dmFCFO.cdsFCFOCODCOLIGADA.AsInteger := fGetColigada
  else
      dmFCFO.cdsFCFOCODCOLIGADA.AsInteger := 0;

end;

procedure TfrmCadFCFO.cxGrid1DBTableView1DblClick(Sender: TObject);
begin
  inherited;
  btEditarNaturezaClick(Sender);
end;

procedure TfrmCadFCFO.dbCepEntregaExit(Sender: TObject);
begin
  inherited;
  with dmFCFO do
  begin
    if (cdsFCFO.State in [dsEdit, dsInsert]) then
    begin
      cdsCEP.Close;
      cdsCEP.Params[0].Value := dbCEP.Text;
      cdsCEP.Open;

      if not cdsCEP.IsEmpty then
      begin
        if (Application.MessageBox('Aviso: CEP Cadastrado na Base de CEPs, deseja Utilizar os Dados?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
        begin
          cdsFCFORUAENTREGA.Value        := cdsCEPLOGRADOURO.Value;
          cdsFCFOBAIRROENTREGA.Value     := cdsCEPBAIRRO.Value;
          cdsFCFOCODETDENTREGA.Value     := cdsCEPUF.Value;
        end;
      end;
    end;
  end;
end;

procedure TfrmCadFCFO.dbCEPExit(Sender: TObject);
begin
  inherited;
  with dmFCFO do
  begin
    if (cdsFCFO.State in [dsEdit, dsInsert]) then
    begin

     cdsCEP.Close;
     cdsCEP.Params[0].Value := dbCEP.Text;
     cdsCEP.Open;

     if not cdsCEP.IsEmpty then
     begin
       if (Application.MessageBox('Aviso: CEP Cadastrado na Base de CEPs, deseja Utilizar os Dados?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
       begin
         cdsFCFORUA.Value          := cdsCEPLOGRADOURO.Value;
         cdsFCFOBAIRRO.Value       := cdsCEPBAIRRO.Value;
         cdsFCFOCODETD.Value       := cdsCEPUF.Value;
         cdsFCFONOMEESTADO.Value   := getNomeEstado(cdsCEPUF.Value);
       end;
     end;
    end;
  end;
end;

procedure TfrmCadFCFO.dbCepPagExit(Sender: TObject);
begin
  inherited;
  with dmFCFO do
  begin
    if (cdsFCFO.State in [dsEdit, dsInsert]) then
    begin
      cdsCEP.Close;
      cdsCEP.Params[0].Value := dbCEP.Text;
      cdsCEP.Open;

      if not cdsCEP.IsEmpty then
      begin
        if (Application.MessageBox('Aviso: CEP Cadastrado na Base de CEPs, deseja Utilizar os Dados?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
        begin
          cdsFCFORUAPGTO.Value        := cdsCEPLOGRADOURO.Value;
          cdsFCFOBAIRROPGTO.Value     := cdsCEPBAIRRO.Value;
          cdsFCFOCODETDPGTO.Value     := cdsCEPUF.Value;
        end;
      end;
    end;
  end;
end;

procedure TfrmCadFCFO.dbeENTREGA_CODETDExit(Sender: TObject);
begin
  inherited;
  if TDBEdit(Sender).Modified then
    Pesquisa(dmFCFO.cdsFCFO, 'GETD','CODETDENTREGA',['CODETDENTREGA','NOMEESTADOENTREGA'],['CODETD','NOME'],['Sigla','Nome'], '', Sender, false, false);

  dbeEntrega_CODETD.Modified := false;
  dbeEstadoEntrega_NOME.Modified := false;
end;

procedure TfrmCadFCFO.dbe_CODETDExit(Sender: TObject);
begin
  inherited;
  if TDBEdit(Sender).Modified then
    Pesquisa(dmFCFO.cdsFCFO, 'GETD','CODETD',['CODETD','NOMEESTADO'],['CODETD','NOME'],['Sigla','Nome'], '', Sender, false, false);

  dbe_CODETD.Modified := false;
  dbeEstado_NOME.Modified := false;
end;

procedure TfrmCadFCFO.dbePagto_CODETDExit(Sender: TObject);
begin
  inherited;
  if TDBEdit(Sender).Modified then
    Pesquisa(dmFCFO.cdsFCFO, 'GETD','CODETDPGTO',['CODETDPGTO','NOMEESTADOPGTO'],['CODETD','NOME'],['Sigla','Nome'], '', Sender, false, false);

  dbePagto_CODETD.Modified := false;
  dbeEstadoPgto_NOME.Modified := false;
end;

procedure TfrmCadFCFO.dbeENTREGA_IDPAISExit(Sender: TObject);
begin
  inherited;
  if TDBEdit(Sender).Modified then
    Pesquisa(dmFCFO.cdsFCFO, 'GPAIS','IDPAISENTREGA',['IDPAISENTREGA','PAISENTREGA'],['IDPAIS','DESCRICAO'],['Código','País'], '', Sender, false, false);

  dbeEntrega_IDPAIS.Modified := false;
  dbePaisEntrega_DESCRICAO.Modified := false;
end;

procedure TfrmCadFCFO.dbe_IDPAISExit(Sender: TObject);
begin
  inherited;
  if TDBEdit(Sender).Modified then
    Pesquisa(dmFCFO.cdsFCFO, 'GPAIS','IDPAIS',['IDPAIS','PAIS'],['IDPAIS','DESCRICAO'],['Código','País'], '', Sender, false, false);

  dbe_IDPAIS.Modified := false;
  dbePais_DESCRICAO.Modified := false;
end;

procedure TfrmCadFCFO.dbePGTO_IDPAISExit(Sender: TObject);
begin
  inherited;
  if TDBEdit(Sender).Modified then
    Pesquisa(dmFCFO.cdsFCFO, 'GPAIS','IDPAISPGTO',['IDPAISPGTO','PAISPAGTO'],['IDPAIS','DESCRICAO'],['Código','País'], '', Sender, false, false);

  dbePGTO_IDPAIS.Modified := false;
  dbePaisPgto_DESCRICAO.Modified := false;
end;

procedure TfrmCadFCFO.dbNomeFantasiaExit(Sender: TObject);
begin
  inherited;
  if ( dmFCFO.cdsFCFO.State in [dsInsert] ) then
  begin
    dmFCFO.cdsFCFONOME.Value := dmFCFO.cdsFCFONOMEFANTASIA.Value;
  end;
end;

procedure TfrmCadFCFO.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  frmCadFCFO := nil;
end;

procedure TfrmCadFCFO.FormCreate(Sender: TObject);
begin
  inherited;
  cdsPad := dmFCFO.cdsFCFO;
end;

procedure TfrmCadFCFO.FormShow(Sender: TObject);
begin
  inherited;
  pRegistros;
  PageControl2.ActivePage := tsIdentificacao;
  lbNumUltiF.Caption := dmFCFO.RetornaUltimoFCFO;
  VerificaRamoAtividade;
  ObtemValorAberto;
  if dmFCFO.cdsFCFOPESSOAFISOUJUR.Value = 'F' then
     dmFCFO.cdsFCFOCGCCFO.EditMask := '999\.999\.999\-99;1;_'
  else
     dmFCFO.cdsFCFOCGCCFO.EditMask := '99\.999\.999\/9999\-99;1;_';

  if dmFCFO.cdsFCFOPAGREC.Value = 1 then
   begin
      btCliente.Enabled := true;
      btFornecedor.Enabled := false;
   end
   else if dmFCFO.cdsFCFOPAGREC.Value = 2 then
   begin
      btCliente.Enabled := false;
      btFornecedor.Enabled := true;
   end
   else
   begin
      btCliente.Enabled := true;
      btFornecedor.Enabled := true;
   end;
   CarregarGrid(cxGrid1DBTableView1,self.Name);

   dmFCFO.AbreTabelas;

   cbGlobal.OnClick := nil;
   if(dmFCFO.cdsFCFOCODCOLIGADA.AsInteger = 0) then
      frmCadFCFO.cbGlobal.Checked := true
    else
      frmCadFCFO.cbGlobal.Checked := false;
   cbGlobal.OnClick := cbGlobalClick;
end;

function TfrmCadFCFO.fValidaCampos: boolean;
var Erro: String;
    numero, txt :string;
begin
  result := true;
  Erro := '';

  numero := StringReplace(StringReplace(StringReplace(dbCPFCGC.Text,'.','',[rfReplaceAll,rfIgnoreCase]),'-','',[rfReplaceAll,rfIgnoreCase]),'/','',[rfReplaceAll,rfIgnoreCase]);

  IF dbNomeFantasia.Text     = '' then
      Erro := Erro + 'Nome Fantasia' + Chr(13);
  IF dbNome.Text             = '' then
      Erro := Erro + 'Nome' + Chr(13);
  IF dbe_CODTCF.Text         = '' then
      Erro := Erro + 'Tipo Cliente / Fornecedor' + Chr(13);
  IF dbCEP.Text              = '' then
      Erro := Erro + 'CEP' + Chr(13);
  IF lcbTipoRua.Text         = '' then
      Erro := Erro + 'Tipo Rua' + Chr(13);
  IF dbRua.Text              = '' then
      Erro := Erro + 'Rua' + Chr(13);
  IF dbNum.Text              = '' then
      Erro := Erro + 'Número' + Chr(13);
  IF lcbTipoBairro.Text      = '' then
      Erro := Erro + 'Tipo Bairro' + Chr(13);
  IF dbBairro.Text           = '' then
      Erro := Erro + 'Bairro' + Chr(13);
  IF dbe_CODETD.Text         = '' then
      Erro := Erro + 'Estado' + Chr(13);
  IF dbe_CodMunicipio.Text   = '' then
      Erro := Erro + 'Município' + Chr(13);
  if dbe_IDPAIS.Text         = '' then
      Erro := Erro + 'País' + Chr(13);
  if dbTelefone.Text         = '' then
      Erro := Erro + 'Telefone' + Chr(13);
  if dbEmail.Text            = '' then
      Erro := Erro + 'e-mail' + Chr(13);
  if (rgCategoria.ItemIndex = 1) and (dbIE.Text = '') then
      Erro := Erro + 'Inscrição Estadual' + Chr(13);

  if Trim(numero)           = '' then // CPF - CNPJ
      Erro := Erro + 'CNPJ' + Chr(13)
  else if rgCategoria.ItemIndex   = 0 then
  begin
    if not cpf( numero ) then
        Erro := Erro + 'CPF Inválido' + Chr(13);
  end
  else if rgCategoria.ItemIndex   = 1 then if not Cnpj( numero ) then
        Erro := Erro + 'CNPJ Inválido' + Chr(13);

  if (not cbComercio.Checked) and (not cbIndustria.Checked) and (not cbServicos.Checked) and (not cbAssociacao.Checked) and (not cbProdutor.Checked) then
      Erro := Erro + 'Ramo de Atividade' + Chr(13);

  if dbe_CODRPR.Text          = '' then
      Erro := Erro + 'Representante' + Chr(13);

  if Trim(Erro) <> '' then
  begin
    Application.MessageBox(PChar('Atenção, campos obrigatórios:' + #13 + #13 + Erro), 'CRMi', MB_ICONWARNING);
    Result := False;
  end
  else
  begin
    with dmPrincipal.sqlAux1 do
    begin
      txt := 'select count(*) regs from fcfo where CGCCFO = '''+dbCPFCGC.Text+''' ';
      if (dmFCFO.cdsFCFOIDCFO.AsString <> '') then
        txt := txt + 'and IDCFO <> '+dmFCFO.cdsFCFOIDCFO.AsString;

      close;
      CommandText := txt;
      open;

      if FieldByName('regs').AsInteger > 0 then
      begin
        erro := 'CPF/CPNJ já cadastrado! ';
        Application.MessageBox(PChar('Atenção' + #13 + #13 + Erro), 'CRMi', MB_ICONWARNING);
        Result := false;
      end;
    end;//with
  end;
end;

procedure TfrmCadFCFO.ObtemValorAberto;
begin
   lblTexto.Caption := 'VR. Aberto: ';
   lblVlrAberto.Caption := FloatToStrF(dmFCFO.RetornaValorAberto,ffNumber,18,2 );
end;

procedure TfrmCadFCFO.PageControl2Change(Sender: TObject);
begin
  inherited;
  if dmFCFO.cdsFCFOPAGREC.Value = 1 then
   begin
      btCliente.Enabled := true;
      btFornecedor.Enabled := false;
   end
   else if dmFCFO.cdsFCFOPAGREC.Value = 2 then
   begin
      btCliente.Enabled := false;
      btFornecedor.Enabled := true;
   end
   else
   begin
      btCliente.Enabled := true;
      btFornecedor.Enabled := true;
   end;
   if not ( dmFCFO.cdsFCFO.state = dsInsert ) then
      Button1.Enabled := true
   else
      Button1.Enabled := false;
end;

procedure TfrmCadFCFO.pCancelar;
begin
  inherited;
  with dmFCFO.cdsFCFO do
    if (State in [dsInsert, dsEdit]) then
    begin
      Cancel;
      RevertRecord;
    end;
end;

procedure TfrmCadFCFO.pEditar;
begin
  inherited;
  with dmFCFO.cdsFCFO do
    if (FieldByName('CODCFO').AsString <> '') then
      Edit;
end;

procedure TfrmCadFCFO.pExcluir;
var
  txt :string;
begin
  inherited;
  with dmFCFO do
  begin
    Try
      txt := ' DELETE FCFOCOMPL WHERE CODCOLIGADA = ' + INTTOSTR( cdsFCFOCODCOLIGADA.AsInteger ) +
             ' AND CODCFO = ' + QuotedStr( cdsFCFOCODCFO.AsString );
      pExec(txt);

      txt := ' DELETE FCFODEF WHERE CODCOLIGADA = ' + INTTOSTR( fGetColigada ) +
             ' AND CODCFO = ' + QuotedStr( cdsFCFOCODCFO.AsString );
      pExec(txt);

      txt := ' DELETE FCFOCONT WHERE CODCOLIGADA = ' + INTTOSTR( fGetColigada ) +
             ' AND CODCFO = ' + QuotedStr( cdsFCFOCODCFO.AsString );
      pExec(txt);

      txt := ' DELETE FROM FCFO ' +
             '  WHERE ((CODCOLIGADA = ' + inttostr(fGetColigada)+') OR (CODCOLIGADA = 0)) '+
             '    AND CODCFO = ' + QuotedStr(cdsFCFOCODCFO.AsString);

      pExec(txt);

      btnAtualizarClick(Nil);
    Except
    End;

  end;
end;

function TfrmCadFCFO.pGravar: boolean;
begin
  result := false;
  with dmFCFO do
  begin
    if cdsFCFO.State in [dsInsert,dsEdit] then
    begin
      cdsFCFO.Post;
      if (cdsFCFO.ApplyUpdates(0) > 0) then
        raise Exception.Create('Erro ao incluir registro');
    end;

    if cdsFCFOCOMPL.State in [dsEdit,dsInsert] then
    begin

      cdsFCFOCOMPLCODCOLIGADA.Value := cdsFCFOCODCOLIGADA.Value;
      cdsFCFOCOMPLCODCFO.Value := cdsFCFOCODCFO.Value;

      cdsFCFOCOMPL.Post;
      cdsFCFOCOMPL.ApplyUpdates(0);
    end;

    if cdsFCFODEF.State in [dsEdit,dsInsert] then
    begin
      if cdsFCFODEF.State in [dsInsert] then
      begin
        cdsFCFODEFCODCOLIGADA.Value := fGetColigada;
        cdsFCFODEFCODCFO.Value := cdsFCFOCODCFO.Value;
        cdsFCFODEFCODCOLCFO.Value := cdsFCFOCODCOLIGADA.Value;
      end;

      cdsFCFODEF.Post;
      cdsFCFODEF.ApplyUpdates(0);
    end;

    ObtemValorAberto;

    result := true;
  end;
end;

procedure TfrmCadFCFO.pNovo;
begin
  inherited;
  with dmFCFO.cdsFCFO do
  if (State in [dsBrowse]) then
     Append
  else if (State in [dsInsert, dsEdit]) then
    raise Exception.Create('Erro salve o registro antes')
  else
    raise Exception.Create('Erro ao criar registro');
end;

procedure TfrmCadFCFO.pRefresh;
var
  chv: String;
begin
  inherited;

  with dmFCFO do
  begin
    chv := cdsFCFO.FieldByName('CODCFO').AsString;
    cdsFCFO.Close;
    cdsFCFO.Open;
    cdsFCFO.Locate('CODCFO', chv, []);
    AbreTabelas;
  end;
end;

procedure TfrmCadFCFO.pSetaDireitos;
begin
  inherited;
  btnAdicionar.Enabled := frmPrincipal.A060501.Enabled;
  btnEditar.Enabled := frmPrincipal.A060503.Enabled;
  dmFCFO.dtsFCFO.AutoEdit := frmPrincipal.A060503.Enabled;
  btnExcluir.Enabled := frmPrincipal.A060504.Enabled;
  btnAtualizar.Enabled := frmPrincipal.A060505.Enabled;
end;

procedure TfrmCadFCFO.rgCategoriaClick(Sender: TObject);
begin
  inherited;
  if rgCategoria.ItemIndex = 0 then
     dmFCFO.cdsFCFOCGCCFO.EditMask := '999\.999\.999\-99;1;_'
  else
     dmFCFO.cdsFCFOCGCCFO.EditMask := '99\.999\.999\/9999\-99;1;_'
end;

procedure TfrmCadFCFO.VerificaRamoAtividade;
var
  id: integer;
begin
  cbComercio.OnClick := nil;
  cbIndustria.OnClick := nil;
  cbServicos.OnClick := nil;
  cbAssociacao.OnClick := nil;
  cbProdutor.OnClick := nil;

  id := dmFCFO.RetornaRamoAtividade(dmFCFO.cdsFCFOCODCOLIGADA.AsInteger, dmFCFO.cdsFCFOCODCFO.AsString);

  if id = 7 then
  begin
    cbComercio.Checked := True;
    cbIndustria.Checked := True;
    cbServicos.Checked := True;
  end
  else
  if id = 5 then
  begin
    cbComercio.Checked := True;
    cbServicos.Checked := True;
  end
  else
  if id = 3 then
  begin
    cbComercio.Checked := True;
    cbIndustria.Checked := True;
  end
  else
  if id = 6 then
  begin
    cbServicos.Checked := True;
    cbIndustria.Checked := True;
  end
  else
  if id = 1 then
  begin
    cbComercio.Checked := True;
  end
  else
  if id = 2 then
  begin
    cbIndustria.Checked := True;
  end
  else
  if id = 4 then
  begin
    cbServicos.Checked := True;
  end
  else
  if id = 8 then
  begin
    cbAssociacao.Checked := True;
  end
  else
  if id = 16 then
  begin
    cbProdutor.Checked := True;
  end
  else
  begin
    cbComercio.Checked := False;
    cbIndustria.Checked := False;
    cbServicos.Checked := False;
    cbProdutor.Checked := False;
    cbAssociacao.Checked := False;
  end;

  cbComercio.OnClick := cbComercioClick;
  cbIndustria.OnClick := cbComercioClick;
  cbServicos.OnClick := cbComercioClick;
  cbAssociacao.OnClick := cbComercioClick;
  cbProdutor.OnClick := cbComercioClick;

end;

end.
