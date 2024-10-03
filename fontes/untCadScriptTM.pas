unit untCadScriptTM;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, untBaseCad, JvExControls, JvLabel,
  dxGDIPlusClasses, JvXPCore, JvXPButtons, Vcl.StdCtrls, Vcl.ComCtrls,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinPumpkin, dxSkinSeven,
  dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver,
  dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinXmas2008Blue, cxTextEdit, cxMemo, cxDBEdit, Vcl.Mask, Vcl.DBCtrls,DB,
  dxSkinMetropolis, dxSkinMetropolisDark, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light;

type
  TfrmCadScriptTM = class(TfrmBaseCad)
    Label6: TLabel;
    DbEdtId: TDBEdit;
    DBEdtTitulo: TDBEdit;
    Label7: TLabel;
    cxDBMemo1: TcxDBMemo;
    Label3: TLabel;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure pSetaDireitos; override;
    //
    procedure pNovo; override;
    procedure pEditar; override;
    procedure pExcluir; override;
    procedure pRefresh; override;
    //--
    Function fValidaCampos :boolean; override;
    Function pGravar:Boolean; override;
    procedure pCancelar; override;
  end;

var
  frmCadScriptTM: TfrmCadScriptTM;

implementation

{$R *.dfm}

uses udmScriptTM, untPrincipal,untFuncoes;

procedure TfrmCadScriptTM.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  frmCadScriptTM := nil;
end;

procedure TfrmCadScriptTM.FormCreate(Sender: TObject);
begin
  inherited;
  cdsPad := DmScriptTM.cdsScriptTM;
end;

procedure TfrmCadScriptTM.FormShow(Sender: TObject);
begin
  inherited;
  pRegistros;
end;

function TfrmCadScriptTM.fValidaCampos: boolean;
  var
  erro :string;
begin
  result := true;
  erro := '';
  if (DBEdtTitulo.Text = '') then
    erro := erro + 'Informar o Título;'+#13;

  if (erro <> '') then
  begin
    MessageDlg(Erro+'Corrija os erros acima e tente novamente.', mtInformation, [mbOK], 0);
    result := false;
  end;
end;

procedure TfrmCadScriptTM.pCancelar;
begin
  inherited;
  with dmScriptTM.cdsScriptTM do
    if (State in [dsInsert, dsEdit]) then
    begin
      Cancel;
      RevertRecord;
    end;
end;

procedure TfrmCadScriptTM.pEditar;
begin
  inherited;
  with dmScriptTM.cdsScriptTM do
    if (FieldByName('IDScriptTM').AsInteger > 0) then
      Edit;
end;

procedure TfrmCadScriptTM.pExcluir;
begin
  inherited;
  with dmScriptTM.cdsScriptTM do
    if (FieldByName('IDScriptTM').AsInteger > 0) then
    begin
      Delete;
      if (ApplyUpdates(0) > 0) then
        raise Exception.Create('Erro ao excluir registro');
    end;
end;

Function TfrmCadScriptTM.pGravar:Boolean;
begin
  inherited;
  result := false;
  with dmScriptTM.cdsScriptTM do
  begin
    Post;
    if (ApplyUpdates(0) > 0) then
      raise Exception.Create('Erro ao incluir registro');
    result := true;
  end;
end;

procedure TfrmCadScriptTM.pNovo;
begin
  inherited;
  with dmScriptTM.cdsScriptTM do
    if (State in [dsBrowse]) then
      Append
    else if (State in [dsInsert, dsEdit]) then
      raise Exception.Create('Erro salve o registro antes')
    else
      raise Exception.Create('Erro ao criar registro');
end;

procedure TfrmCadScriptTM.pRefresh;
var
  chv :Integer;
begin
  inherited;
  with dmScriptTM.cdsScriptTM do
  begin
    chv := FieldByName('IDScriptTM').AsInteger;
    Close;
    Params[0].Value := fGetColigada;
    Open;
    Locate('IDScriptTM', chv, []);
  end;
end;

procedure TfrmCadScriptTM.pSetaDireitos;
begin
  inherited;
  btnAdicionar.Enabled := frmprincipal.A070602.Enabled;
  btnEditar.Enabled := frmprincipal.A070603.Enabled;
  dmScriptTM.DsScriptTM.AutoEdit := frmprincipal.A070603.Enabled;
  btnExcluir.Enabled := frmprincipal.A070604.Enabled;
  btnConfirmar.Enabled := frmprincipal.A070601.Enabled;
end;

end.
