unit untDefaultsContabeis;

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
  Vcl.ExtCtrls, dxGDIPlusClasses, JvExControls, JvXPCore, JvXPButtons;

type
  TfrmDefaultsContabeis = class(TfrmBase)
    pDebito: TPanel;
    pbtDebito: TPanel;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    pCredito: TPanel;
    pbtCredito: TPanel;
    cxGrid2: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridLevel1: TcxGridLevel;
    pnlSair: TPanel;
    btEditarDebito: TJvXPButton;
    btInserirDebito: TJvXPButton;
    btExcluirDebito: TJvXPButton;
    btEditarCredito: TJvXPButton;
    btInserirCredito: TJvXPButton;
    btExcluirCredito: TJvXPButton;
    btSair: TJvXPButton;
    cxGrid1DBTableView1CODCONTA: TcxGridDBColumn;
    cxGrid1DBTableView1REDUZIDO: TcxGridDBColumn;
    cxGrid1DBTableView1DESCRICAO: TcxGridDBColumn;
    cxGrid1DBTableView1PERCENTUAL: TcxGridDBColumn;
    cxGrid1DBTableView1CODFILIAL: TcxGridDBColumn;
    cxGrid1DBTableView1CODHISTP: TcxGridDBColumn;
    cxGrid1DBTableView1CLASSCONTA: TcxGridDBColumn;
    cxGridDBTableView1CODCONTA: TcxGridDBColumn;
    cxGridDBTableView1REDUZIDO: TcxGridDBColumn;
    cxGridDBTableView1DESCRICAO: TcxGridDBColumn;
    cxGridDBTableView1PERCENTUAL: TcxGridDBColumn;
    cxGridDBTableView1CODFILIAL: TcxGridDBColumn;
    cxGridDBTableView1CODHISTP: TcxGridDBColumn;
    cxGridDBTableView1CLASSCONTA: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure btInserirDebitoClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btEditarDebitoClick(Sender: TObject);
    procedure btExcluirDebitoClick(Sender: TObject);
    procedure btInserirCreditoClick(Sender: TObject);
    procedure btEditarCreditoClick(Sender: TObject);
    procedure btExcluirCreditoClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormShow(Sender: TObject);
    procedure btSairClick(Sender: TObject);
    procedure cxGrid1DBTableView1DblClick(Sender: TObject);
    procedure cxGridDBTableView1DblClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    pagrec : integer;
  end;

var
  frmDefaultsContabeis: TfrmDefaultsContabeis;

implementation

{$R *.dfm}

uses udmDefaultsContabeis, udmFCFO, untFuncoes, udmPrincipal, untPrincipal,
  udmTelaGeralModalContaContabil, untTelaGeralModalContaContabil;

procedure TfrmDefaultsContabeis.btEditarCreditoClick(Sender: TObject);
begin
  inherited;
  if dmDefaultsContabeis.cdsDebito.IsEmpty then exit;

  Application.CreateForm( TfrmTelaGeralModalContaContabil, frmTelaGeralModalContaContabil );
  with dmTelaGeralModalContaContabil do
  begin
    cdsConta.Close;
    cdsConta.Params[0].Value := dmFCFO.cdsFCFOCODCFO.Value;
    cdsConta.Params[1].Value := fGetColigada;
    cdsConta.Params[2].Value := 2;
    cdsConta.Params[3].Value := dmDefaultsContabeis.cdsCredito.FieldByName('IDCFOCONT').Value;
    cdsConta.Open;

    cdsConta.edit;
  end;
  frmTelaGeralModalContaContabil.dbPerc.Value := dmDefaultsContabeis.cdsCredito.FieldByName('PERCENTUAL').Value;

  frmTelaGeralModalContaContabil.ShowModal;
  dmDefaultsContabeis.cdsCredito.Close;
  dmDefaultsContabeis.cdsCredito.Open;
end;

