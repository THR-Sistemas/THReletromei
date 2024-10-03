unit untCadRegiao;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, untBaseCad, JvExControls, JvLabel,
  dxGDIPlusClasses, JvXPCore, JvXPButtons, Vcl.StdCtrls, Vcl.ComCtrls,
  Vcl.ExtCtrls, Vcl.Mask, Vcl.DBCtrls, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, dxSkinsCore, dxSkinBlack, dxSkinBlue,
  dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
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
  cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid;

type
  TfrmCadRegiao = class(TfrmBaseCad)
    PageControl2: TPageControl;
    TabSheet1: TTabSheet;
    RxLabel3: TLabel;
    RxLabel1: TLabel;
    dbCodigo: TDBEdit;
    dbDescricao: TDBEdit;
    GroupBox5: TGroupBox;
    Panel5: TPanel;
    btInserirMunicipio: TJvXPButton;
    btExcluirMunicipio: TJvXPButton;
    Panel6: TPanel;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    pnlMunicipio: TJvCaptionPanel;
    Label3: TLabel;
    dbe_CODMUNICIPIO: TDBEdit;
    dbe_NOMEMUNICIPIO: TDBEdit;
    Panel3: TPanel;
    JvXPButton3: TJvXPButton;
    JvXPButton4: TJvXPButton;
    cxGrid1DBTableView1CODMUNICIPIO: TcxGridDBColumn;
    cxGrid1DBTableView1NOMEMUNICIPIO: TcxGridDBColumn;
    cxGrid1DBTableView1CODETDMUNICIPIO: TcxGridDBColumn;
    dbe_CODETDMUNICIPIO: TDBEdit;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure dbe_CODMUNICIPIOExit(Sender: TObject);
    procedure btInserirMunicipioClick(Sender: TObject);
    procedure JvXPButton4Click(Sender: TObject);
    procedure JvXPButton3Click(Sender: TObject);
    procedure btEditarMunicipioClick(Sender: TObject);
    procedure btExcluirMunicipioClick(Sender: TObject);
  private
    { Private declarations }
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
  frmCadRegiao: TfrmCadRegiao;

implementation

{$R *.dfm}
uses udmRegiao, untFuncoes, untPrincipal,udmPrincipal, Data.SqlExpr;

{ TfrmCadRegiao }

procedure TfrmCadRegiao.btEditarMunicipioClick(Sender: TObject);
begin
  inherited;
  AlinharPanel(frmCadRegiao,pnlMunicipio,True);
  pnlMunicipio.Visible := True;
end;

procedure TfrmCadRegiao.btExcluirMunicipioClick(Sender: TObject);
begin
  inherited;
  if not dmRegiao.cdsMunicipio.IsEmpty then
  begin
    if Application.MessageBox('Confirma a exclusão deste Município ? ','CRM',mb_yesno + mb_iconquestion) = idyes then
    begin
      dmRegiao.cdsMunicipio.Delete;
      if dmRegiao.cdsMunicipio.ApplyUpdates(0) = 0 then
        dmRegiao.cdsMunicipio.ApplyUpdates(0);
    end;
  end;
end;

procedure TfrmCadRegiao.btInserirMunicipioClick(Sender: TObject);
begin
  inherited;
   if dmRegiao.cdsRegiao.State in [dsInsert,dsEdit] then
   begin
      btnConfirmarClick(nil);
   end;

   dmRegiao.cdsMunicipio.Append;

   AlinharPanel(frmCadRegiao,pnlMunicipio,True);
   pnlMunicipio.Visible := True;
end;

procedure TfrmCadRegiao.dbe_CODMUNICIPIOExit(Sender: TObject);
begin
  inherited;
  if TDBEdit(Sender).Modified then
   with dmRegiao do
   begin
       Pesquisa(cdsMunicipio, 'GMUNICIPIO','CODMUNICIPIO',['CODMUNICIPIO','NOMEMUNICIPIO','CODETDMUNICIPIO'],['CODMUNICIPIO','NOMEMUNICIPIO','CODETDMUNICIPIO'],['Código','Nome','UF'],'', Sender, false, false)
   end;
  dbe_CODMUNICIPIO.Modified := false;
  dbe_NOMEMUNICIPIO.Modified := false;
end;

procedure TfrmCadRegiao.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  frmCadRegiao := nil;
end;

procedure TfrmCadRegiao.FormCreate(Sender: TObject);
begin
  inherited;
  cdsPad := dmRegiao.cdsRegiao;
end;

procedure TfrmCadRegiao.FormShow(Sender: TObject);
begin
  inherited;
  pRegistros;
end;

function TfrmCadRegiao.fValidaCampos: boolean;
var
  erro: string;
