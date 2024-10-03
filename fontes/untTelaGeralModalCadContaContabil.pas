unit untTelaGeralModalCadContaContabil;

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
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit,
  cxNavigator, Data.DB, cxDBData, cxGridLevel, cxClasses, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid,
  Vcl.StdCtrls, Vcl.DBCtrls, Vcl.Mask, JvExStdCtrls, JvCombobox, JvDBCombobox;

type
  TfrmTelaGeralModalCadContaContabil = class(TfrmBaseTelaGeralModal)
    rgClifor: TRadioGroup;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    lblCodCFO: TLabel;
    GroupBox1: TGroupBox;
    cbStatus: TJvDBComboBox;
    dbReduzido: TDBEdit;
    dbNatureza: TDBRadioGroup;
    dbDescricao: TDBEdit;
    dbCodigo: TDBEdit;
    DBCheckBox1: TDBCheckBox;
    dbAnalitico: TDBRadioGroup;
    Panel1: TPanel;
    cxGrid1: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridLevel1: TcxGridLevel;
    cxGridDBTableView1CODCONTA: TcxGridDBColumn;
    cxGridDBTableView1REDUZIDO: TcxGridDBColumn;
    cxGridDBTableView1DESCRICAO: TcxGridDBColumn;
    procedure rgCliforClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btOKClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmTelaGeralModalCadContaContabil: TfrmTelaGeralModalCadContaContabil;

implementation

{$R *.dfm}

uses udmTelaGeralModalCadContaContabil;

procedure TfrmTelaGeralModalCadContaContabil.btOKClick(Sender: TObject);
begin
  inherited;
  if dmTelaGeralModalCadContaContabil.cdsContaContabil.State in [dsEdit, dsInsert] then
    begin
      IF dbCodigo.Text = '' THEN
      BEGIN
        Application.MessageBox('Aviso: A Conta deve ser informada!','CRMi',mb_ok+MB_ICONQUESTION);
        exit;
      END;
      IF dbReduzido.Text = '' THEN
      BEGIN
        Application.MessageBox('Aviso: O Código Reduzido deve ser informado!','CRMi',mb_ok+MB_ICONQUESTION);
        exit;
      END;
      dmTelaGeralModalCadContaContabil.cdsContaContabil.Post;
    end;
    self.close;
end;

procedure TfrmTelaGeralModalCadContaContabil.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  frmTelaGeralModalCadContaContabil := nil;
  FreeAndNil(dmTelaGeralModalCadContaContabil);
end;

procedure TfrmTelaGeralModalCadContaContabil.FormCreate(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TdmTelaGeralModalCadContaContabil, dmTelaGeralModalCadContaContabil);
end;

procedure TfrmTelaGeralModalCadContaContabil.FormShow(Sender: TObject);
begin
  inherited;
  rgCliforClick(Sender);
  btAtualizar.Visible := false;
  btAplicar.Visible := false;
  btPesquisar.Visible := false;
end;

procedure TfrmTelaGeralModalCadContaContabil.rgCliforClick(Sender: TObject);
var sqlUltima: String;
begin
  inherited;
  sqlUltima := ' SELECT TOP 50 CODCONTA, REDUZIDO, DESCRICAO FROM CCONTA ';
  with dmTelaGeralModalCadContaContabil do
  begin
    CASE rgClifor.ItemIndex OF
      0: BEGIN
         sqlUltima := sqlUltima + ' WHERE CODCONTA LIKE ''1.1.02.01%''' ;
         cdsContaContabilNATUREZA.Value := 1;
         cdsContaContabilANALITICA.Value := 1;
      END;
      1: BEGIN
         sqlUltima := sqlUltima + ' WHERE CODCONTA LIKE ''2.1.01.01%''' ;
         cdsContaContabilNATUREZA.Value := 0;
         cdsContaContabilANALITICA.Value := 1;
      END;
    END;

    sqlUltima := sqlUltima + ' ORDER BY CODCONTA DESC ';

    cdsUltimas.Close;
    sqlUltimas.CommandText := sqlUltima;
    cdsUltimas.Open;
  end;

end;

end.
