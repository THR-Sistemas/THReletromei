unit untCadRepoEstoqueFicha;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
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
  cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxGridCustomView, cxGrid, Vcl.DBCtrls, JvExMask, JvToolEdit, JvDBControls,
  JvExStdCtrls, JvCombobox, JvDBCombobox, Vcl.Mask, JvEdit, JvValidateEdit,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxDropDownEdit, cxContainer,
  cxTextEdit, cxMaskEdit, cxSpinEdit, cxTimeEdit, cxDBEdit, Data.SqlExpr;

type
  TfrmCadRepoEstoqueFicha = class(TfrmBaseCad)
    PageControl2: TPageControl;
    TabSheet1: TTabSheet;
    Label3: TLabel;
    dbIdentificador: TDBEdit;
    Label4: TLabel;
    dbDataEmissao: TJvDBDateEdit;
    GroupBox1: TGroupBox;
    Label23: TLabel;
    DBText1: TDBText;
    Label26: TLabel;
    DBText2: TDBText;
    Label27: TLabel;
    DBText3: TDBText;
    Label28: TLabel;
    DBText4: TDBText;
    Panel3: TPanel;
    pSpBotoes: TPanel;
    btEditarItem: TJvXPButton;
    btExcluirItem: TJvXPButton;
    btInserirItem: TJvXPButton;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1DBTableView1FICHA: TcxGridDBColumn;
    cxGrid1DBTableView1QTDE: TcxGridDBColumn;
    cxGrid1DBTableView1DESENHO: TcxGridDBColumn;
    pnlNovoItem: TJvCaptionPanel;
    Panel5: TPanel;
    btnSalvar: TJvXPButton;
    JvXPButton5: TJvXPButton;
    Panel4: TPanel;
    Label5: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    lblQtde: TLabel;
    dbFicha_Idfichatecnica: TDBEdit;
    dbAcabamento: TDBEdit;
    dbDesenho: TDBEdit;
    DBEdit1: TDBEdit;
    dbficha_Descricao: TDBEdit;
    DBEdit2: TDBEdit;
    Label6: TLabel;
    Label9: TLabel;
    DBEdit3: TDBEdit;
    cxGrid1DBTableView1ACABAMENTO: TcxGridDBColumn;
    cxGrid1DBTableView1ESTOQUEMINIMO: TcxGridDBColumn;
    cxGrid1DBTableView1ESTOQUE: TcxGridDBColumn;
    TabHoraMaquina: TTabSheet;
    cxGrid7: TcxGrid;
    cxGrid7DBTableView1: TcxGridDBTableView;
    cxGrid7DBTableView1MAQUINA: TcxGridDBColumn;
    cxGrid7DBTableView1HORA: TcxGridDBColumn;
    cxGrid7DBTableView1STATUS: TcxGridDBColumn;
    cxGrid7Level1: TcxGridLevel;
    pnlEditaMaquina: TPanel;
    Label58: TLabel;
    lblhora: TLabel;
    db_maquina: TDBComboBox;
    db_HoraMaquina: TcxDBTimeEdit;
    btSalvaMaquina: TJvXPButton;
    btCancelaMaquina: TJvXPButton;
    pnlIncluiMaquina: TPanel;
    btnovamaquina: TJvXPButton;
    btexcluirmaquina: TJvXPButton;
    dbficha_Desenho: TDBEdit;
    dbFicha2_Idfichatecnica: TDBEdit;
    Label10: TLabel;
    cxGrid2: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridDBColumn1: TcxGridDBColumn;
    cxGridDBColumn2: TcxGridDBColumn;
    cxGridDBColumn3: TcxGridDBColumn;
    cxGridDBColumn4: TcxGridDBColumn;
    cxGridDBColumn5: TcxGridDBColumn;
    cxGridDBColumn6: TcxGridDBColumn;
    cxGridLevel1: TcxGridLevel;
    Label11: TLabel;
    Label12: TLabel;
    cbstatuseng: TJvDBComboBox;
    cxGrid1DBTableView1Column1: TcxGridDBColumn;
    cxGridDBTableView1Column1: TcxGridDBColumn;
    cxGrid1DBTableView1Column2: TcxGridDBColumn;
    cxGridDBTableView1Column2: TcxGridDBColumn;
    pnlNovoItemLote: TJvCaptionPanel;
    Panel6: TPanel;
    JvXPButton1: TJvXPButton;
    JvXPButton2: TJvXPButton;
    Panel7: TPanel;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    Label17: TLabel;
    Label18: TLabel;
    DBEdit4: TDBEdit;
    DBEdit5: TDBEdit;
    DBEdit6: TDBEdit;
    DBEdit7: TDBEdit;
    DBEdit8: TDBEdit;
    DBEdit9: TDBEdit;
    DBEdit10: TDBEdit;
    DBEdit11: TDBEdit;
    DBEdit12: TDBEdit;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure dbFicha_IdfichatecnicaExit(Sender: TObject);
    procedure btInserirItemClick(Sender: TObject);
    procedure btEditarItemClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnSalvarClick(Sender: TObject);
    procedure cxGrid1DBTableView1DblClick(Sender: TObject);
    procedure btExcluirItemClick(Sender: TObject);
    procedure btnovamaquinaClick(Sender: TObject);
    procedure btexcluirmaquinaClick(Sender: TObject);
    procedure btSalvaMaquinaClick(Sender: TObject);
    procedure btCancelaMaquinaClick(Sender: TObject);
    procedure TabHoraMaquinaShow(Sender: TObject);
    procedure dbFicha2_IdfichatecnicaExit(Sender: TObject);
    procedure cbstatusengChange(Sender: TObject);
    procedure cxGridDBTableView1DblClick(Sender: TObject);
    procedure JvXPButton2Click(Sender: TObject);
    procedure JvXPButton1Click(Sender: TObject);
  private
    { Private declarations }
    StatusAntigo: String;
  public
    chv: integer;
    procedure pSetaDireitos; override;
    procedure pNovo; override;
    procedure pEditar; override;
    procedure pExcluir; override;
    procedure pRefresh; override;
    function fValidaCampos: boolean; override;
    function pGravar: boolean; override;
    procedure pCancelar; override;
    procedure pEditaMaquina(bEdicao:Boolean);
     function fValidaCamposMaquinas: boolean;
   procedure RetornaEstoqueFicha(idficha,qtde:Integer);

  end;