procedure TfrmDefaultsContabeis.btEditarDebitoClick(Sender: TObject);
begin
  inherited;
  if dmDefaultsContabeis.cdsDebito.IsEmpty then exit;

  Application.CreateForm( TfrmTelaGeralModalContaContabil, frmTelaGeralModalContaContabil );
  with dmTelaGeralModalContaContabil do
  begin
    cdsConta.Close;
    cdsConta.Params[0].Value := dmFCFO.cdsFCFOCODCFO.Value;
    cdsConta.Params[1].Value := fGetColigada;
    cdsConta.Params[2].Value := 1;
    cdsConta.Params[3].Value := dmDefaultsContabeis.cdsDebito.FieldByName('IDCFOCONT').Value;
    cdsConta.Open;

    cdsConta.edit;
  end;
  frmTelaGeralModalContaContabil.dbPerc.Value := dmDefaultsContabeis.cdsDebito.FieldByName('PERCENTUAL').Value;
  frmTelaGeralModalContaContabil.ShowModal;
  dmDefaultsContabeis.cdsDebito.Close;
  dmDefaultsContabeis.cdsDebito.Open;
end;

procedure TfrmDefaultsContabeis.btExcluirCreditoClick(Sender: TObject);
begin
  inherited;
  if dmDefaultsContabeis.cdsCredito.IsEmpty then exit;

  if ( Application.MessageBox( 'Aviso: Confirma Exclusão?','CRMi',MB_YESNO+MB_ICONQUESTION ) = mrYes ) then
  begin
    with dmPrincipal do
    begin
      sqlAux1.Close;
      sqlAux1.CommandText := ' DELETE FCFOCONT WHERE CODCOLIGADA = ' + IntToStr( fGetColigada ) +
                             ' AND IDCFOCONT = ' + IntToStr( dmDefaultsContabeis.cdsCredito.FieldByName('IDCFOCONT').VALUE );
      sqlAux1.ExecSQL;
    end;
    dmDefaultsContabeis.cdsCredito.Close;
    dmDefaultsContabeis.cdsCredito.Open;
  end;
end;

procedure TfrmDefaultsContabeis.btExcluirDebitoClick(Sender: TObject);
begin
  inherited;
  if dmDefaultsContabeis.cdsDebito.IsEmpty then exit;

  if ( Application.MessageBox( ' Aviso: Confirma Exclusão?','CRMi',MB_YESNO+MB_ICONQUESTION ) = mrYes ) then
  begin
    with dmPrincipal do
    begin
      sqlAux1.Close;
      sqlAux1.CommandText := ' DELETE FCFOCONT WHERE CODCOLIGADA = ' + IntToStr( fGetColigada ) +
                             ' AND IDCFOCONT = ' + IntToStr( dmDefaultsContabeis.cdsDebito.FieldByName('IDCFOCONT').VALUE );
      sqlAux1.ExecSQL;
    end;
    dmDefaultsContabeis.cdsDebito.Close;
    dmDefaultsContabeis.cdsDebito.Open;
  end;
end;

procedure TfrmDefaultsContabeis.btInserirCreditoClick(Sender: TObject);
begin
  inherited;
  Application.CreateForm( TfrmTelaGeralModalContaContabil, frmTelaGeralModalContaContabil );

  with dmTelaGeralModalContaContabil do
  begin
    cdsConta.Close;
    cdsConta.Open;

    cdsConta.Append;
    cdsContaPAGREC.Value := PAGREC;
    cdsContaTIPO.Value := 2;
    frmTelaGeralModalContaContabil.dbPerc.Value := 100;
    cdsContaCODCFO.Value := dmFCFO.cdsFCFOCODCFO.Value;
    cdsContaCODCOLCFO.Value := dmFCFO.cdsFCFOCODCOLIGADA.Value;
  end;
  frmTelaGeralModalContaContabil.ShowModal;
  dmDefaultsContabeis.cdsCredito.Close;
  dmDefaultsContabeis.cdsCredito.Open;
end;

