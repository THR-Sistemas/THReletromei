unit untTelaGeralModalFichaTecnica;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, untBaseTelaGeralModal, dxGDIPlusClasses,
  JvExControls, JvXPCore, JvXPButtons, Vcl.ExtCtrls, Vcl.ComCtrls, cxGraphics,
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
  cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData, cxCheckBox,
  cxImageComboBox, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid, Vcl.StdCtrls,
  Vcl.Mask, Vcl.DBCtrls, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  JvExStdCtrls, JvEdit, JvValidateEdit, cxTextEdit;

type
  TfrmTelaGeralModalFichaTecnica = class(TfrmBaseTelaGeralModal)
    cxGrid4: TcxGrid;
    cxGridDBTableView3: TcxGridDBTableView;
    cxGridLevel3: TcxGridLevel;
    cxGridDBTableView3DESCRICAO: TcxGridDBColumn;
    cxGridDBTableView3ACABAMENTO: TcxGridDBColumn;
    cxGridDBTableView3CHAPA: TcxGridDBColumn;
    cxGridDBTableView3DESENHO: TcxGridDBColumn;
    cxGridDBTableView3DIMENSAO: TcxGridDBColumn;
    cxGridDBTableView3QTDE: TcxGridDBColumn;
    pnlNovoItem: TJvCaptionPanel;
    JvXPButton5: TJvXPButton;
    btnExcluir: TJvXPButton;
    cxGridDBTableView3QTDETOTAL: TcxGridDBColumn;
    pnlNovo: TPanel;
    btnEditar: TJvXPButton;
    btnNovo: TJvXPButton;
    JvXPButton1: TJvXPButton;
    Panel2: TPanel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    lblQtde: TLabel;
    lblQtdeTotal: TLabel;
    dbDescricao: TDBEdit;
    dbChapa: TDBEdit;
    dbDesenho: TDBEdit;
    dbAcabamento: TDBEdit;
    dbDimensao: TDBEdit;
    dbQtde: TJvValidateEdit;
    dbQtdeTotal: TJvValidateEdit;
    Panel3: TPanel;
    JvXPButton3: TJvXPButton;
    JvXPButton4: TJvXPButton;
    btnSalvar: TJvXPButton;
    btnCancelar: TJvXPButton;
    btnEditarItem: TJvXPButton;
    cbMultiplo: TDBCheckBox;
    DBCheckBox1: TDBCheckBox;
    cxGridDBTableView3ESTOQUE: TcxGridDBColumn;
    cxGridDBTableView3ESTOQUEROTATIVO: TcxGridDBColumn;
    chkExtra: TDBCheckBox;
    cxGridDBTableView3DATACRIACAO: TcxGridDBColumn;
    cxGridDBTableView3USUARIOCRIACAO: TcxGridDBColumn;
    cxGridDBTableView3DATAALTERACAO: TcxGridDBColumn;
    cxGridDBTableView3USUARIOALTERACAO: TcxGridDBColumn;
    Label1: TLabel;
    dbMaterial: TDBEdit;
    dbProcesso: TDBEdit;
    Label2: TLabel;
    cxGridDBTableView3Column1: TcxGridDBColumn;
    cxGridDBTableView3Column2: TcxGridDBColumn;
    btnSincronizar: TJvXPButton;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure JvXPButton5Click(Sender: TObject);
    procedure JvXPButton3Click(Sender: TObject);
    procedure JvXPButton4Click(Sender: TObject);
    procedure btnNovoClick(Sender: TObject);
    procedure JvXPButton1Click(Sender: TObject);
    procedure btnSalvarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btAtualizarClick(Sender: TObject);
    procedure btnEditarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure dbQtdeChange(Sender: TObject);
    procedure cxGridDBTableView3DblClick(Sender: TObject);
    procedure btnEditarItemClick(Sender: TObject);
    procedure btOKClick(Sender: TObject);
    procedure cbMultiploClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure cxGridDBTableView3CustomDrawCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var ADone: Boolean);
    procedure FormShow(Sender: TObject);
    procedure btnSincronizarClick(Sender: TObject);
    procedure cxGridDBTableView3QTDEPropertiesEditValueChanged(
      Sender: TObject);
  private
    procedure HabilitaDesabilitaCampos(habilita :Boolean);
    procedure AbreTelaItem (bEdicao :Boolean);
    function fValidaCampos: boolean;
    procedure SalvaDescricao;
    procedure ExcluiDescricao;
  public

    iIdPrd,iIdExtra,iIdItem,iIdItemOrig :Integer;
    sTipo :String;
    fQtde :Double;
    BloqueioEdicao, ExibeSincronizar: Boolean;
  end;

var
  frmTelaGeralModalFichaTecnica: TfrmTelaGeralModalFichaTecnica;

implementation

{$R *.dfm}

uses udmTelaGeralModalFichaTecnica, untPesqFichaTecnica,untFuncoes,udmPedido;

procedure TfrmTelaGeralModalFichaTecnica.AbreTelaItem(bEdicao: Boolean);
begin
   pnlNovo.Visible := not bEdicao;
   HabilitaDesabilitaCampos(bEdicao);

   dbQtde.Visible :=  not bEdicao;
   lblQtde.Visible := not bEdicao;
   dbQtdeTotal.Visible := not bEdicao;
   lblQtdeTotal.Visible := not bEdicao;

   if bEdicao then
     pnlNovoItem.Height := 335
   else
      pnlNovoItem.Height := 375;

   if bEdicao then
     pnlNovoItem.Caption := 'CRM - Editar Item'
   else
     pnlNovoItem.Caption := 'CRM - Incluir Novo Item' ;

   AlinharPanel(frmTelaGeralModalFichaTecnica,pnlNovoItem,True);
   pnlNovoItem.Visible := True;
   chkExtra.Visible :=  iIdExtra > 0;
   chkExtra.Checked :=  iIdExtra > 0;
end;