var
  frmCadRepoEstoqueFicha: TfrmCadRepoEstoqueFicha;

implementation

uses
  udmPedido,untFuncoes, untPrincipal,untVisaoPedido;

{$R *.dfm}

{ TfrmRepoEstoqueFicha }

procedure TfrmCadRepoEstoqueFicha.btCancelaMaquinaClick(Sender: TObject);
begin
  inherited;
  if dmPedido.cdsMaquinas.State in [dsInsert,dsEdit] then
    dmPedido.cdsMaquinas.Cancel;

  pEditaMaquina(False);
end;

procedure TfrmCadRepoEstoqueFicha.btEditarItemClick(Sender: TObject);
begin
  inherited;
   AlinharPanel(frmCadRepoEstoqueFicha,pnlNovoItem,True);
   pnlNovoItem.Visible := True;
end;

procedure TfrmCadRepoEstoqueFicha.btExcluirItemClick(Sender: TObject);
var
  qtde,idficha :Integer;
begin
  inherited;
  if not dmPedido.cdsItemFicha.IsEmpty then
  begin
    if Application.MessageBox('Confirma a exclusão deste item ?','CRM',MB_YESNO + MB_ICONQUESTION) = IDYES then
    begin
      qtde := dmPedido.cdsItemFichaQTDE.AsInteger;
      idficha := dmPedido.cdsItemFichaIDFICHATECNICA.AsInteger;
      dmPedido.cdsItemFicha.Delete;
      dmPedido.cdsItemFicha.ApplyUpdates(0);
      dmPedido.AtualizaEstoqueFichaItem(idficha,qtde);
    end;
  end;
