unit untVisaoPerfil;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, untBaseVisao, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, StdCtrls, cxGridLevel, cxClasses,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, ComCtrls, dxGDIPlusClasses, JvExControls, JvXPCore, JvXPButtons,
  JvLabel, ExtCtrls, JvExStdCtrls, JvMemo, dxSkinsCore, dxSkinTheAsphaltWorld,
  dxSkinscxPCPainter, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, cxNavigator;

type
  TfrmVisaoPerfil = class(TfrmBaseVisao)
    cxGrid1DBTableView1NOME: TcxGridDBColumn;
    cxGrid1DBTableView1CODPERFIL: TcxGridDBColumn;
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
    Procedure pAbrirTela;
  end;

var
  frmVisaoPerfil: TfrmVisaoPerfil;

implementation

uses untCadPerfil, udmPerfil, untFuncoes, untPrincipal, udmPrincipal;

{$R *.dfm}

{ TfrmVisaoPerfil }

procedure TfrmVisaoPerfil.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  if frmCadPerfil <> nil then
    frmCadPerfil.Close;
  frmVisaoPerfil := nil;
  FreeAndNil(dmPerfil);
end;

procedure TfrmVisaoPerfil.FormCreate(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TdmPerfil, dmPerfil);
  cdsPad := dmPerfil.cdsPerfil;
  sqlPad := dmPerfil.sqlPerfil;
  Tabela := 'CRMPERFIL';
end;

procedure TfrmVisaoPerfil.FormShow(Sender: TObject);
begin
  inherited;
  pRefresh;
  btnFiltrar.Visible := false;
end;

procedure TfrmVisaoPerfil.pAbrirTela;
begin
  pAbreCadastro(TfrmCadPerfil,frmCadPerfil);
end;

procedure TfrmVisaoPerfil.pEditar;
begin
  inherited;
  if (dmPerfil.cdsPerfil.RecNo <= 0) then
    Exit;

  pAbrirTela;
end;

procedure TfrmVisaoPerfil.pExcluir;
begin
  inherited;
  with dmPrincipal.sqlAux1 do
  begin
    Close;
    CommandText := ' SELECT * FROM CRMACESSO WHERE CODPERFIL = ' + QuotedStr(dmPerfil.cdsPerfilCODPERFIL.Value) +
                   ' AND CODCOLIGADA = ' + IntToStr( fGetColigada );
    Open;

    if not IsEmpty then
    begin
      Application.MessageBox('Aviso: Relacionamento Identificado !', 'CRMi', MB_ICONHAND or MB_OK);
      exit;
    end;
  end;

  with dmPerfil.cdsPerfil do
  begin
    Delete;
    if ApplyUpdates(0) > 0 then
      raise Exception.Create('Erro ao Excluir Registro.');
  end;
end;

procedure TfrmVisaoPerfil.pNovo;
begin
  inherited;
  pAbrirTela;
end;

procedure TfrmVisaoPerfil.pRefresh;
var
  chv :string;
begin
  inherited;
  chv := '';
  with dmPerfil.cdsPerfil do
  begin
    if Active then
      chv := FieldByName('CODPERFIL').AsString;

    Close;
    Params[0].Value := fGetColigada;
    Open;

    if (chv <> '') then
      Locate('CODPERFIL', chv, []);
  end;
  pRegistros;
end;

procedure TfrmVisaoPerfil.pSetaDireitos;
begin
  inherited;
  btnAdicionar.Enabled := frmprincipal.A020201.Enabled;
  btnEditar.Enabled := frmprincipal.A020204.Enabled;
  dmPerfil.dtsPerfil.AutoEdit := frmprincipal.A020204.Enabled;
  btnExcluir.Enabled := frmprincipal.A020203.Enabled;
  panel1.Enabled := frmprincipal.A020206.Enabled;
  btnAtualizar.Enabled := frmprincipal.A020205.Enabled;
end;

end.
