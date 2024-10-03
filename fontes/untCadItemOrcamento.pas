unit untCadItemOrcamento;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, untBaseCad, JvExControls, JvLabel,
  dxGDIPlusClasses, JvXPCore, JvXPButtons, Vcl.StdCtrls, Vcl.ComCtrls,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxStyles, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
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
  cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData, cxCheckBox,
  Vcl.DBCtrls, Vcl.ToolWin, JvExStdCtrls, JvEdit, JvValidateEdit, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxGridCustomView, cxGrid, JvExExtCtrls, JvNetscapeSplitter, JvExMask,
  JvToolEdit, JvDBControls, Vcl.Mask, JvAnimatedImage, JvGIFCtrl;

type
  TfrmCadItemOrcamento = class(TfrmBaseCad)
    PageControl2: TPageControl;
    tsIdentificacao: TTabSheet;
    GroupBox4: TGroupBox;
    Label3: TLabel;
    Label5: TLabel;
    Label4: TLabel;
    Label7: TLabel;
    Label10: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label11: TLabel;
    Label33: TLabel;
    Label22: TLabel;
    Label6: TLabel;
    Label12: TLabel;
    Label34: TLabel;
    Label35: TLabel;
    lblDesconto: TLabel;
    dbDescricao: TDBEdit;
    dbDataEntrega: TJvDBDateEdit;
    dbQuantidade: TDBEdit;
    chkValorManual: TDBCheckBox;
    dbSelecao: TDBComboBox;
    dbPrecoUnitario: TDBEdit;
    dbVlTotal: TDBEdit;
    dbDesenho: TDBEdit;
    dbMedida: TDBEdit;
    dbValorQuilo: TDBEdit;
    dbDesconto: TDBEdit;
    dbValorDesconto: TDBEdit;
    DBEdit1: TDBEdit;
    txtVlrTotalDesc: TEdit;
    dbe_CODIGOAUXILIAR: TDBEdit;
    dbe_NOMEFANTASIA: TDBEdit;
    dbe_CODUNDCONTROLE: TDBEdit;
    tbsAcess: TTabSheet;
    JvNetscapeSplitter1: TJvNetscapeSplitter;
    JvNetscapeSplitter2: TJvNetscapeSplitter;
    Panel3: TPanel;
    Label23: TLabel;
    JvLabel1: TJvLabel;
    cxGrid1: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridDBTableView1SEL: TcxGridDBColumn;
    cxGridDBTableView1ID: TcxGridDBColumn;
    cxGridDBTableView1Descricao: TcxGridDBColumn;
    cxGridDBTableView1Valor: TcxGridDBColumn;
    cxGridDBTableView1qtde: TcxGridDBColumn;
    cxGridDBTableView1tot: TcxGridDBColumn;
    cxGridLevel1: TcxGridLevel;
    Panel4: TPanel;
    btnAcessPadOk: TJvXPButton;
    btnAcessPadCancelar: TJvXPButton;
    btnOutrosProd: TJvXPButton;
    btnExcluirOutrosProd: TJvXPButton;
    btImportarPrd: TJvXPButton;
    btnExportarEstrutura: TJvXPButton;
    Panel5: TPanel;
    Panel14: TPanel;
    Label25: TLabel;
    Label28: TLabel;
    Label29: TLabel;
    Label30: TLabel;
    Bevel1: TBevel;
    edtVlrPad: TJvValidateEdit;
    edtVlrExt: TJvValidateEdit;
    edtVlrTot: TJvValidateEdit;
    Panel6: TPanel;
    Label24: TLabel;
    Panel7: TPanel;
    Label26: TLabel;
    Label27: TLabel;
    Label31: TLabel;
    Label32: TLabel;
    edtDescri: TDBEdit;
    edtVlr: TDBEdit;
    edtQtde: TDBEdit;
    edtTotal: TDBEdit;
    ToolBar1: TToolBar;
    Panel13: TPanel;
    btnAcessNovo: TJvXPButton;
    btnAcessEditar: TJvXPButton;
    btnAcessExcluir: TJvXPButton;
    btnAcessOk: TJvXPButton;
    btnAcessCancelar: TJvXPButton;
    btnOutrosAces: TJvXPButton;
    cxGrid2: TcxGrid;
    cxGridDBTableView2: TcxGridDBTableView;
    cxGridDBTableView2SEL: TcxGridDBColumn;
    cxGridDBTableView2ID: TcxGridDBColumn;
    cxGridDBTableView2Descricao: TcxGridDBColumn;
    cxGridDBTableView2Valor: TcxGridDBColumn;
    cxGridDBTableView2qtde: TcxGridDBColumn;
    cxGridDBTableView2TOTAL: TcxGridDBColumn;
    cxGridLevel2: TcxGridLevel;
    tsBarramento: TTabSheet;
    Panel8: TPanel;
    Label36: TLabel;
    JvLabel5: TJvLabel;
    cxGrid3: TcxGrid;
    cxGridDBTableView3: TcxGridDBTableView;
    cxGridDBTableView3Column1: TcxGridDBColumn;
    cxGridDBTableView3descricao: TcxGridDBColumn;
    cxGridDBTableView3valor: TcxGridDBColumn;
    cxGridDBTableView3qtde: TcxGridDBColumn;
    cxGridDBTableView3TOTAL: TcxGridDBColumn;
    cxGridLevel3: TcxGridLevel;
    Panel9: TPanel;
    btSalvarBarramento: TJvXPButton;
    btCancelarBarramento: TJvXPButton;
    btMarcarBarramento: TJvXPButton;
    btDesmarcarBarramento: TJvXPButton;
    btOutrosProdutos: TJvXPButton;
    btExcluirBarramento: TJvXPButton;
    Panel10: TPanel;
    Label37: TLabel;
    Label38: TLabel;
    Bevel2: TBevel;
    DBEdit2: TDBEdit;
    TabSheet3: TTabSheet;
    Panel11: TPanel;
    JvNetscapeSplitter3: TJvNetscapeSplitter;
    JvNetscapeSplitter4: TJvNetscapeSplitter;
    pnlObsDigitada: TPanel;
    JvLabel3: TJvLabel;
    memObsDigitada: TDBMemo;
    pnlHistorico: TPanel;
    JvLabel4: TJvLabel;
    memHist: TDBMemo;
    Panel12: TPanel;
    JvLabel6: TJvLabel;
    memObsOPCs: TDBMemo;
    pnlTopHistorico: TPanel;
    btnMensagem: TJvXPButton;
    tsTributos: TTabSheet;
    GroupBox1: TGroupBox;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    dbBaseICMS: TDBEdit;
    dbAliquotaICMS: TDBEdit;
    dbValorICMS: TDBEdit;
    GroupBox2: TGroupBox;
    Label16: TLabel;
    Label17: TLabel;
    Label18: TLabel;
    dbBaseIPI: TDBEdit;
    dbAliquotaIPI: TDBEdit;
    dbValorIPI: TDBEdit;
    GroupBox3: TGroupBox;
    Label19: TLabel;
    Label20: TLabel;
    Label21: TLabel;
    dbBaseST: TDBEdit;
    dbAliquotaST: TDBEdit;
    dbValorST: TDBEdit;
    TabSheet4: TTabSheet;
    Label39: TLabel;
    Label40: TLabel;
    dbe_CODTB2FAT: TDBEdit;
    dbeTB2_DESCRICAO: TDBEdit;
    dbe_CODTB3FAT: TDBEdit;
    dbeTB3_DESCRICAO: TDBEdit;
    pnlRecalculando: TPanel;
    JvGIFAnimator1: TJvGIFAnimator;
    Label41: TLabel;
    procedure btnAcessPadOkClick(Sender: TObject);
    procedure btnAcessPadCancelarClick(Sender: TObject);
    procedure btnOutrosProdClick(Sender: TObject);
    procedure btnExcluirOutrosProdClick(Sender: TObject);
    procedure btImportarPrdClick(Sender: TObject);
    procedure btnExportarEstruturaClick(Sender: TObject);
    procedure btnAcessNovoClick(Sender: TObject);
    procedure btnAcessEditarClick(Sender: TObject);
    procedure btnAcessExcluirClick(Sender: TObject);
    procedure btnAcessOkClick(Sender: TObject);
    procedure btnAcessCancelarClick(Sender: TObject);
    procedure btnOutrosAcesClick(Sender: TObject);
    procedure btSalvarBarramentoClick(Sender: TObject);
    procedure btCancelarBarramentoClick(Sender: TObject);
    procedure btMarcarBarramentoClick(Sender: TObject);
    procedure btDesmarcarBarramentoClick(Sender: TObject);
    procedure btOutrosProdutosClick(Sender: TObject);
    procedure btExcluirBarramentoClick(Sender: TObject);
    procedure btnMensagemClick(Sender: TObject);
    procedure tbsAcessShow(Sender: TObject);
    procedure tsBarramentoShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure dbSelecaoExit(Sender: TObject);
    procedure dbVlTotalChange(Sender: TObject);
    procedure dbSelecaoChange(Sender: TObject);
    procedure dbSelecaoClick(Sender: TObject);
    procedure dbPrecoUnitarioExit(Sender: TObject);
    procedure dbQuantidadeExit(Sender: TObject);
    procedure dbDescontoExit(Sender: TObject);
    procedure dbe_CODIGOAUXILIARExit(Sender: TObject);
    procedure chkValorManualClick(Sender: TObject);
    procedure btnProximoClick(Sender: TObject);
    procedure btnUltimoClick(Sender: TObject);
    procedure btnAnteriorClick(Sender: TObject);
    procedure btnPrimeiroClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnAdicionarClick(Sender: TObject);
  private
    { Private declarations }
    bGravou: boolean;
    function fVerificaProdutos: boolean;
    procedure pCalcularItem;
    procedure pSetaTabelas;
    procedure pGravaTabelas;
    procedure pGravarObsAcessorios;
    procedure pModoAdiantamento(bhabilita:Boolean);
    procedure RecalculoTotal();
    procedure CalculoGeral();

  public
    { Public declarations }
    EmMontagem, AlteradoPad, AlteradoExt :Boolean;
    bBARRAMENTO,bAlteracao: Boolean;
    procedure pSetaDireitos; override;
    procedure pNovo; override;
    procedure pEditar; override;
    procedure pExcluir; override;
    procedure pRefresh; override;
    function fValidaCampos: boolean; override;
    function pGravar: boolean; override;
    procedure pCancelar; override;
    procedure pTrocouPrd;
    procedure pSomaTotais;
    procedure pMarcarTodosPadrao;
    procedure pAtualizaAcessorios(bCalculaSoma:Boolean = true);
  end;

var
  frmCadItemOrcamento: TfrmCadItemOrcamento;

implementation

{$R *.dfm}

uses udmOrcamento, untFuncoes, untPrincipal, udmPrincipal,untCopiaPedido,
  untTelaGeralModalMensagem, untOutrosProdutos, untCadOrcamento,
  System.Variants;

{ TfrmCadItemOrcamento }

procedure TfrmCadItemOrcamento.btnAcessCancelarClick(Sender: TObject);
begin
  inherited;
  if dmOrcamento.cdsExtra.State in ([dsedit, dsinsert]) then
    dmOrcamento.cdsExtra.Cancel;
end;

procedure TfrmCadItemOrcamento.btnAcessEditarClick(Sender: TObject);
begin
  inherited;
  if dmOrcamento.cdsOrcamentoINTEGRADO.AsString = 'S' then
  begin
    Application.MessageBox('Orcamento Integrado! Não pode ser alterado!','CRMi', MB_ICONWARNING);
    Abort;
  end;

 { if dmOrcamento.cdsOrcamentoSTATUSENG.AsString = 'Concluído' then
  begin
    Application.MessageBox('Orcamento com Status do Processo Iniciado. Não pode ser alterado!','CRMi', MB_ICONWARNING);
    Abort;
  end; }

  dmOrcamento.cdsExtra.Edit;
end;

procedure TfrmCadItemOrcamento.btnAcessExcluirClick(Sender: TObject);
var
  txt: string;
  IdMovDestino,IdExtra :Integer;