end;

procedure TfrmCadRepoEstoqueFicha.btexcluirmaquinaClick(Sender: TObject);
begin
  inherited;
  if not (dmPedido.cdsMaquinas.IsEmpty) and
         (Application.MessageBox('Deseja excluir este registro ?','CRM',mb_yesno + mb_iconquestion) = idyes) then
  begin
    dmPedido.cdsMaquinas.Delete;
    dmPedido.cdsMaquinas.ApplyUpdates(0);
  end;
end;

procedure TfrmCadRepoEstoqueFicha.btInserirItemClick(Sender: TObject);
begin
  inherited;
   if dmPedido.cdsPedido.State <> dsBrowse then
    if fValidaCampos then
    begin
      dmPedido.cdsPedidoSTATUS.AsString := 'Reposição de Estoque';
      btnConfirmarClick(Nil)
    end
    else
      Exit;

   dmPedido.cdsItemFicha.Append;
   AlinharPanel(frmCadRepoEstoqueFicha,pnlNovoItem,True);
   pnlNovoItem.Visible := True;
end;

procedure TfrmCadRepoEstoqueFicha.btnCancelarClick(Sender: TObject);
begin
//  inherited;

  with dmPedido do
  begin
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
  end;

  dmPedido.cdsItemPedido.Cancel;

  pnlNovoItem.Visible := False;
end;

procedure TfrmCadRepoEstoqueFicha.btnovamaquinaClick(Sender: TObject);
begin
  inherited;
   if dmPedido.cdsMaquinas.State in [dsInsert,dsEdit] then
    dmPedido.cdsMaquinas.Cancel;

  dmPedido.cdsMaquinas.Append;
  pEditaMaquina(True);
end;

procedure TfrmCadRepoEstoqueFicha.btnSalvarClick(Sender: TObject);
begin
  inherited;
  With dmPedido do
  begin
    if (cdsItemFichaQTDE.AsInteger < cdsItemFichaESTOQUEMINIMO.AsInteger)  then
    begin
      Application.MessageBox('A quantidade informada deve ser maior que o estoque mínimo.','CRM',mb_ok + MB_ICONWARNING);
      Exit;
    end;

    if cdsItemFicha.State in [dsInsert,dsEdit] then
    cdsItemFicha.Post;

    pnlNovoItem.Visible :=False;
  end;
end;

procedure TfrmCadRepoEstoqueFicha.btSalvaMaquinaClick(Sender: TObject);
begin
  inherited;
  if fValidaCamposMaquinas then
  begin
    if dmPedido.cdsMaquinas.State in [dsInsert,dsEdit] then
    begin
      dmPedido.cdsMaquinas.Post;

    end;
    pEditaMaquina(False);
  end;
end;

procedure TfrmCadRepoEstoqueFicha.cbstatusengChange(Sender: TObject);
begin
  With dmPedido do
  begin
    if cbstatuseng.Text = 'Concluído' then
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
      if cdsItemFichaLote.Locate('IDFICHATECNICA', cdsItemFichaIDFICHATECNICA.AsInteger, [loCaseInsensitive, loPartialKey]) then
        cdsItemFichaLote.Delete;

      cdsItemFicha.Next;
    end;

    cdsItemFicha.First;
    cdsItemFichaLote.First;
  end;
end;

procedure TfrmCadRepoEstoqueFicha.cxGrid1DBTableView1DblClick(Sender: TObject);
begin
  inherited;
  btEditarItemClick(nil);
end;

procedure TfrmCadRepoEstoqueFicha.cxGridDBTableView1DblClick(Sender: TObject);
begin
   AlinharPanel(frmCadRepoEstoqueFicha,pnlNovoItemLote,True);
   dmPedido.cdsItemFichaLote.Edit;
   pnlNovoItemLote.Visible := True;
