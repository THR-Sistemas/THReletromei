unit untCadContatos;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, untBaseCad, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore,
  dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, cxTextEdit, cxMaskEdit, cxDropDownEdit,
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, Vcl.StdCtrls, JvExStdCtrls,
  JvCombobox, JvDBCombobox, Vcl.DBCtrls, Vcl.Mask, JvExControls, JvLabel,
  dxGDIPlusClasses, JvXPCore, JvXPButtons, Vcl.ComCtrls, Vcl.ExtCtrls,DB,
  dxSkinMetropolis, dxSkinMetropolisDark, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light;

type
  TfrmCadContatos = class(TfrmBaseCad)
    PageControl2: TPageControl;
    TabSheet1: TTabSheet;
    GroupBox1: TGroupBox;
    Label3: TLabel;
    Label4: TLabel;
    DBEdtNome: TDBEdit;
    DBEdit1: TDBEdit;
    GroupBox2: TGroupBox;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    DBEdtFone: TDBEdit;
    DBEdit4: TDBEdit;
    DBEdit5: TDBEdit;
    DBEdit3: TDBEdit;
    GroupBox3: TGroupBox;
    DBMemo1: TDBMemo;
    TabSheet2: TTabSheet;
    GroupBox4: TGroupBox;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label17: TLabel;
    Label18: TLabel;
    DBEdit6: TDBEdit;
    DBEdit7: TDBEdit;
    DBEdit8: TDBEdit;
    DBEdit9: TDBEdit;
    DBEdit11: TDBEdit;
    lcbEtd: TJvDBComboBox;
    cxDBLookupComboBox3: TcxDBLookupComboBox;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure pNovo; override;
    procedure pEditar; override;
    procedure pExcluir; override;
    procedure pRefresh; override;
    //--
    Function fValidaCampos :boolean; override;
    Function pGravar:Boolean; override;
    procedure pCancelar; override;
    procedure pSetaDireitos; override;
  end;

var
  frmCadContatos: TfrmCadContatos;

implementation

{$R *.dfm}
uses uDmProspect, untPrincipal,untFuncoes, untCadProspect;

{ TfrmBaseCad1 }

procedure TfrmCadContatos.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  frmCadContatos := Nil;
end;

procedure TfrmCadContatos.FormCreate(Sender: TObject);
begin
  inherited;
  cdsPad := DmProspect.cdsContato;
end;

procedure TfrmCadContatos.FormShow(Sender: TObject);
begin
  inherited;
  pRegistros;
end;

function TfrmCadContatos.fValidaCampos: boolean;
var
 Erro :String;

begin
  result := True;
  erro := '';
  //
  if (DBEdtNome.Text = '') then
    erro := erro + 'Informar o Nome do Contato;'+#13;

  if (DBEdtFone.Text = '') then
    erro := erro + 'Informar o Telefone do Contato;'+#13;

  //
  if (erro <> '') then
  begin
    MessageDlg(Erro+'Corrija os erros acima e tente novamente.', mtInformation, [mbOK], 0);
    result := false;
  end
end;

procedure TfrmCadContatos.pCancelar;
begin
  inherited;
  with dmProspect.cdsContato do
  if (State in [dsInsert, dsEdit]) then
  begin
    Cancel;
    RevertRecord;
  end;
end;

procedure TfrmCadContatos.pEditar;
begin
  inherited;
  with dmProspect.cdsContato do
  if (FieldByName('NSEQ').AsInteger > 0) then
      Edit;
end;

procedure TfrmCadContatos.pExcluir;
begin
  inherited;
  with dmProspect.cdsContato do
  if (FieldByName('NSEQ').AsInteger > 0) then
  begin
    Delete;
    if (ApplyUpdates(0) > 0) then
      raise Exception.Create('Erro ao excluir registro');
  end;
end;

function TfrmCadContatos.pGravar: Boolean;
var
  chv :Integer;
begin
  inherited;
  result := false;
  with dmProspect.cdsContato do
  begin
    if state in [dsInsert,dsEdit]  then
    begin
      Post;
      chv := FieldByName('NSEQ').AsInteger;
      DisableControls;


      if Assigned(frmCadProspect) then
        frmCadProspect.btnConfirmarClick(nil)
      else
        dmProspect.cdsProspect.ApplyUpdates(0);

      Locate('NSEQ', chv, []);
      EnableControls;
    end;
    result := true;
  end;
end;

procedure TfrmCadContatos.pNovo;
begin
  inherited;
  with dmProspect.cdsContato do
  if (State in [dsBrowse]) then
    Append
  else if (State in [dsInsert, dsEdit]) then
    raise Exception.Create('Erro salve o registro antes')
  else
    raise Exception.Create('Erro ao criar registro');
end;

procedure TfrmCadContatos.pRefresh;
var
  chv :Integer;
begin
  inherited;
  with dmProspect.cdsContato do
  begin
    chv := FieldByName('NSEQ').AsInteger;
    Close;
    Params[0].Value := fGetColigada;
    Open;
    Locate('NSEQ', chv, []);
  end;
end;

procedure TfrmCadContatos.pSetaDireitos;
begin
  inherited;
  btnAdicionar.Enabled := frmprincipal.A070102.Enabled;
  btnEditar.Enabled := frmprincipal.A070103.Enabled;
  dmProspect.DsProspect.AutoEdit := frmprincipal.A070103.Enabled;
  btnExcluir.Enabled := frmprincipal.A070104.Enabled;
  btnConfirmar.Enabled := frmprincipal.A070101.Enabled;
end;

end.
