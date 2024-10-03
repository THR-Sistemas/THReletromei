unit untRelFollowUp;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, untBase, Vcl.ComCtrls, Vcl.ExtCtrls,
  dxGDIPlusClasses, JvExControls, JvXPCore, JvXPButtons, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore,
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
  cxTextEdit, cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, Vcl.StdCtrls, Vcl.Mask, JvExMask, JvToolEdit;

type
  TfrmRelFollowUp = class(TfrmBase)
    Panel1: TPanel;
    btnSair: TJvXPButton;
    btnImprimir: TJvXPButton;
    Panel2: TPanel;
    Label1: TLabel;
    dtInicialRelFollow: TJvDateEdit;
    Label2: TLabel;
    dtFinalRelFollow: TJvDateEdit;
    Label3: TLabel;
    edt_CODUSUARIO: TEdit;
    edt_NOME: TEdit;
    procedure btnSairClick(Sender: TObject);
    procedure edt_CODUSUARIOExit(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnImprimirClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
    sAux: string;
  public
    { Public declarations }
  end;

var
  frmRelFollowUp: TfrmRelFollowUp;

implementation

{$R *.dfm}

uses untFuncoes, udmRelFollowUp;

procedure TfrmRelFollowUp.btnImprimirClick(Sender: TObject);
begin
  inherited;
  if edt_CODUSUARIO.Text = '' then
    sAux := 'TODOS'
  else
    sAux := edt_CODUSUARIO.Text;

  with dmRelFollowUp do
  begin
    sqlColigada.Close;
    sqlColigada.Open;

    qRelFollowUp.Close;
    qRelFollowUp.ParamByName('DATAINICIAL').AsDateTime := dtInicialRelFollow.Date;
    qRelFollowUp.ParamByName('DATAFINAL').AsDateTime := dtFinalRelFollow.Date;
    qRelFollowUp.ParamByName('CODUSUARIO1').AsString := sAux;
    qRelFollowUp.ParamByName('CODUSUARIO2').AsString := sAux;
    qRelFollowUp.Open;

    if not qRelFollowUp.IsEmpty then
      frxRelFollowUp.ShowReport
    else
      Application.MessageBox('Não existe dados para exibição!', 'CRMi', MB_ICONINFORMATION);
  end;
end;

procedure TfrmRelFollowUp.btnSairClick(Sender: TObject);
begin
  inherited;
  Close;
end;

procedure TfrmRelFollowUp.edt_CODUSUARIOExit(Sender: TObject);
begin
  inherited;
  if TEdit(Sender).Modified then
    PesquisaCodDescricao(edt_CODUSUARIO, edt_NOME, 'CRMUSUARIO', '', '', Sender, false);

  edt_CODUSUARIO.Modified := false;
  edt_NOME.Modified := false;
end;

procedure TfrmRelFollowUp.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  FreeAndNil(dmRelFollowUp);
  frmRelFollowUp := nil;
end;

procedure TfrmRelFollowUp.FormCreate(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TdmRelFollowUp, dmRelFollowUp);
end;

procedure TfrmRelFollowUp.FormShow(Sender: TObject);
begin
  inherited;
  dtInicialRelFollow.Date := trunc(Now) - 7;
  dtFinalRelFollow.Date := trunc(Now);
  Left := Mouse.CursorPos.X;
  Top  := Mouse.CursorPos.Y;
end;

end.
