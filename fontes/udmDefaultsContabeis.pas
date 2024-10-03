unit udmDefaultsContabeis;

interface

uses
  System.SysUtils, System.Classes, Data.FMTBcd, Data.DB, Datasnap.DBClient,
  Datasnap.Provider, Data.SqlExpr;

type
  TdmDefaultsContabeis = class(TDataModule)
    sqlDebito: TSQLDataSet;
    dspDebito: TDataSetProvider;
    cdsDebito: TClientDataSet;
    dtsDebito: TDataSource;
    sqlCredito: TSQLDataSet;
    dspCredito: TDataSetProvider;
    cdsCredito: TClientDataSet;
    dtsCredito: TDataSource;
    cdsDebitoIDCFOCONT: TIntegerField;
    cdsDebitoCODCONTA: TStringField;
    cdsDebitoREDUZIDO: TStringField;
    cdsDebitoDESCRICAO: TStringField;
    cdsDebitoPERCENTUAL: TFMTBCDField;
    cdsDebitoCODFILIAL: TSmallintField;
    cdsDebitoCODHISTP: TStringField;
    cdsDebitoCLASSCONTA: TStringField;
    cdsCreditoIDCFOCONT: TIntegerField;
    cdsCreditoCODCONTA: TStringField;
    cdsCreditoREDUZIDO: TStringField;
    cdsCreditoDESCRICAO: TStringField;
    cdsCreditoPERCENTUAL: TFMTBCDField;
    cdsCreditoCODFILIAL: TSmallintField;
    cdsCreditoCODHISTP: TStringField;
    cdsCreditoCLASSCONTA: TStringField;
    procedure dspDebitoGetTableName(Sender: TObject; DataSet: TDataSet;
      var TableName: string);
    procedure dspCreditoGetTableName(Sender: TObject; DataSet: TDataSet;
      var TableName: string);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmDefaultsContabeis: TdmDefaultsContabeis;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

procedure TdmDefaultsContabeis.dspCreditoGetTableName(Sender: TObject;
  DataSet: TDataSet; var TableName: string);
begin
  TableName := 'FCFOCONT';
end;

procedure TdmDefaultsContabeis.dspDebitoGetTableName(Sender: TObject;
  DataSet: TDataSet; var TableName: string);
begin
  TableName := 'FCFOCONT';
end;

end.