begin
  inherited;

  if dmOrcamento.cdsOrcamentoINTEGRADO.AsString = 'S' then
  begin
    Application.MessageBox('Orcamento Integrado! Não pode ser alterado!','CRMi', MB_ICONWARNING);
    Abort;
  end;

  if dmOrcamento.ExtraDesmembrado(dmOrcamento.cdsExtraid.AsInteger) then
  begin
    Application.MessageBox('Item desmembrado! Não pode ser alterado!','CRMi', MB_ICONWARNING);
    Abort;
  end;

  {if dmOrcamento.cdsOrcamentoSTATUSENG.AsString = 'Concluído' then
  begin
    Application.MessageBox('Orcamento com Status do Processo Iniciado. Não pode ser alterado!','CRMi', MB_ICONWARNING);
    Abort;
  end; }

  if Application.MessageBox('Aviso: Deseja Realmente Excluir Esse Registro?','CRMi', MB_YESNO) = mrYes then
  begin
    {with dmPrincipal.sqlAux1 do
      begin
        Close;
        CommandText := ' DELETE FROM CRMPEDITEMACESS2 '+
                       ' WHERE CODCOLIGADA ='+ IntToStr(fGetColigada) +
                       ' AND ID ='+ IntToStr(dmOrcamento.tblExtraid.AsInteger);
        try
          ExecSQL;
        except
        end;

    end;}

    IdExtra := dmOrcamento.cdsExtraid.AsInteger;

    dmOrcamento.cdsExtra.Delete;
    dmOrcamento.cdsExtra.ApplyUpdates(0);
    AlteradoExt := true;

    IdMovDestino :=  dmOrcamento.RetornaIdMovDestino(dmOrcamento.cdsOrcamentoIDMOV.AsInteger);

    if (IdMovDestino > 0) then
        dmOrcamento.ExcluiExtraGerado(IdExtra);


    if not(dmOrcamento.cdsItemOrcamento.State in([dsinsert, dsedit])) then
      dmOrcamento.cdsItemOrcamento.Edit;

    pSomaTotais;
    bAlteracao := true;
   { btnConfirmarClick(Sender);

    if (IdMovDestino > 0) then
      dmOrcamento.AtualizaTotalGerado(dmOrcamento.cdsOrcamentoIDMOV.AsInteger);   }
  end;
end;

procedure TfrmCadItemOrcamento.btnAcessNovoClick(Sender: TObject);
var
  idmovdestino :Integer;
begin
  inherited;
  if dmOrcamento.cdsOrcamentoINTEGRADO.AsString = 'S' then
  begin
    Application.MessageBox('Orcamento Integrado! Não pode ser alterado!','CRMi', MB_ICONWARNING);
    Abort;
  end;

  idmovdestino :=  dmOrcamento.RetornaIdMovDestino(dmOrcamento.cdsOrcamentoIDMOV.AsInteger);

  if (idmovdestino > 0) and dmOrcamento.ItemDesmembrado(idmovdestino,dmOrcamento.cdsItemOrcamentoNSEQITEM.AsInteger) then
  begin
    Application.MessageBox('Item principal já foi totalmente desmembrado! Não pode ser alterado!','CRMi', MB_ICONWARNING);
    Abort;
  end;

{  if dmOrcamento.cdsOrcamentoSTATUSENG.AsString = 'Concluído' then
  begin
    Application.MessageBox('Orcamento com Status do Processo Iniciado. Não pode ser alterado!','CRMi', MB_ICONWARNING);
    Abort;
  end;   }

  dmOrcamento.cdsExtra.Append;
end;

procedure TfrmCadItemOrcamento.btnAcessOkClick(Sender: TObject);
var
  bNovo :Boolean;
  IdMovDestino :Integer;
begin
  inherited;
  if dmOrcamento.cdsOrcamentoINTEGRADO.AsString = 'S' then
  begin
    Application.MessageBox('Orcamento Integrado! Não pode ser alterado!','CRMi', MB_ICONWARNING);
    Abort;
  end;


  if dmOrcamento.cdsExtraDescricao.AsString = '' then
  begin
    Application.MessageBox('Descrição não preenchida !','CRMi', MB_ICONWARNING);
    Abort;
  end;

  if dmOrcamento.cdsExtraVALORORIGINAL.AsVariant = Null then
  begin
    Application.MessageBox('Valor Original não preenchido!','CRMi', MB_ICONWARNING);
    Abort;
  end;

  if dmOrcamento.cdsExtraqtde.AsVariant = Null then
  begin
    Application.MessageBox('Quantidade não preenchida !','CRMi', MB_ICONWARNING);
    Abort;
  end;


  if dmOrcamento.cdsExtra.State in ([dsedit, dsinsert]) then
  begin
    bNovo := dmOrcamento.cdsExtra.State = dsInsert;

    if not bNovo then
    begin
      if dmOrcamento.ExtraDesmembrado(dmOrcamento.cdsExtraid.AsInteger) then
      begin
        Application.MessageBox('Item Desmembrado! Não pode ser alterado!','CRMi', MB_ICONWARNING);
        Abort;
      end;
    end;

    if bNovo then
      dmOrcamento.cdsExtraVALOR.AsFloat := dmOrcamento.cdsExtraVALORORIGINAL.AsFloat;
    dmOrcamento.cdsExtra.Post;
    dmOrcamento.cdsExtra.ApplyUpdates(0);
    AlteradoExt := true;

    IdMovDestino :=  dmOrcamento.RetornaIdMovDestino(dmOrcamento.cdsExtraidmov.AsInteger);

    if ( IdMovDestino > 0) then
    begin
      if (bNovo) then
        dmOrcamento.IncluiNovoExtra(dmOrcamento.cdsExtraid.AsInteger)
      else
        dmOrcamento.AtualizaExtraGerado(dmOrcamento.cdsExtraid.AsInteger, dmOrcamento.cdsItemOrcamentoQUANTIDADE.AsFloat);
    end;


    if not(dmOrcamento.cdsItemOrcamento.State in([dsinsert, dsedit])) then
      dmOrcamento.cdsItemOrcamento.Edit;

    pSomaTotais;

    bAlteracao := true;
    RecalculoTotal;
    bAlteracao := false;

  end;
{  btnConfirmarClick(Sender);

  if (IdMovDestino > 0)then
    dmOrcamento.AtualizaTotalGerado(dmOrcamento.cdsOrcamentoIDMOV.AsInteger);  }


end;

procedure TfrmCadItemOrcamento.btnAcessPadCancelarClick(Sender: TObject);
begin
  inherited;
  if dmOrcamento.tblPadrao.State in ([dsedit]) then
    dmOrcamento.tblPadrao.Cancel;
end;

procedure TfrmCadItemOrcamento.btnAcessPadOkClick(Sender: TObject);
var total :double;
begin
  inherited;
  bAlteracao := true;
  RecalculoTotal();
  bAlteracao := false;
end;


procedure TfrmCadItemOrcamento.btnAdicionarClick(Sender: TObject);
begin
  inherited;
  PageControl2.TabIndex := 0;
  dbe_CODIGOAUXILIAR.SetFocus;
  edtVlrTot.Value := 0;
  chkValorManual.Checked := false;
  dbSelecao.Enabled := chkValorManual.Checked;
end;

procedure TfrmCadItemOrcamento.btnAnteriorClick(Sender: TObject);
begin
  inherited;
  pAtualizaAcessorios;
  with dmOrcamento do
  begin
    cdsBarramentos.Close;
    cdsBarramentos.Params[0].AsInteger := cdsOrcamentoCODCOLIGADA.AsInteger;
    cdsBarramentos.Params[1].AsInteger := cdsItemOrcamentoIDMOV.AsInteger;
    cdsBarramentos.Params[2].AsInteger := cdsItemOrcamentoNSEQITEM.AsInteger;
    cdsBarramentos.Open;
  end;
end;



procedure TfrmCadItemOrcamento.btnConfirmarClick(Sender: TObject);
begin
  inherited;

  if bGravou then
  begin
    //frmCadOrcamento.btnConfirmarClick(Sender);

    //btnAdicionarClick(Sender);

    with dmPrincipal.sqlAux1 do
    begin
      Close;
      CommandText := '	DELETE FROM CRMESTRUVENDAPRODUTOS            '+
                     '	WHERE CODCOLIGADA ='+ IntToStr(fGetColigada) +
                     '	AND IDMOV ='+ IntToStr(dmOrcamento.cdsOrcamentoIDMOV.AsInteger)   +
                    '	AND NSEQITMMOV NOT IN ( '+
                    '		SELECT NSEQITEM '+
                    '		FROM CRMITEMMOVIMENTO (NOLOCK) '+
                    '		WHERE CODCOLIGADA ='+ IntToStr(fGetColigada) +
                    '		AND IDMOV = '+ IntToStr(dmOrcamento.cdsOrcamentoIDMOV.AsInteger)   + ')';
      try
        ExecSQL;
      except
      end;
    end;
  end;

end;

procedure TfrmCadItemOrcamento.btnExcluirOutrosProdClick(Sender: TObject);
var txt: String;
begin
  inherited;

 { if dmOrcamento.PadraoDesmembrado(dmOrcamento.tblPadraoid_crmEstruVenda.AsInteger) then
  begin
    Application.MessageBox('Item desmembrado! Não pode ser alterado!','CRMi', MB_ICONWARNING);
    Abort;
  end;   }

  if dmOrcamento.cdsOrcamentoINTEGRADO.AsString = 'S' then
  begin
    Application.MessageBox('Orcamento Integrado! Não pode ser alterado!','CRMi', MB_ICONWARNING);
    Abort;
  end;

{  if dmOrcamento.cdsOrcamentoSTATUSENG.AsString = 'Concluído' then
  begin
    Application.MessageBox('Orcamento com Status do Processo Iniciado. Não pode ser alterado!','CRMi', MB_ICONWARNING);
    Abort;
  end;  }

  if not dmOrcamento.tblPadrao.IsEmpty then
  begin

    if MessageDlg('Aviso: Deseja Realmente Excluir Esse Registro?', mtConfirmation, [mbYes,mbNo], 0) = mrYes then
    begin

      with dmPrincipal.sqlAux1 do
      begin
        Close;
        CommandText := ' DELETE FROM CRMPEDITEMACESS '+
                       ' WHERE CODCOLIGADA ='+ IntToStr(fGetColigada) +
                       ' AND ID_CRMESTRUVENDA ='+ dmOrcamento.tblPadraoid_crmEstruVenda.AsString;
        try
          ExecSQL;
        except
        end;

        Close;
        CommandText := ' DELETE FROM CRMESTRUVENDAPRODUTOS '+
                       ' WHERE CODCOLIGADA ='+ IntToStr(fGetColigada) +
                       ' AND ID ='+ dmOrcamento.tblPadraoid_crmEstruVenda.AsString ;
        try
          ExecSQL;
        except
        end;

        if (dmOrcamento.fMovimentoGerado) then
           dmOrcamento.ExcluiPadraoGerado(dmOrcamento.tblPadraoid_crmEstruVenda.AsInteger)

      end;

    end;

    with dmPrincipal.sqlAux1 do
    begin
     dmOrcamento.tblPadrao.Close;
     dmOrcamento.tblPadrao.Open;

      //Adiciona Totos os OPCs padroes
      txt := ' SELECT A.ID,                                                 '+
             '     B.DESCRICAO,                                             '+
             '     A.VALOR,                                                 '+
             '     A.VALORORIGINAL,                                         '+
             '     A.QTDE, 1 PRODUTOS,                                      '+
             '     A.IDPRD                                                  '+
             '  FROM CRMESTRUVENDAPRODUTOS A (NOLOCK)                       '+
             '  INNER JOIN TPRODUTO B (NOLOCK) ON A.CODCOLPRD = B.CODCOLPRD '+
             '   AND A.IDPRD = B.IDPRD '+
             ' WHERE A.CODCOLIGADA ='+ dmOrcamento.cdsOrcamentoCODCOLIGADA.AsString +
             ' AND A.IDMOV ='+ dmOrcamento.cdsOrcamentoIDMOV.AsString +
             ' AND A.NSEQITMMOV = '+ dmOrcamento.cdsItemOrcamentoNSEQITEM.AsString +
             ' ORDER BY A.ID ';

      Close;
      CommandText := txt;
      Open;
      if not IsEmpty then
      begin
        First;
        while not(eof) do
        begin
          dmOrcamento.tblPadrao.Append;
          dmOrcamento.tblPadraoID.AsInteger := -1;
          dmOrcamento.tblPadraoid_crmEstruVenda.AsInteger := fieldbyname('id').AsInteger;
          dmOrcamento.tblPadraoDescricao.AsString := fieldbyname('descricao').AsString;
          dmOrcamento.tblPadraoValor.asfloat := fieldbyname('valor').AsFloat;
          dmOrcamento.tblPadraoValorOriginal.asfloat := fieldbyname('valorOriginal').AsFloat;
          dmOrcamento.tblPadraoqtde.AsFloat :=  fieldbyname('qtde').AsFloat;
          dmOrcamento.tblPadraoMarcado.AsString := '1';
          dmOrcamento.tblPadraoPRODUTOS.AsString := fieldbyname('PRODUTOS').AsString;
          dmOrcamento.tblPadraoIDPRD.AsString := fieldbyname('IDPRD').AsString;
          dmOrcamento.tblPadrao.Post;

          Next;
        end;
      end
      else
        dmOrcamento.tblPadrao.EmptyTable;
    end;
    pMarcarTodosPadrao;
    if not (dmOrcamento.cdsItemOrcamento.State in [dsInsert, dsEdit]) then
      dmOrcamento.cdsItemOrcamento.Edit;
    frmCadItemOrcamento.pSomaTotais;

    bAlteracao := true;


   { btnAcessPadOkClick(Sender);

    if (dmOrcamento.fMovimentoGerado) then
    begin
      dmOrcamento.AtualizaTotalGerado(dmOrcamento.cdsOrcamentoIDMOV.AsInteger);
    end;     }
  end;