procedure TfrmDefaultsContabeis.btInserirDebitoClick(Sender: TObject);
begin
  inherited;
  Application.CreateForm( TfrmTelaGeralModalContaContabil, frmTelaGeralModalContaContabil );
  with dmTelaGeralModalContaContabil do
  begin
    cdsConta.Close;
    cdsConta.Params[0].Value := dmFCFO.cdsFCFOCODCFO.Value;
    cdsConta.Params[1].Value := fGetColigada;
    cdsConta.Params[2].Value := 1;  // tipo
    cdsConta.Params[3].Value := dmDefaultsContabeis.cdsDebito.FieldByName('IDCFOCONT').Value;
    cdsConta.Open;

    cdsConta.Append;
    cdsContaPAGREC.Value := pagrec;
    cdsContaTIPO.Value := 1;
    frmTelaGeralModalContaContabil.dbPerc.Value := 100;
    cdsContaCODCFO.Value := dmFCFO.cdsFCFOCODCFO.Value;
    cdsContaCODCOLCFO.Value := dmFCFO.cdsFCFOCODCOLIGADA.Value;
  end;
  frmTelaGeralModalContaContabil.ShowModal;
  dmDefaultsContabeis.cdsDebito.Close;
  dmDefaultsContabeis.cdsDebito.Open;
end;

procedure TfrmDefaultsContabeis.btSairClick(Sender: TObject);
begin
  inherited;
  Close;
end;

procedure TfrmDefaultsContabeis.cxGrid1DBTableView1DblClick(Sender: TObject);
begin
  inherited;
  if frmPrincipal.A060802.Enabled then
    btEditarDebitoClick(Sender);
end;

procedure TfrmDefaultsContabeis.cxGridDBTableView1DblClick(Sender: TObject);
begin
  inherited;
  if frmPrincipal.A060805.Enabled then
    btEditarCreditoClick(Sender);
end;

procedure TfrmDefaultsContabeis.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  frmDefaultsContabeis := nil;
  FreeAndNil(dmDefaultsContabeis);
end;

procedure TfrmDefaultsContabeis.FormCreate(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TdmDefaultsContabeis, dmDefaultsContabeis);
end;

procedure TfrmDefaultsContabeis.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  with frmPrincipal do
  begin
    if (Shift = [ssCtrl]) and (Key = 46) then
    begin
       //impede a função das teclas Ctrl->Delete
      if ( A060803.Enabled ) and ( cxGrid1DBTableView1.Focused )  Then
        btExcluirDebitoClick( Sender )
      else if ( A060806.Enabled ) and ( cxGridDBTableView1.Focused ) then
        btExcluirCreditoClick( Sender );
    end
    else if (Shift = [ssCtrl]) and (Key = 13) then
    begin
      //tecla-se Enter para assumir Alteração de Registro
      if ( A060802.Enabled ) and ( cxGrid1DBTableView1.Focused ) Then
        btEditarDebitoClick( sender )
      else if ( A060805.Enabled ) and ( cxGridDBTableView1.Focused ) then
        //tecla-se Enter para assumir Alteração de Registro
        btEditarCreditoClick( sender );
    end
    else if (Shift = [ssCtrl]) and (Key = 45) then
    begin
      //tecla-se Enter para assumir Insercao de Registro
      if ( A060801.Enabled ) and ( cxGrid1DBTableView1.Focused ) Then
        btInserirDebitoClick( sender )
      else if ( A060804.Enabled ) and ( cxGridDBTableView1.Focused ) then
        //tecla-se Enter para assumir Insercao de Registro
        btInserirCreditoClick( sender );
    end;
  end;
end;

procedure TfrmDefaultsContabeis.FormShow(Sender: TObject);
begin
  inherited;
  btInserirDebito.Enabled := frmPrincipal.A060801.Enabled;
  btEditarDebito.Enabled  := frmPrincipal.A060802.Enabled;
  btExcluirDebito.Enabled := frmPrincipal.A060803.Enabled;
  btInserirCredito.Enabled := frmPrincipal.A060804.Enabled;
  btEditarCredito.Enabled  := frmPrincipal.A060805.Enabled;
  btExcluirCredito.Enabled := frmPrincipal.A060806.Enabled;
end;

end.
