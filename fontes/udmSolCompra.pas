unit udmSolCompra;

interface

uses
  System.SysUtils, System.Classes, Data.DB, Datasnap.DBClient;

type
  Tdmsolcompra = class(TDataModule)
    cdsItmSolCompra: TClientDataSet;
    cdsItmSolCompraSEL: TIntegerField;
    cdsItmSolCompraCODCOLIGADA: TSmallintField;
    cdsItmSolCompraIDMOV: TIntegerField;
    cdsItmSolCompraNSEQITEM: TIntegerField;
    cdsItmSolCompraIDPRD: TIntegerField;
    cdsItmSolCompraCODUND: TStringField;
    cdsItmSolCompraDESCRICAO: TStringField;
    cdsItmSolCompraQUANTIDADE: TFMTBCDField;
    cdsItmSolCompraSELECAOPRECO: TStringField;
    cdsItmSolCompraVALORUNITARIO: TFMTBCDField;
    cdsItmSolCompraVALORTOTAL: TFMTBCDField;
    cdsItmSolCompraDATAENTREGA: TSQLTimeStampField;
    cdsItmSolCompraPERCENTUALDESCONTO: TFMTBCDField;
    cdsItmSolCompraVALORDESCONTO: TFMTBCDField;
    cdsItmSolCompraDESENHO: TStringField;
    cdsItmSolCompraHISTORICO: TMemoField;
    cdsItmSolCompraBASEICMS: TFMTBCDField;
    cdsItmSolCompraALIQUOTAICMS: TFMTBCDField;
    cdsItmSolCompraVALORICMS: TFMTBCDField;
    cdsItmSolCompraBASEIPI: TFMTBCDField;
    cdsItmSolCompraALIQUOTAIPI: TFMTBCDField;
    cdsItmSolCompraVALORIPI: TFMTBCDField;
    cdsItmSolCompraBASEST: TFMTBCDField;
    cdsItmSolCompraALIQUOTAST: TFMTBCDField;
    cdsItmSolCompraVALORST: TFMTBCDField;
    cdsItmSolCompraCODGRUPO: TStringField;
    cdsItmSolCompraCODSUBGRUPO: TStringField;
    cdsItmSolCompraVALORQUILO: TFMTBCDField;
    cdsItmSolCompraVALORUNITORIGINAL: TFMTBCDField;
    cdsItmSolCompraMEDIDAS: TStringField;
    cdsItmSolCompravalormanual: TStringField;
    cdsItmSolCompraobsOPC: TMemoField;
    cdsItmSolCompraobsDigitada: TMemoField;
    cdsItmSolCompraPESOLIQUIDO: TFMTBCDField;
    cdsItmSolCompraCODIGOPRD: TStringField;
    cdsItmSolCompraNOMEFANTASIA: TStringField;
    cdsItmSolCompraCODIGOAUXILIAR: TStringField;
    cdsItmSolCompraDESCRICAOGRUPO: TStringField;
    cdsItmSolCompraDESCRICAOSUBGRUPO: TStringField;
    cdsItmSolCompraENVIADO: TIntegerField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmsolcompra: Tdmsolcompra;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

end.