procedure TfrmTelaGeralModalFichaTecnica.btAtualizarClick(Sender: TObject);
begin
  inherited;

  if (iIdPrd > 0) and (iIdExtra > 0)then
  begin
    dmTelaGeralModalFichaTecnica.cdsItem.Close;
    dmTelaGeralModalFichaTecnica.sqlItem.ParamByName('CODCOLIGADA').AsInteger := fGetColigada;
    dmTelaGeralModalFichaTecnica.sqlItem.ParamByName('IDPRD').AsInteger := iIdPrd;
    dmTelaGeralModalFichaTecnica.sqlItem.ParamByName('IDEXTRA').AsInteger := iIdExtra;
    dmTelaGeralModalFichaTecnica.cdsItem.Open;
  end
  else
  if (iIdPrd > 0) and (iIdExtra = 0) then
  begin
    dmTelaGeralModalFichaTecnica.cdsItem.Close;
    dmTelaGeralModalFichaTecnica.sqlItem.ParamByName('CODCOLIGADA').AsInteger := fGetColigada;
    dmTelaGeralModalFichaTecnica.sqlItem.ParamByName('IDPRD').AsInteger := iIdPrd;
    dmTelaGeralModalFichaTecnica.cdsItem.Open;
  end
  else
  if (iIdExtra > 0) then
  begin
    dmTelaGeralModalFichaTecnica.cdsItem.Close;
    dmTelaGeralModalFichaTecnica.sqlItem.ParamByName('CODCOLIGADA').AsInteger := fGetColigada;
    dmTelaGeralModalFichaTecnica.sqlItem.ParamByName('IDMOV').AsInteger := dmPedido.RetornaPedidoOriginal(dmPedido.cdsPedidoNUMEROMOV.AsString);
    dmTelaGeralModalFichaTecnica.sqlItem.ParamByName('IDEXTRA').AsInteger := iIdExtra;
    dmTelaGeralModalFichaTecnica.cdsItem.Open;
  end;
end;

procedure TfrmTelaGeralModalFichaTecnica.btnCancelarClick(Sender: TObject);
begin
  inherited;
  dmTelaGeralModalFichaTecnica.cdsFicha.Cancel;
end;

procedure TfrmTelaGeralModalFichaTecnica.btnEditarClick(Sender: TObject);
begin
  inherited;
  if dmTelaGeralModalFichaTecnica.cdsItemIDFICHATECNICA.Value > 0 then
  begin
    if not (dmTelaGeralModalFichaTecnica.cdsItem.State in [dsInsert,dsEdit]) then
       dmTelaGeralModalFichaTecnica.cdsItem.Edit;

    HabilitaDesabilitaCampos(True);
    dbDescricao.SetFocus;
  end;
end;

procedure TfrmTelaGeralModalFichaTecnica.btnEditarItemClick(Sender: TObject);
var
  txt,sCondicao :String;