end;

procedure TfrmCadItemOrcamento.btnExportarEstruturaClick(Sender: TObject);
begin
  inherited;
  if dmOrcamento.cdsOrcamentoINTEGRADO.AsString = 'S' then
  begin
    Application.MessageBox('Orcamento Integrado! Não pode ser alterado!','CRMi', MB_ICONWARNING);
    Abort;
  end;

  if dmOrcamento.cdsOrcamentoSTATUSENG.AsString = 'Concluído' then
  begin
    Application.MessageBox('Orcamento com Status do Processo Iniciado. Não pode ser alterado!','CRMi', MB_ICONWARNING);
    Abort;
  end;

  if dmOrcamento.cdsItemOrcamentoIDPRD.AsString = '' then
  begin
    ShowMessage('Produto não informado');
    exit;
  end;

  if dmOrcamento.tblPadrao.IsEmpty then
  begin
    ShowMessage('Estrutura não possui produtos adicionados');
    exit;
  end;

  if MessageDlg('Aviso: DESEJA SALVAR ESSA COMPOSIÇÃO COMO PADRÃO?', mtConfirmation, [mbYes,mbNo], 0) = mrNo then
    exit;

  btnAcessPadOkClick(sender);

  //primeiro limpamos a estutura atual do produto.
  with dmPrincipal.sqlAux1 do
  begin
    Close;
    CommandText := ' DELETE FROM crmPedItemAcess '+
                   ' WHERE codcoligada ='+ IntToStr(fGetColigada) +
                   ' AND idmov ='+ dmOrcamento.cdsItemOrcamentoIDMOV.AsString +
                   ' AND nseqitem ='+ dmOrcamento.cdsItemOrcamentoNSEQITEM.AsString;
    ExecSQL;

    Close;
    CommandText := ' DELETE FROM CRMESTRUVENDA '+
                   ' WHERE CODCOLIGADA ='+ IntToStr(fGetColigada) +
                   ' AND IDPRD ='+ dmOrcamento.cdsItemOrcamentoIDPRD.AsString ;
    ExecSQL;
  end;

  //depois inserimos a estrutura criada.
  dmOrcamento.tblPadrao.First;
  while not dmOrcamento.tblPadrao.Eof do
  begin
    with dmPrincipal.sqlAux1 do
    begin
      Close;
      CommandText := ' INSERT INTO CRMESTRUVENDA (ID,             '+
                     '                            IDPRD,          '+
                     '                            CODCOLIGADA,    '+
                     '                            VALOR,          '+
                     '                            QTDE,           '+
                     '                            CODCOLPRD,      '+
                     '                            IDPRDVINCULADO) '+
                     ' VALUES ( '+ IntToStr(GeraCodigo( 'IDEstruVenda', 'C' )) + {ID}
                     ', '+ dmOrcamento.cdsItemOrcamentoIDPRD.AsString                          + {IDPRD}
                     ', '+ IntToStr(fGetColigada)                                  + {CODCOLIGADA}
                     ', '+ StringReplace( StringReplace(dmOrcamento.tblPadraoValorOriginal.AsString ,
                          '.', '', [rfReplaceAll, rfIgnoreCase]),
                          ',', '.', [rfReplaceAll, rfIgnoreCase])                  + {VALOR}
                     ', '+ StringReplace( StringReplace(dmOrcamento.tblPadraoqtde.AsString ,
                          '.', '', [rfReplaceAll, rfIgnoreCase]),
                          ',', '.', [rfReplaceAll, rfIgnoreCase])                  + {QTDE}
                     ', '+ IntToStr(fGetColigada)                                  + {CODCOLPRD}
                     ', '+ dmOrcamento.tblPadraoIDPRD.AsString                        + {IDPRD}
                     ')';
      execSQL;
    end;

    dmOrcamento.tblPadrao.Next;
  end;

  ShowMessage('Estrutura salva com sucesso!');
end;

procedure TfrmCadItemOrcamento.btnMensagemClick(Sender: TObject);
begin
  inherited;
  Application.CreateForm( TfrmTelaGeralModalMensagem, frmTelaGeralModalMensagem );
  frmTelaGeralModalMensagem.tipo := 2;
  frmTelaGeralModalMensagem.ShowModal;
end;

procedure TfrmCadItemOrcamento.btnOutrosAcesClick(Sender: TObject);
var
  idmovdestino :Integer;
begin
  inherited;
  if dmOrcamento.cdsOrcamentoINTEGRADO.AsString = 'S' then
  begin
    Application.MessageBox('Orcamento Integrado! Não pode ser alterado!','CRMi', MB_ICONWARNING);
    Abort;
  end;

  idmovdestino :=  dmOrcamento.RetornaIdMovDestino(dmOrcamento.cdsOrcamentoIDMOV.AsInteger);

  if (idmovdestino > 0) and dmOrcamento.ItemDesmembrado(idmovdestino,dmOrcamento.cdsItemOrcamentoNSEQITEM.AsInteger) then
  begin
    Application.MessageBox('Item principal já foi totalmente desmembrado! Não pode ser alterado!','CRMi', MB_ICONWARNING);
    Abort;
  end;

{  if dmOrcamento.cdsOrcamentoSTATUSENG.AsString = 'Concluído' then
  begin
    Application.MessageBox('Orcamento com Status do Processo Iniciado. Não pode ser alterado!','CRMi', MB_ICONWARNING);
    Abort;
  end;       }

  if dmOrcamento.cdsExtra.State in ([dsedit, dsinsert]) then
    dmOrcamento.cdsExtra.Cancel;

 // if frmOutrosProdutos = nil then
 //   Application.CreateForm(TfrmOutrosProdutos, frmOutrosProdutos);
 // frmOutrosProdutos.bTabelaPadrao := false;
 // frmOutrosProdutos.Orcamento := true;
  bBarramento := false;
  frmOutrosProdutos.ShowModal;

  //RecalculoTotal();
  pSomaTotais;
  bAlteracao := true;
end;

procedure TfrmCadItemOrcamento.btnOutrosProdClick(Sender: TObject);
var
  idmovdestino :Integer;
begin
  inherited;
  if dmOrcamento.cdsOrcamentoINTEGRADO.AsString = 'S' then
  begin
    Application.MessageBox('Orcamento Integrado! Não pode ser alterado!','CRMi', MB_ICONWARNING);
    Abort;
  end;

  idmovdestino :=  dmOrcamento.RetornaIdMovDestino(dmOrcamento.cdsOrcamentoIDMOV.AsInteger);

  if (idmovdestino > 0) and dmOrcamento.ItemDesmembrado(idmovdestino,dmOrcamento.cdsItemOrcamentoNSEQITEM.AsInteger) then
  begin
    Application.MessageBox('Item principal já foi totalmente desmembrado! Não pode ser alterado!','CRMi', MB_ICONWARNING);
    Abort;
  end;


 { if dmOrcamento.cdsOrcamentoSTATUSENG.AsString = 'Concluído' then
  begin
    Application.MessageBox('Orcamento com Status do Processo Iniciado. Não pode ser alterado!','CRMi', MB_ICONWARNING);
    Abort;
  end;    }

  btnAcessPadOkClick(nil);

  if frmOutrosProdutos = nil then
    Application.CreateForm(TfrmOutrosProdutos, frmOutrosProdutos);

  //frmOutrosProdutos.bTabelaPadrao := true;
  bBarramento := false;
 // frmOutrosProdutos.Orcamento := true;
  frmOutrosProdutos.ShowModal;

  //RecalculoTotal();
  pSomaTotais;
  bAlteracao := true;

end;



procedure TfrmCadItemOrcamento.btnPrimeiroClick(Sender: TObject);
begin
  inherited;
  pAtualizaAcessorios;
  with dmOrcamento do
  begin
    cdsBarramentos.Close;
    cdsBarramentos.Params[0].AsInteger := cdsOrcamentoCODCOLIGADA.AsInteger;
    cdsBarramentos.Params[1].AsInteger := cdsItemOrcamentoIDMOV.AsInteger;
    cdsBarramentos.Params[2].AsInteger := cdsItemOrcamentoNSEQITEM.AsInteger;
    cdsBarramentos.Open;
  end;
end;



procedure TfrmCadItemOrcamento.btnProximoClick(Sender: TObject);
begin
  inherited;
  pAtualizaAcessorios;
  with dmOrcamento do
  begin
    cdsBarramentos.Close;
    cdsBarramentos.Params[0].AsInteger := cdsOrcamentoCODCOLIGADA.AsInteger;
    cdsBarramentos.Params[1].AsInteger := cdsItemOrcamentoIDMOV.AsInteger;
    cdsBarramentos.Params[2].AsInteger := cdsItemOrcamentoNSEQITEM.AsInteger;
    cdsBarramentos.Open;
  end;
end;


procedure TfrmCadItemOrcamento.btnUltimoClick(Sender: TObject);
begin
  inherited;
  pAtualizaAcessorios;
  with dmOrcamento do
  begin
    cdsBarramentos.Close;
    cdsBarramentos.Params[0].AsInteger := cdsOrcamentoCODCOLIGADA.AsInteger;
    cdsBarramentos.Params[1].AsInteger := cdsItemOrcamentoIDMOV.AsInteger;
    cdsBarramentos.Params[2].AsInteger := cdsItemOrcamentoNSEQITEM.AsInteger;
    cdsBarramentos.Open;
  end;
end;

procedure TfrmCadItemOrcamento.btOutrosProdutosClick(Sender: TObject);
begin
  inherited;
  if dmOrcamento.cdsOrcamentoINTEGRADO.AsString = 'S' then
  begin
    Application.MessageBox('Orcamento Integrado! Não pode ser alterado!','CRMi', MB_ICONWARNING);
    Abort;
  end;

  if dmOrcamento.cdsOrcamentoSTATUSENG.AsString = 'Concluído' then
  begin
    Application.MessageBox('Orcamento com Status do Processo Iniciado. Não pode ser alterado!','CRMi', MB_ICONWARNING);
    Abort;
  end;

  if frmOutrosProdutos = nil then
    Application.CreateForm(TfrmOutrosProdutos, frmOutrosProdutos);
//  frmOutrosProdutos.bTabelaPadrao := false;
//  frmOutrosProdutos.Orcamento := true;
  bBarramento := true;
  frmOutrosProdutos.ShowModal;
end;

procedure TfrmCadItemOrcamento.chkValorManualClick(Sender: TObject);
begin
  inherited;
  dbSelecao.Enabled := chkValorManual.Checked;

  if not(chkValorManual.Checked) and
     (dmOrcamento.cdsItemOrcamento.State in([dsinsert, dsedit])) and
     (dmOrcamento.cdsItemOrcamentoIDPRD.AsInteger > 0) then
    if MessageDlg('Deseja recalcular o valor unitário pelos acessórios informados.', mtConfirmation, [mbYes,mbNo], 0) = mrYes then
      pSomaTotais;
end;

procedure TfrmCadItemOrcamento.dbDescontoExit(Sender: TObject);
begin
  inherited;
  if (dbDesconto.Modified) and ( dmOrcamento.cdsItemOrcamentoQUANTIDADE.AsFloat > 0 ) and ( dmOrcamento.cdsItemOrcamentoVALORUNITARIO.AsFloat > 0 ) then
    pCalcularItem;
