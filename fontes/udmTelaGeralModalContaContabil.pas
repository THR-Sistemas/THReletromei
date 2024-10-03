unit udmTelaGeralModalContaContabil;

interface

uses
  System.SysUtils, System.Classes, Data.FMTBcd, Data.DB, Datasnap.DBClient,
  Datasnap.Provider, Data.SqlExpr;

type
  TdmTelaGeralModalContaContabil = class(TDataModule)
    sqlConta: TSQLDataSet;
    dspConta: TDataSetProvider;
    cdsConta: TClientDataSet;
    dtsConta: TDataSource;
    cdsContaCODCOLIGADA: TSmallintField;
    cdsContaIDCFOCONT: TIntegerField;
    cdsContaCODCFO: TStringField;
    cdsContaTIPO: TSmallintField;
    cdsContaPAGREC: TSmallintField;
    cdsContaPERCENTUAL: TFMTBCDField;
    cdsContaCODFILIAL: TSmallintField;
    cdsContaCODDEPARTAMENTO: TStringField;
    cdsContaCODCCUSTO: TStringField;
    cdsContaCODHISTP: TStringField;
    cdsContaCOMPLHISTORICO: TStringField;
    cdsContaCODCOLCFO: TSmallintField;
    cdsContaCODCOLCONTA: TSmallintField;
    cdsContaCODCONTA: TStringField;
    cdsContaCLASSCONTA: TStringField;
    cdsContaRECCREATEDBY: TStringField;
    cdsContaRECCREATEDON: TSQLTimeStampField;
    cdsContaRECMODIFIEDBY: TStringField;
    cdsContaRECMODIFIEDON: TSQLTimeStampField;
    sqlContaCODCOLIGADA: TSmallintField;
    sqlContaIDCFOCONT: TIntegerField;
    sqlContaCODCFO: TStringField;
    sqlContaTIPO: TSmallintField;
    sqlContaPAGREC: TSmallintField;
    sqlContaPERCENTUAL: TFMTBCDField;
    sqlContaCODFILIAL: TSmallintField;
    sqlContaCODDEPARTAMENTO: TStringField;
    sqlContaCODCCUSTO: TStringField;
    sqlContaCODHISTP: TStringField;
    sqlContaCOMPLHISTORICO: TStringField;
    sqlContaCODCOLCFO: TSmallintField;
    sqlContaCODCOLCONTA: TSmallintField;
    sqlContaCODCONTA: TStringField;
    sqlContaCLASSCONTA: TStringField;
    sqlContaRECCREATEDBY: TStringField;
    sqlContaRECCREATEDON: TSQLTimeStampField;
    sqlContaRECMODIFIEDBY: TStringField;
    sqlContaRECMODIFIEDON: TSQLTimeStampField;
    sqlContaREDUZIDO: TStringField;
    sqlContaDESCRICAOCONTA: TStringField;
    cdsContaREDUZIDO: TStringField;
    cdsContaDESCRICAOCONTA: TStringField;
    sqlContaNATUREZA: TSmallintField;
    sqlContaDESCRICAONATUREZA: TStringField;
    cdsContaDESCRICAONATUREZA: TStringField;
    cdsContaNATUREZA: TSmallintField;
    procedure cdsContaAfterPost(DataSet: TDataSet);
    procedure cdsContaBeforePost(DataSet: TDataSet);
    procedure cdsContaAfterInsert(DataSet: TDataSet);
    procedure cdsContaAfterScroll(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmTelaGeralModalContaContabil: TdmTelaGeralModalContaContabil;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses untFuncoes, untTelaGeralModalContaContabil;

{$R *.dfm}

procedure TdmTelaGeralModalContaContabil.cdsContaAfterInsert(DataSet: TDataSet);
begin
  cdsContaCODCOLIGADA.AsInteger := fGetColigada;
end;

procedure TdmTelaGeralModalContaContabil.cdsContaAfterPost(DataSet: TDataSet);
begin
  cdsConta.ApplyUpdates(0);
end;

procedure TdmTelaGeralModalContaContabil.cdsContaAfterScroll(DataSet: TDataSet);
begin
  if frmTelaGeralModalContaContabil <> nil then
    with frmTelaGeralModalContaContabil do
    begin
      if (dbe_CODCONTA.Text <> '') and (dmTelaGeralModalContaContabil.cdsContaNATUREZA.AsInteger = 0) then
        edtNatureza.Text := 'CREDORA'
      else if (dbe_CODCONTA.Text <> '') and (dmTelaGeralModalContaContabil.cdsContaNATUREZA.AsInteger = 1) then
        edtNatureza.Text := 'DEVEDORA'
      else
        edtNatureza.Text := '';
    end;
end;

procedure TdmTelaGeralModalContaContabil.cdsContaBeforePost(DataSet: TDataSet);
begin
  if cdsContaIDCFOCONT.IsNull then
    cdsContaIDCFOCONT.Value := GeraCodigo( 'IDCFOCONT' , 'F' );
end;

end.
