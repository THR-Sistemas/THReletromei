unit untEditaSolCompra;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, untBaseConfirmacao, cxGraphics,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles, dxSkinsCore,
  dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinXmas2008Blue, dxSkinscxPCPainter, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData, Vcl.StdCtrls,
  Vcl.DBCtrls, Vcl.Mask, JvExMask, JvToolEdit, JvDBControls, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxGridCustomView, cxGrid, dxGDIPlusClasses, JvExControls, JvXPCore,
  JvXPButtons, Vcl.ComCtrls, Vcl.ExtCtrls, cxContainer, cxTextEdit, cxMemo,
  cxDBEdit;

type
  TfrmEditaSolCompra = class(TfrmBaseConfirmacao)
    Panel1: TPanel;
    Panel10: TPanel;
    btNovoItem: TJvXPButton;
    btExcluiItem: TJvXPButton;
    cxGrid5: TcxGrid;
    cxGridDBTableView4: TcxGridDBTableView;
    cxGridDBTableView4NSEQITMMOV: TcxGridDBColumn;
    cxGridDBTableView4CODIGOPRD: TcxGridDBColumn;
    cxGridDBTableView4NOMEFANTASIA: TcxGridDBColumn;
    cxGridDBTableView4CODUND: TcxGridDBColumn;
    cxGridDBTableView4QUANTIDADE: TcxGridDBColumn;
    cxGridDBTableView4PRECOUNITARIO: TcxGridDBColumn;
    cxGridDBTableView4VALORTOTALITEM: TcxGridDBColumn;
    cxGridDBTableView4CODIGOAUXILIAR: TcxGridDBColumn;
    cxGridDBTableView4DATAENTREGA: TcxGridDBColumn;
    cxGridLevel4: TcxGridLevel;
    pnlEdicao: TPanel;
    Label47: TLabel;
    Label48: TLabel;
    Label49: TLabel;
    Label50: TLabel;
    Label51: TLabel;
    Label52: TLabel;
    Label61: TLabel;
    Label62: TLabel;
    JvDBDateEdit2: TJvDBDateEdit;
    dbQuantidade: TDBEdit;
    db_PRECO1: TDBEdit;
    dbVlTotal: TDBEdit;
    dbe_CODIGOAUXILIAR: TDBEdit;
    dbe_NOMEFANTASIA: TDBEdit;
    dbe_CODUNDCONTROLE: TDBEdit;
    btSalvarItem: TJvXPButton;
    btCancelarItem: TJvXPButton;
    DBE_CODIGOPRD: TDBEdit;
    cxGridDBTableView4QUANTIDADEORIGINAL: TcxGridDBColumn;
    cxDBMemo1: TcxDBMemo;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure cxGridDBTableView4DblClick(Sender: TObject);
    procedure btSalvarItemClick(Sender: TObject);
    procedure btCancelarItemClick(Sender: TObject);
    function fValidaCamposSolCompra: boolean;
    procedure AtualizaSolicitacao(idmov:Integer);
    procedure btNovoItemClick(Sender: TObject);
    procedure btExcluiItemClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure dbe_CODIGOAUXILIARExit(Sender: TObject);
    procedure dbQuantidadeExit(Sender: TObject);
  private
    { Private declarations }
  public
    Function fAcaoOk:boolean; override;
    Function fAcaoCancelar:boolean; override;
    procedure CalculaTotalItmSolCompra;
  end;

var
  frmEditaSolCompra: TfrmEditaSolCompra;
    Hist: String;

implementation

{$R *.dfm}

uses udmPedido,untFuncoes;

{ TfrmEditaSolCompra }

procedure TfrmEditaSolCompra.AtualizaSolicitacao(idmov: Integer);
var
  valorbruto :Double;
  sValorBruto :String;
  txt :String;
