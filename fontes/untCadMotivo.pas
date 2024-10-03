unit untCadMotivo;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, untBaseCad, JvExControls, JvLabel,
  dxGDIPlusClasses, JvXPCore, JvXPButtons, Vcl.StdCtrls, Vcl.ComCtrls,
  Vcl.ExtCtrls,DB, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore, dxSkinBlack,
  dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinPumpkin, dxSkinSeven,
  dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver,
  dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinXmas2008Blue, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox, Vcl.Mask, Vcl.DBCtrls, JvExStdCtrls,
  JvCombobox, JvDBCombobox;

type
  TfrmCadMotivo = class(TfrmBaseCad)
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    DBEdit1: TDBEdit;
    DBEdtDescricao: TDBEdit;
    DBCbTipoMotivo: TJvDBComboBox;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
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
  frmCadMotivo: TfrmCadMotivo;

implementation

{$R *.dfm}

uses udmMotivo, untPrincipal,untFuncoes;

{ TfrmCadMotivo }

procedure TfrmCadMotivo.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  frmCadMotivo := nil;
end;

procedure TfrmCadMotivo.FormCreate(Sender: TObject);
begin
  inherited;
  cdsPad := DmMotivo.cdsMotivo;
end;

procedure TfrmCadMotivo.FormShow(Sender: TObject);
begin
  inherited;
  pRegistros;
end;

function TfrmCadMotivo.fValidaCampos: boolean;
  var
  erro :string;
begin
  result := true;
  erro := '';
  if (DbEdtDescricao.Text = '') then
    erro := erro + 'Informar a Descrição;'+#13;
  if (DBCbTipoMotivo.Text = '') then
    erro := erro + 'Informar o Tipo do Motivo;'+#13;

  if (erro <> '') then
  begin
    MessageDlg(Erro+'Corrija os erros acima e tente novamente.', mtInformation, [mbOK], 0);
    result := false;
  end;
end;

procedure TfrmCadMotivo.pCancelar;
begin
  inherited;
  with dmMotivo.cdsMotivo do
    if (State in [dsInsert, dsEdit]) then
    begin
      Cancel;
      RevertRecord;
    end;
end;

procedure TfrmCadMotivo.pEditar;
begin
  inherited;
  with dmMotivo.cdsMotivo do
    if (FieldByName('IDMOTIVO').AsInteger > 0) then
      Edit;
end;

procedure TfrmCadMotivo.pExcluir;
begin
  inherited;
  with dmMotivo.cdsMotivo do
    if (FieldByName('IDMOTIVO').AsInteger > 0) then
    begin
      Delete;
      if (ApplyUpdates(0) > 0) then
        raise Exception.Create('Erro ao excluir registro');
    end;
end;

Function TfrmCadMotivo.pGravar:Boolean;
begin
  inherited;
  result := false;
  with dmMotivo.cdsMotivo do
  begin
    Post;
    if (ApplyUpdates(0) > 0) then
      raise Exception.Create('Erro ao incluir registro');
    result := true;
  end;
end;

procedure TfrmCadMotivo.pNovo;
begin
  inherited;
  with dmMotivo.cdsMotivo do
    if (State in [dsBrowse]) then
      Append
    else if (State in [dsInsert, dsEdit]) then
      raise Exception.Create('Erro salve o registro antes')
    else
      raise Exception.Create('Erro ao criar registro');
end;

procedure TfrmCadMotivo.pRefresh;
var
  chv :Integer;
begin
  inherited;
  with dmMotivo.cdsMotivo do
  begin
    chv := FieldByName('IDMOTIVO').AsInteger;
    Close;
    Params[0].Value := fGetColigada;
    Open;
    Locate('IDMOTIVO', chv, []);
  end;
end;

procedure TfrmCadMotivo.pSetaDireitos;
begin
  inherited;
  btnAdicionar.Enabled := frmprincipal.A070302.Enabled;
  btnEditar.Enabled := frmprincipal.A070303.Enabled;
  DmMotivo.DsMotivo.AutoEdit := frmprincipal.A070303.Enabled;
  btnExcluir.Enabled := frmprincipal.A070304.Enabled;
  btnConfirmar.Enabled := frmprincipal.A070301.Enabled;
end;


end.