end;

procedure TfrmCadRepoEstoqueFicha.dbFicha2_IdfichatecnicaExit(Sender: TObject);
begin
  inherited;
  if TDBEdit(Sender).Modified then
    with dmPedido do
//      Pesquisa(cdsItemFicha, 'CRMFICHATECNICA', 'IDFICHATECNICA', ['IDFICHATECNICA','FICHA','ACABAMENTO','DESENHO','ESTOQUEMINIMO','ESTOQUE'],['IDFICHATECNICA','DESCRICAO','ACABAMENTO','DESENHO','ESTOQUEMINIMO','ESTOQUE'],['Código','Descrição','Acabamento','Desenho','Estoque Mínimo','Estoque'],'AND ESTOQUEROTATIVO = ''S'' ',Sender, false, true);
      Pesquisa(cdsItemFicha, 'CRMFICHATECNICA', 'IDFICHATECNICA', ['IDFICHATECNICA','DESENHO','ACABAMENTO','FICHA','ESTOQUEMINIMO','ESTOQUE'],['IDFICHATECNICA','DESENHO','ACABAMENTO','DESCRICAO','ESTOQUEMINIMO','ESTOQUE'],['Código','Desenho','Acabamento','Descrição','Estoque Mínimo','Estoque'],' ',Sender, false, true);

  dbFicha2_Idfichatecnica.Modified := false;
  dbficha_Desenho.Modified := false;
end;

procedure TfrmCadRepoEstoqueFicha.dbFicha_IdfichatecnicaExit(Sender: TObject);
begin
  inherited;
  if TDBEdit(Sender).Modified then
    with dmPedido do
//      Pesquisa(cdsItemFicha, 'CRMFICHATECNICA', 'IDFICHATECNICA', ['IDFICHATECNICA','FICHA','ACABAMENTO','DESENHO','ESTOQUEMINIMO','ESTOQUE'],['IDFICHATECNICA','DESCRICAO','ACABAMENTO','DESENHO','ESTOQUEMINIMO','ESTOQUE'],['Código','Descrição','Acabamento','Desenho','Estoque Mínimo','Estoque'],'AND ESTOQUEROTATIVO = ''S'' ',Sender, false, true);
      Pesquisa(cdsItemFicha, 'CRMFICHATECNICA', 'IDFICHATECNICA', ['IDFICHATECNICA','FICHA','ACABAMENTO','DESENHO','ESTOQUEMINIMO','ESTOQUE'],['IDFICHATECNICA','DESCRICAO','ACABAMENTO','DESENHO','ESTOQUEMINIMO','ESTOQUE'],['Código','Descrição','Acabamento','Desenho','Estoque Mínimo','Estoque'],' ',Sender, false, true);

  dbFicha_Idfichatecnica.Modified := false;
  dbficha_Descricao.Modified := false;
end;

procedure TfrmCadRepoEstoqueFicha.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  if frmCadRepoEstoqueFicha <> nil then
    frmCadRepoEstoqueFicha := nil;

  frmVisaoPedido.pRefresh;
end;

procedure TfrmCadRepoEstoqueFicha.FormCreate(Sender: TObject);
begin
  inherited;
   chv := -1;
  if dmPedido = nil then
    Application.CreateForm(TdmPedido, dmPedido);
  cdsPad := dmPedido.cdsPedido;
end;

