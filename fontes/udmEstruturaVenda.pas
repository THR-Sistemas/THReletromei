unit udmEstruturaVenda;

interface

uses
  System.SysUtils, System.Classes, Data.FMTBcd, Data.DB, Datasnap.DBClient,
  Datasnap.Provider, Data.SqlExpr;

type
  TdmEstruturaVenda = class(TDataModule)
    sqlProduto: TSQLDataSet;
    dspProduto: TDataSetProvider;
    dtsProduto: TDataSource;
    sqlEstruturaVenda: TSQLDataSet;
    dspEstruturaVenda: TDataSetProvider;
    cdsEstruturaVenda: TClientDataSet;
    dtsEstruturaVenda: TDataSource;
    cdsEstruturaVendaid: TIntegerField;
    cdsEstruturaVendaidprd: TIntegerField;
    cdsEstruturaVendacodcoligada: TSmallintField;
    cdsEstruturaVendadescricao: TStringField;
    cdsEstruturaVendavalor: TFMTBCDField;
    cdsEstruturaVendaqtde: TFMTBCDField;
    cdsEstruturaVendaIDPRDVINCULADO: TIntegerField;
    cdsEstruturaVendaCODCOLPRD: TIntegerField;
    cdsProduto: TClientDataSet;
    cdsProdutoIDPRD: TIntegerField;
    cdsProdutocodcoligada: TSmallintField;
    cdsProdutoCODIGOPRD: TStringField;
    cdsProdutoNOMEFANTASIA: TStringField;
    cdsProdutoDESCRICAO: TStringField;
    cdsProdutoNUMNOFABRIC: TStringField;
    cdsProdutoCODUNDCONTROLE: TStringField;
    cdsProdutoCODTB2FAT: TStringField;
    cdsProdutoCODTB3FAT: TStringField;
    cdsEstruturaVendaTotal: TFloatField;
    sqlEstruturaVendaid: TIntegerField;
    sqlEstruturaVendaidprd: TIntegerField;
    sqlEstruturaVendacodcoligada: TSmallintField;
    sqlEstruturaVendadescricao: TStringField;
    sqlEstruturaVendavalor: TFMTBCDField;
    sqlEstruturaVendaqtde: TFMTBCDField;
    sqlEstruturaVendaIDPRDVINCULADO: TIntegerField;
    sqlEstruturaVendaCODCOLPRD: TIntegerField;
    sqlEstruturaVendaDESCRICAOVINCULADO: TStringField;
    cdsEstruturaVendaDESCRICAOVINCULADO: TStringField;
    procedure DataModuleCreate(Sender: TObject);
    procedure cdsEstruturaVendaCalcFields(DataSet: TDataSet);
    procedure cdsEstruturaVendaAfterApplyUpdates(Sender: TObject;
      var OwnerData: OleVariant);
    procedure cdsEstruturaVendaAfterInsert(DataSet: TDataSet);
    procedure cdsEstruturaVendaBeforePost(DataSet: TDataSet);
    procedure dtsEstruturaVendaStateChange(Sender: TObject);
    procedure cdsProdutoAfterOpen(DataSet: TDataSet);
  private
    { Private declarations }
    procedure abreEstrutura(Coligada, IdPRD: integer);
  public
    { Public declarations }
    function CalculaTotalEstrutura(Coligada, IDPRD: Integer): Double;
    procedure pAtualizaPrecos;
  end;

var
  dmEstruturaVenda: TdmEstruturaVenda;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses untVisaoEstruturaVenda, untCadEstruturaVenda, untFuncoes, udmPrincipal;

{$R *.dfm}

procedure TdmEstruturaVenda.abreEstrutura(Coligada, IdPRD: integer);
begin
  cdsEstruturaVenda.Close;
  cdsEstruturaVenda.Params.ParamByName('PIDPRD').AsInteger := IdPRD;
  cdsEstruturaVenda.Params.ParamByName('PCOLIGADA').AsInteger := Coligada;
  cdsEstruturaVenda.Open;
end;