begin
  valorBruto := dmPedido.cdsSolCompraTOTALGERAL.Value;
  sValorBruto := StringReplace(StringReplace(FloatToStr(valorbruto), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]);

  txt := ' UPDATE TMOV SET VALORBRUTO = ' + sValorBruto + ',' +
         ' VALORLIQUIDO = ' + sValorBruto + ',' +
         ' VALOROUTROS = ' + sValorBruto + ',' +
         ' VALORBRUTOINTERNO = ' + sValorBruto + ', ' +


         ' RECMODIFIEDON = ' + QuotedStr(FormatDateTime('YYYY-MM-DD HH:NN:SS', Now)) + ', '  +
         ' RECMODIFIEDBY = ' + QuotedStr(fGetUsuario) +

         ' WHERE IDMOV = ' + IntToStr(idmov) +
         ' AND CODCOLIGADA = ' + IntToStr(fGetColigada);

  pExec(txt);

{  txt := ' UPDATE TITMMOVHISTORICO SET HISTORICOLONGO = ' + QuotedStr(Hist)  +
         ' WHERE IDMOV = ' + IntToStr(idmov) +
         ' AND CODCOLIGADA = ' + IntToStr(fGetColigada) +
         ' AND NSEQITMMOV = ' + dmPedido.cdsSolCompraNSEQITMMOV.AsString;

  pExec(txt);  }

  txt := ' DELETE TITMMOVHISTORICO ' +
         ' WHERE IDMOV = ' + IntToStr(idmov) +
         ' AND CODCOLIGADA = ' + IntToStr(fGetColigada) +
         ' AND NSEQITMMOV = ' + dmPedido.cdsSolCompraNSEQITMMOV.AsString;

  pExec(txt);

  txt := ' UPDATE CRMMOVSOLICITACAO SET ' +
         ' DATAALTERACAO = ' + QuotedStr(FormatDateTime('MM/DD/YYYY HH:NN:SS', (now))) + ',' +
         ' USUARIOALTERACAO = ' + QuotedStr(fGetUsuario) +
         ' WHERE IDMOVSOL = ' + IntToStr(idMOV) +
         ' AND CODCOLIGADA = ' + IntToStr(fGetColigada);

  pExec(txt);


  txt := ' INSERT INTO TITMMOVHISTORICO(IDMOV, CODCOLIGADA, NSEQITMMOV, HISTORICOLONGO) VALUES (' + IntToStr(idmov) + ', ' + IntToStr(fGetColigada) + ', ' + dmPedido.cdsSolCompraNSEQITMMOV.AsString + ', ' + QuotedStr(Hist)  + ')' ;


  pExec(txt);

end;


procedure TfrmEditaSolCompra.btCancelarItemClick(Sender: TObject);
begin
  inherited;

  if dmPedido.cdsSolCompra.State in [dsEdit,dsInsert] then
    dmPedido.cdsSolCompra.Cancel;

  pnlEdicao.Visible := False;
end;

procedure TfrmEditaSolCompra.btExcluiItemClick(Sender: TObject);
var
  idmov :Integer;
  Status: String;
begin
  inherited;

  Status := SQLExecuteRetornoString('SELECT STATUS FROM TMOV WHERE CODCOLIGADA = ' + IntToStr(dmPedido.cdsSolCompraCODCOLIGADA.AsInteger) + ' AND IDMOV = ' + IntToStr(dmPedido.cdsSolCompraIDMOV.AsInteger), 'STATUS');

  if (Status = 'F') then
  begin
    Application.MessageBox('Movimento já Faturado/Recebido!','CRM',mb_ok + mb_iconerror);
    Abort;
  end
  else if (Status = 'C') then
  begin
    Application.MessageBox('Movimento já Cancelado!','CRM',mb_ok + mb_iconerror);
    Abort;
  end;

  if dmPedido.cdsSolCompra.State in [dsInsert,dsEdit] then
    dmPedido.cdsSolCompra.Cancel;

  idmov :=  dmPedido.cdsSolCompraIDMOV.AsInteger;

  if not (dmPedido.cdsSolCompra.IsEmpty) and
  (Application.MessageBox('Confirma a exclusão deste item da solicitação ?','CRM',MB_YESNO + MB_ICONQUESTION) = idyes) then
  begin
    dmPedido.cdsSolCompra.delete;

    if (dmPedido.cdsSolCompra.ApplyUpdates(0) = 0) then
      AtualizaSolicitacao(idmov);
  end;
