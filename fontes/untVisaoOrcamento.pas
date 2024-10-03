unit untVisaoOrcamento;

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
  JvDBGridExport, Winapi.ActiveX, Winapi.ShlObj, System.Win.ComObj,
  Vcl.Buttons,StrUtils, dxSkinMetropolis, dxSkinMetropolisDark,
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, System.ImageList, frxClass, frxExportPDF,
  Vcl.FileCtrl;

type
  TfrmVisaoOrcamento = class(TfrmBaseVisao)
    cxGrid1DBTableView1IDMOV: TcxGridDBColumn;
    cxGrid1DBTableView1STATUS: TcxGridDBColumn;
    cxGrid1DBTableView1DATAEMISSAO: TcxGridDBColumn;
    cxGrid1DBTableView1DATAENTREGA: TcxGridDBColumn;
    cxGrid1DBTableView1PRAZOENTREGA: TcxGridDBColumn;
    cxGrid1DBTableView1CODFILIAL: TcxGridDBColumn;
    cxGrid1DBTableView1CODCFO: TcxGridDBColumn;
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
    cxGrid1DBTableView1IDMOTIVO: TcxGridDBColumn;
    cxGrid1DBTableView1CODTMV: TcxGridDBColumn;
    cxGrid1DBTableView1SERIE: TcxGridDBColumn;
    cxGrid1DBTableView1STATUSORIGINAL: TcxGridDBColumn;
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
    cxGrid1DBTableView1NOMENATUREZA: TcxGridDBColumn;
    cxGrid1DBTableView1CODNATUREZA: TcxGridDBColumn;
    cxGrid1DBTableView1DESCRICAOCPG: TcxGridDBColumn;
    cxGrid1DBTableView1NOMEREPRESENTANTE: TcxGridDBColumn;
    cxGrid1DBTableView1DESCRICAOREVISAO: TcxGridDBColumn;
    cxGrid1DBTableView1DESCRICAOMOTIVO: TcxGridDBColumn;
    cxGrid1DBTableView1FRETE: TcxGridDBColumn;
    cxGrid1DBTableView1DESCRICAOSTATUS: TcxGridDBColumn;
    cxGrid1DBTableView1CIDADE: TcxGridDBColumn;
    cxGrid1DBTableView1CODETD: TcxGridDBColumn;
    cxGrid1DBTableView1DESCRICAOFOLLOWUP: TcxGridDBColumn;
    cxGrid1DBTableView1NUMEROMOV: TcxGridDBColumn;
    cxGrid1DBTableView1STATUSENG: TcxGridDBColumn;
    cxGrid1DBTableView1EMBALAGEM: TcxGridDBColumn;
    cxGrid1DBTableView1VOLUME: TcxGridDBColumn;
    cxGrid1DBTableView1PESOLIQUIDO: TcxGridDBColumn;
    cxGrid1DBTableView1PESOBRUTO: TcxGridDBColumn;
    cxGrid1DBTableView1DTSOLICITACAO: TcxGridDBColumn;
    ImageList2: TImageList;
    cmbFiltro1: TcxImageComboBox;
    pImprimeGrid: TPopupMenu;
    PedidodeVenda1: TMenuItem;
    pmRelatorios: TPopupMenu;
    PedidoCompleto1: TMenuItem;
    PedidoCompletoCAcessrios1: TMenuItem;
    btnImprimir: TJvXPButton;
    frxPDFExport1: TfrxPDFExport;
    FileListBox1: TFileListBox;
    VisualizarTotalSelecionadosCtrlN1: TMenuItem;
    pnlItem: TPanel;
    Panel4: TPanel;
    JvLabel3: TJvLabel;
    JvXPButton2: TJvXPButton;
    JvXPButton3: TJvXPButton;
    JvXPButton4: TJvXPButton;
    JvXPButton5: TJvXPButton;
    Panel5: TPanel;
    Panel6: TPanel;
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
    Panel8: TPanel;
    JvLabel5: TJvLabel;
    JvXPButton10: TJvXPButton;
    JvXPButton11: TJvXPButton;
    JvXPButton12: TJvXPButton;
    JvXPButton13: TJvXPButton;
    Panel9: TPanel;
    Panel10: TPanel;
    JvLabel6: TJvLabel;
    JvXPButton14: TJvXPButton;
    JvXPButton15: TJvXPButton;
    JvXPButton16: TJvXPButton;
    JvXPButton17: TJvXPButton;
    CheckBox1: TCheckBox;
    ValidaoTcnica1: TMenuItem;
    Label2: TLabel;
    deDataInicial: TJvDateEdit;
    Label3: TLabel;
    deDataFinal: TJvDateEdit;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cmbFiltro1Click(Sender: TObject);
    procedure cxGrid1DBTableView1CustomDrawCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var ADone: Boolean);
    procedure PedidodeVenda1Click(Sender: TObject);
    procedure btnImprimirClick(Sender: TObject);
    procedure PedidoCompleto1Click(Sender: TObject);
    procedure PedidoCompletoCAcessrios1Click(Sender: TObject);
    procedure VisualizarTotalSelecionadosCtrlN1Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnAdicionarClick(Sender: TObject);
    procedure CheckBox1Click(Sender: TObject);
    procedure JvXPButton5Click(Sender: TObject);
    procedure JvXPButton2Click(Sender: TObject);
    procedure JvXPButton3Click(Sender: TObject);
    procedure JvXPButton4Click(Sender: TObject);
    procedure ConfiguraBloqueio;
    procedure ValidaoTcnica1Click(Sender: TObject);
  private
    function GetFileListDataObject(const Directory: string; Files: TStrings): IDataObject;
    procedure EnviarEmail;
    function isOrcamentista: Boolean;

 public
    filtro :integer;
    NPedido,sFiltro, Vendedor : String;
    procedure pSetaDireitos; override;
    procedure pNovo; override;
    procedure pEditar; override;
    procedure pExcluir; override;
    procedure pRefresh; override;
    procedure pAbrirTela;
  end;