function TdmEstruturaVenda.CalculaTotalEstrutura(Coligada,
  IDPRD: Integer): Double;
var
  soma :double;
begin
  result := 0;
  soma := 0;

  AbreEstrutura(Coligada, IDPRD);

  if cdsEstruturaVenda.Active then
  begin
    cdsEstruturaVenda.DisableControls;
    cdsEstruturaVenda.First;
    while not(cdsEstruturaVenda.Eof) do
    begin
      soma := soma + (cdsEstruturaVendavalor.AsFloat * cdsEstruturaVendaqtde.AsFloat);
      cdsEstruturaVenda.Next;
    end;
    cdsEstruturaVenda.First;
    cdsEstruturaVenda.EnableControls;
  end;
  result := soma;
end;

procedure TdmEstruturaVenda.cdsEstruturaVendaAfterApplyUpdates(Sender: TObject;
  var OwnerData: OleVariant);
begin
  if frmCadEstruturaVenda <> NIl then
    frmCadEstruturaVenda.pRefresh;
end;

procedure TdmEstruturaVenda.cdsEstruturaVendaAfterInsert(DataSet: TDataSet);
begin
  cdsEstruturaVendaidprd.AsInteger := cdsProdutoIDPRD.AsInteger;
  cdsEstruturaVendacodcoligada.AsInteger := cdsProdutocodcoligada.asInteger;
end;

procedure TdmEstruturaVenda.cdsEstruturaVendaBeforePost(DataSet: TDataSet);
begin
  if cdsEstruturaVendaID.IsNull then
    cdsEstruturaVendaID.AsInteger := GeraCodigo( 'IDEstruVenda', 'C' );
end;

procedure TdmEstruturaVenda.cdsEstruturaVendaCalcFields(DataSet: TDataSet);
begin
  cdsEstruturaVendaTotal.AsFloat := cdsEstruturaVendaValor.AsFloat * cdsEstruturaVendaQtde.AsFloat;
end;

procedure TdmEstruturaVenda.cdsProdutoAfterOpen(DataSet: TDataSet);
var
  soma: double;
begin
  soma := CalculaTotalEstrutura(cdsProdutocodcoligada.AsInteger,
                                cdsProdutoIDPRD.AsInteger);
  frmVisaoEstruturaVenda.lblTotal.Caption := FormatFloat('###,###,##0.00', soma);
end;

procedure TdmEstruturaVenda.DataModuleCreate(Sender: TObject);
begin
  cdsEstruturaVendavalor.DisplayFormat := '###,###,##0.00';
  cdsEstruturaVendaqtde.DisplayFormat := '###,###,##0.00';
  cdsEstruturaVendaTotal.DisplayFormat := '###,###,##0.00';
end;

procedure TdmEstruturaVenda.dtsEstruturaVendaStateChange(Sender: TObject);
begin
  if dtsEstruturaVenda.State = dsEdit then
    if (frmCadEstruturaVenda <> nil) then
      frmCadEstruturaVenda.PageControl1.ActivePageIndex := 1;
end;

procedure TdmEstruturaVenda.pAtualizaPrecos;
begin
  with dmPrincipal do
  begin
    sqlAux1.Close;
    sqlAux1.CommandText := ' SELECT DISTINCT A.IDPRD, A.PRECO1 ' +
                           ' FROM TPRODUTODEF A ' +
                           ' INNER JOIN CRMESTRUVENDA B ON B.IDPRDVINCULADO = A.IDPRD ';
    sqlAux1.Open;
    while not sqlAux1.EOF do
    begin
      sqlAux2.Close;
      sqlAux2.CommandText := ' UPDATE CRMESTRUVENDA SET VALOR = ' + FormataFloatSQL(sqlAux1.FieldByName('PRECO1').AsFloat) +
                             ' WHERE IDPRDVINCULADO = ' + IntToStr(sqlAux1.FieldByName('IDPRD').AsInteger);
      sqlAux2.ExecSQL;

      sqlAux1.Next
    end;
  end;
end;

end.