procedure TfrmCadRepoEstoqueFicha.FormShow(Sender: TObject);
begin
  inherited;

  StatusAntigo := cbstatuseng.Text;

  With dmPedido do
  begin
    if cbstatuseng.Text = 'Concluído' then
    begin
      cbstatuseng.Enabled := False;
      sqlItemFicha.CommandText := dmPedido.sqlReposicao;
      sqlItemFichaLote.CommandText := dmPedido.sqlReposicaoLote;
    end
    else
    begin
      cbstatuseng.Enabled := True;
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


   //***************************************************************************
   //***************************************************************************
   //***************************************************************************
   //***************************************************************************
   //***************************************************************************
   //***************************************************************************
    cdsItemFicha.First;
    cdsItemFichaLote.First;

    if SQLExecuteRetornoString('SELECT IDFICHATECNICA FROM CRMITEMFICHAMOVIMENTO WHERE COALESCE(FLAG, '''') = ''L'' AND IDMOV = ' + IntToStr(cdsItemFichaIDMOV.AsInteger), 'IDFICHATECNICA') = '' then
    begin
      while not cdsItemFichaLote.Eof do
      begin
        if SQLExecuteRetornoString('SELECT IDFICHATECNICA FROM CRMITEMFICHAMOVIMENTO WHERE COALESCE(FLAG, '''') = ''L'' AND IDFICHATECNICA = ' + IntToStr(cdsItemFichaLote.FieldByName('IDFICHATECNICA').AsInteger) + ' AND IDMOV = ' + IntToStr(cdsItemFichaIDMOV.AsInteger), 'IDFICHATECNICA') = '' then
          SQLExecute(' INSERT INTO CRMITEMFICHAMOVIMENTO(CODCOLIGADA, IDITEM, IDFICHATECNICA, IDMOV, QTDE, QTDEBAIXADA, ESTOQUEANTERIOR, FLAG) ' +
                     '  VALUES (' + IntToStr(cdsItemFichaLote.FieldByName('CODCOLIGADA').AsInteger) + ', ' +
                                    IntToStr(GeraCodigo('IDITEM','C')) + ' , ' +
                                    IntToStr(cdsItemFichaLote.FieldByName('IDFICHATECNICA').AsInteger) + ' , ' +
                                    IntToStr(cdsItemFichaIDMOV.AsInteger) + ' , ' +
                                    IntToStr(cdsItemFichaLote.FieldByName('ESTOQUEMINIMO').AsInteger) + ' , ' +
                                    IntToStr(cdsItemFichaLote.FieldByName('ESTOQUEMINIMO').AsInteger) + ' , ' +
                                    IntToStr(cdsItemFichaLote.FieldByName('ESTOQUE').AsInteger) + ' , ' +
                                    ' ''L'') ');
        cdsItemFichaLote.Next;
      end;
    end;

    cdsItemFichaLote.Close;
    sqlItemFichaLote.ParamByName('CODCOLIGADA').AsInteger := cdsPedido.FieldByName('CODCOLIGADA').AsInteger;
    sqlItemFichaLote.ParamByName('IDMOV').AsInteger := cdsPedido.FieldByName('IDMOV').AsInteger;
    cdsItemFichaLote.Open;

   //***************************************************************************
   //***************************************************************************
   //***************************************************************************
   //***************************************************************************
   //***************************************************************************

    cdsItemFicha.First;
    cdsItemFichaLote.First;

    while not cdsItemFicha.Eof do
    begin
      if cdsItemFichaLote.Locate('IDFICHATECNICA', cdsItemFichaIDFICHATECNICA.AsInteger, [loCaseInsensitive, loPartialKey]) then
        cdsItemFichaLote.Delete;

      cdsItemFicha.Next;
    end;

    cdsItemFicha.First;
    cdsItemFichaLote.First;
  end;

  pRegistros;
end;

function TfrmCadRepoEstoqueFicha.fValidaCampos: boolean;
var
  Erro: string;