var
  frmVisaoOrcamento: TfrmVisaoOrcamento;

implementation

{$R *.dfm}

uses untFuncoes, untPrincipal, DateUtils, udmPedido,
  udmPrincipal,untTotalPedidoSelecionado, untCadPedido, untSelecaoVendedor,
  untColunasGrid;

procedure TfrmVisaoOrcamento.btnAdicionarClick(Sender: TObject);
begin
  Vendedor := '';

  if isOrcamentista then
  begin

    Application.CreateForm(TfrmSelecaoVendedor, frmSelecaoVendedor);

    frmSelecaoVendedor.ShowModal;

    if Vendedor = '' then
    begin
      Application.MessageBox('Atenção, vendedor não informado!','CRM',mb_ok + MB_ICONWARNING);
      Exit;
    end;
  end;

  inherited;
end;

procedure TfrmVisaoOrcamento.btnImprimirClick(Sender: TObject);
begin
  inherited;
  pmRelatorios.Popup(Mouse.CursorPos.X,Mouse.CursorPos.Y);
end;

procedure TfrmVisaoOrcamento.CheckBox1Click(Sender: TObject);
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

  JvXPButton3Click(Nil);
end;

procedure TfrmVisaoOrcamento.cmbFiltro1Click(Sender: TObject);
begin
  inherited;
  filtro := cmbFiltro1.Properties.Items.Items[cmbFiltro1.ItemIndex].Value;
  btnAtualizarClick(Sender);
end;

procedure TfrmVisaoOrcamento.ConfiguraBloqueio;
begin
//
end;

procedure TfrmVisaoOrcamento.cxGrid1DBTableView1CustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
var
  DataContato :TDateTime;