begin
  if dmPedido.BloqueioEdicao then
  begin
    Application.MessageBox('Movimento em edição por outro usuário!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  dmPedido.ExtraMudancas := 1;

  inherited;
  if not dmTelaGeralModalFichaTecnica.cdsItem.IsEmpty then
  begin
    sCondicao := ' AND IDFICHATECNICA = ' + dmTelaGeralModalFichaTecnica.cdsItemIDFICHATECNICA.AsString;
    txt :=  StringReplace(dmTelaGeralModalFichaTecnica.sSQLFicha, '--1=1', sCondicao, [rfReplaceAll]);

    dmTelaGeralModalFichaTecnica.cdsFicha.Close;
    dmTelaGeralModalFichaTecnica.sqlFicha.CommandText := txt;
    dmTelaGeralModalFichaTecnica.sqlFicha.ParamByName('CODCOLIGADA').AsInteger := fgetColigada;
    dmTelaGeralModalFichaTecnica.cdsFicha.Open;
    AbreTelaItem(True);
  end;
end;

procedure TfrmTelaGeralModalFichaTecnica.btnExcluirClick(Sender: TObject);
var sSQL: String;
begin
  if dmPedido.BloqueioEdicao then
  begin
    Application.MessageBox('Movimento em edição por outro usuário!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;


  inherited;
  if not dmTelaGeralModalFichaTecnica.cdsItem.IsEmpty then
  begin
    if Application.MessageBox('Confirma a exclusão deste item da Ficha Técnica ? ','CRM',mb_yesno + mb_iconquestion) = idyes then
    begin

      if SQLExecuteRetornoString('SELECT IDITMSEQ FROM CRMITMFICHATECNICA WHERE CODCOLIGADA = ' + IntToStr(dmTelaGeralModalFichaTecnica.cdsItemCODCOLIGADA.AsInteger) +
                                 ' AND IDEXTRA = ' + IntToStr(dmTelaGeralModalFichaTecnica.cdsItemIDEXTRA.AsInteger) +
                                 ' AND IDMOV = ' +    IntToStr(dmTelaGeralModalFichaTecnica.cdsItemIDMOV.AsInteger) +
                                 ' AND IDITMSEQ <> '  + IntToStr(dmTelaGeralModalFichaTecnica.cdsItemIDITMSEQ.AsInteger), 'IDITMSEQ') = '' then
        ExcluiDescricao;

      if(sTipo = 'E') and (dmTelaGeralModalFichaTecnica.cdsItemIDEXTRA.IsNull) then
      begin
        btAtualizar.Click;
        Exit;
      end;

//      dmTelaGeralModalFichaTecnica.cdsItem.OnCalcFields := Nil;

      SQLExecute(
                 ' DELETE CRMITMFICHATECNICA ' +
                 ' WHERE CODCOLIGADA = ' + IntToStr(dmTelaGeralModalFichaTecnica.cdsItemCODCOLIGADA.AsInteger) +
                 '   AND IDITMSEQ = ' + IntToStr(dmTelaGeralModalFichaTecnica.cdsItemIDITMSEQ.AsInteger));

      SQLExecute(
                 ' DELETE CRMITMFICHATECNICADESC ' +
                 ' WHERE CODCOLIGADA = ' + IntToStr(dmTelaGeralModalFichaTecnica.cdsItemCODCOLIGADA.AsInteger) +
                 ' AND IDFICHATECNICA = ' + IntToStr(dmTelaGeralModalFichaTecnica.cdsItemIDFICHATECNICA.AsInteger) +
                 ' AND IDMOV = ' + IntToStr(dmPedido.RetornaPedidoOriginal(dmPedido.cdsPedidoNUMEROMOV.AsString)) +
                 ' AND IDITEM = ' + IntToStr(iIdItem));
      (*
      SQLExecute(
                 ' DELETE CRMITMFICHATECNICADESC ' +
                 ' WHERE CODCOLIGADA = ' + IntToStr(dmTelaGeralModalFichaTecnica.cdsItemCODCOLIGADA.AsInteger) +
                 '   AND IDITMSEQ = ' + IntToStr(dmTelaGeralModalFichaTecnica.cdsItemIDITMSEQ.AsInteger));
      *)
//      dmTelaGeralModalFichaTecnica.cdsItem.Delete;

//      if dmTelaGeralModalFichaTecnica.cdsItem.ApplyUpdates(0) = 0 then
//        dmTelaGeralModalFichaTecnica.cdsDesc.ApplyUpdates(0);

//      dmTelaGeralModalFichaTecnica.cdsItem.OnCalcFields := dmTelaGeralModalFichaTecnica.cdsItemCalcFields;

      btAtualizar.Click;

      SQLExecute('UPDATE crmPedItemAcess2 SET ALTERADO = ''S'', IDPEDIDOALTERADO = ' + IntToStr(dmPedido.cdsPadraoParcialIDPEDIDO.AsInteger) +
                 ' WHERE IDPRD = ' + IntToStr(dmPedido.cdsPadraoParcialIDPRD.AsInteger) +
                 ' AND IDMOV IN (SELECT B.IDMOV  FROM CRMPEDITEMACESS2 A INNER JOIN CRMMOVIMENTO B ON A.codcoligada = B.CODCOLIGADA ' +
                                                                                      ' AND A.idmov = B.IDMOV WHERE A.IDPRD = ' + IntToStr(dmPedido.cdsPadraoParcialIDPRD.AsInteger) +                                                                                      ' AND B.STATUS = ''Engenharia'' AND B.STATUSENG = ''Aguardando'') ');
    end;

    dmPedido.ExtraMudancas := 1;
  end;
end;

procedure TfrmTelaGeralModalFichaTecnica.btnSalvarClick(Sender: TObject);
var
  txt, idFicha :String;
begin
  inherited;
  With dmTelaGeralModalFichaTecnica do
  begin
    if fValidaCampos then
    begin
      if (sTipo = 'E') and (cdsFicha.State = dsEdit) then //and  (cdsItemIDEXTRA.IsNull) then
      begin
          SQLExecute(' UPDATE CRMFICHATECNICA SET DESCRICAO = ' + QuotedStr(cdsFichaDESCRICAO.AsString) + ',' +
                     ' ACABAMENTO = ' + QuotedStr(cdsFichaACABAMENTO.AsString) + ',' +
                     ' CHAPA = ' + FormataFloatSQL(cdsFichaCHAPA.AsFloat) + ',' +
                     ' DESENHO = ' + QuotedStr(cdsFichaDESENHO.AsString) + ',' +
                     ' MATERIAL = ' + QuotedStr(cdsFichaMATERIAL.AsString) + ',' +
                     ' PROCESSO = ' + QuotedStr(cdsFichaPROCESSO.AsString) + ',' +
                     ' DIMENSAO = ' + QuotedStr(cdsFichaDIMENSAO.AsString) + ',' +
                     ' PERMITEMULTIPLO = ' + QuotedStr(cdsFichaPERMITEMULTIPLO.AsString) + ',' +
                     ' UTILIZAITEMEXTRA = ' + IntToStr(cdsFichaUTILIZAITEMEXTRA.AsInteger) + ' WHERE CODCOLIGADA = ' + IntToStr(cdsFichaCODCOLIGADA.AsInteger) +
                                                                                  ' AND IDFICHATECNICA = ' + IntToStr(cdsFichaIDFICHATECNICA.AsInteger)

                                                                                  );
        SalvaDescricao;

        idFicha := cdsFichaIDFICHATECNICA.AsString;

        btAtualizarClick(nil);

        pnlNovoItem.Visible := False;

 //     cdsFicha.Close;
 //     sqlFicha.ParamByName('CODCOLIGADA').AsInteger := fgetColigada;
 //     cdsFicha.Open;

 //       cdsFicha.Locate('IDFICHATECNICA', idFicha, [loPartialKey, loCaseInsensitive]);
      end
      else
      begin
        if (cdsFicha.State = dsEdit) then
        SQLExecute(' UPDATE CRMFICHATECNICA SET DESCRICAO = ' + QuotedStr(cdsFichaDESCRICAO.AsString) + ',' +
                   ' ACABAMENTO = ' + QuotedStr(cdsFichaACABAMENTO.AsString) + ',' +
                   ' CHAPA = ' + FormataFloatSQL(cdsFichaCHAPA.AsFloat) + ',' +
                   ' DESENHO = ' + QuotedStr(cdsFichaDESENHO.AsString) + ',' +
                   ' MATERIAL = ' + QuotedStr(cdsFichaMATERIAL.AsString) + ',' +
                   ' PROCESSO = ' + QuotedStr(cdsFichaPROCESSO.AsString) + ',' +
                   ' DIMENSAO = ' + QuotedStr(cdsFichaDIMENSAO.AsString) + ',' +
                   ' PERMITEMULTIPLO = ' + QuotedStr(cdsFichaPERMITEMULTIPLO.AsString) + ',' +
                   ' UTILIZAITEMEXTRA = ' + IntToStr(cdsFichaUTILIZAITEMEXTRA.AsInteger) + ' WHERE CODCOLIGADA = ' + IntToStr(cdsFichaCODCOLIGADA.AsInteger) +
                                                                                ' AND IDFICHATECNICA = ' + IntToStr(cdsFichaIDFICHATECNICA.AsInteger)

                                                                                );

        if(cdsFicha.state = dsInsert) then
        begin
//          cdsFicha.Post;
//          cdsFicha.ApplyUpdates(0)

          dmTelaGeralModalFichaTecnica.cdsFichaBeforePost(Nil);

          SQLExecute(' INSERT INTO CRMFICHATECNICA (CODCOLIGADA, IDFICHATECNICA, DESCRICAO, ACABAMENTO, CHAPA, DESENHO, DIMENSAO, ' +
                        '  PERMITEMULTIPLO, UTILIZAITEMEXTRA, ESTOQUE, ESTOQUEMINIMO, ESTOQUEROTATIVO, MATERIAL, PROCESSO ) VALUES ( '
                      + IntToStr(cdsFichaCODCOLIGADA.AsInteger) + ', '
                      + IntToStr(cdsFichaIDFICHATECNICA.AsInteger) + ', '
                      + QuotedStr(cdsFichaDESCRICAO.AsString) +  ', '
                      + QuotedStr(cdsFichaACABAMENTO.AsString) +  ', '
                      + FormataFloatSQL(cdsFichaCHAPA.AsFloat) +  ', '
                      + QuotedStr(cdsFichaDESENHO.AsString) +  ', '
                      + QuotedStr(cdsFichaDIMENSAO.AsString) +  ', '

                      + IntToStr(cdsFichaPERMITEMULTIPLO.AsInteger) +  ', '
                      + IntToStr(cdsFichaUTILIZAITEMEXTRA.AsInteger) +  ', '
                      + IntToStr(cdsFichaESTOQUE.AsInteger) +  ', '
                      + IntToStr(cdsFichaESTOQUEMINIMO.AsInteger) +  ', '
                      + QuotedStr(cdsFichaESTOQUEROTATIVO.AsString) +  ', '
                      + QuotedStr(cdsFichaMATERIAL.AsString) +  ', '
                      + QuotedStr(cdsFichaPROCESSO.AsString) +


           ')');


        end;

//        if cdsFicha.ApplyUpdates(0) = 0 then
        begin
          // Verifica se tem o registro de Descricao
          SalvaDescricao;
        end;

        idFicha := cdsFichaIDFICHATECNICA.AsString;


        cdsFicha.Close;
        sqlFicha.CommandText := ' SELECT *  FROM CRMFICHATECNICA   WHERE CODCOLIGADA = ' + IntToStr(fgetColigada) + ' AND IDFICHATECNICA = ' + idFicha;
        cdsFicha.Open;
        sqlFicha.CommandText := ' SELECT *  FROM CRMFICHATECNICA   WHERE CODCOLIGADA = :CODCOLIGADA ';

 //       cdsFicha.Locate('IDFICHATECNICA', idFicha, [loPartialKey, loCaseInsensitive]);

      end;

//      SQLExecute('UPDATE crmPedItemAcess2 SET ALTERADO = ''S'', IDPEDIDOALTERADO = ' + IntToStr(dmPedido.cdsPadraoParcialIDPEDIDO.AsInteger) + ' WHERE IDMOV IN (SELECT B.IDMOV  FROM CRMPEDITEMACESS2 A INNER JOIN CRMMOVIMENTO B ON A.codcoligada = B.CODCOLIGADA ' + 'AND A.idmov = B.IDMOV WHERE A.IDPRD = ' + IntToStr(dmPedido.cdsPadraoParcialIDPRD.AsInteger) + ' AND B.STATUS = ''Engenharia'' AND B.STATUSENG = ''Aguardando'') ');


      SQLExecute('UPDATE crmPedItemAcess2 SET ALTERADO = ''S'', IDPEDIDOALTERADO = ' + IntToStr(dmPedido.cdsPadraoParcialIDPEDIDO.AsInteger) +
                 ' WHERE IDPRD = ' + IntToStr(dmPedido.cdsPadraoParcialIDPRD.AsInteger) +
                 ' AND IDMOV IN (SELECT B.IDMOV  FROM CRMPEDITEMACESS2 A INNER JOIN CRMMOVIMENTO B ON A.codcoligada = B.CODCOLIGADA ' +
                                                                                      ' AND A.idmov = B.IDMOV WHERE A.IDPRD = ' + IntToStr(dmPedido.cdsPadraoParcialIDPRD.AsInteger) +
                                                                                      ' AND B.STATUS = ''Engenharia'' AND B.STATUSENG = ''Aguardando'') ');
    end;
  end;
end;

procedure TfrmTelaGeralModalFichaTecnica.btnSincronizarClick(Sender: TObject);
var iditmseq: Integer;
    txt: String;
begin
  if Application.MessageBox('Confirma a sincronização com a ficha atual?', 'CRMi', mb_ICONQUESTION + mb_YESNO) = idYes then
  begin
    with dmTelaGeralMOdalFichaTecnica do
    begin
      sqlFichaPadrao.First;
      sqlFichaExtra.First;

      // LIMPA O EXTRA E INSERE NOVAMENTE SEGUNDO O NOVO PADRÃO.
      SQLExecute('UPDATE crmPedItemAcess2 SET ALTERADO = NULL, IDPEDIDOALTERADO = NULL WHERE IDMOV = ' + IntToStr(dmPedido.cdsPedidoIDMOV.AsInteger));


      txt := ' DELETE CRMITMFICHATECNICA WHERE CODCOLIGADA = ' + IntToStr(sqlFichaExtra.FieldByName('CODCOLIGADA').AsInteger) + ' AND IDEXTRA = ' + IntToStr(sqlFichaExtra.FieldByName('IDEXTRA').AsInteger);

      sqlAux.Close;
      sqlAux.CommandText := txt;
      sqlAux.ExecSQL;

      while not sqlFichaPadrao.Eof  do
      begin
        iditmseq := GeraCodigo('CRMITMFICHATECNICA', 'Z', 1);

        txt := ' INSERT INTO CRMITMFICHATECNICA (CODCOLIGADA, ' +
               '                                 IDITMSEQ, ' +
               '                                 IDFICHATECNICA, ' +
             //  '                                 IDPRD, ' +
               '                                 QTDE, ' +
               '                                 IDMOV, ' +
               '                                 INCLUSAOMANUAL, ' +
               '                                 USUARIOCRIACAO, ' +
               '                                 DATACRIACAO, ' +

               '                                 IDEXTRA) ' +
               ' VALUES ( ' +  sqlFichaPadrao.fieldbyname('CODCOLIGADA').AsString + ',' +
                               IntToStr(iditmseq) + ', ' +
                               sqlFichaPadrao.FieldByName('IDFICHATECNICA').AsString + ',' +
               //                'NULL,' +
                               StringReplace(sqlFichaPadrao.fieldbyname('QTDE').AsString,',','.', [rfReplaceAll,rfIgnoreCase]) + ', ' +

                               inttostr(sqlFichaExtra.FieldByName('IDMOV').AsInteger) + ', ' +

                               iif(sqlFichaPadrao.FieldByName('INCLUSAOMANUAL').AsString = '', 'NULL', sqlFichaPadrao.FieldByName('INCLUSAOMANUAL').AsString) + ', ' +

                          //         QuotedStr(FormatDateTime('YYYY-MM-DD HH:NN:SS', sqlFichaPadrao.FieldByName('DATACRIACAO').AsDateTime)) + ',' +
                                   QuotedStr(sqlFichaPadrao.FieldByName('USUARIOCRIACAO').AsString) + ',' +
                                   QuotedStr(FormatDateTime('YYYY-MM-DD HH:NN:SS', Now)) + ',' +
                          //         QuotedStr(sqlFichaPadrao.FieldByName('USUARIOALTERACAO').AsString) + ',' +

                               inttostr(sqlFichaExtra.FieldByName('IDEXTRA').AsInteger)  +

                               ')';

         sqlAux.Close;
         sqlAux.CommandText := txt;
         sqlAux.ExecSQL;





















        {
        txt := ' INSERT INTO CRMITMFICHATECNICADESC (CODCOLIGADA, ' +
               '                                     IDFICHATECNICA, ' +
               '                                     IDMOV, ' +
               '                                     TIPO, ' +
               '                                     IDITEM, ' +
              // '                                     DESCRICAO,' +
              // '                                     ACABAMENTO, ' +
              // '                                     CHAPA, ' +
              // '                                     DESENHO, ' +
              // '                                     INCLUSAOPC, ' +
               '                                     IDITMSEQ, ' +
              // '                                     DIMENSAO, ' +
              // '                                     MATERIAL, ' +
               '                                     PROCESSO) ' +
               ' VALUES ( ' +
                                sqlFichaPadrao.fieldbyname('CODCOLIGADA').AsString + ',' +
                                sqlFichaPadrao.FieldByName('IDFICHATECNICA').AsString + ',' +
                                IntToStr(sqlFichaExtra.FieldByName('IDMOV').AsInteger) + ',' +
                                QuotedStr('E') + ', '+
                                IntToStr(dmPedido.cdsExtraParcialIDPEDIDO.AsInteger) + ', ' +
                //                QuotedStr(qAux.FieldByName('DESCRICAO').AsString)               + ', ' +
                //                QuotedStr(qAux.FieldByName('ACABAMENTO').AsString)              + ', ' +
                //                FormataFloatSQL(qAux.FieldByName('CHAPA').AsFloat)              + ', ' +
                //                QuotedStr(qAux.FieldByName('DESENHO').AsString) +', '+
                //                IntToStr(qAux.FieldByName('INCLUSAOPC').AsInteger) +', '+
                                iif(iditmseq = 0, 'NULL', IntToStr(iditmseq)) +', '+
                //                QuotedStr(qAux.FieldByName('DIMENSAO').AsString) +   ', '+
                //                QuotedStr(qAux.FieldByName('MATERIAL').AsString) +    ', '+
                                QuotedStr('XXX') +
              ')';


           sqlAux.Close;
           sqlAux.CommandText := txt;
           sqlAux.ExecSQL;

       }






         sqlFichaPadrao.Next;
      end;






    end;

    with dmPedido do
    begin
      cdsExtraParcial.Close;
      sqlExtraParcial.ParamByName('IDMOV').AsInteger := cdsItemPedidoIDMOV.AsInteger;
      sqlExtraParcial.ParamByName('CODCOLIGADA').AsInteger := cdsPedidoCODCOLIGADA.AsInteger;
      cdsExtraParcial.Open;

      btAtualizarClick(Nil);
    end;
  end;

  Application.MessageBox('Processo de sincronização finalizado!', 'CRMi', mb_iconInformation);
end;

procedure TfrmTelaGeralModalFichaTecnica.btOKClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TfrmTelaGeralModalFichaTecnica.cxGridDBTableView3CustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
var estoque :Integer;
    estqrotativo :String;
begin
  inherited;

   if cxGridDBTableView3.ViewData.Records[AViewInfo.GridRecord.Index].Values[cxGridDBTableView3ESTOQUE.Index] <> Null then
     estoque := VarAsType( cxGridDBTableView3.ViewData.Records[AViewInfo.GridRecord.Index].Values[cxGridDBTableView3ESTOQUE.Index], varInteger )
   else
     estoque := 0;

   if cxGridDBTableView3.ViewData.Records[AViewInfo.GridRecord.Index].Values[cxGridDBTableView3ESTOQUEROTATIVO.Index] <> Null then

   estqrotativo := VarAsType( cxGridDBTableView3.ViewData.Records[AViewInfo.GridRecord.Index].Values[cxGridDBTableView3ESTOQUEROTATIVO.Index], varString )
   else
     estqrotativo := '';


  if (estqrotativo = 'S') and  (estoque <= 0) then
  begin
     ACanvas.Brush.Color := clred;
     ACanvas.Font.Color := clWhite;
  end;

end;

procedure TfrmTelaGeralModalFichaTecnica.cxGridDBTableView3DblClick(
  Sender: TObject);
begin
  if (pnlBotoes.Enabled) and (btnEditarItem.Enabled) then
    btnEditarItemClick(nil);
end;

procedure TfrmTelaGeralModalFichaTecnica.cxGridDBTableView3QTDEPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;

  dmTelaGeralModalFichaTecnica.bALterouQTDE := false;
  dmTelaGeralModalFichaTecnica.iIdItem := 0;
  dmTelaGeralModalFichaTecnica.idmov := 0;
  dmTelaGeralModalFichaTecnica.sTipo := '';
  if TcxTextEdit(Sender).EditingValue <> cxGridDBTableView3QTDE.EditValue then
  if TcxTextEdit(Sender).EditingValue <> dmTelaGeralModalFichaTecnica.cdsItemQTDE.AsVariant then
  begin
    dmTelaGeralModalFichaTecnica.bALterouQTDE := true;
    dmTelaGeralModalFichaTecnica.idmov := dmPedido.RetornaPedidoOriginal(dmPedido.cdsPedidoNUMEROMOV.AsString);
    dmTelaGeralModalFichaTecnica.iIdItem := iIdItem;
    dmTelaGeralModalFichaTecnica.sTipo := sTipo;
  end;

end;

procedure TfrmTelaGeralModalFichaTecnica.cbMultiploClick(Sender: TObject);
begin
  inherited;
  dbQtdeChange(nil);
end;

procedure TfrmTelaGeralModalFichaTecnica.dbQtdeChange(Sender: TObject);
begin
  inherited;
  if (cbMultiplo.Checked) then
     dbQtdeTotal.AsFloat := dbQtde.Value * fQtde
  else
    dbQtdeTotal.AsFloat := dbQtde.Value;
end;

procedure TfrmTelaGeralModalFichaTecnica.ExcluiDescricao;
var sSql: string;
begin
  With dmTelaGeralModalFichaTecnica do
  begin
    cdsDesc.Close;
    sqlDesc.ParamByName('CODCOLIGADA').AsInteger := fGetColigada;
    sqlDesc.ParamByName('IDMOV').AsInteger :=  dmPedido.RetornaPedidoOriginal(dmPedido.cdsPedidoNUMEROMOV.AsString);
    sqlDesc.ParamByName('TIPO').AsString := sTipo;
    sqlDesc.ParamByName('IDITEM').AsInteger := iIdItem;
    sqlDesc.ParamByName('IDFICHATECNICA').AsInteger := cdsItemIDFICHATECNICA.AsInteger;
    cdsDesc.Open;

     SQLExecute(
               ' DELETE CRMITMFICHATECNICADESC WHERE CODCOLIGADA = ' + IntToStr(fGetColigada) +
               ' AND IDFICHATECNICA = ' + IntToStr(cdsItemIDFICHATECNICA.AsInteger) +
               ' AND IDMOV = ' + IntToStr(dmPedido.RetornaPedidoOriginal(dmPedido.cdsPedidoNUMEROMOV.AsString)) +
               ' AND TIPO = ' + QuotedStr(sTipo) +
               ' AND IDITEM = ' + IntToStr(iIdItem));

    //if not cdsDesc.IsEmpty then
    //begin
    ////      cdsDesc.Delete;
    ////      cdsDesc.ApplyUpdates(-1);
    //end;
    if sTipo = 'P' then
    begin
      sSql := 'delete from CRMITMFICHATECNICA where idprd = ' + IntToStr(iIdPrd) + ' and IDITMSEQ = ' + IntToStr(cdsItemIDITMSEQ.AsInteger);
      pExec(sSql);
    end;
  end;

end;

procedure TfrmTelaGeralModalFichaTecnica.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  FreeAndNil(dmTelaGeralModalFichaTecnica);
end;

procedure TfrmTelaGeralModalFichaTecnica.FormCreate(Sender: TObject);
begin
  inherited;
  ExibeSincronizar := False;
  BloqueioEdicao := False;

  pnlBotoes.Enabled := (dmPedido.cdsPedidoSTATUSENG.AsString <> 'Concluído') and
    ((dmPedido.cdsPedidoSTATUS.AsString = 'Engenharia') or (dmPedido.cdsPedidoSTATUS.AsString = 'Planejamento'));

  cxGridDBTableView3QTDE.Options.Editing := (dmPedido.cdsPedidoSTATUSENG.AsString <> 'Concluído') and
    ((dmPedido.cdsPedidoSTATUS.AsString = 'Engenharia') or (dmPedido.cdsPedidoSTATUS.AsString = 'Planejamento'));
end;

procedure TfrmTelaGeralModalFichaTecnica.FormShow(Sender: TObject);
begin
  JvXPButton5.Enabled := not BloqueioEdicao;
  btnEditarItem.Enabled := not BloqueioEdicao;
  btnExcluir.Enabled := not BloqueioEdicao;
  btnSincronizar.Enabled := ExibeSincronizar;
  dmTelaGeralModalFichaTecnica.bALterouQTDE := False;
end;

procedure TfrmTelaGeralModalFichaTecnica.HabilitaDesabilitaCampos(
  habilita: Boolean);
var
  iColor :Integer;

begin
  if habilita then
    iColor := clWhite
  else
    iColor := clSilver;

  dbDescricao.Color := iColor;
  dbChapa.Color := iColor;
  dbDesenho.Color := iColor;
  dbAcabamento.Color := iColor;
  dbDimensao.Color := iColor;
  dbMaterial.Color := iColor;
  dbProcesso.Color := iColor;

  dbDescricao.ReadOnly := not habilita;
  dbChapa.ReadOnly := not habilita;
  dbDesenho.ReadOnly := not habilita;
  dbAcabamento.ReadOnly := not habilita;
  dbDimensao.ReadOnly := not habilita;
  dbMaterial.ReadOnly := not habilita;
  dbProcesso.ReadOnly := not habilita;
end;

procedure TfrmTelaGeralModalFichaTecnica.JvXPButton1Click(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TfrmPesqFichaTecnica,frmPesqFichaTecnica);
  frmPesqFichaTecnica.Sql := dmTelaGeralModalFichaTecnica.sqlFicha;
  frmPesqFichaTecnica.CampoDefault := 'DESCRICAO';
  frmPesqFichaTecnica.ShowModal;

  if dbQtde.Visible then
    dbQtde.SetFocus;
end;

procedure TfrmTelaGeralModalFichaTecnica.btnNovoClick(Sender: TObject);
begin
  inherited;
  HabilitaDesabilitaCampos(true);

  with dmTelaGeralModalFichaTecnica do
  begin
    if not cdsFicha.Active then
    begin
      cdsFicha.Close;
      sqlFicha.ParamByName('CODCOLIGADA').AsInteger := fgetColigada;
      cdsFicha.Open;
    end;

    if cdsFicha.State in [dsInsert,dsEdit] then
      cdsFicha.Cancel;

    cdsFicha.Append;
    dbDescricao.SetFocus;
  end;
end;

procedure TfrmTelaGeralModalFichaTecnica.JvXPButton3Click(Sender: TObject);
var existeitem: boolean;
begin
  inherited;

  if not (dbQtde.Value > 0) and (pnlNovo.Visible) then
  begin
    Application.MessageBox('Quantidade deve ser maior que 0','CRM',mb_ok + mb_iconwarning);
    Exit;
  end;

  With dmTelaGeralModalFichaTecnica do
  begin

    // verificar se o item faz parte da ficha tecnica, se sim, exibe msg
    existeitem := false;
    cdsItem.First;
    while not cdsItem.Eof do
    begin
      if cdsItemIDFICHATECNICA.AsInteger = cdsFichaIDFICHATECNICA.AsInteger then
      begin
        existeitem := true;
        break;
      end;

      cdsItem.Next;
    end;

    if existeitem then
    begin
      if Application.MessageBox('Item já faz parte da Ficha Técnica, deseja continuar ?','CRM',mb_yesno + mb_iconquestion) = idno  then
        Exit;
    end;

    if cdsItem.State in [dsInsert,dsEdit] then
      cdsItem.Post;


    if cdsFicha.State in [dsInsert,dsEdit] then
    begin
      if Application.MessageBox('Deseja salvar as alterações na Ficha Técnica ?','CRM',mb_yesno + mb_iconquestion) = idyes  then
        btnSalvarClick(nil)
      else
        btnCancelarClick(nil);
    end;

    if pnlNovo.Visible then
    begin
      cdsItem.Append;
      cdsItemQTDE.AsFloat := dbQtde.Value;
      dmTelaGeralModalFichaTecnica.cdsItemIDFICHATECNICA.AsInteger := dmTelaGeralModalFichaTecnica.cdsFichaIDFICHATECNICA.AsInteger;

      if (iIdExtra > 0) then
      begin
        cdsItemIDMOV.AsInteger := dmPedido.RetornaPedidoOriginal(dmPedido.cdsPedidoNUMEROMOV.AsString);
        cdsItemIDEXTRA.AsInteger := iIdExtra;
        cdsItemINCLUSAOMANUAL.AsInteger := 1;

        SQLExecute(' INSERT INTO CRMITMFICHATECNICA (CODCOLIGADA, IDITMSEQ, IDFICHATECNICA, QTDE, IDMOV, USUARIOCRIACAO, DATACRIACAO, USUARIOALTERACAO, DATAALTERACAO, IDEXTRA) VALUES ( '
          + IntToStr(cdsItemCODCOLIGADA.AsInteger) + ', '
          + IntToStr(cdsItemIDITMSEQ.AsInteger) + ', '
          + IntToStr(cdsItemIDFICHATECNICA.AsInteger) + ', '
          + FormataFloatSQL(cdsItemQTDE.AsFloat) + ', '
          + IntToStr(cdsItemIDMOV.AsInteger) + ', '    +
                      QuotedStr(cdsItemUSUARIOCRIACAO.AsString) + ',' +
                      QuotedStr(FormatDateTime('YYYY-MM-DD HH:NN:SS', Now)) + ',' +
                      QuotedStr(cdsItemUSUARIOCRIACAO.AsString) + ',' +
                      QuotedStr(FormatDateTime('YYYY-MM-DD HH:NN:SS', Now)) + ','
          + IntToStr(cdsItemIDEXTRA.AsInteger) + ')');
      end
      else
      begin
        if (iIdPrd > 0) then
        begin
          cdsItemIDPRD.AsInteger := iIdPrd ;

        SQLExecute(' INSERT INTO CRMITMFICHATECNICA (CODCOLIGADA, IDITMSEQ, IDFICHATECNICA, QTDE, USUARIOCRIACAO, DATACRIACAO, USUARIOALTERACAO, DATAALTERACAO, IDPRD) VALUES ( '
          + IntToStr(cdsItemCODCOLIGADA.AsInteger) + ', '
          + IntToStr(cdsItemIDITMSEQ.AsInteger) + ', '
          + IntToStr(cdsItemIDFICHATECNICA.AsInteger) + ', '
          + FormataFloatSQL(cdsItemQTDE.AsFloat) + ', ' +
                      QuotedStr(cdsItemUSUARIOCRIACAO.AsString) + ',' +
                      QuotedStr(FormatDateTime('YYYY-MM-DD HH:NN:SS', Now)) + ','   +
                      QuotedStr(cdsItemUSUARIOCRIACAO.AsString) + ',' +
                      QuotedStr(FormatDateTime('YYYY-MM-DD HH:NN:SS', Now)) + ','
          + IntToStr(cdsItemIDPRD.AsInteger) + ')');
        end;
      end;

//      cdsItem.Post;
      SalvaDescricao;


//      SQLExecute('UPDATE crmPedItemAcess2 SET ALTERADO = ''S'', IDPEDIDOALTERADO = ' + IntToStr(dmPedido.cdsPadraoParcialIDPEDIDO.AsInteger) +
//                 ' WHERE IDPRD = ' + IntToStr(dmPedido.cdsPadraoParcialIDPRD.AsInteger) +
//                 ' AND IDMOV IN (SELECT B.IDMOV  FROM CRMPEDITEMACESS2 A INNER JOIN CRMMOVIMENTO B ON A.codcoligada = B.CODCOLIGADA ' +
//                                                                                      ' AND A.idmov = B.IDMOV WHERE A.IDPRD = ' + IntToStr(dmPedido.cdsPadraoParcialIDPRD.AsInteger) +
//                                                                                      ' AND B.STATUS = ''Engenharia'' AND B.STATUSENG = ''Aguardando'') ');
    end;

    btAtualizarClick(nil);
    pnlNovoItem.Visible := False;
  end;
end;

procedure TfrmTelaGeralModalFichaTecnica.JvXPButton4Click(Sender: TObject);
begin
  inherited;
      btAtualizarClick(nil);

  pnlNovoItem.Visible := False;
end;

procedure TfrmTelaGeralModalFichaTecnica.JvXPButton5Click(Sender: TObject);
begin
  if dmPedido.BloqueioEdicao then
  begin
    Application.MessageBox('Movimento em edição por outro usuário!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  dmPedido.ExtraMudancas := 1;

  inherited;
  dbQtde.Value := 0;
  dbQtdeTotal.Value := 0;
  AbreTelaItem(False);
  HabilitaDesabilitaCampos(False);
  lblQtde.Visible := False;
  dbQtde.Visible := False;

  dmTelaGeralModalFichaTecnica.cdsFicha.Close;
end;

procedure TfrmTelaGeralModalFichaTecnica.SalvaDescricao;
var idmov, codcoligada : integer;
begin
  idmov := dmPedido.RetornaPedidoOriginal(dmPedido.cdsPedidoNUMEROMOV.AsString);
  codcoligada := fGetColigada;

  dmTelaGeralModalFichaTecnica.cdsDesc.Close;
  dmTelaGeralModalFichaTecnica.sqlDesc.ParamByName('CODCOLIGADA').AsInteger := codcoligada;
  dmTelaGeralModalFichaTecnica.sqlDesc.ParamByName('IDMOV').AsInteger := idmov;
  dmTelaGeralModalFichaTecnica.sqlDesc.ParamByName('TIPO').AsString := sTipo;
  dmTelaGeralModalFichaTecnica.sqlDesc.ParamByName('IDITEM').AsInteger := iIdItem;
  dmTelaGeralModalFichaTecnica.sqlDesc.ParamByName('IDFICHATECNICA').AsInteger := dmTelaGeralModalFichaTecnica.cdsFichaIDFICHATECNICA.AsInteger;
  dmTelaGeralModalFichaTecnica.cdsDesc.Open;

  if dmTelaGeralModalFichaTecnica.cdsDesc.IsEmpty then
  begin
    dmTelaGeralModalFichaTecnica.cdsDesc.Append;
    dmTelaGeralModalFichaTecnica.cdsDescIDFICHATECNICA.AsInteger := dmTelaGeralModalFichaTecnica.cdsFichaIDFICHATECNICA.AsInteger;
    dmTelaGeralModalFichaTecnica.cdsDescIDMOV.AsInteger          := dmPedido.RetornaPedidoOriginal(dmPedido.cdsPedidoNUMEROMOV.AsString);
    dmTelaGeralModalFichaTecnica.cdsDescTIPO.AsString            := sTipo;
    dmTelaGeralModalFichaTecnica.cdsDescIDITEM.AsInteger         := iIdItem;
    dmTelaGeralModalFichaTecnica.cdsDescDESCRICAO.AsString       := dmTelaGeralModalFichaTecnica.cdsFichaDESCRICAO.AsString;
    dmTelaGeralModalFichaTecnica.cdsDescACABAMENTO.AsString      := dmTelaGeralModalFichaTecnica.cdsFichaACABAMENTO.AsString;
    dmTelaGeralModalFichaTecnica.cdsDescCHAPA.AsFloat            := dmTelaGeralModalFichaTecnica.cdsFichaCHAPA.AsFloat;
    dmTelaGeralModalFichaTecnica.cdsDescDESENHO.AsString         := dmTelaGeralModalFichaTecnica.cdsFichaDESENHO.AsString;
    dmTelaGeralModalFichaTecnica.cdsDescDIMENSAO.AsString        := dmTelaGeralModalFichaTecnica.cdsFichaDIMENSAO.AsString;
    dmTelaGeralModalFichaTecnica.cdsDescINCLUSAOPC.AsInteger     := 1;
    dmTelaGeralModalFichaTecnica.cdsDescIDITMSEQ.AsInteger       := dmTelaGeralModalFichaTecnica.cdsItemIDITMSEQ.AsInteger;
    dmTelaGeralModalFichaTecnica.cdsDescQTDE.AsFloat             := dmTelaGeralModalFichaTecnica.cdsItemQTDE.AsInteger;
  end
  else
  begin
    dmTelaGeralModalFichaTecnica.cdsDesc.Edit;
    dmTelaGeralModalFichaTecnica.cdsDescDESCRICAO.AsString       := dmTelaGeralModalFichaTecnica.cdsFichaDESCRICAO.AsString;
    dmTelaGeralModalFichaTecnica.cdsDescACABAMENTO.AsString      := dmTelaGeralModalFichaTecnica.cdsFichaACABAMENTO.AsString;
    dmTelaGeralModalFichaTecnica.cdsDescCHAPA.AsFloat            := dmTelaGeralModalFichaTecnica.cdsFichaCHAPA.AsFloat;
    dmTelaGeralModalFichaTecnica.cdsDescDESENHO.AsString         := dmTelaGeralModalFichaTecnica.cdsFichaDESENHO.AsString;
    dmTelaGeralModalFichaTecnica.cdsDescDIMENSAO.AsString        := dmTelaGeralModalFichaTecnica.cdsFichaDIMENSAO.AsString;
    dmTelaGeralModalFichaTecnica.cdsDescINCLUSAOPC.AsInteger     := 1;
    dmTelaGeralModalFichaTecnica.cdsDescIDITMSEQ.AsInteger       := dmTelaGeralModalFichaTecnica.cdsItemIDITMSEQ.AsInteger;
    dmTelaGeralModalFichaTecnica.cdsDescQTDE.AsFloat             := dmTelaGeralModalFichaTecnica.cdsItemQTDE.AsInteger;
  end;

  if SQLExecuteExiste('SELECT D.IDFICHATECNICA FROM CRMITMFICHATECNICADESC D LEFT JOIN CRMFICHATECNICA F ON D.CODCOLIGADA = F.CODCOLIGADA AND D.IDFICHATECNICA = F.IDFICHATECNICA' +
                      ' WHERE D.CODCOLIGADA = '  + IntToStr(codcoligada) +
                      ' AND D.IDFICHATECNICA = ' + dmTelaGeralModalFichaTecnica.cdsFichaIDFICHATECNICA.AsString +
                      ' AND D.IDITEM = '         + IntToStr(iIdItem) +
                      ' AND D.IDMOV = '          + IntToStr(idmov) +
                      ' AND D.TIPO = '           + QuotedStr(sTipo))
  then
  begin
     SQLExecute(' UPDATE CRMITMFICHATECNICADESC SET DESCRICAO = ' + QuotedStr(dmTelaGeralModalFichaTecnica.cdsFichaDESCRICAO.AsString) + ',' +
                                              ' ACABAMENTO = '    + QuotedStr(dmTelaGeralModalFichaTecnica.cdsDescACABAMENTO.AsString) + ',' +
                                              ' CHAPA = '         + FormataFloatSQL(dmTelaGeralModalFichaTecnica.cdsDescCHAPA.AsFloat) + ',' +
                                              ' DESENHO = '       + QuotedStr(dmTelaGeralModalFichaTecnica.cdsDescDESENHO.AsString) + ',' +
                                              ' DIMENSAO = '      + QuotedStr(dmTelaGeralModalFichaTecnica.cdsDescDIMENSAO.AsString) + ',' +
                                              ' INCLUSAOPC = '    + IntToStr(dmTelaGeralModalFichaTecnica.cdsDescINCLUSAOPC.AsInteger) + ',' +
                                              ' QTDE = '          + FormataFloatSQL(dmTelaGeralModalFichaTecnica.cdsDescQTDE.AsFloat) +
                ' WHERE CODCOLIGADA = '    + IntToStr(dmTelaGeralModalFichaTecnica.cdsDescCODCOLIGADA.AsInteger) +
                  ' AND IDFICHATECNICA = ' + IntToStr(dmTelaGeralModalFichaTecnica.cdsDescIDFICHATECNICA.AsInteger) +
                  ' AND IDITEM = '         + IntToStr(dmTelaGeralModalFichaTecnica.cdsDescIDITEM.AsInteger) +
                  ' AND IDMOV = '          + IntToStr(dmTelaGeralModalFichaTecnica.cdsDescIDMOV.AsInteger) +
                  ' AND TIPO = '           + QuotedStr(dmTelaGeralModalFichaTecnica.cdsDescTIPO.AsString)
                );

//       cdsDesc.Post;
     dmTelaGeralModalFichaTecnica.cdsDesc.Cancel;
   end
   else
   //if dmTelaGeralModalFichaTecnica.cdsDesc.IsEmpty then
   begin

      SQLExecute(' INSERT INTO CRMITMFICHATECNICADESC (CODCOLIGADA, IDFICHATECNICA, IDMOV, TIPO, IDITEM, DESCRICAO, ACABAMENTO, CHAPA, DESENHO, DIMENSAO, INCLUSAOPC, IDITMSEQ, QTDE) VALUES ( '
      + IntToStr(dmTelaGeralModalFichaTecnica.cdsDescCODCOLIGADA.AsInteger) + ', '
      + IntToStr(dmTelaGeralModalFichaTecnica.cdsDescIDFICHATECNICA.AsInteger) + ', '
      + IntToStr(dmTelaGeralModalFichaTecnica.cdsDescIDMOV.AsInteger) + ', '
      + QuotedStr(dmTelaGeralModalFichaTecnica.cdsDescTIPO.AsString) + ', '
      + IntToStr(dmTelaGeralModalFichaTecnica.cdsDescIDITEM.AsInteger) + ', '
      + QuotedStr(dmTelaGeralModalFichaTecnica.cdsDescDESCRICAO.AsString) + ', '
      + QuotedStr(dmTelaGeralModalFichaTecnica.cdsDescACABAMENTO.AsString) + ', '
      + FormataFloatSQL(dmTelaGeralModalFichaTecnica.cdsDescCHAPA.AsFloat) + ', '
      + QuotedStr(dmTelaGeralModalFichaTecnica.cdsDescDESENHO.AsString) + ', '
      + QuotedStr(dmTelaGeralModalFichaTecnica.cdsDescDIMENSAO.AsString) + ', '
      + IntToStr(dmTelaGeralModalFichaTecnica.cdsDescINCLUSAOPC.AsInteger) + ', '
      + IntToStr(dmTelaGeralModalFichaTecnica.cdsDescIDITMSEQ.AsInteger) + ', '
      + FormataFloatSQL(dmTelaGeralModalFichaTecnica.cdsDescQTDE.AsFloat) + ')');

//       cdsDesc.Post;
     dmTelaGeralModalFichaTecnica.cdsDesc.Cancel;
   end;
//     else

end;

function TfrmTelaGeralModalFichaTecnica.fValidaCampos: boolean;
var
  erro: string;
begin
  result := true;
  erro := '';

  if Trim(dbDescricao.Text) = '' then
    erro := erro + 'Descrição' + #13;

  if Trim(dbDesenho.Text) = '' then
    erro := erro + 'Desenho' + #13;

  if Trim(dbChapa.Text) = '' then
    erro := erro + 'Chapa' + #13;

  if Trim(dbAcabamento.Text) = '' then
    erro := erro + 'Acabamento' + #13;

  if Trim(dbDimensao.Text) = '' then
    erro := erro + 'Dimensão' + #13;


  if Trim(Erro) <> '' then
  begin
    Application.MessageBox(PChar('Atenção, campo obrigatório:' + #13 + #13 + Erro), 'CRMi', MB_ICONWARNING);
    result := False;
  end;

end;

end.
