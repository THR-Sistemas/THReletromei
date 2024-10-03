unit untContatoProspect;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, untBaseConfirmacao, dxGDIPlusClasses,
  JvExControls, JvXPCore, JvXPButtons, Vcl.StdCtrls, Vcl.ComCtrls, Vcl.ExtCtrls,
  JvDBLookup, JvExStdCtrls, JvCombobox, JvDBCombobox, Vcl.DBCtrls, Vcl.Mask,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer,
  cxEdit, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, cxTextEdit, cxMaskEdit, cxDropDownEdit,
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox,DB;

type
  TfrmContatoProspect = class(TfrmBaseConfirmacao)
    PageControl2: TPageControl;
    TabSheet1: TTabSheet;
    GroupBox1: TGroupBox;
    Label1: TLabel;
    Label3: TLabel;
    DBEdtNome: TDBEdit;
    DBEdit1: TDBEdit;
    GroupBox2: TGroupBox;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    DBEdtFone: TDBEdit;
    DBEdit4: TDBEdit;
    DBEdit5: TDBEdit;
    DBEdit3: TDBEdit;
    GroupBox3: TGroupBox;
    DBMemo1: TDBMemo;
    TabSheet2: TTabSheet;
    GroupBox4: TGroupBox;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label13: TLabel;
    DBEdit6: TDBEdit;
    DBEdit7: TDBEdit;
    DBEdit8: TDBEdit;
    DBEdit9: TDBEdit;
    DBEdit11: TDBEdit;
    Label17: TLabel;
    Label18: TLabel;
    lcbEtd: TJvDBComboBox;
    cxDBLookupComboBox3: TcxDBLookupComboBox;
    procedure lcbEtdChange(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
    Function fAcaoOk:boolean; override;
    Function fAcaoCancelar:boolean; override;
  end;

var
  frmContatoProspect: TfrmContatoProspect;

implementation

{$R *.dfm}

uses udmProspect;

function TfrmContatoProspect.fAcaoCancelar: boolean;
begin
  result := True;
  if DmProspect.cdsContato.State in [dsInsert,dsEdit] then
    DmProspect.cdsContato.Cancel;
end;

function TfrmContatoProspect.fAcaoOk: boolean;
var Erro :String;

begin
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
  else
  begin
  if DmProspect.cdsContato.State in [dsInsert,dsEdit] then
    DmProspect.cdsContato.Post;
    result := true;
  end;
end;


procedure TfrmContatoProspect.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  frmContatoProspect := nil;
end;

procedure TfrmContatoProspect.lcbEtdChange(Sender: TObject);
begin
  inherited;
   DMProspect.cdsContatoCIDADE.Value := '';
   DmProspect.SdsCidadeContato.Close;
   DmProspect.SdsCidadeContato.DataSet.Params[0].Value := lcbEtd.Text;

  if Trim(lcbEtd.Text) <> '' then
    DmProspect.SdsCidadeContato.Open;
end;

end.