begin
  result := true;
  erro := '';

  if Trim(dbCodigo.Text) = '' then
    erro := erro + 'Código' + #13;

  if Trim(dbDescricao.Text) = '' then
    erro := erro + 'Descrição' + #13;


  if Trim(Erro) <> '' then
  begin
    Application.MessageBox(PChar('Atenção, campo obrigatório:' + #13 + #13 + Erro), 'CRMi', MB_ICONWARNING);
    result := False;
  end;

end;

procedure TfrmCadRegiao.JvXPButton3Click(Sender: TObject);
var
  erro: string;
  qAux :TSQLQuery;
begin
  inherited;
   if Trim(dbe_CODMUNICIPIO.Text) = '' then
    erro := erro + 'Município' + #13;

   if Trim(Erro) <> '' then
   begin
     Application.MessageBox(PChar('Atenção, campo obrigatório:' + #13 + #13 + Erro), 'CRMi', MB_ICONWARNING);
     Exit;
   end;

   if dmRegiao.cdsMunicipio.State = dsInsert then
   begin
     CriaQuery(qAux);

     qAux.SQL.Text := ' SELECT * FROM CRMMUNICIPIOREGIAO WHERE CODMUNICIPIO = :CODMUNICIPIO ' +
                      ' AND CODETDMUNICIPIO = :CODETDMUNICIPIO ';

     qAux.ParamByName('CODMUNICIPIO').AsString := dmRegiao.cdsMunicipioCODMUNICIPIO.AsString;
     qAux.ParamByName('CODETDMUNICIPIO').AsString := dmRegiao.cdsMunicipioCODETDMUNICIPIO.AsString;

     qAux.Open;

     if not qAux.IsEmpty then
     begin
        Application.MessageBox('Este município já esta anexado a uma região. Verifique!!','CRMi', MB_ICONWARNING);
        Exit;
     end;

   end;


   if dmRegiao.cdsMunicipio.State in [dsInsert,dsEdit]  then
     dmRegiao.cdsMunicipio.Post;

   pnlMunicipio.Visible := False;
end;

procedure TfrmCadRegiao.JvXPButton4Click(Sender: TObject);
begin
  inherited;
  if dmRegiao.cdsMunicipio.State in [dsInsert,dsEdit]  then
    dmRegiao.cdsMunicipio.Cancel;

  pnlMunicipio.Visible := False;
end;

procedure TfrmCadRegiao.pCancelar;
begin
  inherited;
  with dmRegiao.cdsRegiao do
    if (State in [dsInsert, dsEdit]) then
    begin
      Cancel;
      RevertRecord;
    end;
end;

procedure TfrmCadRegiao.pEditar;
begin
  inherited;
  with dmRegiao.cdsRegiao do
    if (FieldByName('IDRegiao').AsInteger > 0) then
      Edit;
end;

procedure TfrmCadRegiao.pExcluir;
var
  txt :string;
begin
  inherited;
  with dmRegiao do
  begin
    Try
      txt := ' DELETE FROM CRMMUNICIPIOREGIAO ' +
             '  WHERE IDREGIAO = ' + IntToStr(cdsRegiaoIDRegiao.AsInteger);
      pExec(txt);

      with dmRegiao.cdsRegiao do
      begin
        Delete;
        if ApplyUpdates(0) > 0 then
          raise Exception.Create('Erro ao Excluir Registro.');
      end;

      btnAtualizarClick(Nil);
    Except
    End;
  end;
end;

function TfrmCadRegiao.pGravar: boolean;
begin
  result := false;
  with dmRegiao do
  begin
    cdsRegiao.Post;
    if (cdsRegiao.ApplyUpdates(0) > 0) then
      raise Exception.Create('Erro ao incluir registro');
    result := true;
  end;
end;

procedure TfrmCadRegiao.pNovo;
begin
  inherited;
  with dmRegiao.cdsRegiao do
  if (State in [dsBrowse]) then
     Append
  else if (State in [dsInsert, dsEdit]) then
    raise Exception.Create('Erro salve o registro antes')
  else // if State in [dsInactive] then
    raise Exception.Create('Erro ao criar registro');
end;

procedure TfrmCadRegiao.pRefresh;
var
  chv: integer;
begin
  inherited;

  with dmRegiao.cdsRegiao do
  begin
    chv := FieldByName('IDREGIAO').AsInteger;
    Close;
    Open;
    Locate('IDREGIAO', chv, []);
  end;
end;

procedure TfrmCadRegiao.pSetaDireitos;
begin
  inherited;
  btnAdicionar.Enabled := frmPrincipal.A061401.Enabled;
  btnEditar.Enabled := frmPrincipal.A061403.Enabled;
  dmRegiao.dtsRegiao.AutoEdit := frmPrincipal.A061403.Enabled;
  btnExcluir.Enabled := frmPrincipal.A061404.Enabled;
  btnAtualizar.Enabled := frmPrincipal.A061405.Enabled;
end;



end.