end;



procedure TfrmCadItemOrcamento.dbe_CODIGOAUXILIARExit(Sender: TObject);
begin
  inherited;
  if TDBEdit(Sender).Modified then
  begin
    Pesquisa(dmOrcamento.cdsItemOrcamento, 'TPRD', 'IDPRD', ['CODIGOAUXILIAR','NOMEFANTASIA','DESCRICAO','CODIGOPRD', 'CODUND', 'CODGRUPO', 'CODSUBGRUPO','IDPRD', 'PESOLIQUIDO'],['CODIGOAUXILIAR', 'NOMEFANTASIA','DESCRICAO','NUMNOFABRIC','CODUNDCONTROLE','CODTB2FAT','CODTB3FAT', 'IDPRD', 'PESOLIQUIDO'],['Código Auxiliar','Nome Fantasia', 'Descrição', 'Código Fabricante', 'Unidade', 'Grupo', 'Sub-Grupo', 'ID', 'Peso'], '', Sender, false, true);

    with dmPrincipal.sqlAux1 do
    begin
      Close;
      CommandText := ' SELECT ISNULL(ALIQUOTA,0) ALIQIPI FROM TTRBPRD ' +
                     ' WHERE CODTRB = ''IPI'' ' +
                     '   AND CODCOLIGADA = ' + IntToStr( fGetColigada ) +
                     '   AND IDPRD = ' + IntToStr(dmOrcamento.cdsItemOrcamentoIDPRD.AsInteger);
      Open;

      dmOrcamento.cdsItemOrcamentoALIQUOTAIPI.AsFloat := FieldByName('ALIQIPI').AsFloat;

      Close;
      CommandText := ' SELECT ISNULL(ALIQICMS,0) ALIQICMS, ISNULL(ALIQSUBST,0) ALIQSUBST ' +
                     ' FROM DNATUREZA ' +
                     ' WHERE CODCOLIGADA = ' + IntToStr( fGetColigada ) +
                     '   AND IDNAT = ' + IntToStr( dmOrcamento.cdsOrcamentoIDNAT.AsInteger);
      Open;

      dmOrcamento.cdsItemOrcamentoALIQUOTAICMS.AsFloat := FieldByName('ALIQICMS').AsFloat;
      dmOrcamento.cdsItemOrcamentoALIQUOTAST.Value := FieldByName('ALIQSUBST').AsFloat;
    end;

    //pSetaTabelas;

  end;

  dbe_CODIGOAUXILIAR.Modified := false;
  dbe_NOMEFANTASIA.Modified := false;
end;


procedure TfrmCadItemOrcamento.dbPrecoUnitarioExit(Sender: TObject);
begin
  inherited;
  if ( dmOrcamento.cdsItemOrcamentoQUANTIDADE.AsFloat > 0 ) and ( dmOrcamento.cdsItemOrcamentoVALORUNITARIO.AsFloat > 0 ) then
     pCalcularItem;
end;



procedure TfrmCadItemOrcamento.dbQuantidadeExit(Sender: TObject);
begin
  inherited;
  if ( dmOrcamento.cdsItemOrcamentoQUANTIDADE.AsFloat > 0 ) and ( dmOrcamento.cdsItemOrcamentoVALORUNITARIO.AsFloat > 0 ) then
     pCalcularItem;
end;



procedure TfrmCadItemOrcamento.dbSelecaoChange(Sender: TObject);
begin
  inherited;
  If (dmOrcamento.cdsItemOrcamento.State in[dsinsert, dsedit]) then
    if (dmOrcamento.cdsItemOrcamentoQUANTIDADE.AsFloat > 0 ) then
      pCalcularItem;
end;

procedure TfrmCadItemOrcamento.dbSelecaoClick(Sender: TObject);
begin
  inherited;
  with dmPrincipal.sqlAux2, dmOrcamento do
  begin
    Close;
    CommandText := ' SELECT ISNULL(PRECO1,0) PRECO1, ISNULL(PRECO2,0) PRECO2, ISNULL(PRECO3,0) PRECO3, ISNULL(PRECO4,0) PRECO4, ISNULL(PRECO5,0) PRECO5 FROM TPRD ' +
                   ' WHERE CODCOLIGADA = ' + IntToStr( fGetColigada ) +
                   '   AND IDPRD = ' + IntToStr( dmOrcamento.cdsItemOrcamentoIDPRD.AsInteger );
    Open;

    if dbSelecao.ItemIndex = 0 then
      cdsItemOrcamentoVALORUNITORIGINAL.AsFloat := FieldByName('PRECO1').AsFloat
    else if dbSelecao.ItemIndex = 1 then
      cdsItemOrcamentoVALORUNITORIGINAL.AsFloat := FieldByName('PRECO2').AsFloat
    else if dbSelecao.ItemIndex = 2 then
      cdsItemOrcamentoVALORUNITORIGINAL.AsFloat := FieldByName('PRECO3').AsFloat
    else if dbSelecao.ItemIndex = 3 then
      cdsItemOrcamentoVALORUNITORIGINAL.AsFloat := FieldByName('PRECO4').AsFloat
    else if dbSelecao.ItemIndex = 4 then
      cdsItemOrcamentoVALORUNITORIGINAL.AsFloat := FieldByName('PRECO5').AsFloat;
  end;
end;



procedure TfrmCadItemOrcamento.dbSelecaoExit(Sender: TObject);
var
  vlUnitario : Real;
begin
  inherited;
  if ( dmOrcamento.cdsItemOrcamentoQUANTIDADE.AsFloat > 0 ) and ( dmOrcamento.cdsItemOrcamentoVALORUNITARIO.AsFloat > 0 ) then
     pCalcularItem;
end;



procedure TfrmCadItemOrcamento.dbVlTotalChange(Sender: TObject);
begin
  inherited;
  with dmOrcamento do
  begin
    if cdsBarramentos.State in [dsInsert, dsEdit] then
    begin
      if (cdsOrcamentoDESCONTO.Value > 0) then
        txtVlrTotalDesc.Text := FormatFloat('###,###,##0.00', cdsItemOrcamentoVALORTOTAL.AsFloat * (cdsOrcamentoDESCONTO.AsFloat / 100))
      else
        txtVlrTotalDesc.Text := FormatFloat('###,###,##0.00', cdsItemOrcamentoVALORTOTAL.AsFloat);
    end
    else
      txtVlrTotalDesc.Text := FormatFloat('###,###,##0.00', cdsItemOrcamentoVALORTOTAL.AsFloat);
    end;
end;



procedure TfrmCadItemOrcamento.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  RecalculoTotal();

  if frmCadItemOrcamento <> nil then
    frmCadItemOrcamento := nil;

  with dmOrcamento do
  begin
    tblPadrao.EmptyTable;
    //tblExtra.EmptyTable;
  end;

  with dmPrincipal.sqlAux1 do
  begin
    Close;
    CommandText := ' Delete FROM CRMITEMMOVIMENTO WHERE idprd is null ';
    ExecSQL;
  end;
end;

procedure TfrmCadItemOrcamento.FormCreate(Sender: TObject);
begin
  inherited;
  PageControl2.TabIndex := 0;
  cdsPad := dmOrcamento.cdsItemOrcamento;
  dmOrcamento.tblPadrao.EmptyTable;
  dmOrcamento.tblPadrao.Close;
  //dmOrcamento.tblExtra.EmptyTable;
  //dmOrcamento.tblExtra.Close;
end;

procedure TfrmCadItemOrcamento.FormShow(Sender: TObject);
begin
  inherited;
  bAlteracao := false;
  pRegistros;

  dbe_CODIGOAUXILIAR.SetFocus;

  if (dmOrcamento.cdsOrcamentoDESCONTO.Value > 0) then
  begin
    lblDesconto.Visible := true;
    lblDesconto.Caption := 'Desconto Geral de: ' + dmOrcamento.cdsOrcamentoDESCONTO.AsString + '%';
  end;

  if (dmOrcamento.cdsItemOrcamentoIDPRD.AsInteger > 0) then
    pSetaTabelas;

  if (dmOrcamento.cdsItemOrcamento.State = dsinsert) then
  begin
    chkValorManual.Checked := false;
    dmOrcamento.cdsItemOrcamentovalormanual.AsString := 'N';
  end;
  dbSelecao.Enabled := chkValorManual.Checked;

  dmOrcamento.cdsExtraValor.DisplayFormat := '###,###,##0.00';
  dmOrcamento.tblPadraoValor.DisplayFormat := '###,###,##0.00';
  dmOrcamento.cdsExtraValorOriginal.DisplayFormat := '###,###,##0.00';
  dmOrcamento.tblPadraoValorOriginal.DisplayFormat := '###,###,##0.00';

  JvNetscapeSplitter3.InitiateAction;

  if (dmOrcamento.cdsItemOrcamentoIDPRD.AsInteger > 0) then
    pAtualizaAcessorios;

end;


function TfrmCadItemOrcamento.fValidaCampos: boolean;
var
  erro: string;
