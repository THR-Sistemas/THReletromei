object dmTelaGeralModalLimiteCredito: TdmTelaGeralModalLimiteCredito
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  Height = 862
  Width = 1222
  object sqlCliente: TSQLDataSet
    SchemaName = 'dbo'
    CommandText = 
      'SELECT *'#13#10'FROM FCFO'#13#10'WHERE (CODCOLIGADA = 0 OR CODCOLIGADA =:P_C' +
      'ODCOLIGADA)'#13#10'      AND PAGREC IN (1,3)'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftUnknown
        Name = 'P_CODCOLIGADA'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 52
    Top = 30
  end
  object dspCliente: TDataSetProvider
    DataSet = sqlCliente
    Left = 119
    Top = 30
  end
  object cdsCliente: TClientDataSet
    Aggregates = <>
    Params = <
      item
        DataType = ftSmallint
        Name = 'P_CODCOLIGADA'
        ParamType = ptInput
      end>
    ProviderName = 'dspCliente'
    Left = 196
    Top = 30
    object cdsClienteCODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
      Required = True
    end
    object cdsClienteCODCFO: TStringField
      FieldName = 'CODCFO'
      Required = True
      Size = 25
    end
    object cdsClienteNOMEFANTASIA: TStringField
      FieldName = 'NOMEFANTASIA'
      Size = 60
    end
    object cdsClienteNOME: TStringField
      FieldName = 'NOME'
      Size = 60
    end
    object cdsClienteCGCCFO: TStringField
      FieldName = 'CGCCFO'
    end
    object cdsClienteINSCRESTADUAL: TStringField
      FieldName = 'INSCRESTADUAL'
    end
    object cdsClientePAGREC: TSmallintField
      FieldName = 'PAGREC'
      Required = True
    end
    object cdsClienteRUA: TStringField
      FieldName = 'RUA'
      Size = 100
    end
    object cdsClienteNUMERO: TStringField
      FieldName = 'NUMERO'
      Size = 8
    end
    object cdsClienteCOMPLEMENTO: TStringField
      FieldName = 'COMPLEMENTO'
      Size = 60
    end
    object cdsClienteBAIRRO: TStringField
      FieldName = 'BAIRRO'
      Size = 80
    end
    object cdsClienteCIDADE: TStringField
      FieldName = 'CIDADE'
      Size = 32
    end
    object cdsClienteCODETD: TStringField
      FieldName = 'CODETD'
      Size = 2
    end
    object cdsClienteCEP: TStringField
      FieldName = 'CEP'
      Size = 9
    end
    object cdsClienteTELEFONE: TStringField
      FieldName = 'TELEFONE'
      Size = 15
    end
    object cdsClienteRUAPGTO: TStringField
      FieldName = 'RUAPGTO'
      Size = 100
    end
    object cdsClienteNUMEROPGTO: TStringField
      FieldName = 'NUMEROPGTO'
      Size = 8
    end
    object cdsClienteCOMPLEMENTOPGTO: TStringField
      FieldName = 'COMPLEMENTOPGTO'
      Size = 60
    end
    object cdsClienteBAIRROPGTO: TStringField
      FieldName = 'BAIRROPGTO'
      Size = 80
    end
    object cdsClienteCIDADEPGTO: TStringField
      FieldName = 'CIDADEPGTO'
      Size = 32
    end
    object cdsClienteCODETDPGTO: TStringField
      FieldName = 'CODETDPGTO'
      Size = 2
    end
    object cdsClienteCEPPGTO: TStringField
      FieldName = 'CEPPGTO'
      Size = 9
    end
    object cdsClienteTELEFONEPGTO: TStringField
      FieldName = 'TELEFONEPGTO'
      Size = 15
    end
    object cdsClienteRUAENTREGA: TStringField
      FieldName = 'RUAENTREGA'
      Size = 100
    end
    object cdsClienteNUMEROENTREGA: TStringField
      FieldName = 'NUMEROENTREGA'
      Size = 8
    end
    object cdsClienteCOMPLEMENTREGA: TStringField
      FieldName = 'COMPLEMENTREGA'
      Size = 60
    end
    object cdsClienteBAIRROENTREGA: TStringField
      FieldName = 'BAIRROENTREGA'
      Size = 80
    end
    object cdsClienteCIDADEENTREGA: TStringField
      FieldName = 'CIDADEENTREGA'
      Size = 32
    end
    object cdsClienteCODETDENTREGA: TStringField
      FieldName = 'CODETDENTREGA'
      Size = 2
    end
    object cdsClienteCEPENTREGA: TStringField
      FieldName = 'CEPENTREGA'
      Size = 9
    end
    object cdsClienteTELEFONEENTREGA: TStringField
      FieldName = 'TELEFONEENTREGA'
      Size = 15
    end
    object cdsClienteFAX: TStringField
      FieldName = 'FAX'
      Size = 15
    end
    object cdsClienteTELEX: TStringField
      FieldName = 'TELEX'
      Size = 15
    end
    object cdsClienteEMAIL: TStringField
      FieldName = 'EMAIL'
      Size = 60
    end
    object cdsClienteCONTATO: TStringField
      FieldName = 'CONTATO'
      Size = 40
    end
    object cdsClienteCODTCF: TStringField
      FieldName = 'CODTCF'
      Size = 25
    end
    object cdsClienteATIVO: TSmallintField
      FieldName = 'ATIVO'
      Required = True
    end
    object cdsClienteLIMITECREDITO: TFMTBCDField
      FieldName = 'LIMITECREDITO'
      Precision = 15
      Size = 2
    end
    object cdsClienteVALORULTIMOLAN: TFMTBCDField
      FieldName = 'VALORULTIMOLAN'
      Precision = 15
      Size = 2
    end
    object cdsClienteTIPOINSCRCNAB: TSmallintField
      FieldName = 'TIPOINSCRCNAB'
    end
    object cdsClienteSIMBMOEDAINDEX: TStringField
      FieldName = 'SIMBMOEDAINDEX'
      Size = 10
    end
    object cdsClienteDATAULTALTERACAO: TSQLTimeStampField
      FieldName = 'DATAULTALTERACAO'
    end
    object cdsClienteDATACRIACAO: TSQLTimeStampField
      FieldName = 'DATACRIACAO'
    end
    object cdsClienteDATAULTMOVIMENTO: TSQLTimeStampField
      FieldName = 'DATAULTMOVIMENTO'
    end
    object cdsClienteCONTEVENTOCONTAB: TSmallintField
      FieldName = 'CONTEVENTOCONTAB'
    end
    object cdsClienteCAMPOLIVRE: TStringField
      FieldName = 'CAMPOLIVRE'
      Size = 40
    end
    object cdsClienteCAMPOALFAOP1: TStringField
      FieldName = 'CAMPOALFAOP1'
      Size = 40
    end
    object cdsClienteCAMPOALFAOP2: TStringField
      FieldName = 'CAMPOALFAOP2'
      Size = 40
    end
    object cdsClienteCAMPOALFAOP3: TStringField
      FieldName = 'CAMPOALFAOP3'
      Size = 40
    end
    object cdsClienteVALOROP1: TFMTBCDField
      FieldName = 'VALOROP1'
      Precision = 15
      Size = 2
    end
    object cdsClienteVALOROP2: TFMTBCDField
      FieldName = 'VALOROP2'
      Precision = 15
      Size = 2
    end
    object cdsClienteVALOROP3: TFMTBCDField
      FieldName = 'VALOROP3'
      Precision = 15
      Size = 2
    end
    object cdsClienteDATAOP1: TSQLTimeStampField
      FieldName = 'DATAOP1'
    end
    object cdsClienteDATAOP2: TSQLTimeStampField
      FieldName = 'DATAOP2'
    end
    object cdsClienteDATAOP3: TSQLTimeStampField
      FieldName = 'DATAOP3'
    end
    object cdsClienteCODTRA: TStringField
      FieldName = 'CODTRA'
      Size = 5
    end
    object cdsClienteCHAPA: TStringField
      FieldName = 'CHAPA'
      Size = 16
    end
    object cdsClienteSTATUSCOTACAO: TStringField
      FieldName = 'STATUSCOTACAO'
      Size = 1
    end
    object cdsClienteDTINICATIVIDADES: TSQLTimeStampField
      FieldName = 'DTINICATIVIDADES'
    end
    object cdsClientePATRIMONIO: TFMTBCDField
      FieldName = 'PATRIMONIO'
      Precision = 15
      Size = 2
    end
    object cdsClienteNUMFUNCIONARIOS: TIntegerField
      FieldName = 'NUMFUNCIONARIOS'
    end
    object cdsClienteCODCOLCHAVESESTRANG: TSmallintField
      FieldName = 'CODCOLCHAVESESTRANG'
    end
    object cdsClienteCODCOLTCF: TSmallintField
      FieldName = 'CODCOLTCF'
    end
    object cdsClienteFAXDEDICADO: TSmallintField
      FieldName = 'FAXDEDICADO'
    end
    object cdsClienteCODMUNICIPIO: TStringField
      FieldName = 'CODMUNICIPIO'
    end
    object cdsClienteCODCOLCONTAGER: TSmallintField
      FieldName = 'CODCOLCONTAGER'
    end
    object cdsClienteCODCONTAGER: TStringField
      FieldName = 'CODCONTAGER'
      Size = 40
    end
    object cdsClienteFORMAPAGAMENTO: TSmallintField
      FieldName = 'FORMAPAGAMENTO'
    end
    object cdsClienteIDENTPORCNPJ: TSmallintField
      FieldName = 'IDENTPORCNPJ'
    end
    object cdsClienteINSCRMUNICIPAL: TStringField
      FieldName = 'INSCRMUNICIPAL'
    end
    object cdsClientePESSOAFISOUJUR: TStringField
      FieldName = 'PESSOAFISOUJUR'
      Required = True
      Size = 1
    end
    object cdsClienteCONTATOPGTO: TStringField
      FieldName = 'CONTATOPGTO'
      Size = 40
    end
    object cdsClienteCONTATOENTREGA: TStringField
      FieldName = 'CONTATOENTREGA'
      Size = 40
    end
    object cdsClientePAIS: TStringField
      FieldName = 'PAIS'
    end
    object cdsClientePAISPAGTO: TStringField
      FieldName = 'PAISPAGTO'
    end
    object cdsClientePAISENTREGA: TStringField
      FieldName = 'PAISENTREGA'
    end
    object cdsClienteULTIMODOCUMENTO: TStringField
      FieldName = 'ULTIMODOCUMENTO'
      Size = 40
    end
    object cdsClienteCONTRIBUINTE: TSmallintField
      FieldName = 'CONTRIBUINTE'
    end
    object cdsClienteCFOIMOB: TSmallintField
      FieldName = 'CFOIMOB'
    end
    object cdsClienteTIPODOC: TStringField
      FieldName = 'TIPODOC'
      Size = 1
    end
    object cdsClienteCODFINALIDADE: TSmallintField
      FieldName = 'CODFINALIDADE'
    end
    object cdsClienteAGRUPCOB: TStringField
      FieldName = 'AGRUPCOB'
      FixedChar = True
      Size = 1
    end
    object cdsClienteCODCARGO: TStringField
      FieldName = 'CODCARGO'
      Size = 3
    end
    object cdsClienteCODVINCULO: TStringField
      FieldName = 'CODVINCULO'
      FixedChar = True
      Size = 1
    end
    object cdsClienteENDCOBC: TStringField
      FieldName = 'ENDCOBC'
      FixedChar = True
      Size = 1
    end
    object cdsClienteCIDENTIDADE: TStringField
      FieldName = 'CIDENTIDADE'
    end
    object cdsClienteCI_ORGAO: TStringField
      FieldName = 'CI_ORGAO'
      Size = 10
    end
    object cdsClienteCI_UF: TStringField
      FieldName = 'CI_UF'
      Size = 2
    end
    object cdsClienteCODPROF: TIntegerField
      FieldName = 'CODPROF'
    end
    object cdsClienteCODPAGTOGPS: TStringField
      FieldName = 'CODPAGTOGPS'
      Size = 5
    end
    object cdsClienteFAXENTREGA: TStringField
      FieldName = 'FAXENTREGA'
      Size = 15
    end
    object cdsClienteEMAILENTREGA: TStringField
      FieldName = 'EMAILENTREGA'
      Size = 60
    end
    object cdsClienteFAXPGTO: TStringField
      FieldName = 'FAXPGTO'
      Size = 15
    end
    object cdsClienteEMAILPGTO: TStringField
      FieldName = 'EMAILPGTO'
      Size = 60
    end
    object cdsClienteSATISFACAO: TIntegerField
      FieldName = 'SATISFACAO'
    end
    object cdsClienteVALFRETE: TFMTBCDField
      FieldName = 'VALFRETE'
      Precision = 15
      Size = 4
    end
    object cdsClienteTPTOMADOR: TSmallintField
      FieldName = 'TPTOMADOR'
    end
    object cdsClienteCONTRIBUINTEISS: TSmallintField
      FieldName = 'CONTRIBUINTEISS'
    end
    object cdsClienteNUMDEPENDENTES: TIntegerField
      FieldName = 'NUMDEPENDENTES'
    end
    object cdsClienteEMPRESA: TStringField
      FieldName = 'EMPRESA'
      Size = 60
    end
    object cdsClienteESTADOCIVIL: TStringField
      FieldName = 'ESTADOCIVIL'
      Size = 1
    end
    object cdsClienteCODCOLCXA: TSmallintField
      FieldName = 'CODCOLCXA'
    end
    object cdsClienteCODCXA: TStringField
      FieldName = 'CODCXA'
      Size = 10
    end
    object cdsClientePRODUTORRURAL: TStringField
      FieldName = 'PRODUTORRURAL'
      Size = 1
    end
    object cdsClienteUSUARIOALTERACAO: TStringField
      FieldName = 'USUARIOALTERACAO'
    end
    object cdsClienteSUFRAMA: TStringField
      FieldName = 'SUFRAMA'
      Size = 14
    end
    object cdsClienteCODMUNICIPIOPGTO: TStringField
      FieldName = 'CODMUNICIPIOPGTO'
    end
    object cdsClienteCODMUNICIPIOENTREGA: TStringField
      FieldName = 'CODMUNICIPIOENTREGA'
    end
    object cdsClienteORGAOPUBLICO: TSmallintField
      FieldName = 'ORGAOPUBLICO'
    end
    object cdsClienteTELEFONECOMERCIAL: TStringField
      FieldName = 'TELEFONECOMERCIAL'
      Size = 15
    end
    object cdsClienteCAIXAPOSTAL: TStringField
      FieldName = 'CAIXAPOSTAL'
      Size = 10
    end
    object cdsClienteCAIXAPOSTALENTREGA: TStringField
      FieldName = 'CAIXAPOSTALENTREGA'
      Size = 10
    end
    object cdsClienteCAIXAPOSTALPAGAMENTO: TStringField
      FieldName = 'CAIXAPOSTALPAGAMENTO'
      Size = 10
    end
    object cdsClienteCATEGORIAAUTONOMO: TSmallintField
      FieldName = 'CATEGORIAAUTONOMO'
    end
    object cdsClienteCBOAUTONOMO: TStringField
      FieldName = 'CBOAUTONOMO'
      Size = 10
    end
    object cdsClienteCIAUTONOMO: TStringField
      FieldName = 'CIAUTONOMO'
      Size = 11
    end
    object cdsClienteIDCFO: TIntegerField
      FieldName = 'IDCFO'
      Required = True
    end
    object cdsClienteCODIGOINSS: TStringField
      FieldName = 'CODIGOINSS'
      Size = 10
    end
    object cdsClienteVROUTRASDEDUCOESIRRF: TFMTBCDField
      FieldName = 'VROUTRASDEDUCOESIRRF'
      Precision = 15
      Size = 4
    end
    object cdsClienteCODRECEITA: TStringField
      FieldName = 'CODRECEITA'
      Size = 10
    end
    object cdsClienteCEI: TStringField
      FieldName = 'CEI'
    end
    object cdsClienteOPTANTEPELOSIMPLES: TSmallintField
      FieldName = 'OPTANTEPELOSIMPLES'
    end
    object cdsClienteTIPORUA: TSmallintField
      FieldName = 'TIPORUA'
    end
    object cdsClienteTIPOBAIRRO: TSmallintField
      FieldName = 'TIPOBAIRRO'
    end
    object cdsClienteREGIMEISS: TStringField
      FieldName = 'REGIMEISS'
      Size = 1
    end
    object cdsClienteRETENCAOISS: TSmallintField
      FieldName = 'RETENCAOISS'
    end
    object cdsClienteDTNASCIMENTO: TSQLTimeStampField
      FieldName = 'DTNASCIMENTO'
    end
    object cdsClienteUSUARIOCRIACAO: TStringField
      FieldName = 'USUARIOCRIACAO'
    end
    object cdsClienteTIPOOPCOMBUSTIVEL: TSmallintField
      FieldName = 'TIPOOPCOMBUSTIVEL'
    end
    object cdsClienteINSCRESTADUALST: TStringField
      FieldName = 'INSCRESTADUALST'
    end
    object cdsClienteLOCALIDADE: TStringField
      FieldName = 'LOCALIDADE'
      Size = 40
    end
    object cdsClienteLOCALIDADEPGTO: TStringField
      FieldName = 'LOCALIDADEPGTO'
      Size = 40
    end
    object cdsClienteLOCALIDADEENTREGA: TStringField
      FieldName = 'LOCALIDADEENTREGA'
      Size = 40
    end
    object cdsClienteTIPORUAPGTO: TSmallintField
      FieldName = 'TIPORUAPGTO'
    end
    object cdsClienteTIPORUAENTREGA: TSmallintField
      FieldName = 'TIPORUAENTREGA'
    end
    object cdsClienteTIPOBAIRROPGTO: TSmallintField
      FieldName = 'TIPOBAIRROPGTO'
    end
    object cdsClienteTIPOBAIRROENTREGA: TSmallintField
      FieldName = 'TIPOBAIRROENTREGA'
    end
    object cdsClientePORTE: TSmallintField
      FieldName = 'PORTE'
    end
    object cdsClienteRAMOATIV: TIntegerField
      FieldName = 'RAMOATIV'
      Required = True
    end
    object cdsClienteNIT: TStringField
      FieldName = 'NIT'
      Size = 15
    end
    object cdsClienteCEPCAIXAPOSTAL: TStringField
      FieldName = 'CEPCAIXAPOSTAL'
      Size = 9
    end
    object cdsClienteNUMDIASATRASO: TIntegerField
      FieldName = 'NUMDIASATRASO'
    end
    object cdsClienteIDPAIS: TSmallintField
      FieldName = 'IDPAIS'
    end
    object cdsClienteIDPAISPGTO: TSmallintField
      FieldName = 'IDPAISPGTO'
    end
    object cdsClienteIDPAISENTREGA: TSmallintField
      FieldName = 'IDPAISENTREGA'
    end
    object cdsClienteTIPOCONTRIBUINTEINSS: TSmallintField
      FieldName = 'TIPOCONTRIBUINTEINSS'
      Required = True
    end
    object cdsClienteNACIONALIDADE: TSmallintField
      FieldName = 'NACIONALIDADE'
      Required = True
    end
    object cdsClienteCODCOLCFOFISCAL: TSmallintField
      FieldName = 'CODCOLCFOFISCAL'
    end
    object cdsClienteIDCFOFISCAL: TIntegerField
      FieldName = 'IDCFOFISCAL'
    end
    object cdsClienteEMAILFISCAL: TStringField
      FieldName = 'EMAILFISCAL'
      Size = 60
    end
    object cdsClienteCALCULAAVP: TSmallintField
      FieldName = 'CALCULAAVP'
      Required = True
    end
    object cdsClienteCODUSUARIOACESSO: TStringField
      FieldName = 'CODUSUARIOACESSO'
    end
    object cdsClienteRECCREATEDBY: TStringField
      FieldName = 'RECCREATEDBY'
      Size = 50
    end
    object cdsClienteRECCREATEDON: TSQLTimeStampField
      FieldName = 'RECCREATEDON'
    end
    object cdsClienteRECMODIFIEDBY: TStringField
      FieldName = 'RECMODIFIEDBY'
      Size = 50
    end
    object cdsClienteRECMODIFIEDON: TSQLTimeStampField
      FieldName = 'RECMODIFIEDON'
    end
    object cdsClienteIDINTEGRACAO: TStringField
      FieldName = 'IDINTEGRACAO'
      Size = 100
    end
    object cdsClienteUSARCUMULATRETENCAOPAGAR: TSmallintField
      FieldName = 'USARCUMULATRETENCAOPAGAR'
    end
    object cdsClienteNIF: TStringField
      FieldName = 'NIF'
      Size = 50
    end
    object cdsClienteSITUACAONIF: TSmallintField
      FieldName = 'SITUACAONIF'
    end
    object cdsClienteTIPORENDIMENTO: TStringField
      FieldName = 'TIPORENDIMENTO'
      Size = 3
    end
    object cdsClienteFORMATRIBUTACAO: TStringField
      FieldName = 'FORMATRIBUTACAO'
      Size = 2
    end
  end
  object dtsCliente: TDataSource
    DataSet = cdsCliente
    Left = 277
    Top = 30
  end
  object sqlDadosCliente: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT DATACRIACAO, DATAULTMOVIMENTO, LIMITECREDITO'#13#10'FROM FCFO'#13#10 +
      'WHERE CODCOLIGADA = :P_CODCOLIGADA AND'#13#10'               CODCFO = ' +
      ':P_CODCFO'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftSmallint
        Name = 'P_CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = 'P_CODCFO'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 44
    Top = 94
  end
  object dspDadosCliente: TDataSetProvider
    DataSet = sqlDadosCliente
    Left = 135
    Top = 94
  end
  object cdsDadosCliente: TClientDataSet
    Aggregates = <>
    Params = <
      item
        DataType = ftSmallint
        Name = 'P_CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = 'P_CODCFO'
        ParamType = ptInput
      end>
    ProviderName = 'dspDadosCliente'
    Left = 228
    Top = 86
    object cdsDadosClienteDATACRIACAO: TSQLTimeStampField
      FieldName = 'DATACRIACAO'
    end
    object cdsDadosClienteDATAULTMOVIMENTO: TSQLTimeStampField
      FieldName = 'DATAULTMOVIMENTO'
    end
    object cdsDadosClienteLIMITECREDITO: TFMTBCDField
      FieldName = 'LIMITECREDITO'
      Precision = 15
      Size = 2
    end
  end
  object dtsDadosCliente: TDataSource
    DataSet = cdsDadosCliente
    Left = 317
    Top = 94
  end
  object sqlUltCompra: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT TOP 1 (ISNULL(A.VALORORIGINAL,0) + ISNULL(A.VALORMULTA,0)' +
      ' - ISNULL(A.VALORDESCONTO,0) + ISNULL(A.VALORJUROS,0)) LIQUIDO'#13#10 +
      'FROM FLAN A '#13#10'WHERE A.PAGREC = 1 '#13#10'AND A.NFOUDUP <> 1 '#13#10'AND A.CO' +
      'DCOLCFO = :P_CODCOLIGADA'#13#10'AND A.CODCFO =:P_CODCFO'#13#10'AND A.DATAEMI' +
      'SSAO >= :P_DATAINICIAL'#13#10'AND A.DATAEMISSAO <= :P_DATAFINAL'#13#10'ORDER' +
      ' BY A.DATAEMISSAO DESC'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftSmallint
        Name = 'P_CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = 'P_CODCFO'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'P_DATAINICIAL'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'P_DATAFINAL'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 36
    Top = 166
  end
  object dspUltCompra: TDataSetProvider
    DataSet = sqlUltCompra
    Left = 127
    Top = 166
  end
  object cdsUltCompra: TClientDataSet
    Aggregates = <>
    Params = <
      item
        DataType = ftSmallint
        Name = 'P_CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = 'P_CODCFO'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'P_DATAINICIAL'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'P_DATAFINAL'
        ParamType = ptInput
      end>
    ProviderName = 'dspUltCompra'
    Left = 220
    Top = 158
    object cdsUltCompraLIQUIDO: TFMTBCDField
      FieldName = 'LIQUIDO'
      Precision = 18
      Size = 4
    end
  end
  object dtsUltCompra: TDataSource
    DataSet = cdsUltCompra
    Left = 309
    Top = 166
  end
  object sqlMCompra: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT MAX(LIQUIDO) LIQUIDO FROM ('#13#10'SELECT (ISNULL(A.VALORORIGIN' +
      'AL,0) + ISNULL(A.VALORMULTA,0) - ISNULL(A.VALORDESCONTO,0) + ISN' +
      'ULL(A.VALORJUROS,0)) LIQUIDO'#13#10'FROM FLAN A '#13#10'WHERE A.PAGREC = 1 '#13 +
      #10'AND A.NFOUDUP <> 1 '#13#10'AND A.CODCOLCFO = :P_CODCOLIGADA'#13#10'AND A.CO' +
      'DCFO = :P_CODCFO'#13#10'AND A.DATAEMISSAO >= :P_DATAINICIAL'#13#10'AND A.DAT' +
      'AEMISSAO <= :P_DATAFINAL'#13#10'AND A.CODTDO NOT IN ('#39'PRVC'#39','#39'PRVV'#39')'#13#10')' +
      ' X'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftSmallint
        Name = 'P_CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = 'P_CODCFO'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'P_DATAINICIAL'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'P_DATAFINAL'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 44
    Top = 238
  end
  object dspMCompra: TDataSetProvider
    DataSet = sqlMCompra
    Left = 135
    Top = 238
  end
  object cdsMCompra: TClientDataSet
    Aggregates = <>
    Params = <
      item
        DataType = ftSmallint
        Name = 'P_CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = 'P_CODCFO'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'P_DATAINICIAL'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'P_DATAFINAL'
        ParamType = ptInput
      end>
    ProviderName = 'dspMCompra'
    Left = 228
    Top = 230
    object cdsMCompraLIQUIDO: TFMTBCDField
      FieldName = 'LIQUIDO'
      Precision = 18
      Size = 4
    end
  end
  object dtsMCompra: TDataSource
    DataSet = cdsMCompra
    Left = 317
    Top = 238
  end
  object sqlMAcumulo: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT TOP 1 MES, ANO, VALORLIQUIDO'#13#10'FROM ('#13#10'SELECT MONTH(DATAEM' +
      'ISSAO)MES, YEAR(DATAEMISSAO)ANO, SUM(VALORLIQUIDO)VALORLIQUIDO'#13#10 +
      'FROM TMOV'#13#10'WHERE'#13#10'     CODCFO= :P_CODCFO AND  CODCOLIGADA = :P_C' +
      'ODCOLIGADA  AND CODCOLCFO = :P_CODCOLCFO AND'#13#10'     STATUS <> '#39'C'#39 +
      ' AND CODTMV IN  ( '#39'2.2.11'#39' , '#39'2.2.10'#39', '#39'2.2.15'#39', '#39'2.2.20'#39' )'#13#10'GRO' +
      'UP BY MONTH(DATAEMISSAO), YEAR(DATAEMISSAO)'#13#10')MAIORACUMULO'#13#10'ORDE' +
      'R BY VALORLIQUIDO DESC'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftString
        Name = 'P_CODCFO'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'P_CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'P_CODCOLCFO'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 44
    Top = 310
  end
  object dspMAcumulo: TDataSetProvider
    DataSet = sqlMAcumulo
    Left = 135
    Top = 310
  end
  object cdsMAcumulo: TClientDataSet
    Aggregates = <>
    Params = <
      item
        DataType = ftString
        Name = 'P_CODCFO'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'P_CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'P_CODCOLCFO'
        ParamType = ptInput
      end>
    ProviderName = 'dspMAcumulo'
    Left = 228
    Top = 302
    object cdsMAcumuloMES: TIntegerField
      FieldName = 'MES'
    end
    object cdsMAcumuloANO: TIntegerField
      FieldName = 'ANO'
    end
    object cdsMAcumuloVALORLIQUIDO: TFMTBCDField
      FieldName = 'VALORLIQUIDO'
      Precision = 32
      Size = 4
    end
  end
  object dtsMAcumulo: TDataSource
    DataSet = cdsMAcumulo
    Left = 317
    Top = 310
  end
  object sqlQtdeTotal: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT SUM( QTDE ) QTDETOTAL FROM ('#13#10'SELECT TT.QUANTIDADE QTDE'#13#10 +
      'FROM TPRD P, TITMMOV TT, TMOV T'#13#10'WHERE P.CODCOLIGADA = TT.CODCOL' +
      'IGADA AND'#13#10'      P.IDPRD = TT.IDPRD AND T.CODCFO= :P_CODCFO AND ' +
      'T.CODCOLCFO = :P_CODCOLCFO AND'#13#10'      TT.CODCOLIGADA = T.CODCOLI' +
      'GADA AND'#13#10'      TT.IDMOV = T.IDMOV AND'#13#10'      T.CODTMV IN ( '#39'2.2' +
      '.11'#39' , '#39'2.2.10'#39', '#39'2.2.15'#39', '#39'2.2.12'#39', '#39'2.2.20'#39', '#39'2.2.30'#39','#39'2.2.40'#39 +
      ')'#13#10'AND'#13#10'      T.STATUS<>'#39'C'#39' AND P.CODCOLIGADA= :P_CODCOLIGADA'#13#10')' +
      ' QTDETOTAL'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftString
        Name = 'P_CODCFO'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'P_CODCOLCFO'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'P_CODCOLIGADA'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 44
    Top = 382
  end
  object dspQtdeTotal: TDataSetProvider
    DataSet = sqlQtdeTotal
    Left = 135
    Top = 382
  end
  object cdsQtdeTotal: TClientDataSet
    Aggregates = <>
    Params = <
      item
        DataType = ftString
        Name = 'P_CODCFO'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'P_CODCOLCFO'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'P_CODCOLIGADA'
        ParamType = ptInput
      end>
    ProviderName = 'dspQtdeTotal'
    Left = 228
    Top = 374
    object cdsQtdeTotalQTDETOTAL: TFMTBCDField
      FieldName = 'QTDETOTAL'
      Precision = 32
      Size = 4
    end
  end
  object dtsQtdeTotal: TDataSource
    DataSet = cdsQtdeTotal
    Left = 317
    Top = 382
  end
  object sqlDataUltCompra: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT TOP 1 A.DATAEMISSAO'#13#10'FROM FLAN A '#13#10'WHERE A.CODCOLCFO = :P' +
      '_CODCOLIGADA'#13#10'AND A.CODCFO = :P_CODCFO'#13#10'AND A.PAGREC = 1'#13#10'AND A.' +
      'NFOUDUP <> 1  '#13#10'ORDER BY A.DATAEMISSAO DESC'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftSmallint
        Name = 'P_CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = 'P_CODCFO'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 36
    Top = 462
  end
  object dspDataUltCompra: TDataSetProvider
    DataSet = sqlDataUltCompra
    Left = 127
    Top = 446
  end
  object cdsDataUltCompra: TClientDataSet
    Aggregates = <>
    Params = <
      item
        DataType = ftSmallint
        Name = 'P_CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = 'P_CODCFO'
        ParamType = ptInput
      end>
    ProviderName = 'dspDataUltCompra'
    Left = 220
    Top = 454
    object cdsDataUltCompraDATAEMISSAO: TSQLTimeStampField
      FieldName = 'DATAEMISSAO'
      Required = True
    end
  end
  object dtsDataUltCompra: TDataSource
    DataSet = cdsDataUltCompra
    Left = 309
    Top = 462
  end
  object sqlDupQuitVal: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT SUM(ISNULL(A.VALORBAIXADO,0)) QUITADAS, COUNT(IDLAN) QTDE' +
      #13#10'FROM FLAN A '#13#10'WHERE A.PAGREC = 1'#13#10'AND A.NFOUDUP <> 1'#13#10'AND A.CO' +
      'DCOLCFO = :P_CODCOLIGADA'#13#10'AND A.CODCFO = :P_CODCFO'#13#10'AND A.DATAEM' +
      'ISSAO >= :P_DATAINICIAL'#13#10'AND A.DATAEMISSAO <= :P_DATAFINAL'#13#10'AND ' +
      'A.STATUSLAN = 1 AND A.CODCOLIGADA = 1'#13#10'AND A.CODTDO NOT IN ('#39'PRV' +
      'C'#39','#39'PRVV'#39')'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftSmallint
        Name = 'P_CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = 'P_CODCFO'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'P_DATAINICIAL'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'P_DATAFINAL'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 36
    Top = 550
  end
  object dspDupQuitVal: TDataSetProvider
    DataSet = sqlDupQuitVal
    Left = 127
    Top = 534
  end
  object cdsDupQuitVal: TClientDataSet
    Aggregates = <>
    Params = <
      item
        DataType = ftSmallint
        Name = 'P_CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = 'P_CODCFO'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'P_DATAINICIAL'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'P_DATAFINAL'
        ParamType = ptInput
      end>
    ProviderName = 'dspDupQuitVal'
    Left = 220
    Top = 542
    object cdsDupQuitValQUITADAS: TFMTBCDField
      FieldName = 'QUITADAS'
      Precision = 32
      Size = 4
    end
    object cdsDupQuitValQTDE: TIntegerField
      FieldName = 'QTDE'
    end
  end
  object dtsDupQuitVal: TDataSource
    DataSet = cdsDupQuitVal
    Left = 309
    Top = 550
  end
  object sqlDupVencida: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT ISNULL(SUM(ISNULL(A.VALORORIGINAL,0) + ISNULL(A.VALORMULT' +
      'A,0) - ISNULL(A.VALORDESCONTO,0) + ISNULL(A.VALORJUROS,0)),0) VE' +
      'NCIDAS,'#13#10'       COUNT(IDLAN) QTDE'#13#10'FROM FLAN A'#13#10'WHERE A.PAGREC =' +
      ' 1'#13#10'AND A.NFOUDUP <> 1'#13#10'AND A.CODCOLCFO = :P_CODCOLIGADA'#13#10'AND A.' +
      'CODCFO = :P_CODCFO'#13#10'AND A.DATAEMISSAO >= :P_DATAINICIAL'#13#10'AND A.D' +
      'ATAEMISSAO <= :P_DATAFINAL'#13#10'AND A.STATUSLAN = 0 AND A.CODCOLIGAD' +
      'A = 1'#13#10'AND DATEDIFF(D,A.DATAVENCIMENTO, GETDATE()) > 0'#13#10'AND A.CO' +
      'DTDO NOT IN ('#39'PRVC'#39','#39'PRVV'#39')'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftSmallint
        Name = 'P_CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = 'P_CODCFO'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'P_DATAINICIAL'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'P_DATAFINAL'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 36
    Top = 622
  end
  object dspDupVencida: TDataSetProvider
    DataSet = sqlDupVencida
    Left = 119
    Top = 622
  end
  object cdsDupVencida: TClientDataSet
    Aggregates = <>
    Params = <
      item
        DataType = ftSmallint
        Name = 'P_CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = 'P_CODCFO'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'P_DATAINICIAL'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'P_DATAFINAL'
        ParamType = ptInput
      end>
    ProviderName = 'dspDupVencida'
    Left = 212
    Top = 622
    object cdsDupVencidaVENCIDAS: TFMTBCDField
      FieldName = 'VENCIDAS'
      Required = True
      Precision = 32
      Size = 4
    end
    object cdsDupVencidaQTDE: TIntegerField
      FieldName = 'QTDE'
    end
  end
  object dtsDupVencida: TDataSource
    DataSet = cdsDupVencida
    Left = 309
    Top = 622
  end
  object sqlDupVencer: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT ISNULL(SUM((ISNULL(ISNULL(A.VALORORIGINAL,0) + ISNULL(A.V' +
      'ALORMULTA,0) - ISNULL(A.VALORDESCONTO,0) + ISNULL(A.VALORJUROS,0' +
      '),0))),0) AVENCER, '#13#10'       COUNT(IDLAN) QTDE'#13#10'FROM FLAN A '#13#10'WHE' +
      'RE A.PAGREC = 1'#13#10'AND A.NFOUDUP <> 1'#13#10'AND A.CODCOLCFO = :P_CODCOL' +
      'IGADA'#13#10'AND A.CODCFO = :P_CODCFO'#13#10'AND A.DATAEMISSAO >= :P_DATAINI' +
      'CIAL'#13#10'AND A.DATAEMISSAO <= :P_DATAFINAL'#13#10'AND A.STATUSLAN = 0 AND' +
      ' A.CODCOLIGADA = 1'#13#10'AND DATEDIFF(D,A.DATAVENCIMENTO, GETDATE()) ' +
      '< 0'#13#10'AND A.CODTDO NOT IN ('#39'PRVC'#39','#39'PRVV'#39')'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftSmallint
        Name = 'P_CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = 'P_CODCFO'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'P_DATAINICIAL'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'P_DATAFINAL'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 468
    Top = 22
  end
  object dspDupVencer: TDataSetProvider
    DataSet = sqlDupVencer
    Left = 551
    Top = 22
  end
  object cdsDupVencer: TClientDataSet
    Aggregates = <>
    Params = <
      item
        DataType = ftSmallint
        Name = 'P_CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = 'P_CODCFO'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'P_DATAINICIAL'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'P_DATAFINAL'
        ParamType = ptInput
      end>
    ProviderName = 'dspDupVencer'
    Left = 644
    Top = 22
    object cdsDupVencerAVENCER: TFMTBCDField
      FieldName = 'AVENCER'
      Required = True
      Precision = 32
      Size = 4
    end
    object cdsDupVencerQTDE: TIntegerField
      FieldName = 'QTDE'
    end
  end
  object dtsDupVencer: TDataSource
    DataSet = cdsDupVencer
    Left = 741
    Top = 22
  end
  object sqlMediaAtraso1: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT SUM(ISNULL(X.DIAS,0)) AS DIAS FROM'#13#10'('#13#10'SELECT'#9'F.CODCOLIGA' +
      'DA, F.DATAEMISSAO, F.NUMERODOCUMENTO, F.DATAVENCIMENTO, F.DATABA' +
      'IXA,'#13#10#9'DATEDIFF(DAY,F.DATAVENCIMENTO,F.DATABAIXA) AS DIAS,'#13#10#9'CAS' +
      'E WHEN F.DATAVENCIMENTO >= GETDATE() AND F.STATUSLAN = 0 THEN F.' +
      'VALORORIGINAL ELSE 0 END AS AVENCER,'#13#10'        CASE WHEN F.DATAVE' +
      'NCIMENTO < GETDATE() AND F.DATABAIXA IS NULL THEN F.VALORORIGINA' +
      'L ELSE 0 END AS VENCIDO,'#13#10#9'CASE WHEN F.DATABAIXA IS NOT NULL THE' +
      'N F.VALORORIGINAL ELSE 0 END AS PAGO,'#13#10'F.CODCFO,'#13#10'1 as servidor,' +
      #13#10'f.idlan,'#13#10'       CASE WHEN F.CODTDO = '#39'CQSF'#39' AND STATUSLAN = 0' +
      ' THEN F.VALORORIGINAL ELSE 0 END AS CHEQUESF'#13#10'FROM FLAN F, FCFO ' +
      'C'#13#10'WHERE F.CODCOLCFO = C.CODCOLIGADA'#13#10'AND'#9'F.CODCFO'#9'= C.CODCFO'#13#10'A' +
      'ND'#9'F.STATUSLAN <> 2'#13#10'AND F.CODCFO = :P_CODCFO'#13#10'AND F.DATAVENCIME' +
      'NTO >= :P_DATAINICIAL '#13#10'AND F.DATAVENCIMENTO <= :P_DATAFINAL'#13#10#13#10 +
      ') AS X'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftString
        Name = 'P_CODCFO'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'P_DATAINICIAL'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'P_DATAFINAL'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 468
    Top = 86
  end
  object dspMediaAtraso1: TDataSetProvider
    DataSet = sqlMediaAtraso1
    Left = 559
    Top = 86
  end
  object cdsMediaAtraso1: TClientDataSet
    Aggregates = <>
    Params = <
      item
        DataType = ftString
        Name = 'P_CODCFO'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'P_DATAINICIAL'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'P_DATAFINAL'
        ParamType = ptInput
      end>
    ProviderName = 'dspMediaAtraso1'
    Left = 652
    Top = 86
    object cdsMediaAtraso1DIAS: TIntegerField
      FieldName = 'DIAS'
    end
  end
  object dtsMediaAtraso1: TDataSource
    DataSet = cdsMediaAtraso1
    Left = 757
    Top = 86
  end
  object sqlMediaComp: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT (SUM(ISNULL(TOTAL,0))) VALOR FROM ('#13#10'SELECT (SUM(W.VALOR)' +
      '/COUNT(W.MES)) AS TOTAL FROM ('#13#10'SELECT X.MES, X.ANO, SUM(X.VALOR' +
      'LIQUIDO) AS VALOR FROM ('#13#10'SELECT MONTH(DATAEMISSAO) AS MES , YEA' +
      'R(DATAEMISSAO) AS ANO, VALORLIQUIDO FROM TMOV T'#13#10'WHERE T.CODTMV ' +
      'IN (SELECT CODTMV FROM TTMV WHERE FATURA = 1 AND PAGOURECLAN = 1' +
      ')'#13#10'AND CODCFO = :P_CODCFO'#13#10'AND T.DATAEMISSAO >= :P_DataInicial'#13#10 +
      'AND T.DATAEMISSAO <= :P_Data_Final) AS X'#13#10#13#10'GROUP BY X.MES, X.AN' +
      'O) AS W'#13#10#13#10') AS P'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftString
        Name = 'P_CODCFO'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'P_DATAINICIAL'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'P_DATAFINAL'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 468
    Top = 150
  end
  object dspMediaComp: TDataSetProvider
    DataSet = sqlMediaComp
    Left = 559
    Top = 150
  end
  object cdsMediaComp: TClientDataSet
    Aggregates = <>
    Params = <
      item
        DataType = ftString
        Name = 'P_CODCFO'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'P_DATAINICIAL'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'P_DATAFINAL'
        ParamType = ptInput
      end>
    ProviderName = 'dspMediaComp'
    Left = 652
    Top = 150
    object cdsMediaCompVALOR: TFMTBCDField
      FieldName = 'VALOR'
      Precision = 32
      Size = 6
    end
  end
  object dtsMediaComp: TDataSource
    DataSet = cdsMediaComp
    Left = 749
    Top = 150
  end
  object sqlPrimeiraCompra: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT TOP 1 (ISNULL(A.VALORORIGINAL,0) + ISNULL(A.VALORMULTA,0)' +
      ' - ISNULL(A.VALORDESCONTO,0) + ISNULL(A.VALORJUROS,0)) LIQUIDO'#13#10 +
      'FROM FLAN A'#13#10'WHERE A.PAGREC = 1'#13#10'AND A.NFOUDUP <> 1'#13#10'AND A.CODCO' +
      'LCFO = :P_CODCOLIGADA'#13#10'AND A.CODCFO = :P_CODCFO'#13#10'AND A.DATAEMISS' +
      'AO >= :P_DATAINICIAL'#13#10'AND A.DATAEMISSAO <= :P_DATAFINAL'#13#10'AND A.C' +
      'ODCOLIGADA = 1'#13#10'AND A.CODTDO NOT IN ('#39'PRVC'#39','#39'PRVV'#39')'#13#10'ORDER BY DA' +
      'TAEMISSAO'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftSmallint
        Name = 'P_CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = 'P_CODCFO'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'P_DATAINICIAL'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'P_DATAFINAL'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 468
    Top = 214
  end
  object dspPrimeiraCompra: TDataSetProvider
    DataSet = sqlPrimeiraCompra
    Left = 567
    Top = 214
  end
  object cdsPrimeiraCompra: TClientDataSet
    Aggregates = <>
    Params = <
      item
        DataType = ftSmallint
        Name = 'P_CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = 'P_CODCFO'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'P_DATAINICIAL'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'P_DATAFINAL'
        ParamType = ptInput
      end>
    ProviderName = 'dspPrimeiraCompra'
    Left = 668
    Top = 214
    object cdsPrimeiraCompraLIQUIDO: TFMTBCDField
      FieldName = 'LIQUIDO'
      Precision = 18
      Size = 4
    end
  end
  object dtsPrimeiraCompra: TDataSource
    DataSet = cdsPrimeiraCompra
    Left = 773
    Top = 214
  end
  object sqlMaiorCompra: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT MAX(LIQUIDO) LIQUIDO FROM ('#13#10'SELECT (ISNULL(A.VALORORIGIN' +
      'AL,0) + ISNULL(A.VALORMULTA,0) - ISNULL(A.VALORDESCONTO,0) + ISN' +
      'ULL(A.VALORJUROS,0)) LIQUIDO'#13#10'FROM FLAN A '#13#10'WHERE A.PAGREC = 1'#13#10 +
      'AND A.NFOUDUP <> 1'#13#10'AND A.CODCOLCFO = :P_CODCOLIGADA'#13#10'AND A.CODC' +
      'FO = :P_CODCFO'#13#10'AND A.DATAEMISSAO >= :P_DATAINICIAL'#13#10'AND A.DATAE' +
      'MISSAO <= :P_DATAFINAL'#13#10'AND A.CODCOLIGADA = 1'#13#10'AND A.CODTDO NOT ' +
      'IN ('#39'PRVC'#39','#39'PRVV'#39')'#13#10') X'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftSmallint
        Name = 'P_CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = 'P_CODCFO'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'P_DATAINICIAL'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'P_DATAFINAL'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 452
    Top = 294
  end
  object dspMaiorCompra: TDataSetProvider
    DataSet = sqlMaiorCompra
    Left = 551
    Top = 294
  end
  object cdsMaiorCompra: TClientDataSet
    Aggregates = <>
    Params = <
      item
        DataType = ftSmallint
        Name = 'P_CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = 'P_CODCFO'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'P_DATAINICIAL'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'P_DATAFINAL'
        ParamType = ptInput
      end>
    ProviderName = 'dspMaiorCompra'
    Left = 652
    Top = 294
    object cdsMaiorCompraLIQUIDO: TFMTBCDField
      FieldName = 'LIQUIDO'
      Precision = 18
      Size = 4
    end
  end
  object dtsMaiorCompra: TDataSource
    DataSet = cdsMaiorCompra
    Left = 757
    Top = 294
  end
  object sqlUltimaCompra: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT TOP 1 (ISNULL(A.VALORORIGINAL,0) + ISNULL(A.VALORMULTA,0)' +
      ' - ISNULL(A.VALORDESCONTO,0) + ISNULL(A.VALORJUROS,0)) LIQUIDO'#13#10 +
      'FROM FLAN A '#13#10'WHERE A.PAGREC = 1'#13#10'AND A.NFOUDUP <> 1'#13#10'AND A.CODC' +
      'OLCFO = :P_CODCOLIGADA'#13#10'AND A.CODCFO = :P_CODCFO'#13#10'AND A.DATAEMIS' +
      'SAO >= :P_DATAINICIAL'#13#10'AND A.DATAEMISSAO <= :P_DATAFINAL'#13#10'AND A.' +
      'CODCOLIGADA = 1'#13#10'AND A.CODTDO NOT IN ('#39'PRVC'#39','#39'PRVV'#39')'#13#10'ORDER BY D' +
      'ATAEMISSAO DESC'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftSmallint
        Name = 'P_CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = 'P_CODCFO'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'P_DATAINICIAL'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'P_DATAFINAL'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 468
    Top = 366
  end
  object dspUltimaCompra: TDataSetProvider
    DataSet = sqlUltimaCompra
    Left = 567
    Top = 366
  end
  object cdsUltimaCompra: TClientDataSet
    Aggregates = <>
    Params = <
      item
        DataType = ftSmallint
        Name = 'P_CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = 'P_CODCFO'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'P_DATAINICIAL'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'P_DATAFINAL'
        ParamType = ptInput
      end>
    ProviderName = 'dspUltimaCompra'
    Left = 668
    Top = 366
    object cdsUltimaCompraLIQUIDO: TFMTBCDField
      FieldName = 'LIQUIDO'
      Precision = 18
      Size = 4
    end
  end
  object dtsUltimaCompra: TDataSource
    DataSet = cdsUltimaCompra
    Left = 773
    Top = 366
  end
  object sqlPedidosPendentes: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT SUM(ISNULL(X.VALOR,0)) VALOR FROM ('#13#10'SELECT SUM(A.VALORLI' +
      'QUIDO) VALOR '#13#10'FROM TMOV A'#13#10'WHERE A.STATUS = '#39'A'#39' AND '#13#10'A.CODTMV ' +
      'IN ('#39'2.1.32'#39','#39'2.1.13'#39') AND'#13#10'A.CODCFO = :P_CODCFO'#13#10#13#10') AS X'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftString
        Name = 'P_CODCFO'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 452
    Top = 438
  end
  object dspPedidosPendentes: TDataSetProvider
    DataSet = sqlPedidosPendentes
    Left = 567
    Top = 438
  end
  object cdsPedidosPendentes: TClientDataSet
    Aggregates = <>
    Params = <
      item
        DataType = ftString
        Name = 'P_CODCFO'
        ParamType = ptInput
      end>
    ProviderName = 'dspPedidosPendentes'
    Left = 684
    Top = 438
    object cdsPedidosPendentesVALOR: TFMTBCDField
      FieldName = 'VALOR'
      Precision = 32
      Size = 4
    end
  end
  object dtsPedidosPendentes: TDataSource
    DataSet = cdsPedidosPendentes
    Left = 797
    Top = 438
  end
  object sqlLimite: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT SUM(ISNULL(X.LIMITECREDITO,0)) LIMITE FROM'#13#10'('#13#10'SELECT C.L' +
      'IMITECREDITO'#13#10'FROM FCFO C'#13#10'WHERE'#9'C.CODCFO = :P_CODCFO'#13#10#13#10') AS X'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftString
        Name = 'P_CODCFO'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 452
    Top = 510
  end
  object dspLimite: TDataSetProvider
    DataSet = sqlLimite
    Left = 551
    Top = 510
  end
  object cdsLimite: TClientDataSet
    Aggregates = <>
    Params = <
      item
        DataType = ftString
        Name = 'P_CODCFO'
        ParamType = ptInput
      end>
    ProviderName = 'dspLimite'
    Left = 652
    Top = 510
    object cdsLimiteLIMITE: TFMTBCDField
      FieldName = 'LIMITE'
      Precision = 32
      Size = 2
    end
  end
  object dtsLimite: TDataSource
    DataSet = cdsLimite
    Left = 749
    Top = 510
  end
  object sqlLimite1: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT SUM(ISNULL(LIMITECREDITO,0)) LIMITE1'#13#10'FROM FCFO'#13#10'WHERE CO' +
      'DCFO = :P_CODCFO'#13#10'AND CODCOLIGADA IN (0)'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftString
        Name = 'P_CODCFO'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 460
    Top = 574
  end
  object dspLimite1: TDataSetProvider
    DataSet = sqlLimite1
    Left = 559
    Top = 574
  end
  object cdsLimite1: TClientDataSet
    Aggregates = <>
    Params = <
      item
        DataType = ftString
        Name = 'P_CODCFO'
        ParamType = ptInput
      end>
    ProviderName = 'dspLimite1'
    Left = 660
    Top = 574
    object cdsLimite1LIMITE1: TFMTBCDField
      FieldName = 'LIMITE1'
      Precision = 32
      Size = 2
    end
  end
  object dtsLimite1: TDataSource
    DataSet = cdsLimite1
    Left = 757
    Top = 574
  end
  object sqlCliPorCNPJ: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT Y.CODCFO, Y.NOME, Y.LIMITECREDITO, SUM(ISNULL(Y.A_VENCER,' +
      '0)) A_VENCER, '#13#10'SUM(ISNULL(Y.VENCIDO,0))VENCIDO , SUM(ISNULL(Y.V' +
      'ENCIDO,0)+ISNULL(Y.A_VENCER,0)) SALDO'#13#10'FROM ( SELECT CODCFO, NOM' +
      'E, LIMITECREDITO,'#13#10'CASE WHEN DATAVENCIMENTO >= GETDATE() THEN IS' +
      'NULL(SUM(X.LIQUIDO),0)  END A_VENCER,'#13#10'CASE WHEN DATAVENCIMENTO ' +
      '< GETDATE() THEN ISNULL(SUM(X.LIQUIDO),0)  END VENCIDO FROM ('#13#10'S' +
      'ELECT FC.CODCFO, FC.NOME, FC.LIMITECREDITO, '#13#10'(ISNULL(FL.VALOROR' +
      'IGINAL,0) + ISNULL(FL.VALORMULTA,0) - ISNULL(FL.VALORDESCONTO,0)' +
      ' + ISNULL(FL.VALORJUROS,0)) LIQUIDO'#13#10', DATAVENCIMENTO'#13#10'FROM FLAN' +
      ' FL, FCFO FC  '#13#10'WHERE FL.NFOUDUP <> 1 '#13#10'      AND FL.STATUSLAN =' +
      ' 0 '#13#10'      AND FL.CODCOLCFO = FC.CODCOLIGADA'#13#10'      AND FL.CODCF' +
      'O = FC.CODCFO'#13#10'      AND FL.PAGREC = 1 '#13#10'      AND FL.CODTDO NOT' +
      ' IN ('#39'PRVC'#39','#39'PRVV'#39')'#13#10#13#10') X '#13#10#13#10'GROUP BY X.CODCFO, X.NOME, X.LIMI' +
      'TECREDITO, X.DATAVENCIMENTO '#13#10') Y'#13#10#13#10'GROUP BY Y.CODCFO, Y.NOME, ' +
      'Y.LIMITECREDITO'
    MaxBlobSize = 1
    Params = <>
    SQLConnection = dmPrincipal.Conn
    Left = 460
    Top = 638
  end
  object dspCliPorCNPJ: TDataSetProvider
    DataSet = sqlCliPorCNPJ
    Left = 559
    Top = 638
  end
  object cdsCliPorCNPJ: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspCliPorCNPJ'
    Left = 660
    Top = 638
    object cdsCliPorCNPJCODCFO: TStringField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CODCFO'
      Required = True
      Size = 25
    end
    object cdsCliPorCNPJNOME: TStringField
      DisplayLabel = 'Nome'
      FieldName = 'NOME'
      Size = 60
    end
    object cdsCliPorCNPJLIMITECREDITO: TFMTBCDField
      DisplayLabel = 'Limite'
      FieldName = 'LIMITECREDITO'
      Precision = 15
      Size = 2
    end
    object cdsCliPorCNPJA_VENCER: TFMTBCDField
      DisplayLabel = 'A Vencer'
      FieldName = 'A_VENCER'
      Precision = 32
      Size = 4
    end
    object cdsCliPorCNPJVENCIDO: TFMTBCDField
      DisplayLabel = 'Vencido'
      FieldName = 'VENCIDO'
      Precision = 32
      Size = 4
    end
    object cdsCliPorCNPJSALDO: TFMTBCDField
      DisplayLabel = 'Saldo'
      FieldName = 'SALDO'
      Precision = 32
      Size = 4
    end
  end
  object dtsCliPorCNPJ: TDataSource
    DataSet = cdsCliPorCNPJ
    Left = 757
    Top = 638
  end
  object sqlGrupoCliente: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT CODCFO, GRUPOCF, NOMEFANTASIA, ISNULL(LIMITECREDITO,0) LI' +
      'MITECREDITO,'#13#10'       ISNULL(AVENCER,0) AVENCER, ISNULL(VENCIDO,0' +
      ') VENCIDO,  ISNULL(LIMITECREDITO,0) - (ISNULL(AVENCER,0)+ ISNULL' +
      '(VENCIDO,0) +ISNULL(CONSIGNACAO,0) )  SALDOGERAL, ISNULL(CONSIGN' +
      'ACAO,0) CONSIGNADO'#13#10'FROM ('#13#10'SELECT G.CODCFO, G.GRUPOCF, G.CODCOL' +
      'CFO, FCFO.LIMITECREDITO, FCFO.NOME NOMEFANTASIA,'#13#10#13#10'(SELECT SUM(' +
      ' VALORORIGINAL+VALORJUROS-VALORDESCONTO ) AS TOTAL '#13#10'FROM FLAN, ' +
      'FCFO '#13#10'WHERE FCFO.CODCOLIGADA = FLAN.CODCOLCFO AND FLAN.CODCFO =' +
      ' FCFO.CODCFO AND '#13#10'FCFO.CODCFO = G.CODCFO AND FCFO.CODCOLIGADA =' +
      ' G.CODCOLCFO AND'#13#10'STATUSLAN=0 AND FLAN.PAGREC = 1 AND DATAVENCIM' +
      'ENTO >= GETDATE()'#13#10') AVENCER,'#13#10'(SELECT SUM( VALORORIGINAL+VALORJ' +
      'UROS-VALORDESCONTO ) AS TOTAL '#13#10'FROM FLAN, FCFO '#13#10'WHERE FCFO.COD' +
      'COLIGADA = FLAN.CODCOLCFO AND FLAN.CODCFO = FCFO.CODCFO AND '#13#10'FC' +
      'FO.CODCFO = G.CODCFO AND FCFO.CODCOLIGADA = G.CODCOLCFO AND'#13#10'STA' +
      'TUSLAN=0 AND FLAN.PAGREC = 1 AND DATAVENCIMENTO < GETDATE()'#13#10') V' +
      'ENCIDO,'#13#10'(SELECT SUM( VALORLIQUIDO) AS TOTAL '#13#10'FROM TMOV, FCFO '#13 +
      #10'WHERE FCFO.CODCOLIGADA = TMOV.CODCOLCFO AND TMOV.CODCFO = FCFO.' +
      'CODCFO AND '#13#10'FCFO.CODCFO = G.CODCFO AND FCFO.CODCOLIGADA = G.COD' +
      'COLCFO AND'#13#10'STATUS='#39'A'#39' AND TMOV.CODTMV = '#39'2.1.95'#39#13#10') CONSIGNACAO' +
      ' '#13#10'FROM TCFOGRUPOCF G, FCFO'#13#10'WHERE G.GRUPOCF IN (SELECT GRUPOCF ' +
      'FROM TCFOGRUPOCF WHERE CODCFO =:P_CODCFO AND CODCOLCFO =:P_CODCO' +
      'LCFO) AND G.CODCOLIGADA =:P_CODCOLIGADA AND'#13#10'FCFO.CODCOLIGADA = ' +
      'G.CODCOLCFO AND FCFO.CODCFO = G.CODCFO'#13#10') Y'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftString
        Name = 'P_CODCFO'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'P_CODCOLCFO'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'P_CODCOLIGADA'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 36
    Top = 710
  end
  object dspGrupoCliente: TDataSetProvider
    DataSet = sqlGrupoCliente
    Left = 135
    Top = 710
  end
  object cdsGrupoCliente: TClientDataSet
    Aggregates = <>
    Params = <
      item
        DataType = ftString
        Name = 'P_CODCFO'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'P_CODCOLCFO'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'P_CODCOLIGADA'
        ParamType = ptInput
      end>
    ProviderName = 'dspGrupoCliente'
    Left = 228
    Top = 710
    object cdsGrupoClienteCODCFO: TStringField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CODCFO'
      Required = True
      Size = 25
    end
    object cdsGrupoClienteGRUPOCF: TStringField
      FieldName = 'GRUPOCF'
      Required = True
      Size = 10
    end
    object cdsGrupoClienteNOMEFANTASIA: TStringField
      DisplayLabel = 'Nome'
      FieldName = 'NOMEFANTASIA'
      Size = 60
    end
    object cdsGrupoClienteLIMITECREDITO: TFMTBCDField
      DisplayLabel = 'Limite Cr'#233'dito'
      FieldName = 'LIMITECREDITO'
      Required = True
      DisplayFormat = '##,###,##0.0000'
      Precision = 15
      Size = 2
    end
    object cdsGrupoClienteAVENCER: TFMTBCDField
      DisplayLabel = 'A vencer'
      FieldName = 'AVENCER'
      Required = True
      DisplayFormat = '##,###,##0.0000'
      Precision = 32
      Size = 4
    end
    object cdsGrupoClienteVENCIDO: TFMTBCDField
      DisplayLabel = 'Vencido'
      FieldName = 'VENCIDO'
      Required = True
      DisplayFormat = '##,###,##0.0000'
      Precision = 32
      Size = 4
    end
    object cdsGrupoClienteSALDOGERAL: TFMTBCDField
      DisplayLabel = 'Saldo Geral'
      FieldName = 'SALDOGERAL'
      DisplayFormat = '##,###,##0.0000'
      Precision = 32
      Size = 4
    end
    object cdsGrupoClienteCONSIGNADO: TFMTBCDField
      DisplayLabel = 'Consignado'
      FieldName = 'CONSIGNADO'
      Required = True
      DisplayFormat = '##,###,##0.00'
      Precision = 32
      Size = 4
    end
  end
  object dtsGrupoCliente: TDataSource
    DataSet = cdsGrupoCliente
    Left = 325
    Top = 710
  end
  object sqlContato: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT *'#13#10'FROM FCFOCONTATO'#13#10'WHERE CODCOLIGADA = :P_CODCOLIGADA A' +
      'ND'#13#10'               CODCFO = :P_CODCFO'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftSmallint
        Name = 'P_CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = 'P_CODCFO'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 460
    Top = 710
  end
  object dspContato: TDataSetProvider
    DataSet = sqlContato
    Left = 559
    Top = 710
  end
  object cdsContato: TClientDataSet
    Aggregates = <>
    Params = <
      item
        DataType = ftSmallint
        Name = 'P_CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = 'P_CODCFO'
        ParamType = ptInput
      end>
    ProviderName = 'dspContato'
    Left = 652
    Top = 710
    object cdsContatoCODCOLIGADA: TSmallintField
      DisplayLabel = 'Coligada'
      FieldName = 'CODCOLIGADA'
      Required = True
    end
    object cdsContatoCODCFO: TStringField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CODCFO'
      Required = True
      Size = 25
    end
    object cdsContatoIDCONTATO: TIntegerField
      DisplayLabel = 'Id Contato'
      FieldName = 'IDCONTATO'
      Required = True
    end
    object cdsContatoNOME: TStringField
      DisplayLabel = 'Nome'
      FieldName = 'NOME'
      Required = True
      Size = 50
    end
    object cdsContatoEMAIL: TStringField
      DisplayLabel = 'E-mail'
      FieldName = 'EMAIL'
      Size = 80
    end
    object cdsContatoTELEFONE: TStringField
      DisplayLabel = 'Telefone'
      FieldName = 'TELEFONE'
      Size = 15
    end
    object cdsContatoRAMAL: TStringField
      DisplayLabel = 'Ramal'
      FieldName = 'RAMAL'
      Size = 6
    end
    object cdsContatoFAX: TStringField
      DisplayLabel = 'Fax'
      FieldName = 'FAX'
      Size = 15
    end
    object cdsContatoFUNCAO: TStringField
      DisplayLabel = 'Fun'#231#227'o'
      FieldName = 'FUNCAO'
      Size = 50
    end
    object cdsContatoOBSERVACAO: TStringField
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'OBSERVACAO'
      Size = 80
    end
    object cdsContatoCODUSUARIO: TStringField
      DisplayLabel = 'C'#243'd.Usu'#225'rio'
      FieldName = 'CODUSUARIO'
    end
    object cdsContatoRUA: TStringField
      DisplayLabel = 'Rua'
      FieldName = 'RUA'
      Size = 100
    end
    object cdsContatoNUMERO: TStringField
      DisplayLabel = 'N'#250'mero'
      FieldName = 'NUMERO'
      Size = 8
    end
    object cdsContatoCOMPLEMENTO: TStringField
      DisplayLabel = 'Complemento'
      FieldName = 'COMPLEMENTO'
      Size = 60
    end
    object cdsContatoBAIRRO: TStringField
      DisplayLabel = 'Bairro'
      FieldName = 'BAIRRO'
      Size = 80
    end
    object cdsContatoCIDADE: TStringField
      DisplayLabel = 'Cidade'
      FieldName = 'CIDADE'
      Size = 32
    end
    object cdsContatoCODETD: TStringField
      DisplayLabel = 'UF'
      FieldName = 'CODETD'
      Size = 2
    end
    object cdsContatoCEP: TStringField
      FieldName = 'CEP'
      Size = 9
    end
    object cdsContatoPAIS: TStringField
      DisplayLabel = 'Pa'#237's'
      FieldName = 'PAIS'
    end
    object cdsContatoUSUARIOALTERACAO: TStringField
      DisplayLabel = 'Usu'#225'rio Altera'#231#227'o'
      FieldName = 'USUARIOALTERACAO'
    end
    object cdsContatoDATAALTERACAO: TSQLTimeStampField
      DisplayLabel = 'Data Altera'#231#227'o'
      FieldName = 'DATAALTERACAO'
    end
    object cdsContatoATIVO: TSmallintField
      DisplayLabel = 'Ativo'
      FieldName = 'ATIVO'
    end
    object cdsContatoDATANASCIMENTO: TSQLTimeStampField
      DisplayLabel = 'Data Nascimento'
      FieldName = 'DATANASCIMENTO'
    end
    object cdsContatoDEFAUTPARAEMAIL: TSmallintField
      FieldName = 'DEFAUTPARAEMAIL'
    end
    object cdsContatoCODAPLIC: TStringField
      FieldName = 'CODAPLIC'
      Size = 2
    end
    object cdsContatoCODMUNICIPIO: TStringField
      DisplayLabel = 'C'#243'd.Munic'#237'pio'
      FieldName = 'CODMUNICIPIO'
    end
    object cdsContatoLOCALIDADE: TStringField
      DisplayLabel = 'Localidade'
      FieldName = 'LOCALIDADE'
      Size = 40
    end
    object cdsContatoCODUSUARIOACESSO: TStringField
      DisplayLabel = 'C'#243'd.Usu'#225'rio Acesso'
      FieldName = 'CODUSUARIOACESSO'
    end
    object cdsContatoIDINTEGRACAO: TStringField
      DisplayLabel = 'Id Integra'#231#227'o'
      FieldName = 'IDINTEGRACAO'
      Size = 100
    end
  end
  object dtsContato: TDataSource
    DataSet = cdsContato
    Left = 749
    Top = 710
  end
  object sqlSerasa: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT CODCOLIGADA, CODCFO, MSGSERASA '#13#10'FROM FCFOCOMPL'#13#10'WHERE CO' +
      'DCOLIGADA = 0 AND'#13#10'CODCFO = :P_CODCFO'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftString
        Name = 'P_CODCFO'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 44
    Top = 782
  end
  object dspSerasa: TDataSetProvider
    DataSet = sqlSerasa
    Left = 143
    Top = 782
  end
  object cdsSerasa: TClientDataSet
    Aggregates = <>
    Params = <
      item
        DataType = ftString
        Name = 'P_CODCFO'
        ParamType = ptInput
      end>
    ProviderName = 'dspSerasa'
    Left = 236
    Top = 782
    object cdsSerasaCODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
      Required = True
    end
    object cdsSerasaCODCFO: TStringField
      FieldName = 'CODCFO'
      Required = True
      Size = 25
    end
    object cdsSerasaMSGSERASA: TStringField
      FieldName = 'MSGSERASA'
      Size = 255
    end
  end
  object dtsSerasa: TDataSource
    DataSet = cdsSerasa
    Left = 333
    Top = 782
  end
  object sqlFinanceiro: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT A.CODCOLIGADA COLIGADA, '#13#10'A.NUMERODOCUMENTO DUPLICATAS, A' +
      '.IDLAN REF,  '#13#10'A.DATAEMISSAO EMISSAO, '#13#10#13#10'A.DATAVENCIMENTO, A.DA' +
      'TABAIXA, '#13#10'DATEDIFF(D,A.DATAVENCIMENTO, GETDATE() ) DIAS, '#13#10'(A.V' +
      'ALORORIGINAL + A.VALORMULTA - A.VALORDESCONTO + A.VALORJUROS) LI' +
      'QUIDO, '#13#10'A.VALORBAIXADO PAGO, A.HISTORICO'#13#10'FROM FLAN A '#13#10'WHERE A' +
      '.PAGREC = 1 '#13#10'AND A.NFOUDUP <> 1 '#13#10'AND A.CODCOLCFO = :P_CODCOLIG' +
      'ADA'#13#10'AND A.CODCFO = :P_CODCFO'#13#10'AND A.DATAEMISSAO >= :P_DATAINICI' +
      'AL'#13#10'AND A.DATAEMISSAO <= :P_DATAFINAL'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftSmallint
        Name = 'P_CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = 'P_CODCFO'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'P_DATAINICIAL'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'P_DATAFINAL'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 460
    Top = 782
  end
  object dspFinanceiro: TDataSetProvider
    DataSet = sqlFinanceiro
    Left = 559
    Top = 782
  end
  object cdsFinanceiro: TClientDataSet
    Aggregates = <>
    Params = <
      item
        DataType = ftSmallint
        Name = 'P_CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = 'P_CODCFO'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'P_DATAINICIAL'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'P_DATAFINAL'
        ParamType = ptInput
      end>
    ProviderName = 'dspFinanceiro'
    Left = 652
    Top = 782
    object cdsFinanceiroCOLIGADA: TSmallintField
      DisplayLabel = 'Coligada'
      FieldName = 'COLIGADA'
      Required = True
    end
    object cdsFinanceiroDUPLICATAS: TStringField
      DisplayLabel = 'Duplicatas'
      FieldName = 'DUPLICATAS'
      Required = True
      Size = 40
    end
    object cdsFinanceiroREF: TIntegerField
      DisplayLabel = 'Ref.'
      FieldName = 'REF'
      Required = True
    end
    object cdsFinanceiroEMISSAO: TSQLTimeStampField
      DisplayLabel = 'Emiss'#227'o'
      FieldName = 'EMISSAO'
      Required = True
    end
    object cdsFinanceiroDATAVENCIMENTO: TSQLTimeStampField
      DisplayLabel = 'Vencimento'
      FieldName = 'DATAVENCIMENTO'
      Required = True
    end
    object cdsFinanceiroDATABAIXA: TSQLTimeStampField
      DisplayLabel = 'Baixa'
      FieldName = 'DATABAIXA'
    end
    object cdsFinanceiroDIAS: TIntegerField
      DisplayLabel = 'Dias'
      FieldName = 'DIAS'
    end
    object cdsFinanceiroLIQUIDO: TFMTBCDField
      DisplayLabel = 'L'#237'quido'
      FieldName = 'LIQUIDO'
      DisplayFormat = '##,###,###0.00'
      Precision = 18
      Size = 4
    end
    object cdsFinanceiroPAGO: TFMTBCDField
      DisplayLabel = 'Pago'
      FieldName = 'PAGO'
      Required = True
      DisplayFormat = '##,###,###0.00'
      Precision = 15
      Size = 4
    end
    object cdsFinanceiroHISTORICO: TStringField
      DisplayLabel = 'Hist'#243'rico'
      FieldName = 'HISTORICO'
      Size = 255
    end
  end
  object dtsFinanceiro: TDataSource
    DataSet = cdsFinanceiro
    Left = 749
    Top = 782
  end
  object dtsChequeDev: TDataSource
    DataSet = cdsChequeDev
    Left = 1149
    Top = 30
  end
  object cdsChequeDev: TClientDataSet
    Aggregates = <>
    Params = <
      item
        DataType = ftString
        Name = 'P_CODCFO'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'P_DATAINICIAL'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'P_DATAFINAL'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = 'P_CODCFO'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'P_DATAINICIAL'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'P_DATAFINAL'
        ParamType = ptInput
      end>
    ProviderName = 'dspChequeDev'
    Left = 1060
    Top = 30
  end
  object dspChequeDev: TDataSetProvider
    DataSet = sqlChequeDev
    Left = 967
    Top = 30
  end
  object sqlChequeDev: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT ISNULL(SUM(X.CHEQUESF),0) CHEQUEDEVOLVIDO FROM'#13#10'('#13#10'SELECT' +
      #9'F.CODCOLIGADA, F.DATAEMISSAO, F.NUMERODOCUMENTO, F.DATAVENCIMEN' +
      'TO, F.DATABAIXA,'#13#10#9'DATEDIFF(DAY,F.DATAVENCIMENTO,F.DATABAIXA) AS' +
      ' DIAS,'#13#10#9'CASE WHEN F.DATAVENCIMENTO >= GETDATE() AND F.STATUSLAN' +
      ' = 0 THEN F.VALORORIGINAL ELSE 0 END AS AVENCER,'#13#10'        CASE W' +
      'HEN F.DATAVENCIMENTO < GETDATE() AND F.DATABAIXA IS NULL THEN F.' +
      'VALORORIGINAL ELSE 0 END AS VENCIDO,'#13#10#9'CASE WHEN F.DATABAIXA IS ' +
      'NOT NULL THEN F.VALORORIGINAL ELSE 0 END AS PAGO,'#13#10'F.CODCFO,'#13#10'1 ' +
      'as servidor,'#13#10'f.idlan,'#13#10'       CASE WHEN F.CODTDO = '#39'CQSF'#39' AND S' +
      'TATUSLAN = 0 THEN F.VALORORIGINAL ELSE 0 END AS CHEQUESF'#13#10'FROM F' +
      'LAN F, FCFO C'#13#10'WHERE F.CODCOLCFO = C.CODCOLIGADA'#13#10'AND'#9'F.CODCFO'#9'=' +
      ' C.CODCFO'#13#10'AND'#9'F.CODCOLIGADA IN (1,7)'#13#10'AND'#9'F.STATUSLAN <> 2'#13#10'AND' +
      ' F.CODCFO =:P_CODCFO'#13#10'AND F.DATAVENCIMENTO >= :P_DATAINICIAL'#13#10'AN' +
      'D F.DATAVENCIMENTO <= :P_DATAFINAL'#13#10#13#10'UNION ALL'#13#10#13#10'SELECT'#9'F.CODC' +
      'OLIGADA, F.DATAEMISSAO, F.NUMERODOCUMENTO, F.DATAVENCIMENTO, F.D' +
      'ATABAIXA,'#13#10#9'DATEDIFF(DAY,F.DATAVENCIMENTO,F.DATABAIXA) AS DIAS,'#13 +
      #10#9'CASE WHEN F.DATAVENCIMENTO >= GETDATE() AND F.STATUSLAN = 0 TH' +
      'EN F.VALORORIGINAL ELSE 0 END AS AVENCER,'#13#10'        CASE WHEN F.D' +
      'ATAVENCIMENTO < GETDATE() AND F.DATABAIXA IS NULL THEN F.VALOROR' +
      'IGINAL ELSE 0 END AS VENCIDO,'#13#10#9'CASE WHEN F.DATABAIXA IS NOT NUL' +
      'L THEN F.VALORORIGINAL ELSE 0 END AS PAGO,'#13#10'F.CODCFO,'#13#10'2 as serv' +
      'idor,'#13#10'f.idlan,'#13#10'        CASE WHEN F.CODTDO = '#39'CQSF'#39' AND STATUSL' +
      'AN = 0 THEN F.VALORORIGINAL ELSE 0 END AS CHEQUESF'#13#10'FROM INDUSTR' +
      'IA.CORPORE_TESTE.DBO.FLAN F, INDUSTRIA.CORPORE_TESTE.DBO.FCFO C'#13 +
      #10'WHERE F.CODCOLCFO = C.CODCOLIGADA'#13#10'AND'#9'F.CODCFO = C.CODCFO'#13#10'AND' +
      #9'F.CODCOLIGADA IN (5)'#13#10'AND'#9'F.STATUSLAN <> 2'#13#10'AND F.CODCFO =:P_CO' +
      'DCFO'#13#10'AND F.DATAVENCIMENTO >= :P_DATAINICIAL'#13#10'AND F.DATAVENCIMEN' +
      'TO <= :P_DATAFINAL'#13#10#13#10') AS X'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftString
        Name = 'P_CODCFO'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'P_DATAINICIAL'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'P_DATAFINAL'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = 'P_CODCFO'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'P_DATAINICIAL'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'P_DATAFINAL'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 876
    Top = 30
  end
  object dtsChequePre: TDataSource
    DataSet = cdsChequePre
    Left = 1157
    Top = 102
  end
  object cdsChequePre: TClientDataSet
    Aggregates = <>
    Params = <
      item
        DataType = ftString
        Name = 'P_CODCFO'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'P_DATAINICIAL'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'P_DATAFINAL'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = 'P_CODCFO'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'P_DATAINICIAL'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'P_DATAFINAL'
        ParamType = ptInput
      end>
    ProviderName = 'dspChequePre'
    Left = 1068
    Top = 102
  end
  object dspChequePre: TDataSetProvider
    DataSet = sqlChequePre
    Left = 975
    Top = 102
  end
  object sqlChequePre: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT'#13#10'    ISNULL(SUM(ISNULL(AVENCER,0)),0) CHEQUEPRE'#13#10'FROM('#13#10' ' +
      '   select '#13#10'        '#13#10#9'CASE WHEN A.COMPENSADO = 0 THEN A.VALOR E' +
      'LSE 0 END AS AVENCER'#13#10'        '#13#10'    from fxcx a (NOLOCK)'#13#10'    wh' +
      'ere'#13#10'        a.codcoligada IN ( 1, 7 ) AND '#13#10'        A.IDLAN IN ' +
      '('#13#10'        '#13#10'        '#13#10'        SELECT'#9#13#10'f.idlan'#13#10'FROM FLAN F (NO' +
      'LOCK), FCFO C (NOLOCK)'#13#10'WHERE F.CODCOLCFO = C.CODCOLIGADA'#13#10'AND'#9'F' +
      '.CODCFO'#9'= C.CODCFO'#13#10'AND'#9'F.CODCOLIGADA IN (1,7)'#13#10'AND'#9'F.STATUSLAN ' +
      '<> 2'#13#10'AND F.CODCFO =:P_CODCFO'#13#10'AND F.DATAVENCIMENTO >=:P_DATAINI' +
      'CIAL'#13#10'AND F.DATAVENCIMENTO <=:P_DATAFINAL'#13#10#13#10'       ) '#13#10'        ' +
      #13#10'        '#13#10')x'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftUnknown
        Name = 'P_CODCFO'
        ParamType = ptInput
      end
      item
        DataType = ftUnknown
        Name = 'P_DATAINICIAL'
        ParamType = ptInput
      end
      item
        DataType = ftUnknown
        Name = 'P_DATAFINAL'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 884
    Top = 102
  end
  object sqlItemPedido: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT A.*, C.DATAINTEGRACAO,C.DATAFECHAMENTO, B.CODIGOAUXILIAR,' +
      ' C.DATAEMISSAO,C.NUMEROMOV'#13#10#9'FROM CRMITEMMOVIMENTO A (NOLOCK), T' +
      'PRD B (NOLOCK), CRMMOVIMENTO C  (NOLOCK)'#13#10#9'WHERE'#13#10'      A.IDPRD ' +
      '= B.IDPRD'#13#10#9'AND A.CODCOLIGADA = B.CODCOLIGADA'#13#10#9'AND C.CODCOLIGAD' +
      'A = A.CODCOLIGADA AND C.IDMOV = A.IDMOV'#13#10'  AND C.CODCOLIGADA = :' +
      'CODCOLIGADA'#13#10'  AND ((C.STATUS = :STATUS1) or ('#39'Todos'#39' = :STATUS2' +
      '))'#13#10'  AND C.STATUS IN ('#39'Or'#231'amento'#39', '#39'Pedido de Venda'#39', '#39'Or'#231'ament' +
      'o Pedido'#39', '#39'Cancelado'#39')'#13#10'  AND C.CODCOLCFO = :CODCOLCFO'#13#10'  AND C' +
      '.CODCFO = :CODCFO'#13#10'  AND C.DATAEMISSAO BETWEEN :DATAINICIAL AND ' +
      ':DATAFINAL'#13#10'order by C.DATAEMISSAO desc'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = 'STATUS1'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = 'STATUS2'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'CODCOLCFO'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = 'CODCFO'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'DATAINICIAL'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'DATAFINAL'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 884
    Top = 190
  end
  object dspItemPedido: TDataSetProvider
    DataSet = sqlItemPedido
    Left = 975
    Top = 190
  end
  object cdsItemPedido: TClientDataSet
    Aggregates = <>
    Params = <
      item
        DataType = ftSmallint
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = 'STATUS1'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = 'STATUS2'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'CODCOLCFO'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = 'CODCFO'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'DATAINICIAL'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'DATAFINAL'
        ParamType = ptInput
      end>
    ProviderName = 'dspItemPedido'
    Left = 1068
    Top = 190
    object cdsItemPedidoNUMEROMOV: TStringField
      DisplayLabel = 'N'#176' Movimento'
      FieldName = 'NUMEROMOV'
      Size = 35
    end
    object cdsItemPedidoIDMOV: TIntegerField
      DisplayLabel = 'Identificador'
      FieldName = 'IDMOV'
      Required = True
    end
    object cdsItemPedidoDESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DESCRICAO'
      Size = 240
    end
    object cdsItemPedidoQUANTIDADE: TFMTBCDField
      DisplayLabel = 'Quantidade'
      FieldName = 'QUANTIDADE'
      Precision = 15
      Size = 4
    end
    object cdsItemPedidoVALORUNITARIO: TFMTBCDField
      DisplayLabel = 'Vlr. Unit'#225'rio'
      FieldName = 'VALORUNITARIO'
      Precision = 15
      Size = 4
    end
    object cdsItemPedidoVALORTOTAL: TFMTBCDField
      DisplayLabel = 'Vlr. Total'
      FieldName = 'VALORTOTAL'
      Precision = 15
      Size = 4
    end
    object cdsItemPedidoDATAINTEGRACAO: TSQLTimeStampField
      DisplayLabel = 'Data Integra'#231#227'o'
      FieldName = 'DATAINTEGRACAO'
    end
    object cdsItemPedidoCODIGOAUXILIAR: TStringField
      DisplayLabel = 'C'#243'd. Auxiliar'
      FieldName = 'CODIGOAUXILIAR'
    end
    object cdsItemPedidoDATAEMISSAO: TSQLTimeStampField
      DisplayLabel = 'Emiss'#227'o'
      FieldName = 'DATAEMISSAO'
    end
    object cdsItemPedidoDATAFECHAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data Fechamento'
      FieldName = 'DATAFECHAMENTO'
    end
  end
  object dtsItemPedido: TDataSource
    DataSet = cdsItemPedido
    Left = 1157
    Top = 190
  end
  object sqlFollowUp: TSQLDataSet
    CommandText = 
      'SELECT * '#13#10'FROM CRMFOLLOWUP '#13#10'WHERE CODCOLCFO = :CODCOLCFO '#13#10'AND' +
      ' CODCFO = :CODCFO'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftSmallint
        Name = 'CODCOLCFO'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = 'CODCFO'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 884
    Top = 278
  end
  object dspFollowUp: TDataSetProvider
    DataSet = sqlFollowUp
    Left = 975
    Top = 278
  end
  object cdsFollowUp: TClientDataSet
    Aggregates = <>
    Params = <
      item
        DataType = ftSmallint
        Name = 'CODCOLCFO'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = 'CODCFO'
        ParamType = ptInput
      end>
    ProviderName = 'dspFollowUp'
    AfterPost = cdsFollowUpAfterPost
    AfterDelete = cdsFollowUpAfterDelete
    Left = 1068
    Top = 278
    object cdsFollowUpCODCOLCFO: TSmallintField
      FieldName = 'CODCOLCFO'
      Required = True
    end
    object cdsFollowUpCODCFO: TStringField
      FieldName = 'CODCFO'
      Required = True
      Size = 25
    end
    object cdsFollowUpIDFOLLOWUP: TIntegerField
      FieldName = 'IDFOLLOWUP'
      Required = True
    end
    object cdsFollowUpATIVOPASSIVO: TSmallintField
      DisplayLabel = 'Ativo/Passivo'
      FieldName = 'ATIVOPASSIVO'
    end
    object cdsFollowUpCONTATO: TStringField
      DisplayLabel = 'Contato'
      FieldName = 'CONTATO'
      Size = 250
    end
    object cdsFollowUpDESCRICAO: TMemoField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DESCRICAO'
      BlobType = ftMemo
      Size = 1
    end
    object cdsFollowUpDATA: TSQLTimeStampField
      DisplayLabel = 'Data'
      FieldName = 'DATA'
    end
    object cdsFollowUpCODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
    end
    object cdsFollowUpIDMOVPEDIDO: TIntegerField
      DisplayLabel = 'Id. Pedido'
      FieldName = 'IDMOVPEDIDO'
    end
    object cdsFollowUpCODUSUARIO: TStringField
      FieldName = 'CODUSUARIO'
      Size = 30
    end
  end
  object dtsFollowUp: TDataSource
    DataSet = cdsFollowUp
    Left = 1157
    Top = 278
  end
end