begin
  inherited;
  if Sender.DataController.GetValue(AViewInfo.GridRecord.RecordIndex, cxGrid1DBTableView1DATAFOLLOWUP.Index) <> null then
  begin
    DataContato :=  Sender.DataController.GetValue(AViewInfo.GridRecord.RecordIndex, cxGrid1DBTableView1DATAFOLLOWUP.Index);

    if DataContato <= Date() then
    begin
      ACanvas.Canvas.Brush.Color := clRed;
      ACanvas.Font.Color := clWhite;
    end
    else
      if (YearOf(DataContato) = YearOf(Date())) and (WeekOfTheYear(DataContato) = WeekOfTheYear(Date())) then
      begin
        ACanvas.Canvas.Brush.Color := clYellow;

        if AViewInfo.Selected then
           ACanvas.Font.Color := clBlack;

      end
    else
      if (YearOf(DataContato) = YearOf(Date())) and (MonthOfTheYear(DataContato) = MonthOfTheYear(Date())) then
      begin
        ACanvas.Canvas.Brush.Color := clBlue;
        ACanvas.Font.Color := clWhite;
      end;

      if AViewInfo.Selected then
        ACanvas.Font.Style := ACanvas.Font.Style + [fsBold];
  end;
end;

procedure TfrmVisaoOrcamento.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  frmVisaoOrcamento := nil;
  FreeAndNil(dmPedido);
end;

procedure TfrmVisaoOrcamento.FormCreate(Sender: TObject);
begin
  inherited;
  dmPedido := TdmPedido.Create(Self, true);
  cdsPad := dmPedido.cdsPedido;
  sqlPad := dmPedido.sqlPedido;
  Tabela := 'CRMMOVIMENTO';
end;

procedure TfrmVisaoOrcamento.FormShow(Sender: TObject);
begin
  inherited;

  if (frmPrincipal.A0615.Enabled) then
  begin
    deDataInicial.Date := Now;
    deDataFinal.Date := Now;
  end
  else
  begin
    deDataInicial.Date := Now - 7;
    deDataFinal.Date := Now;
  end;

  pRefresh;
end;

procedure TfrmVisaoOrcamento.pAbrirTela;
begin
  frmCadPedido := TfrmCadPedido.Create(Self, true);
  frmCadPedido.ShowModal;
end;

procedure TfrmVisaoOrcamento.PedidodeVenda1Click(Sender: TObject);
var CID, txt :string;
    i, chv : Integer;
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