end;


procedure TfrmEditaSolCompra.btNovoItemClick(Sender: TObject);
var Status: String;
begin
  inherited;

  Status := SQLExecuteRetornoString('SELECT STATUS FROM TMOV WHERE CODCOLIGADA = ' + IntToStr(dmPedido.cdsSolCompraCODCOLIGADA.AsInteger) + ' AND IDMOV = ' + IntToStr(dmPedido.cdsSolCompraIDMOV.AsInteger), 'STATUS');

  if (Status = 'F') then
  begin
    Application.MessageBox('Movimento já Faturado/Recebido!','CRM',mb_ok + mb_iconerror);
    Abort;
  end
  else if (Status = 'C') then
  begin
    Application.MessageBox('Movimento já Cancelado!','CRM',mb_ok + mb_iconerror);
    Abort;
  end;

  if dmPedido.cdsSolCompra.State in [dsInsert,dsEdit] then
    dmPedido.cdsSolCompra.Cancel;

  dmPedido.cdsSolCompra.Append;
  pnlEdicao.Visible := True;
end;

procedure TfrmEditaSolCompra.btSalvarItemClick(Sender: TObject);
var
  idmov :Integer;
  Status: String;
begin
  inherited;

  Status := SQLExecuteRetornoString('SELECT STATUS FROM TMOV WHERE CODCOLIGADA = ' + IntToStr(dmPedido.cdsSolCompraCODCOLIGADA.AsInteger) + ' AND IDMOV = ' + IntToStr(dmPedido.cdsSolCompraIDMOV.AsInteger), 'STATUS');

  if (Status = 'F') then
  begin
    Application.MessageBox('Movimento já Faturado/Recebido!','CRM',mb_ok + mb_iconerror);
    Abort;
  end
  else if (Status = 'C') then
  begin
    Application.MessageBox('Movimento já Cancelado!','CRM',mb_ok + mb_iconerror);
    Abort;
  end;

  if fValidaCamposSolCompra then
  begin
    idmov := dmPedido.cdsSolCompraIDMOV.AsInteger;

    if dmPedido.cdsSolCompra.State in [dsInsert,dsEdit] then
    begin
      dmPedido.cdsSolCompraQUANTIDADEORIGINAL.AsFloat := dmPedido.cdsSolCompraQUANTIDADE.AsFloat;
      dmPedido.cdsSolCompraQUANTIDADEARECEBER.AsFloat := dmPedido.cdsSolCompraQUANTIDADE.AsFloat;
      dmPedido.cdsSolCompra.Post;

      Hist := cxDBMemo1.Lines.Text;

      if (dmPedido.cdsSolCompra.ApplyUpdates(0) = 0) then
        AtualizaSolicitacao(idmov);
    end;
     pnlEdicao.Visible := False;
  end;

end;

procedure TfrmEditaSolCompra.cxGridDBTableView4DblClick(Sender: TObject);
var Status: String;
begin
  inherited;
  Status := SQLExecuteRetornoString('SELECT STATUS FROM TMOV WHERE CODCOLIGADA = ' + IntToStr(dmPedido.cdsSolCompraCODCOLIGADA.AsInteger) + ' AND IDMOV = ' + IntToStr(dmPedido.cdsSolCompraIDMOV.AsInteger), 'STATUS');

  if (Status = 'F') then
  begin
    Application.MessageBox('Movimento já Faturado/Recebido!','CRM',mb_ok + mb_iconerror);
    Exit;
  end
  else if (Status = 'C') then
  begin
    Application.MessageBox('Movimento já Cancelado!','CRM',mb_ok + mb_iconerror);
    Exit;
  end;

  if (dmPedido.cdsSolCompraSTATUS.AsString = 'F') or (dmPedido.cdsSolCompraSTATUS.AsString = 'C') then
    Exit;

  if dmPedido.cdsSolCompraQUANTIDADE.AsInteger = 0 then
    Application.MessageBox('Não é possível alterar um item que já foi totalmente recebido.','CRM',mb_ok + mb_iconwarning)
  else
    pnlEdicao.Visible := True;