begin
  result := true;
  Erro := '';

  if dbDataEmissao.Text = '' then
    Erro := Erro + 'Data Emissão' + #13;

  if Trim(Erro) <> '' then
  begin
    Application.MessageBox(PChar('Atenção, campos obrigatórios:' + #13 + #13 + Erro), 'CRMi', MB_ICONWARNING);
    result := False;
  end;
end;

function TfrmCadRepoEstoqueFicha.fValidaCamposMaquinas: boolean;
var
  erro: string;
begin
  result := true;
  erro := '';

 // if Trim(dbe_CODIGOAUXILIAR.Text) = '' then
 //   erro := erro + 'Produto' + #13;

  if Trim(db_maquina.Text) = '' then
    erro := erro + 'Máquina' + #13;

  if not (db_HoraMaquina.Time > 0)  then
    erro := erro + 'Hora' + #13;

  if Trim(Erro) <> '' then
  begin
    Application.MessageBox(PChar('Atenção, campo obrigatório:' + #13 + #13 + Erro), 'CRMi', MB_ICONWARNING);
    result := False;
  end;
end;


procedure TfrmCadRepoEstoqueFicha.JvXPButton1Click(Sender: TObject);
begin
  inherited;

  With dmPedido do
  begin
    if (cdsItemFichaLote.FieldByName('QTDE').AsInteger < cdsItemFichaLote.FieldByName('ESTOQUEMINIMO').AsInteger)  then
    begin
      Application.MessageBox('A quantidade informada deve ser maior que o estoque mínimo.','CRM',mb_ok + MB_ICONWARNING);
      Exit;
    end;

    if cdsItemFichaLote.State in [dsInsert,dsEdit] then
    begin
      SQLExecute(' UPDATE CRMITEMFICHAMOVIMENTO SET QTDE =  '  + InttoStr(cdsItemFichaLote.FieldByName('QTDE').AsInteger) +
                 ' WHERE IDFICHATECNICA = ' + IntToStr(cdsItemFichaLote.FieldByName('IDFICHATECNICA').AsInteger) +
                 ' AND IDMOV = ' + IntToStr(cdsItemFichaLote.FieldByName('IDMOV').AsInteger)

                 );
//      cdsItemFichaLote.Post;

    end;

    pnlNovoItemLote.Visible :=False;
  end;
end;

procedure TfrmCadRepoEstoqueFicha.JvXPButton2Click(Sender: TObject);
begin
//  inherited;

  with dmPedido do
  begin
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
  end;

  dmPedido.cdsItemPedido.Cancel;

  pnlNovoItemLote.Visible := False;
end;

procedure TfrmCadRepoEstoqueFicha.pCancelar;
begin
  inherited;
  with dmPedido.cdsPedido do
    if (State in [dsInsert, dsEdit]) then
    begin
      Cancel;
      RevertRecord;
    end;
end;

procedure TfrmCadRepoEstoqueFicha.pEditaMaquina(bEdicao: Boolean);
begin
  pnlEditaMaquina.Visible := bEdicao;
  pnlIncluiMaquina.Visible := not bEdicao;
end;

procedure TfrmCadRepoEstoqueFicha.pEditar;
begin
  with dmPedido.cdsPedido do
    if (FieldByName('IDMOV').AsInteger > 0) then
      Edit;
end;

procedure TfrmCadRepoEstoqueFicha.pExcluir;
var
  txt :String;
begin
  inherited;
       with dmPedido do
  begin
    Try
      if cdsPedidoINTEGRADO.AsString = 'S' then
      begin
        Application.MessageBox('Pedido Integrado! Não pode excluído!','CRMi', MB_ICONWARNING);
        Abort;
      end;

     txt := ' DELETE FROM CRMITEMFICHAMOVIMENTO ' +
             '  WHERE ((CODCOLIGADA = ' + inttostr(fGetColigada)+') OR (CODCOLIGADA = 0)) '+
             '    AND IDMOV = ' + IntToStr(cdsPedidoIDMOV.AsInteger);
      pExec(txt);

      txt := ' DELETE FROM CRMMOVIMENTO ' +
             '  WHERE ((CODCOLIGADA = ' + inttostr(fGetColigada)+') OR (CODCOLIGADA = 0)) '+
             '    AND IDMOV = ' + IntToStr(cdsPedidoIDMOV.AsInteger);
      pExec(txt);



      btnAtualizarClick(Nil);
    Except
    End;
  end;
end;

function TfrmCadRepoEstoqueFicha.pGravar: boolean;
var
  bGeraLog:Boolean;
  idmov :Integer;
  statuseng :String;
  qAux : TSQLQuery;

begin
  result := false;
  bGeraLog := false;
  idmov := dmPedido.cdsPedidoIDMOV.AsInteger;

  with dmPedido do
  begin
    cdsPedido.Post;
    if (cdsPedido.ApplyUpdates(0) > 0) then
      raise Exception.Create('Erro ao incluir registro');

    result := true;

    //********************************************************************************


    if (cbstatuseng.Text <> StatusAntigo) and (cbstatuseng.Text = 'Concluído') then
    begin
{      CriaQuery(qAux);

      qAux.Close;
      qAux.SQL.Text := ' SELECT IDITEM,QTDE,F.ESTOQUEMINIMO,I.IDFICHATECNICA,F.PONTOPEDIDO,F.ESTOQUE FROM CRMITEMFICHAMOVIMENTO (nolock) I ' +
                       ' INNER JOIN CRMFICHATECNICA F ON F.IDFICHATECNICA = I.IDFICHATECNICA  ' +
                       ' WHERE IDMOV = ' +  dmPedido.cdsPedidoIDMOV.AsString +  ' AND F.ESTOQUEMANUAL <> ''S'' ';
      qAux.Open;


      while not qAux.Eof do
      begin
        if ((qAux.FieldByName('ESTOQUE').AsInteger - qAux.FieldByName('QTDE').AsInteger) <= qAux.FieldByName('PONTOPEDIDO').AsInteger) then
        begin
          RetornaEstoqueFicha(qAux.FieldByName('IDFICHATECNICA').AsInteger,qAux.FieldByName('ESTOQUEMINIMO').AsInteger + qAux.FieldByName('QTDE').AsInteger);
        end;

        qAux.Next;
      end;

      FreeAndNil(qAux); }

      cbstatuseng.Enabled := False;

      cdsItemFicha.DisableControls;
      cdsItemFichaLote.DisableControls;
      cdsItemFicha.First;
      cdsItemFichaLote.First;

      while not cdsItemFicha.Eof do
      begin
//        if ((cdsItemFichaESTOQUE.AsInteger - cdsItemFichaQTDE.AsInteger) <= cdsItemFichaPONTOPEDIDO.AsInteger) then
        begin
          RetornaEstoqueFicha(cdsItemFichaIDFICHATECNICA.AsInteger,{cdsItemFichaESTOQUEMINIMO.AsInteger + }cdsItemFichaQTDE.AsInteger);
        end;

        cdsItemFicha.Next;
      end;


      while not cdsItemFichaLote.Eof do
      begin
//        if ((cdsItemFichaLote.FieldByName('ESTOQUE').AsInteger - cdsItemFichaLote.FieldByName('QTDE').AsInteger) <= cdsItemFichaLote.FieldByName('PONTOPEDIDO').AsInteger) then
        begin
          RetornaEstoqueFicha(cdsItemFichaLote.FieldByName('IDFICHATECNICA').AsInteger, {cdsItemFichaLote.FieldByName('ESTOQUEMINIMO').AsInteger + }cdsItemFichaLote.FieldByName('QTDE').AsInteger);
        end;

        cdsItemFichaLote.Next;
      end;

      cdsItemFicha.First;
      cdsItemFichaLote.First;
      cdsItemFicha.EnableControls;
      cdsItemFichaLote.EnableControls;
    end;

    //********************************************************************************
  end;
end;

procedure TfrmCadRepoEstoqueFicha.pNovo;
begin
  inherited;
  with dmPedido.cdsPedido do
  if (State in [dsBrowse]) then
     Append
  else if (State in [dsInsert, dsEdit]) then
    raise Exception.Create('Erro salve o registro antes')
  else // if State in [dsInactive] then
    raise Exception.Create('Erro ao criar registro');
end;

procedure TfrmCadRepoEstoqueFicha.pRefresh;
var
  seq: integer;
begin
  inherited;

  with dmPedido.cdsPedido do
  begin
    if chv = -1 then
    begin
      chv := FieldByName('IDMOV').AsInteger;
      Close;
      Open;
      Locate('IDMOV', chv, []);
    end
    else
    begin
      Close;
      dmPedido.sqlPedido.CommandText := ' SELECT * FROM ( ' + dmPedido.sqlPadrao +  ' ) X ' + ' WHERE IDMOV = ' + IntToStr(chv) ;
      Open;
    end;
  end;

  With dmPedido do
  begin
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
      if cdsItemFichaLote.Locate('IDFICHATECNICA', cdsItemFichaIDFICHATECNICA.AsInteger, [loCaseInsensitive, loPartialKey]) then
        cdsItemFichaLote.Delete;

      cdsItemFicha.Next;
    end;

    cdsItemFicha.First;
    cdsItemFichaLote.First;

  end;
end;


procedure TfrmCadRepoEstoqueFicha.pSetaDireitos;
begin
  inherited;
  btnAdicionar.Enabled := frmPrincipal.A060401.Enabled;
  btnConfirmar.Enabled := frmPrincipal.A060402.Enabled;
  btnEditar.Enabled := frmPrincipal.A060403.Enabled;
  dmPedido.dtsPedido.AutoEdit := frmPrincipal.A060403.Enabled;
  btnExcluir.Enabled := frmPrincipal.A060404.Enabled;
  btnAtualizar.Enabled := frmPrincipal.A060405.Enabled;
end;

procedure TfrmCadRepoEstoqueFicha.RetornaEstoqueFicha(idficha, qtde: Integer);
var
  sSQL :String;
  qAux, qEstoque :TSQLQuery;
begin
  CriaQuery(qAux);
  sSQL := ' UPDATE CRMFICHATECNICA SET ESTOQUE = ESTOQUE + :QTDE '  +
          ' WHERE IDFICHATECNICA = :IDFICHA ';

  qAux.SQL.Text := sSQL;
  qAux.ParamByName('QTDE').AsInteger := qtde;
  qAux.ParamByName('IDFICHA').AsInteger := idficha;
  qAux.ExecSQL();

  CriaQuery(qEstoque);
  qEstoque.Close;
  qEstoque.SQL.Clear;
  qEstoque.SQL.Text := ' SELECT ESTOQUE FROM CRMFICHATECNICA (NOLOCK) ' +
                    ' WHERE IDFICHATECNICA = ' + IntToStr(idficha);
  qEstoque.Open;

  if qEstoque.FieldByName('ESTOQUE').AsFloat <= 0 then
    SQLExecute(' UPDATE CRMFICHATECNICA SET ESTOQUEMANUAL = ''N'' '  +
               ' WHERE IDFICHATECNICA = ' + IntToStr(idficha));

  FreeAndNil(qEstoque);

  FreeAndNil(qAux);
end;

procedure TfrmCadRepoEstoqueFicha.TabHoraMaquinaShow(Sender: TObject);
begin
  inherited;
  With dmPedido do
  begin
    cdsMaquinas.Close;
    sqlMaquinas.Params.ParamByName('IDMOV').AsInteger := cdsPedidoIDMOV.AsInteger;
    sqlMaquinas.Params.ParamByName('CODCOLIGADA').AsInteger := cdsPedido.FieldByName('CODCOLIGADA').AsInteger;
    cdsMaquinas.Open;

    cdsChapas.Close;
    sqlChapas.Params.ParamByName('IDMOV').AsInteger := cdsPedidoIDMOV.AsInteger;
    sqlChapas.Params.ParamByName('CODCOLIGADA').AsInteger := cdsPedido.FieldByName('CODCOLIGADA').AsInteger;
    cdsChapas.Open;
  end;
end;

end.