begin
  result := true;
  erro := '';
  bGravou := false;

  if dbe_NOMEFANTASIA.Text = ''  then
    erro := erro + 'Produto' + #13;
  if dbDataEntrega.Date = 0   then
    erro := erro + 'Data Entrega' + #13;
  if dbQuantidade.Text = ''  then
    Erro := Erro + 'Quantidade' + #13;
  if dbPrecoUnitario.Text = '' then
    Erro := Erro + 'Preço Unitário' + #13;
  if dmOrcamento.cdsItemOrcamentoVALORTOTAL.AsFloat <= 0 then
    Erro := Erro + chr(10)+'Valor Total deve ser maior que zero.'+ #13;

  if Trim(Erro) <> '' then
  begin
    Application.MessageBox(PChar('Atenção, campos obrigatórios:' + #13 + #13 + Erro), 'CRMi', MB_ICONWARNING);
    result := false;
  end;
end;

function TfrmCadItemOrcamento.fVerificaProdutos: boolean;
begin
  if dmOrcamento.cdsItemOrcamentoIDPRD.AsString <> '' then
  begin
    with dmOrcamento.qryPrdAcessorios do
    begin
      close;
      sql.Clear;
      sql.Add(' SELECT A.ID,                        '+
  					  ' B.NOMEFANTASIA DESCRICAO,           '+
  					  ' A.valor,                            '+
  					  ' A.qtde,                             '+
  					  ' A.IDPRDVINCULADO IDPRD,             '+
  					  ' A.CODCOLPRD                         '+
              '   FROM CRMESTRUVENDA A (NOLOCK)     '+
              '   INNER JOIN TPRODUTO B (NOLOCK) ON '+
  						'				A.CODCOLPRD = B.CODCOLPRD AND '+
  						'				A.IDPRDVINCULADO = B.IDPRD    '+
              '   WHERE A.CODCOLIGADA ='+ IntToStr(fGetColigada) +
              '   AND A.IDPRD ='+ dmOrcamento.cdsItemOrcamentoIDPRD.AsString +
              ' ORDER BY A.ID ');

      open;
      if isEmpty then
        result := false
      else
        result := true;
    end;
  end;
end;



procedure TfrmCadItemOrcamento.btSalvarBarramentoClick(Sender: TObject);
begin
  inherited;
  if dmOrcamento.cdsOrcamentoINTEGRADO.AsString = 'S' then
  begin
    Application.MessageBox('Orcamento Integrado! Não pode ser alterado!','CRMi', MB_ICONWARNING);
    Abort;
  end;

  if dmOrcamento.cdsOrcamentoSTATUSENG.AsString = 'Concluído' then
  begin
    Application.MessageBox('Orcamento com Status do Processo Iniciado. Não pode ser alterado!','CRMi', MB_ICONWARNING);
    Abort;
  end;

  if dmOrcamento.cdsBarramentos.State in [dsInsert, dsEdit] then
  begin
    dmOrcamento.cdsBarramentos.Post;
    dmOrcamento.cdsBarramentos.ApplyUpdates(0);
  end;
  if not(dmOrcamento.cdsItemOrcamento.State in([dsinsert, dsedit])) then
    dmOrcamento.cdsItemOrcamento.Edit;
  pSomaTotais;
  btnConfirmarClick(Sender);
end;


procedure TfrmCadItemOrcamento.CalculoGeral;
var total :double;
begin
  With dmOrcamento do
  begin
    tblPadrao.First;
    while not tblPadrao.Eof do
    begin
      if not (tblPadraoqtde.OldValue = tblPadraoqtde.NewValue) then
      begin
        if dmOrcamento.PadraoDesmembrado(tblPadraoID.AsInteger) then
        begin
          Application.MessageBox('Item desmembrado! Não pode ser alterado!','CRMi', MB_ICONWARNING);
          Continue
        end;
      end;


      dmPrincipal.sqlAux1.Close;
      dmPrincipal.sqlAux1.CommandText := 'UPDATE CRMESTRUVENDAPRODUTOS SET QTDE = '+
                                          StringReplace(
                                            StringReplace(FloatToStr(tblPadraoqtde.AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]),
                                          ',', '.', [rfReplaceAll, rfIgnoreCase])   +
                                         ' WHERE CODCOLIGADA ='+ IntToStr(fGetColigada) +
                                         ' AND ID ='+ IntToStr(tblPadraoid_crmEstruVenda.AsInteger);
      dmPrincipal.sqlAux1.ExecSQL;

      dmPrincipal.sqlAux1.Close;
      dmPrincipal.sqlAux1.CommandText := 'UPDATE CRMPEDITEMACESS SET QTDE = '+
                                          StringReplace(
                                            StringReplace(FloatToStr(tblPadraoqtde.AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]),
                                          ',', '.', [rfReplaceAll, rfIgnoreCase])   +
                                         ' WHERE CODCOLIGADA ='+ IntToStr(fGetColigada) +
                                         ' AND ID_CRMESTRUVENDA ='+ IntToStr(tblPadraoid_crmEstruVenda.AsInteger);
       dmPrincipal.sqlAux1.ExecSQL;

       total := tblPadraoqtde.AsFloat * cdsItemOrcamentoQUANTIDADE.AsFloat;

       if fMovimentoGerado then
        begin
          AtualizaPadraoGerado(tblPadraoid_crmEstruVenda.AsInteger,total);
        end;

      dmOrcamento.tblPadrao.Next;
    end;


    if tblPadrao.State in ([dsedit]) then
    begin
      tblPadrao.Post;
      AlteradoPad := true;

      if not(cdsItemOrcamento.State in([dsinsert, dsedit])) then
        cdsItemOrcamento.Edit;

      tblPadrao.First;
      pSomaTotais;
    end;

    pMarcarTodosPadrao;
    btnConfirmarClick(nil);

     if fMovimentoGerado then
     begin
       AtualizaTotalGerado(dmOrcamento.cdsOrcamentoIDMOV.AsInteger);
     end;
  end;
end;

procedure TfrmCadItemOrcamento.btCancelarBarramentoClick(Sender: TObject);
begin
  inherited;
  if dmOrcamento.cdsBarramentos.State in ([dsedit]) then
    dmOrcamento.cdsBarramentos.Cancel;
end;

procedure TfrmCadItemOrcamento.btMarcarBarramentoClick(Sender: TObject);
begin
  inherited;
  dmOrcamento.cdsBarramentos.First;
  while not dmOrcamento.cdsBarramentos.Eof do
  begin
    dmOrcamento.cdsBarramentos.Edit;
    dmOrcamento.cdsBarramentosSEL.AsInteger := 1;
    dmOrcamento.cdsBarramentos.Post;
    dmOrcamento.cdsBarramentos.Next;
  end;

  dmOrcamento.cdsBarramentos.ApplyUpdates(0);
end;

procedure TfrmCadItemOrcamento.btDesmarcarBarramentoClick(Sender: TObject);
begin
  inherited;
  dmOrcamento.cdsBarramentos.First;
  while not dmOrcamento.cdsBarramentos.Eof do
  begin
    dmOrcamento.cdsBarramentos.Edit;
    dmOrcamento.cdsBarramentosSEL.AsInteger := 0;
    dmOrcamento.cdsBarramentos.Post;
    dmOrcamento.cdsBarramentos.Next;
  end;

  dmOrcamento.cdsBarramentos.ApplyUpdates(0);
end;

procedure TfrmCadItemOrcamento.btExcluirBarramentoClick(Sender: TObject);
begin
  inherited;
  if dmOrcamento.cdsOrcamentoINTEGRADO.AsString = 'S' then
  begin
    Application.MessageBox('Orcamento Integrado! Não pode ser alterado!','CRMi', MB_ICONWARNING);
    Abort;
  end;

  if dmOrcamento.cdsOrcamentoSTATUSENG.AsString = 'Concluído' then
  begin
    Application.MessageBox('Orcamento com Status do Processo Iniciado. Não pode ser alterado!','CRMi', MB_ICONWARNING);
    Abort;
  end;

  if MessageDlg('Aviso: Deseja Realmente Excluir Esse Registro?', mtConfirmation, [mbYes,mbNo], 0) = mrYes then
  begin
    dmOrcamento.cdsBarramentos.Delete;
    dmOrcamento.cdsBarramentos.ApplyUpdates(0);

    if not(dmOrcamento.cdsItemOrcamento.State in([dsinsert, dsedit])) then
      dmOrcamento.cdsItemOrcamento.Edit;
    pSomaTotais;
    btnConfirmarClick(Sender);
  end;
end;


procedure TfrmCadItemOrcamento.btImportarPrdClick(Sender: TObject);
var
  IdMovDestino :Integer;
begin
  inherited;

  if dmOrcamento.cdsOrcamentoINTEGRADO.AsString = 'S' then
  begin
    Application.MessageBox('Orcamento Integrado! Não pode ser alterado!','CRMi', MB_ICONWARNING);
    Abort;
  end;

  if dmOrcamento.cdsOrcamentoSTATUSENG.AsString = 'Concluído' then
  begin
    Application.MessageBox('Orcamento com Status do Processo Iniciado. Não pode ser alterado!','CRMi', MB_ICONWARNING);
    Abort;
  end;

  if not dmOrcamento.qryPrdAcessorios.IsEmpty then
  begin
    dmOrcamento.qryPrdAcessorios.First;

    while not dmOrcamento.qryPrdAcessorios.Eof do
    begin
      dmPrincipal.sqlAux1.Close;
      dmPrincipal.sqlAux1.CommandText := ' INSERT INTO CRMESTRUVENDAPRODUTOS (     '+
                                         '             CODCOLIGADA,        '+
                                         '             IDMOV,              '+
                                         '             NSEQITMMOV,         '+
                                         '							ID,                 '+
                                         '							CODCOLPRD,          '+
                                         '							IDPRD,              '+
                                         '							VALOR,              '+
                                         '              VALORORIGINAL,      '+
                                         '							QTDE)               '+
                                         '			 VALUES (                   '+
                                        IntToStr(fGetColigada) +
                                        ',' + dmOrcamento.cdsItemOrcamentoIDMOV.AsString +
                                        ',' + dmOrcamento.cdsItemOrcamentoNSEQITEM.AsString +
                                        ',' + IntToStr(GeraCodigo( 'IDESTRUVENDAPRODUTOS', 'C' )) +
                                        ',' + dmOrcamento.qryPrdAcessoriosCODCOLPRD.AsString +
                                        ',' + dmOrcamento.qryPrdAcessoriosIDPRD.AsString +
                                        ',' + StringReplace(
                                          StringReplace( FloatToStr( dmOrcamento.qryPrdAcessoriosVALOR.AsFloat ),
                                          '.', '', [rfReplaceAll, rfIgnoreCase])
                                        , ',', '.', [rfReplaceAll, rfIgnoreCase]) +', '+
                                        StringReplace(
                                          StringReplace( FloatToStr( dmOrcamento.qryPrdAcessoriosVALOR.AsFloat ),
                                          '.', '', [rfReplaceAll, rfIgnoreCase])
                                        , ',', '.', [rfReplaceAll, rfIgnoreCase]) +', '+
                                        StringReplace( StringReplace( FloatToStr( dmOrcamento.qryPrdAcessoriosQTDE.AsFloat ),'.', '', [rfReplaceAll, rfIgnoreCase]),
                                        ',', '.', [rfReplaceAll, rfIgnoreCase]) +
                                        ')';
      try
        dmPrincipal.sqlAux1.ExecSQL;
      except
      end;

         dmOrcamento.qryPrdAcessorios.Next;
    End;
  end;

  pAtualizaAcessorios;
  pMarcarTodosPadrao;
  bAlteracao := true;
end;


procedure TfrmCadItemOrcamento.pAtualizaAcessorios(bCalculaSoma:Boolean = true);
var
  txt : String;
begin
  with dmPrincipal.sqlAux1, dmOrcamento do
  begin
   if (cdsItemOrcamentoNSEQITEM.AsString <> '') and
      (cdsItemOrcamentoIDPRD.AsString <> '') then
   begin
     tblPadrao.Close;
     tblPadrao.Open;

     //tblExtra.Close;
     //tblExtra.Open;
      //Adiciona Totos os OPCs padroes
      txt := ' SELECT A.ID,                                                 '+
             '     B.DESCRICAO,                                             '+
             '     A.VALOR,                                                 '+
             '     A.VALORORIGINAL,                                         '+
             '     A.QTDE, 1 PRODUTOS,                                      '+
             '     A.IDPRD                                                  '+
             '  FROM CRMESTRUVENDAPRODUTOS A (NOLOCK)                       '+
             '  INNER JOIN TPRODUTO B (NOLOCK) ON A.CODCOLPRD = B.CODCOLPRD '+
             '   AND A.IDPRD = B.IDPRD '+
             ' WHERE A.CODCOLIGADA ='+ cdsOrcamentoCODCOLIGADA.AsString +
             ' AND A.IDMOV ='+ cdsOrcamentoIDMOV.AsString +
             ' AND A.NSEQITMMOV = '+ cdsItemOrcamentoNSEQITEM.AsString +
             ' ORDER BY A.ID ';

      Close;
      CommandText := txt;
      Open;
      if not IsEmpty then
      begin
        first;
        while not(eof) do
        begin
          tblPadrao.Append;
          tblPadraoID.AsInteger := -1;
          tblPadraoid_crmEstruVenda.AsInteger := fieldbyname('id').AsInteger;
          tblPadraoDescricao.AsString := fieldbyname('descricao').AsString;
          tblPadraoValor.asfloat := fieldbyname('valor').AsFloat;
          tblPadraoValorOriginal.asfloat := fieldbyname('valorOriginal').AsFloat;
          tblPadraoqtde.AsFloat :=  fieldbyname('qtde').AsFloat;
          tblPadraoMarcado.AsString := '1';
          tblPadraoPRODUTOS.AsString := fieldbyname('PRODUTOS').AsString;
          tblPadraoIDPRD.AsString := fieldbyname('IDPRD').AsString;
          tblPadrao.Post;

          next;
        end;

        txt := 'select id, '+
                    'id_crmEstruVenda, '+
                    'valor, '+
                    'valorOriginal, '+
                    'qtde '+
               'from crmPedItemAcess '+
               'where codcoligada = '+IntToStr(cdsOrcamentoCODCOLIGADA.AsInteger)+' '+
                 'and idmov = '+IntToStr(cdsItemOrcamentoIDMOV.AsInteger)+' '+
                 'and nseqitem = '+IntToStr(cdsItemOrcamentoNSEQITEM.AsInteger)+' ' +
                 'ORDER BY ID';
        Close;
        CommandText := txt;
        Open;
        First;
        while not(eof) do
        begin
          if tblPadrao.Locate('id_crmEstruVenda',fieldbyname('id_crmEstruVenda').AsInteger,[]) then
          begin
            tblPadrao.Edit;
            tblPadraoID.AsInteger := fieldbyname('id').AsInteger;
            tblPadraoValor.AsFloat := fieldbyname('valor').AsFloat;
            tblPadraoValorOriginal.AsFloat := fieldbyname('valorOriginal').AsFloat;
            tblPadraoqtde.AsFloat := fieldbyname('qtde').AsFloat;
            tblPadraoMarcado.AsString := '1';
            tblPadrao.Post;
          end;

          Next;
        end;
        Close;

      end
      else
        tblPadrao.EmptyTable;



      //Adiciona os OPCs Extras
      {txt := 'select id, '+
                    'descricao, '+
                    'valor, '+
                    'valorOriginal, '+
                    'qtde '+
               'from crmPedItemAcess2 '+
              'where codcoligada = '+cdsOrcamentoCODCOLIGADA.AsString+' '+
                'and idmov = '+cdsItemOrcamentoIDMOV.AsString+' '+
                'and nseqitem = '+cdsItemOrcamentoNSEQITEM.AsString+' '+
                'ORDER BY ID';
      close;
      CommandText := txt;
      Open;
      if not IsEmpty then
      begin
        first;
        while not(eof) do
        begin
          tblExtra.Append;
          tblExtraID.AsInteger := fieldbyname('id').asinteger;
          tblExtraDescricao.AsString := fieldbyname('descricao').AsString;
          tblExtraValor.AsFloat := fieldbyname('valor').AsFloat;
          tblExtraValorOriginal.AsFloat := fieldbyname('valorOriginal').AsFloat;
          tblExtraqtde.AsFloat := fieldbyname('qtde').AsFloat;
          tblExtra.Post;
          //
          next;
        end;
      end
      else
        tblExtra.EmptyTable;

      close;}

      cdsExtra.Close;
      cdsExtra.Params[0].AsInteger := cdsOrcamentoCODCOLIGADA.AsInteger;
      cdsExtra.Params[1].AsInteger := cdsItemOrcamentoIDMOV.AsInteger;
      cdsExtra.Params[2].AsInteger := cdsItemOrcamentoNSEQITEM.AsInteger;
      cdsExtra.Open;

   end;
   if bCalculaSoma then
     pSomaTotais;
  end;
end;

procedure TfrmCadItemOrcamento.pCalcularItem;
var vlAux, vlAliquota, vlTotal, vlLiquido : Real;
    vlIPI, bcIPI, vlAliqIPI, vValorUnitarioDesconto : Real;
    vlICMS, bcICMS, vlAliqICMS : Real;
    vlICMSub, bcICMSSub : Real;
begin
  if not (dmOrcamento.cdsItemOrcamento.State in [dsEdit, dsInsert]) then
    dmOrcamento.cdsItemOrcamento.Edit;

    // aplica descontos possiveis
    // desconto de item
    //if dmOrcamento.cdsItemOrcamentoPERCENTUALDESCONTO.Value > 0 then
    //begin
      //vValorUnitarioDesconto := (dmOrcamento.cdsItemOrcamentoVALORUNITORIGINAL.AsFloat - (dmOrcamento.cdsItemOrcamentoVALORUNITORIGINAL.AsFloat * (dmOrcamento.cdsItemOrcamentoPERCENTUALDESCONTO.AsFloat / 100)));
      if dmOrcamento.cdsItemOrcamentovalormanual.AsString = 'N' then
        vValorUnitarioDesconto := dmOrcamento.calculaDesconto(dmOrcamento.cdsItemOrcamentoCODCOLIGADA.AsInteger,
                                                           dmOrcamento.cdsItemOrcamentoIDMOV.AsInteger,
                                                           dmOrcamento.cdsItemOrcamentoNSEQITEM.AsInteger,
                                                           dmOrcamento.cdsItemOrcamentoPERCENTUALDESCONTO.AsFloat,
                                                           dmOrcamento.cdsOrcamentoDESCONTO.AsFloat)
      else
        vValorUnitarioDesconto := dmOrcamento.cdsItemOrcamentoVALORUNITORIGINAL.AsFloat;
      dmOrcamento.cdsItemOrcamentoVALORUNITARIO.AsFloat := vValorUnitarioDesconto;
      dmOrcamento.cdsItemOrcamentoVALORTOTAL.AsFloat := dmOrcamento.cdsItemOrcamentoQUANTIDADE.AsFloat * vValorUnitarioDesconto;
    //end
    {else
    begin
      dmOrcamento.cdsItemOrcamentoVALORUNITARIO.AsFloat := dmOrcamento.cdsItemOrcamentoVALORUNITORIGINAL.AsFloat;
      dmOrcamento.cdsItemOrcamentoVALORTOTAL.AsFloat := dmOrcamento.cdsItemOrcamentoQUANTIDADE.AsFloat * (dmOrcamento.cdsItemOrcamentoVALORUNITORIGINAL.AsFloat);
    end;}

    // desconto geral
    {if (dmOrcamento.cdsOrcamentoDESCONTO.AsFloat > 0) then
    begin
      dmOrcamento.cdsItemOrcamentoVALORUNITARIO.AsFloat := dmOrcamento.cdsItemOrcamentoVALORUNITARIO.AsFloat - (dmOrcamento.cdsItemOrcamentoVALORUNITARIO.AsFloat * (dmOrcamento.cdsOrcamentoDESCONTO.AsFloat / 100));
      dmOrcamento.cdsItemOrcamentoVALORTOTAL.AsFloat := dmOrcamento.cdsItemOrcamentoVALORTOTAL.AsFloat - (dmOrcamento.cdsItemOrcamentoVALORTOTAL.AsFloat * (dmOrcamento.cdsOrcamentoDESCONTO.AsFloat / 100));
    end;}

    //IPI
    bcIPI := dmOrcamento.cdsItemOrcamentoQUANTIDADE.AsFloat * dmOrcamento.cdsItemOrcamentoVALORUNITARIO.AsFloat;
    vlIPI := ( bcIPI * dmOrcamento.cdsItemOrcamentoALIQUOTAIPI.AsFloat ) / 100 ;

    dmOrcamento.cdsItemOrcamentoBASEIPI.AsFloat := bcIPI;
    dmOrcamento.cdsItemOrcamentoVALORIPI.AsFloat := vlIPI;

    //ICMS
    bcICMS := dmOrcamento.cdsItemOrcamentoQUANTIDADE.AsFloat * dmOrcamento.cdsItemOrcamentoVALORUNITARIO.AsFloat;
    vlICMS := TBRound( TBRound(( bcICMS * dmOrcamento.cdsItemOrcamentoALIQUOTAICMS.AsFloat ),2) / 100,2 );

    dmOrcamento.cdsItemOrcamentoBASEICMS.AsFloat := bcICMS;
    dmOrcamento.cdsItemOrcamentoVALORICMS.AsFloat:= vlICMS;

      //ICMS SUBST
    with dmPrincipal.sqlAux3 do
    begin
      Close;
      CommandText := ' SELECT FATORSUBST, FATORICMS ' +
                     ' FROM DNATUREZA ' +
                     ' WHERE IDNAT = ' + IntToStr( dmOrcamento.cdsOrcamentoIDNAT.AsInteger ) +
                     '   AND CODCOLIGADA = ' + IntToStr( fGetCOligada ) +
                     '   AND FATORSUBST > 0 ';
      Open;

      if not IsEmpty then
      begin

        bcICMSSub := TBRound( ( ( TBRound(dmOrcamento.cdsItemOrcamentoVALORTOTAL.AsFloat,2) + TBRound(vlIPI,2) ) * ( FieldByName('FATORSUBST').AsFloat / 100 ) ) + ( TBRound(dmOrcamento.cdsItemOrcamentoVALORTOTAL.AsFloat,2) + TBRound(vlIPI,2) ) ,2 );

        vlICMSub := TBRound( (bcICMSSub * dmOrcamento.cdsItemOrcamentoALIQUOTAST.AsFloat) / 100, 2 );

        dmOrcamento.cdsItemOrcamentoBASEST.AsFloat := bcICMSSub;
        dmOrcamento.cdsItemOrcamentoVALORST.AsFloat := vlICMSub - vlICMS;

      end
      else
      begin

        dmOrcamento.cdsItemOrcamentoBASEST.AsFloat := 0;
        dmOrcamento.cdsItemOrcamentoVALORST.AsFloat := 0;

      end;
    end;
end;

procedure TfrmCadItemOrcamento.pCancelar;
begin
  inherited;
  with dmOrcamento.cdsItemOrcamento do
    if (State in [dsInsert, dsEdit]) then
    begin
      if not VarIsNull(dmOrcamento.cdsItemOrcamentoPERCENTUALDESCONTO.OldValue) then
      begin
        dmOrcamento.cdsItemOrcamentoVALORUNITARIO.AsFloat := dmOrcamento.calculaDesconto(dmOrcamento.cdsItemOrcamentoCODCOLIGADA.AsInteger,
                                                                                dmOrcamento.cdsItemOrcamentoIDMOV.AsInteger,
                                                                                dmOrcamento.cdsItemOrcamentoNSEQITEM.AsInteger,
                                                                                dmOrcamento.cdsItemOrcamentoPERCENTUALDESCONTO.OldValue,
                                                                                dmOrcamento.cdsOrcamentoDESCONTO.AsFloat);
        dmOrcamento.cdsItemOrcamentoVALORTOTAL.AsFloat := dmOrcamento.cdsItemOrcamentoQUANTIDADE.AsFloat * dmOrcamento.cdsItemOrcamentoVALORUNITARIO.AsFloat;
      end;
      Cancel;
      RevertRecord;
    end;

  with dmPrincipal.sqlAux1,dmOrcamento do
    begin
      close;
      CommandText := '	DELETE FROM CRMESTRUVENDAPRODUTOS            '+
                     '	WHERE CODCOLIGADA ='+ IntToStr(fGetColigada) +
                     '	AND IDMOV ='+ cdsOrcamentoIDMOV.AsString   +
                     '	AND NSEQITMMOV NOT IN ( '+
                     '		SELECT NSEQITEM '+
                     '		FROM CRMITEMMOVIMENTO (NOLOCK) '+
                     '		WHERE CODCOLIGADA ='+ IntToStr(fGetColigada) +
                     '		AND IDMOV = '+ cdsOrcamentoIDMOV.AsString   + ')';
      try
        ExecSQL;
      except
      end;
    end;
end;




procedure TfrmCadItemOrcamento.pEditar;
begin
  inherited;
  with dmOrcamento.cdsItemOrcamento do
    if (FieldByName('NSEQITEM').AsInteger > 0) then
      Edit;
end;

procedure TfrmCadItemOrcamento.pExcluir;
var
  txt :string;
begin
  inherited;
  if dmOrcamento.cdsOrcamentoINTEGRADO.AsString = 'S' then
  begin
    Application.MessageBox('Orcamento Integrado! Não pode ser alterado!','CRMi', MB_ICONWARNING);
    Abort;
  end;

  if dmOrcamento.cdsOrcamentoSTATUSENG.AsString = 'Concluído' then
  begin
    Application.MessageBox('Orcamento com Status do Processo Iniciado. Não pode ser alterado!','CRMi', MB_ICONWARNING);
    Abort;
  end;

  with dmOrcamento do
  begin
    Try
      txt := 'delete from CRMESTRUVENDAPRODUTOS '+
               'where codcoligada = ' + IntToStr(cdsItemOrcamentoCODCOLIGADA.AsInteger)+' '+
                 'and idmov = '+ IntToStr(cdsItemOrcamentoIDMOV.AsInteger)+' '+
                 'and NSEQITMMOV = ' + IntToStr(cdsItemOrcamentoNSEQITEM.AsInteger) ;
      pExec(txt);

      txt := 'delete from CRMPEDITEMACESS '+
               'where codcoligada = ' + IntToStr(cdsItemOrcamentoCODCOLIGADA.AsInteger)+' '+
                 'and idmov = '+ IntToStr(cdsItemOrcamentoIDMOV.AsInteger)+' '+
                 'and nseqitem = ' + IntToStr(cdsItemOrcamentoNSEQITEM.AsInteger) ;
      pExec(txt);

      txt := 'delete from CRMPEDITEMACESS2 '+
               'where codcoligada = ' + IntToStr(cdsItemOrcamentoCODCOLIGADA.AsInteger)+' '+
                 'and idmov = '+ IntToStr(cdsItemOrcamentoIDMOV.AsInteger)+' '+
                 'and nseqitem = ' + IntToStr(cdsItemOrcamentoNSEQITEM.AsInteger) ;
      pExec(txt);

      txt := 'delete from CRMPEDITEMACESS2 '+
               'where codcoligada = ' + IntToStr(cdsItemOrcamentoCODCOLIGADA.AsInteger)+' '+
                 'and idmov = '+ IntToStr(cdsItemOrcamentoIDMOV.AsInteger)+' '+
                 'and nseqitem = ' + IntToStr(cdsItemOrcamentoNSEQITEM.AsInteger) ;
      pExec(txt);

      txt := 'delete from crmPedItemAcessBARRAMENTOS '+
               'where codcoligada = ' + IntToStr(cdsItemOrcamentoCODCOLIGADA.AsInteger)+' '+
                 'and idmov = '+ IntToStr(cdsItemOrcamentoIDMOV.AsInteger)+' '+
                 'and nseqitem = ' + IntToStr(cdsItemOrcamentoNSEQITEM.AsInteger) ;
      pExec(txt);

      txt := ' DELETE FROM CRMITEMMOVIMENTO ' +
             '  WHERE ((CODCOLIGADA = ' + inttostr(fGetColigada)+') OR (CODCOLIGADA = 0)) '+
             '    AND IDMOV = ' + IntToStr(cdsItemOrcamentoIDMOV.AsInteger) +
             '    AND NSEQITEM = ' + IntToStr(cdsItemOrcamentoNSEQITEM.AsInteger);
      pExec(txt);

      btnAtualizarClick(Nil);
    Except
    End;
  end;
end;

function TfrmCadItemOrcamento.pGravar: boolean;
begin
  result := false;
  with dmOrcamento do
  begin
    pCalcularItem;
    if not(chkValorManual.Checked) then
    begin
      dbSelecao.Clear;
      dmOrcamento.cdsItemOrcamentoSELECAOPRECO.Clear;
    end;
    pGravarObsAcessorios;
    cdsItemOrcamento.Post;
    if (cdsItemOrcamento.ApplyUpdates(0) > 0) then
      raise Exception.Create('Erro ao incluir registro');

    if AlteradoPad or AlteradoExt then
      pGravaTabelas;
    bGravou := true;
    result := true;
  end;
end;

procedure TfrmCadItemOrcamento.pGravarObsAcessorios;
var
  txt :string;
  i :integer;
begin
  memObsOPCs.Clear;
  memHist.Clear;

  with dmOrcamento do
  begin

    cdsItemOrcamentoHISTORICO.AsString := '';
    cdsItemOrcamentoobsOPC.AsString := '';

    if not tblPadrao.Active then
      pAtualizaAcessorios;

    If (memObsOPCs.Lines.Count > 0) then
      i := i;


    begin
      tblPadrao.DisableControls;
      tblPadrao.First;

      if not tblPadrao.IsEmpty then
      begin
        txt := 'Standard (Acessórios Padrão) '+ #13;
        while not(tblPadrao.Eof) do
        begin
          if (tblPadraoMarcado.AsString = '1') then
          begin
            txt := txt + ' (Qtde:'+ tblPadraoqtde.AsString +') ';
            txt := txt+' '+ StringReplace(tblPadraoDescricao.AsString, '#$D#$A','', [rfReplaceAll, rfIgnoreCase]) + #13;

          end;

          tblPadrao.Next;
        end;
      end
      else
        txt := '';

      tblPadrao.First;
      tblPadrao.EnableControls;
      //
      cdsExtra.DisableControls;
      cdsExtra.First;

      if not cdsExtra.IsEmpty then
      begin
        txt := txt + #13 + #13 + 'Personalizado (Acessórios Extras) '+ #13;
        while not(cdsExtra.Eof) do
        begin

          txt := txt + ' (Qtde:'+ cdsExtraqtde.AsString +') ';
          txt := txt+' '+ cdsExtraDescricao.AsString + #13;

          cdsExtra.Next;
        end;
      end;
      if txt <> '' then
        memObsOPCs.lines.Add(txt);
      cdsExtra.First;
      cdsExtra.EnableControls;

    end;//with

    cdsBarramentos.Close;
    cdsBarramentos.Params[0].AsInteger := cdsOrcamentoCODCOLIGADA.AsInteger;
    cdsBarramentos.Params[1].AsInteger := cdsItemOrcamentoIDMOV.AsInteger;
    cdsBarramentos.Params[2].AsInteger := cdsItemOrcamentoNSEQITEM.AsInteger;
    cdsBarramentos.Open;

    if not cdsBarramentos.IsEmpty then
    begin
      cdsBarramentos.DisableControls;
      cdsBarramentos.First;
      txt := #13 + #13 + 'Barramentos '+ #13;
      while not(cdsBarramentos.Eof) do
      begin
        txt := txt + ' (Qtde:'+ cdsBarramentosqtde.AsString +') ';
        txt := txt+' '+ StringReplace(cdsBarramentosDescricao.AsString, '#$D#$A','', [rfReplaceAll, rfIgnoreCase]) + #13;
        cdsBarramentos.Next;
      end;
      cdsBarramentos.EnableControls;

      txt := txt + #13 + #13;
    end
    else
      txt := '';

  end;


  memHist.Lines.Text := memObsOPCs.Lines.text + txt +
                        memObsDigitada.Lines.text;
end;

procedure TfrmCadItemOrcamento.pGravaTabelas;
var
  txt, lst : string;
  id :integer;
begin
  with dmOrcamento do
  begin
    /////////////////////
    //   P A D R Ã O   //
    /////////////////////
    if AlteradoPad then
    begin
      tblPadrao.DisableControls;
      tblPadrao.First;
      while not(tblPadrao.Eof) do
      begin
        txt := '';
        if (tblPadraoID.AsInteger > 0) then
        begin
          if (tblPadraoMarcado.AsString = '0') then//delete
            txt := 'delete from crmPedItemAcess '+
                    'where codcoligada = '+cdsOrcamentoCODCOLIGADA.AsString+' '+
                      'and idmov = '+cdsItemOrcamentoIDMOV.AsString+' '+
                      'and nseqitem = '+cdsItemOrcamentoNSEQITEM.AsString+' '+
                      'and id = '+tblPadraoID.AsString+' '
          else//Update
            txt := 'update crmPedItemAcess '+
                      'set valor = '+StringReplace(tblPadraoValor.AsString,',','.', [rfReplaceAll,rfIgnoreCase])+', '+
                          'valorOriginal = '+StringReplace(tblPadraoValorOriginal.AsString,',','.', [rfReplaceAll,rfIgnoreCase])+', '+
                          'qtde = '+StringReplace(tblPadraoqtde.AsString,',','.', [rfReplaceAll,rfIgnoreCase])+' '+
                    'where codcoligada = '+cdsOrcamentoCODCOLIGADA.AsString+' '+
                      'and idmov = '+cdsItemOrcamentoIDMOV.AsString+' '+
                      'and nseqitem = '+cdsItemOrcamentoNSEQITEM.AsString+' '+
                      'and id = '+tblPadraoID.AsString+' ';
        end
        else if (tblPadraoMarcado.AsString = '1') then //Insert
        begin
          id := GeraCodigo('IDPedI_EV', 'C');

          txt := 'insert into crmPedItemAcess(id, '+
                                             'id_crmEstruVenda, '+
                                             'valor, '+
                                             'valororiginal, '+
                                             'qtde, '+
                                             'codcoligada, '+
                                             'idmov, '+
                                             'nseqitem) '+
                                     'values('+inttostr(id)+', '+
                                              tblPadraoid_crmEstruVenda.AsString+', '+
                                              StringReplace(tblPadraoValor.AsString,',','.', [rfReplaceAll,rfIgnoreCase])+', '+
                                              StringReplace(tblPadraoValorOriginal.AsString,',','.', [rfReplaceAll,rfIgnoreCase])+', '+
                                              StringReplace(tblPadraoqtde.AsString,',','.', [rfReplaceAll,rfIgnoreCase])+', '+
                                              cdsOrcamentoCODCOLIGADA.AsString+', '+
                                              cdsItemOrcamentoIDMOV.AsString+', '+
                                              cdsItemOrcamentoNSEQITEM.AsString+') ';
        end;

        if (txt <> '') then
          pExec(txt);

        tblPadrao.Next;
      end;
      tblPadrao.First;
      tblPadrao.EnableControls;
    end;

    /////////////////////
    //   E X T R A S   //
    /////////////////////
    {if AlteradoExt then
    begin
      lst := '';
      tblExtra.DisableControls;
      tblExtra.First;
      while not(tblExtra.Eof) do
      begin
        if (tblExtraID.AsInteger > 0) then//Update
        begin
          txt := 'update crmPedItemAcess2 '+
                    'set descricao = '''+tblExtraDescricao.AsString+''', '+
                        'valor = '+StringReplace(tblExtraValor.AsString,',','.', [rfReplaceAll,rfIgnoreCase])+', '+
                        'valorOriginal = '+StringReplace(tblExtraValorOriginal.AsString,',','.', [rfReplaceAll,rfIgnoreCase])+', '+
                        'qtde = '+StringReplace(tblExtraqtde.AsString,',','.', [rfReplaceAll,rfIgnoreCase])+' '+
                  'where id = '+tblExtraID.AsString+' ';
          lst := lst + tblExtraID.AsString+', ';
        end
        else //insert
        begin
          id := GeraCodigo('IDPedI_EV2', 'C');
          lst := lst + IntToStr(id)+', ';

          txt := 'insert into crmPedItemAcess2(id, '+
                                              'codcoligada, '+
                                              'idmov, '+
                                              'nseqitem, '+
                                              'descricao, '+
                                              'valor, '+
                                              'valororiginal, '+
                                              'qtde ) '+
                                      'values('+inttostr(id)+', '+
                                               cdsOrcamentoCODCOLIGADA.AsString+', '+
                                               cdsItemOrcamentoIDMOV.AsString+', '+
                                               cdsItemOrcamentoNSEQITEM.AsString+', '''+
                                               tblExtraDescricao.AsString+''', '+
                                               StringReplace(tblExtraValor.AsString,',','.', [rfReplaceAll,rfIgnoreCase])+', '+
                                               StringReplace(tblExtraValorOriginal.AsString,',','.', [rfReplaceAll,rfIgnoreCase])+', '+
                                               StringReplace(tblExtraqtde.AsString,',','.', [rfReplaceAll,rfIgnoreCase])+') ';
        end;

        if (txt <> '') then
          pExec(txt);

        tblExtra.Next;
      end;
      tblExtra.First;
      tblExtra.EnableControls;
      //Remove apagados
      if (lst <> '') then
      begin
        lst := copy(lst,1,length(lst)-2);
        txt := 'delete from crmPedItemAcess2 '+
                'where codcoligada = '+cdsOrcamentoCODCOLIGADA.AsString+' '+
                  'and idmov = '+cdsItemOrcamentoIDMOV.AsString+' '+
                  'and nseqitem = '+cdsItemOrcamentoNSEQITEM.AsString+' '+
                  'and id not in('+lst+') ';
        pExec(txt);
      end;

    end;}
  end;
end;

procedure TfrmCadItemOrcamento.pMarcarTodosPadrao;
begin
  with dmOrcamento.tblPadrao do
  begin
    DisableControls;
    first;
    while not(eof) do
    begin
      edit;
      FieldByName('Marcado').AsString := '1';
      post;
      //
      next;
    end;
    first;
    EnableControls;
  end;

  if not(EmMontagem) then
    AlteradoPad := true;

  if not(dmOrcamento.cdsItemOrcamento.State in([dsinsert, dsedit])) then
    dmOrcamento.cdsItemOrcamento.Edit;

  pSomaTotais;
end;

procedure TfrmCadItemOrcamento.pModoAdiantamento(bhabilita: Boolean);
begin
  cxGridDBTableView1SEL.Visible :=  bhabilita;
  cxGridDBTableView2SEL.Visible :=  bhabilita;
end;

procedure TfrmCadItemOrcamento.pNovo;
begin
  inherited;
  with dmOrcamento.cdsItemOrcamento do
  if (State in [dsBrowse]) then
     Append
  else if (State in [dsInsert, dsEdit]) then
    raise Exception.Create('Erro salve o registro antes')
  else // if State in [dsInactive] then
    raise Exception.Create('Erro ao criar registro');
end;

procedure TfrmCadItemOrcamento.pRefresh;
var
  chv: integer;
begin
  inherited;

  with dmOrcamento.cdsItemOrcamento do
  begin
    chv := FieldByName('NSEQITEM').AsInteger;
    Close;
    Open;
    Locate('NSEQITEM', chv, []);
  end;
end;

procedure TfrmCadItemOrcamento.pSetaDireitos;
var
  bstatus :Boolean;
begin
  inherited;
  bStatus := (dmOrcamento.cdsOrcamentoSTATUS.AsString = 'Engenharia') or
             (dmOrcamento.cdsOrcamentoSTATUS.AsString = 'Planejamento') or
             (dmOrcamento.cdsOrcamentoSTATUS.AsString = 'Expedição');

  btnAdicionar.Enabled := frmPrincipal.A060401.Enabled and not(bStatus);
  btnConfirmar.Enabled := frmPrincipal.A060402.Enabled;
  btnEditar.Enabled := frmPrincipal.A060403.Enabled and not(bStatus);
  dmOrcamento.dtsOrcamento.AutoEdit := frmPrincipal.A060403.Enabled and not(bStatus);
  btnExcluir.Enabled := frmPrincipal.A060404.Enabled and not(bStatus);
  btnAtualizar.Enabled := frmPrincipal.A060405.Enabled;
end;

procedure TfrmCadItemOrcamento.pSetaTabelas;
var
  txt :string;
begin
  EmMontagem := true;
  AlteradoPad := false;
  AlteradoExt := false;

  with dmOrcamento do
  begin
    cdsBarramentos.Close;
    cdsBarramentos.Params[0].AsInteger := cdsOrcamentoCODCOLIGADA.AsInteger;
    cdsBarramentos.Params[1].AsInteger := cdsItemOrcamentoIDMOV.AsInteger;
    cdsBarramentos.Params[2].AsInteger := cdsItemOrcamentoNSEQITEM.AsInteger;
    cdsBarramentos.Open;

    tblPadrao.Open;
    tblPadrao.EmptyTable;
    //tblExtra.Open;
    //tblExtra.EmptyTable;

    with dmPrincipal.sqlAux1 do
    begin
      //Adiciona Totos os OPCs padroes
      txt := ' select id,                                           '+
             ' case when isnull(descricao, '''') = ''''             '+
             ' then ( SELECT DESCRICAO                              '+
             '        FROM TPRD (NOLOCK)                            '+
             '	       WHERE CODCOLIGADA =                          '+
             '	             crmEstruVenda.CODCOLPRD AND            '+
             '       		   IDPRD =                                  '+
             '      			   crmEstruVenda.IDPRDVINCULADO           '+
             '			  ) else descricao                              '+
             '       end descricao,                                 '+
             ' valor,                                               '+
             ' qtde                                                 '+
             ' from crmEstruVenda (NOLOCK)                          '+
             ' where idprd = '+IntToStr(cdsItemOrcamentoIDPRD.AsInteger)  +
             ' and codcoligada = '+IntToStr(cdsOrcamentoCODCOLIGADA.AsInteger) +
             ' ORDER BY ID ';
      close;
      CommandText := txt;
      Open;
      First;

      while not(eof) do
      begin
        tblPadrao.Append;
        tblPadraoID.AsInteger := -1;
        tblPadraoid_crmEstruVenda.AsInteger := fieldbyname('id').AsInteger;
        tblPadraoDescricao.AsString := fieldbyname('descricao').AsString;
        tblPadraoValor.asfloat := fieldbyname('valor').AsFloat;
        tblPadraoValorOriginal.asfloat := fieldbyname('valor').AsFloat;
        tblPadraoqtde.AsFloat :=  fieldbyname('qtde').AsFloat;
        tblPadraoMarcado.AsString := '0';
        tblPadrao.Post;

        Next;
      end;
      Close;

      //Marca OPCs Padroes Relacionados
      txt := 'select id, '+
                    'id_crmEstruVenda, '+
                    'valor, '+
                    'valororiginal, '+
                    'qtde '+
               'from crmPedItemAcess '+
               'where codcoligada = '+IntToStr(cdsOrcamentoCODCOLIGADA.AsInteger)+' '+
                 'and idmov = '+IntToStr(cdsItemOrcamentoIDMOV.AsInteger)+' '+
                 'and nseqitem = '+IntToStr(cdsItemOrcamentoNSEQITEM.AsInteger)+' ' +
                 'ORDER BY ID ';
      Close;
      CommandText := txt;
      Open;
      First;
      while not(eof) do
      begin
        if tblPadrao.Locate('id_crmEstruVenda',fieldbyname('id_crmEstruVenda').AsInteger,[]) then
        begin
          tblPadrao.Edit;
          tblPadraoID.AsInteger := fieldbyname('id').AsInteger;
          tblPadraoValor.AsFloat := fieldbyname('valor').AsFloat;
          tblPadraoValorOriginal.AsFloat := fieldbyname('valorOriginal').AsFloat;
          tblPadraoqtde.AsFloat := fieldbyname('qtde').AsFloat;
          tblPadraoMarcado.AsString := '1';
          tblPadrao.Post;
        end;

        Next;
      end;
      Close;

      //Adiciona os OPCs Extras
      cdsExtra.Close;
      cdsExtra.Params[0].AsInteger := cdsOrcamentoCODCOLIGADA.AsInteger;
      cdsExtra.Params[1].AsInteger := cdsItemOrcamentoIDMOV.AsInteger;
      cdsExtra.Params[2].AsInteger := cdsItemOrcamentoNSEQITEM.AsInteger;
      cdsExtra.Open;
      {txt := 'select id, '+
                    'descricao, '+
                    'valor, '+
                    'valororiginal, '+
                    'qtde '+
               'from crmPedItemAcess2 '+
              'where codcoligada = '+IntToStr(cdsOrcamentoCODCOLIGADA.AsInteger)+' '+
                'and idmov = '+IntToStr(cdsItemOrcamentoIDMOV.AsInteger)+' '+
                'and nseqitem = '+IntToStr(cdsItemOrcamentoNSEQITEM.AsInteger)+' '+
                'ORDER BY ID';
      close;
      CommandText := txt;
      Open;
      First;
      while not(eof) do
      begin
        tblExtra.Append;
        tblExtraID.AsInteger := fieldbyname('id').asinteger;
        tblExtraDescricao.AsString := fieldbyname('descricao').AsString;
        tblExtraValor.AsFloat := fieldbyname('valor').AsFloat;
        tblExtraValorOriginal.AsFloat := fieldbyname('valorOriginal').AsFloat;
        tblExtraqtde.AsFloat := fieldbyname('qtde').AsFloat;
        tblExtra.Post;

        Next;
      end;
      close;}
    end;//with dmPrincipal.sqlAux1
  end; // with dmOrcamento

  pSomaTotais;
  EmMontagem := false;
end;

procedure TfrmCadItemOrcamento.pSomaTotais;
var
  tot1, tot2 :double;
  tot1_Original, tot2_Original: double;
  chv :integer;
begin
  edtVlrPad.Value := 0;
  edtVlrExt.Value := 0;
  edtVlrTot.Value := 0;
  //
  tot1 := 0;
  tot2 := 0;
  tot1_Original := 0;
  tot2_Original := 0;

  with dmOrcamento do
  begin
    tblPadrao.DisableControls;
    chv := tblPadraoID.AsInteger;
    tblPadrao.First;
    while not(tblPadrao.Eof) do
    begin
      if (tblPadraoMarcado.AsString = '1' ) then
      begin
        tot1 := tot1 + (tblPadraoValor.AsFloat * tblPadraoqtde.AsFloat);
        tot1_Original := tot1_Original + (tblPadraoValorOriginal.AsFloat * tblPadraoqtde.AsFloat);
      end;
      tblPadrao.Next;
    end;
    tblPadrao.First;
    tblPadrao.Locate('id',chv,[]);
    tblPadrao.EnableControls;
    //--------------------------------
    cdsExtra.DisableControls;
    chv := cdsExtraID.AsInteger;
    cdsExtra.First;
    while not(cdsExtra.Eof) do
    begin
      tot2 := tot2 + (cdsExtraValor.AsFloat * cdsExtraqtde.AsFloat);
      tot2_Original := tot2_Original + (cdsExtraValorOriginal.AsFloat * cdsExtraqtde.AsFloat);
      cdsExtra.Next;
    end;
    cdsExtra.Locate('id',chv,[]);
    cdsExtra.EnableControls;

    cdsBarramentos.Close;
    cdsBarramentos.Params[0].AsInteger := cdsOrcamentoCODCOLIGADA.AsInteger;
    cdsBarramentos.Params[1].AsInteger := cdsItemOrcamentoIDMOV.AsInteger;
    cdsBarramentos.Params[2].AsInteger := cdsItemOrcamentoNSEQITEM.AsInteger;
    cdsBarramentos.Open;

    //--------------------------------
    edtVlrPad.Value := FormatFloat('###,###,##0.00', tot1);
    edtVlrExt.Value := FormatFloat('###,###,##0.00', tot2);
    edtVlrTot.Value := FormatFloat('###,###,##0.00', tot1 + tot2);

    if (cdsItemOrcamento.State in([dsinsert, dsedit])) then
    begin
      if not(chkValorManual.Checked) then
      begin
        if cdsBarramentosTOTALGERAL.IsNull then
          cdsItemOrcamentoVALORUNITORIGINAL.AsFloat := tot1_Original + tot2_Original
        else
          cdsItemOrcamentoVALORUNITORIGINAL.AsFloat := tot1_Original + tot2_Original +  cdsBarramentosTOTALGERALORIGINAL.Value;
      end;

      pCalcularItem;
    end;
  end;
end;

procedure TfrmCadItemOrcamento.pTrocouPrd;
var
  txt :string;
begin
  If (edtVlrTot.Value > 0) then
  begin
    with dmOrcamento do
    begin
      if MessageDlg('Existem acessórios e/ou barramentos lançados. '+#13+
                    'Deseja mantê-los ?', mtConfirmation, [mbYes,mbNo], 0) = mrNo then
      begin

        //Apaga extras
        txt := 'delete from crmPedItemAcess2 '+
                'where codcoligada = '+cdsOrcamentoCODCOLIGADA.AsString+' '+
                  'and idmov = '+cdsItemOrcamentoIDMOV.AsString+' '+
                  'and nseqitem = '+cdsItemOrcamentoNSEQITEM.AsString+' ';
        pExec(txt);

        //Apaga Pad
        txt := 'delete from crmPedItemAcess '+
                'where codcoligada = '+cdsOrcamentoCODCOLIGADA.AsString+' '+
                  'and idmov = '+cdsItemOrcamentoIDMOV.AsString+' '+
                  'and nseqitem = '+cdsItemOrcamentoNSEQITEM.AsString+' ';
        pExec(txt);

        txt := 'delete from CRMESTRUVENDAPRODUTOS '+
                'where codcoligada = '+cdsOrcamentoCODCOLIGADA.AsString+' '+
                  'and idmov = '+cdsItemOrcamentoIDMOV.AsString+' '+
                  'and NSEQITMMOV = '+cdsItemOrcamentoNSEQITEM.AsString+' ';
        pExec(txt);

         //Apaga Barramentos
        txt := 'delete from crmPedItemAcessBARRAMENTOS '+
                'where codcoligada = '+cdsOrcamentoCODCOLIGADA.AsString+' '+
                  'and idmov = '+cdsItemOrcamentoIDMOV.AsString+' '+
                  'and nseqitem = '+cdsItemOrcamentoNSEQITEM.AsString+' ';
        pExec(txt);

        pSetaTabelas;

      end;
      {else
      begin
        //cdsItemOrcamento.RevertRecord;
        //cdsItemOrcamento.Cancel;
      end;}
    end; // with
  end//tem lanctos amarrados
  else
    pSetaTabelas;
end;



procedure TfrmCadItemOrcamento.RecalculoTotal;
begin
  if bAlteracao then
  begin
    AlinharPanel(frmCadItemOrcamento,pnlRecalculando,true);
    pnlRecalculando.Visible := True;
    Application.ProcessMessages;

    try
      CalculoGeral();
     // pSomaTotais;
      dmOrcamento.AtualizaTotalGerado(dmOrcamento.cdsOrcamentoIDMOV.AsInteger);
    finally
       pnlRecalculando.Visible := False;
    end;
  end;
end;

procedure TfrmCadItemOrcamento.tbsAcessShow(Sender: TObject);
begin
  inherited;
  pAtualizaAcessorios;
  pModoAdiantamento(False);
  btImportarPrd.Enabled := (fVerificaProdutos);
  //pMarcarTodosPadrao;
end;



procedure TfrmCadItemOrcamento.tsBarramentoShow(Sender: TObject);
begin
  inherited;
  with dmOrcamento do
  begin
    cdsBarramentos.Close;
    cdsBarramentos.Params[0].AsInteger := cdsOrcamentoCODCOLIGADA.AsInteger;
    cdsBarramentos.Params[1].AsInteger := cdsItemOrcamentoIDMOV.AsInteger;
    cdsBarramentos.Params[2].AsInteger := cdsItemOrcamentoNSEQITEM.AsInteger;
    cdsBarramentos.Open;
  end;
end;

end.