//  if isOrcamentista then
//  begin
//
//    Application.CreateForm(TfrmSelecaoVendedor, frmSelecaoVendedor);
//    Vendedor := '';
//    frmSelecaoVendedor.ShowModal;
//
//    if Vendedor = '' then
//    begin
//      Application.MessageBox('Vendedor não informado!','CRM',mb_ok + MB_ICONWARNING);
//      Exit;
//    end;
//  end
//  else
    Vendedor := fGetUsuario;

  if (Application.MessageBox('Aviso: TODAS AS CONDIÇÕES COMERCIAIS DO PEDIDO FORAM APROVADAS PELO CLIENTE, INCLUSIVE AS CORES?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
  begin
    for i:= 0 to cxGrid1DBTableView1.Controller.SelectedRowCount - 1 do
    begin
      chv := cxGrid1DBTableView1.Controller.SelectedRecords[i].Values[cxGrid1DBTableView1IDMOV.Index];
      dmPedido.cdsPedido.Locate('IDMOV', chv, []);
     // dtfinal := Datafinal(date,dmOrcamento.cdsOrcamentoPRAZOENTREGA.AsInteger);

      if isOrcamentista then
        txt := 'UPDATE CRMMOVIMENTO '+
                  'SET STATUS = ''Pedido de Venda'', '+
                      'USUARIOALTERACAO = '''+fGetUsuario+''', '+
                      'DATAALTERACAO = '+QuotedStr(FormatDateTime('MM/DD/YYYY', trunc(NOW)))+', '+
                      'idmotivo = null, '+
                      'DATAEMISSAO = '+QuotedStr(FormatDateTime('YYYY-MM-DD', trunc(DATE))) + ', '+
                 //     'dataentrega = ' + QuotedStr(FormatDateTime('YYYY-MM-DD',dtFinal)) +
                      'USUARIOPVAPROVADO = USUARIOCRIACAO, '+
                      'DATAPVAPROVADO = GETDATE() '+
                'WHERE IDMOV = '+IntToStr(dmPedido.cdsPedido.FieldByName( 'IDMOV' ).Value)
      else
        txt := 'UPDATE CRMMOVIMENTO '+
                'SET STATUS = ''Pedido de Venda'', '+
                    'USUARIOALTERACAO = '''+fGetUsuario+''', '+
                    'DATAALTERACAO = '+QuotedStr(FormatDateTime('MM/DD/YYYY', trunc(NOW)))+', '+
                    'idmotivo = null, '+
               //     'ORCAMENTOELABORADOPOR = null, ' +
                    'DATAEMISSAO = '+QuotedStr(FormatDateTime('YYYY-MM-DD', trunc(DATE))) + ', '+
               //     'dataentrega = ' + QuotedStr(FormatDateTime('YYYY-MM-DD',dtFinal)) +
                    'USUARIOPVAPROVADO = '''+Vendedor+''', '+
                    'DATAPVAPROVADO = GETDATE() '+
              'WHERE IDMOV = '+IntToStr(dmPedido.cdsPedido.FieldByName( 'IDMOV' ).Value);


      pExec(txt);

    end;

    Application.MessageBox('Aviso: Processo Realizado com Sucesso !', 'CRMi',  MB_ICONINFORMATION or MB_OK);
    btnAtualizarClick( SENDER );
  end;
end;

procedure TfrmVisaoOrcamento.pEditar;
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

  pAbrirTela;
end;

procedure TfrmVisaoOrcamento.pExcluir;
var
  txt :string;
begin
  inherited;
  with dmPedido do
  begin
    Try
      txt := ' DELETE FROM CRMOrcamento ' +
             '  WHERE ((CODCOLIGADA = ' + inttostr(fGetColigada)+') OR (CODCOLIGADA = 0)) '+
             '    AND IDMOTIVO = ' + IntToStr(cdsPedidoIDMOTIVO.AsInteger);
      pExec(txt);

      btnAtualizarClick(Nil);
    Except
    End;

  end;
end;

procedure TfrmVisaoOrcamento.pNovo;
begin
  inherited;
  pAbrirTela;
end;

procedure TfrmVisaoOrcamento.pRefresh;
var
  chv:integer;
  strSQL: string;
begin
  inherited;

  chv := -1;

  with dmPedido do
  begin
    if Active then
      chv := cdsPedido.FieldByName('IDMOV').AsInteger;

    cdsPedido.Close;
    //cdsPedido.Params.ParamByName('PCOLIGADA').AsInteger := fGetColigada;
    if scriptFiltro = '' then
      strSQL := ' SELECT * FROM ( ' + sqlPadrao +  ' ) X '
    else
      strSQL := ' SELECT * FROM ( ' + scriptFiltro +  ' ) X ';


     strSQL := strSQL + ' WHERE DATAFOLLOWUP IS NOT NULL AND DATAEMISSAO > ''01/10/2018'' ';

     strSQL := strSQL + ' AND DATAEMISSAO >= ' + QuotedStr(FormatDateTime('MM/DD/YYYY', trunc(deDataInicial.Date)));
     strSQL := strSQL + ' AND DATAEMISSAO <= ' + QuotedStr(FormatDateTime('MM/DD/YYYY', trunc(deDataFinal.Date)));

     if filtro = 0 then
        strSQL := strSQL + ' AND STATUS = ''Orçamento'' '
      else if filtro = 1 then
        strSQL := strSQL + ' AND STATUS = ''Orçamento Perdido'' '
      else if filtro = 2 then
        strSQL := strSQL + ' AND STATUS = ''Cancelado'' '
      else if filtro = 3 then
        strSQL := strSQL + ' AND STATUS IN ( ''Orçamento'',''Orçamento Perdido'',''Cancelado'' ) ' ;

     sqlPedido.CommandText := strSQL;

     // sqlOrcamento.CommandText := scriptFiltro;

    cdsPedido.Open;

    if (chv > -1) then
      cdsPedido.Locate('IDMOV', chv, []);
  end;

  pRegistros;
end;

procedure TfrmVisaoOrcamento.pSetaDireitos;
begin
  inherited;
  btnAdicionar.Enabled := frmPrincipal.A061501.Enabled;
  btnEditar.Enabled := frmPrincipal.A061503.Enabled;
  dmPedido.dtsPedido.AutoEdit := frmPrincipal.A060903.Enabled;
  btnExcluir.Enabled := frmPrincipal.A061504.Enabled;
  btnAtualizar.Enabled := frmPrincipal.A061505.Enabled;
  Panel1.Enabled := frmPrincipal.A061506.Enabled;
end;

procedure TfrmVisaoOrcamento.ValidaoTcnica1Click(Sender: TObject);
begin
  inherited;
  CarregaRelatorio('Validação Técnica',['IDMOV'],[dmPedido.cdsPedidoIDMOV.AsString]);
end;

procedure TfrmVisaoOrcamento.VisualizarTotalSelecionadosCtrlN1Click(
  Sender: TObject);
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

  frmTotalPedidoSelecionado := TfrmTotalPedidoSelecionado.Create(cxGrid1DBTableView1.Controller.SelectedRowCount - 1, total);
  frmTotalPedidoSelecionado.ShowModal;
end;

procedure TfrmVisaoOrcamento.PedidoCompletoCAcessrios1Click(Sender: TObject);
var
   i: integer;
   cID: String;
   frxReport :TFrxReport;
begin
  inherited;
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
      frxReport.Export(frxPDFExport1);

      FileListBox1.Items.Add(cID +'.PDF');
      FileListBox1.SelectAll;

      EnviarEmail;
   end;
end;

procedure TfrmVisaoOrcamento.EnviarEmail;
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

function TfrmVisaoOrcamento.GetFileListDataObject(const Directory: string;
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

procedure TfrmVisaoOrcamento.PedidoCompleto1Click(Sender: TObject);
var i: integer;
    cID: String;
    frxReport :TFrxReport;
begin
  inherited;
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
     frxReport.Export(frxPDFExport1);

     FileListBox1.Items.Add(cID +'.PDF');
     FileListBox1.SelectAll;

     EnviarEmail;
  end;
end;

function TfrmVisaoOrcamento.isOrcamentista: Boolean;
begin
  Result := SQLExecuteRetornoString('SELECT COALESCE(ORCAMENTISTA, 0) ORCAMENTISTA FROM CRMUSUARIO WHERE CODUSUARIO = ' + QuotedStr(fGetUsuario), 'ORCAMENTISTA') = '1';
end;

procedure TfrmVisaoOrcamento.JvXPButton2Click(Sender: TObject);
begin
  SalvarGrid(cxGridDBTableView1,self.Name);
end;

procedure TfrmVisaoOrcamento.JvXPButton3Click(Sender: TObject);
begin

  CarregarGrid(cxGridDBTableView1,self.Name);

end;

procedure TfrmVisaoOrcamento.JvXPButton4Click(Sender: TObject);
begin

  CarregarGrid(cxGridDBTableView1,self.Name);


end;

procedure TfrmVisaoOrcamento.JvXPButton5Click(Sender: TObject);
begin
  Application.CreateForm(TfrmColunasGrid, frmColunasGrid);
  frmColunasGrid.grid := cxGridDBTableView1;
  frmColunasGrid.ShowModal;
end;

end.

