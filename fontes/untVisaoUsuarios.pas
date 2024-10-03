unit untVisaoUsuarios;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, untBaseVisao, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, StdCtrls, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxGridCustomView, cxGrid, ComCtrls, dxGDIPlusClasses, JvExControls, JvXPCore,
  JvXPButtons, JvLabel, ExtCtrls, cxCheckBox,dxSkinTheAsphaltWorld,
  dxSkinscxPCPainter,DBCommon,SqlExpr, dxSkinsCore, dxSkinBlack, dxSkinBlue,
  dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinXmas2008Blue, cxNavigator, cxImageComboBox, Vcl.ImgList;

type
  TfrmVisaoUsuarios = class(TfrmBaseVisao)
    cxGrid1DBTableView1CODUSUARIO: TcxGridDBColumn;
    cxGrid1DBTableView1NOME: TcxGridDBColumn;
    cxGrid1DBTableView1ALTERARATUSUARIO: TcxGridDBColumn;
    ImageList1: TImageList;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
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
  frmVisaoUsuarios: TfrmVisaoUsuarios;

implementation

uses udmUsuarios, untCadUsuarios, untPrincipal,untfiltro,untFuncoes,
  udmPrincipal;

{$R *.dfm}

{ TfrmVisaoUsuarios }

procedure TfrmVisaoUsuarios.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  if frmCadUsuarios <> nil then
    frmCadUsuarios.Close;
  frmVisaoUsuarios := nil;
  FreeAndNil(dmUsuarios);
end;

procedure TfrmVisaoUsuarios.FormCreate(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TdmUsuarios, dmUsuarios);
  cdsPad := dmUsuarios.cdsUsu;
  SqlPad := dmUsuarios.sqlUsu;
  Tabela := 'CRMUSUARIO';
end;

procedure TfrmVisaoUsuarios.FormShow(Sender: TObject);
begin
  inherited;
  pRefresh;
  btnFiltrar.Visible := false;
end;

procedure TfrmVisaoUsuarios.pAbrirTela;
begin
   pAbreCadastro(TfrmCadUsuarios,frmCadUsuarios);
end;

procedure TfrmVisaoUsuarios.pEditar;
begin
  inherited;
  if (dmUsuarios.cdsUsu.RecNo <= 0) then
    Exit;

  pAbrirTela;
  if dmUsuarios.cdsUsu.State <> dsBrowse then
    frmCadUsuarios.btnCancelarClick(self);
end;

procedure TfrmVisaoUsuarios.pExcluir;
var
  txt :string;
begin
  inherited;
  with dmUsuarios.cdsUsu do
  begin
    Try
      with dmPrincipal.sqlAux1 do
      begin
        Close;
        CommandText := ' SELECT CODUSUARIO FROM CRMACESSO WHERE CODCOLIGADA = ' + IntToStr(fGetColigada) +
                       ' AND CODUSUARIO = ' + QuotedStr( dmUsuarios.cdsUsu.FieldByName('CODUSUARIO').AsString );
        Open;

        if not IsEmpty then
        begin
          Close;
          MessageDlg('Aviso: Relacionamento Identificado !', mtWarning, [mbOK], 0);
          exit;
        end;
      end;

      txt := ' DELETE FROM CRMUSUARIO ' +
             '  WHERE CODUSUARIO = ' + QuotedStr(dmUsuarios.cdsUsuCODUSUARIO.AsString);
      pExec(txt);

      btnAtualizarClick(Nil);
    Except
    End;
  end;
end;


procedure TfrmVisaoUsuarios.pNovo;
begin
  inherited;
  pAbrirTela;
end;

procedure TfrmVisaoUsuarios.pRefresh;
var
  chv :string;
begin
  inherited;
  chv := '';
  with dmUsuarios.cdsUsu do
  begin
    if Active then
      chv := FieldByName('CODUSUARIO').AsString;

    Close;
    Open;
    if (chv <> '') then
      Locate('CODUSUARIO', chv, []);
  end;
  pRegistros;
end;

procedure TfrmVisaoUsuarios.pSetaDireitos;
begin
  inherited;
  btnAdicionar.Enabled := frmprincipal.A020301.Enabled;
  btnEditar.Enabled := frmprincipal.A020304.Enabled;
  dmUsuarios.dtsUsu.AutoEdit := frmprincipal.A020304.Enabled;
  btnExcluir.Enabled := frmprincipal.A020303.Enabled;
  panel1.Enabled := frmprincipal.A020306.Enabled;
  btnAtualizar.Enabled := frmprincipal.A020305.Enabled;
end;

end.