end;

procedure TfrmEditaSolCompra.dbe_CODIGOAUXILIARExit(Sender: TObject);
begin
  inherited;
  if TDBEdit(Sender).Modified then
  begin
    Pesquisa(dmPedido.cdsSolCompra, 'TPRD', 'IDPRD', ['CODIGOAUXILIAR','NOMEFANTASIA','DESCRICAO','CODIGOPRD', 'CODUND', 'CODTB2FAT','CODTB3FAT','IDPRD','PRECOUNITARIO'],
                                      ['CODIGOAUXILIAR', 'NOMEFANTASIA','DESCRICAO','CODIGOPRD','CODUNDCONTROLE','CODTB2FAT','CODTB3FAT', 'IDPRD','PRECO1'],
                                      ['Código Auxiliar','Nome Fantasia', 'Descrição', 'Código Fabricante', 'Unidade', 'Grupo', 'Sub-Grupo', 'ID', 'Peso','Vlr.Unit'], '', Sender, false, true);
  end;


  CalculaTotalItmSolCompra;

  dbe_CODIGOAUXILIAR.Modified := false;
  dbe_NOMEFANTASIA.Modified := false;
end;

procedure TfrmEditaSolCompra.dbQuantidadeExit(Sender: TObject);
begin
  inherited;
  CalculaTotalItmSolCompra;
end;

function TfrmEditaSolCompra.fAcaoCancelar: boolean;
begin
  Result := True;
end;

function TfrmEditaSolCompra.fAcaoOk: boolean;
begin
  Result := True;
end;

procedure TfrmEditaSolCompra.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  frmEditaSolCompra := nil;
end;

procedure TfrmEditaSolCompra.FormShow(Sender: TObject);
begin
  inherited;
  btNovoItem.Enabled := (dmPedido.cdsSolCompraSTATUS.AsString <> 'F') AND
                        (dmPedido.cdsSolCompraSTATUS.AsString <> 'C');

  btExcluiItem.Enabled := (dmPedido.cdsSolCompraSTATUS.AsString <> 'F') AND
                         (dmPedido.cdsSolCompraSTATUS.AsString <> 'C')
end;

function TfrmEditaSolCompra.fValidaCamposSolCompra: boolean;
var
  erro: string;
begin
  result := true;
  erro := '';

 // if Trim(dbe_CODIGOAUXILIAR.Text) = '' then
 //   erro := erro + 'Produto' + #13;

  if Trim(dbe_NOMEFANTASIA.Text) = '' then
    erro := erro + 'Descrição do Produto' + #13;

  if not (dmPedido.cdsSolCompraQUANTIDADE.Value > 0)  then
    erro := erro + 'Quantidade' + #13;

  if Trim(Erro) <> '' then
  begin
    Application.MessageBox(PChar('Atenção, campo obrigatório:' + #13 + #13 + Erro), 'CRMi', MB_ICONWARNING);
    result := False;
  end;
end;

procedure TfrmEditaSolCompra.CalculaTotalItmSolCompra;
begin
  if not (dmPedido.cdsSolCompra.State in [dsInsert,dsEdit]) then
    dmPedido.cdsSolCompra.Edit;

  if (dmPedido.cdsSolCompraQUANTIDADE.Value > 0) then
  dmPedido.cdsSolCompraVALORTOTALITEM.Value := dmPedido.cdsSolCompraQUANTIDADE.Value *
                                                  dmPedido.cdsSolCompraPRECOUNITARIO.Value
  else
    dmPedido.cdsSolCompraVALORTOTALITEM.AsFloat := 0;
end;

end.
