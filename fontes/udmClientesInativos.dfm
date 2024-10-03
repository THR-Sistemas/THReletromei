object dmClientesInativos: TdmClientesInativos
  OldCreateOrder = False
  Height = 103
  Width = 369
  object sqlFCFO: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT * FROM ('#13#10'SELECT A.*,'#13#10'       B.DESCRICAO TIPOCLIENTE_FOR' +
      'NECEDOR,'#13#10'       D.NOME NOMEESTADO,'#13#10'       H.NOME NOMEESTADOPGT' +
      'O,'#13#10'       I.NOME NOMEESTADOENTREGA,'#13#10'       L.DESCRICAO DESCRIC' +
      'AOCODRECEITA,'#13#10#9'   [dbo].[FN_FCFOINATIVO](A.CODCFO) ULTIMOMOVIME' +
      'NTO'#13#10'FROM FCFO A (NOLOCK)'#13#10'LEFT OUTER JOIN FTCF  B (NOLOCK) ON B' +
      '.CODTCF = A.CODTCF AND ((B.CODCOLIGADA = A.CODCOLIGADA) OR (B.CO' +
      'DCOLIGADA = 0))'#13#10'LEFT OUTER JOIN GETD  D (NOLOCK) ON D.CODETD = ' +
      'A.CODETD'#13#10'LEFT OUTER JOIN GETD  H (NOLOCK) ON H.CODETD = A.CODET' +
      'DPGTO'#13#10'LEFT OUTER JOIN GETD  I (NOLOCK) ON I.CODETD = A.CODETDEN' +
      'TREGA'#13#10'LEFT OUTER JOIN FIRRF L (NOLOCK) ON L.CODRECEITA = A.CODR' +
      'ECEITA'#13#10'WHERE ( (A.CODCOLIGADA = :PCOLIGADA) OR (A.CODCOLIGADA =' +
      ' 0) )'#13#10'   AND ATIVO = 1 and pagrec in(1,3)  AND '#13#10'              ' +
      '      CODMUNICIPIO IN (    '#13#10'                    SELECT G.CODMUN' +
      'ICIPIO FROM CRMREGIAOUSUARIO R (NOLOCK) '#13#10'                    IN' +
      'NER JOIN CRMMUNICIPIOREGIAO C (NOLOCK) ON C.IDREGIAO = R.IDREGIA' +
      'O '#13#10'                    INNER JOIN GMUNICIPIO G (NOLOCK) ON G.CO' +
      'DMUNICIPIO = C.CODMUNICIPIO AND G.CODETDMUNICIPIO = C.CODETDMUNI' +
      'CIPIO '#13#10'                    WHERE R.ID_CRMUSUARIO = :IDCRMUSUARI' +
      'O                                   '#13#10'                    AND A.' +
      'CODETD IN (                                                     ' +
      '                                 '#13#10'                    SELECT G.' +
      'CODETDMUNICIPIO FROM CRMREGIAOUSUARIO R  (NOLOCK)               ' +
      '                            '#13#10'                    INNER JOIN CRM' +
      'MUNICIPIOREGIAO C (NOLOCK) ON C.IDREGIAO = R.IDREGIAO           ' +
      '                                '#13#10'                    INNER JOIN' +
      ' GMUNICIPIO G (NOLOCK) ON G.CODMUNICIPIO = C.CODMUNICIPIO AND G.' +
      'CODETDMUNICIPIO = C.CODETDMUNICIPIO '#13#10'                    WHERE ' +
      'R.ID_CRMUSUARIO = :IDCRMUSUARIO  )))X'#13#10#9#9#9#9#9'WHERE GETDATE() - X.' +
      'ULTIMOMOVIMENTO > 60'#13#10#9#9#9#9#9'AND ULTIMOMOVIMENTO >= '#39'2017-01-01'#39
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftInteger
        Name = 'PCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDCRMUSUARIO'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDCRMUSUARIO'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 35
    Top = 22
    object sqlFCFOCODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlFCFOCODCFO: TStringField
      FieldName = 'CODCFO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 25
    end
    object sqlFCFONOMEFANTASIA: TStringField
      FieldName = 'NOMEFANTASIA'
      ProviderFlags = [pfInUpdate]
      Size = 60
    end
    object sqlFCFONOME: TStringField
      FieldName = 'NOME'
      ProviderFlags = [pfInUpdate]
      Size = 60
    end
    object sqlFCFOCGCCFO: TStringField
      FieldName = 'CGCCFO'
      ProviderFlags = [pfInUpdate]
    end
    object sqlFCFOINSCRESTADUAL: TStringField
      FieldName = 'INSCRESTADUAL'
      ProviderFlags = [pfInUpdate]
    end
    object sqlFCFOPAGREC: TSmallintField
      FieldName = 'PAGREC'
      ProviderFlags = [pfInUpdate]
      Required = True
    end
    object sqlFCFORUA: TStringField
      FieldName = 'RUA'
      ProviderFlags = [pfInUpdate]
      Size = 100
    end
    object sqlFCFONUMERO: TStringField
      FieldName = 'NUMERO'
      ProviderFlags = [pfInUpdate]
      Size = 8
    end
    object sqlFCFOCOMPLEMENTO: TStringField
      FieldName = 'COMPLEMENTO'
      ProviderFlags = [pfInUpdate]
      Size = 60
    end
    object sqlFCFOBAIRRO: TStringField
      FieldName = 'BAIRRO'
      ProviderFlags = [pfInUpdate]
      Size = 80
    end
    object sqlFCFOCIDADE: TStringField
      FieldName = 'CIDADE'
      ProviderFlags = [pfInUpdate]
      Size = 32
    end
    object sqlFCFOCODETD: TStringField
      FieldName = 'CODETD'
      ProviderFlags = [pfInUpdate]
      Size = 2
    end
    object sqlFCFOCEP: TStringField
      FieldName = 'CEP'
      ProviderFlags = [pfInUpdate]
      Size = 9
    end
    object sqlFCFOTELEFONE: TStringField
      FieldName = 'TELEFONE'
      ProviderFlags = [pfInUpdate]
      Size = 15
    end
    object sqlFCFORUAPGTO: TStringField
      FieldName = 'RUAPGTO'
      ProviderFlags = [pfInUpdate]
      Size = 100
    end
    object sqlFCFONUMEROPGTO: TStringField
      FieldName = 'NUMEROPGTO'
      ProviderFlags = [pfInUpdate]
      Size = 8
    end
    object sqlFCFOCOMPLEMENTOPGTO: TStringField
      FieldName = 'COMPLEMENTOPGTO'
      ProviderFlags = [pfInUpdate]
      Size = 60
    end
    object sqlFCFOBAIRROPGTO: TStringField
      FieldName = 'BAIRROPGTO'
      ProviderFlags = [pfInUpdate]
      Size = 80
    end
    object sqlFCFOCIDADEPGTO: TStringField
      FieldName = 'CIDADEPGTO'
      ProviderFlags = [pfInUpdate]
      Size = 32
    end
    object sqlFCFOCODETDPGTO: TStringField
      FieldName = 'CODETDPGTO'
      ProviderFlags = [pfInUpdate]
      Size = 2
    end
    object sqlFCFOCEPPGTO: TStringField
      FieldName = 'CEPPGTO'
      ProviderFlags = [pfInUpdate]
      Size = 9
    end
    object sqlFCFOTELEFONEPGTO: TStringField
      FieldName = 'TELEFONEPGTO'
      ProviderFlags = [pfInUpdate]
      Size = 15
    end
    object sqlFCFORUAENTREGA: TStringField
      FieldName = 'RUAENTREGA'
      ProviderFlags = [pfInUpdate]
      Size = 100
    end
    object sqlFCFONUMEROENTREGA: TStringField
      FieldName = 'NUMEROENTREGA'
      ProviderFlags = [pfInUpdate]
      Size = 8
    end
    object sqlFCFOCOMPLEMENTREGA: TStringField
      FieldName = 'COMPLEMENTREGA'
      ProviderFlags = [pfInUpdate]
      Size = 60
    end
    object sqlFCFOBAIRROENTREGA: TStringField
      FieldName = 'BAIRROENTREGA'
      ProviderFlags = [pfInUpdate]
      Size = 80
    end
    object sqlFCFOCIDADEENTREGA: TStringField
      FieldName = 'CIDADEENTREGA'
      ProviderFlags = [pfInUpdate]
      Size = 32
    end
    object sqlFCFOCODETDENTREGA: TStringField
      FieldName = 'CODETDENTREGA'
      ProviderFlags = [pfInUpdate]
      Size = 2
    end
    object sqlFCFOCEPENTREGA: TStringField
      FieldName = 'CEPENTREGA'
      ProviderFlags = [pfInUpdate]
      Size = 9
    end
    object sqlFCFOTELEFONEENTREGA: TStringField
      FieldName = 'TELEFONEENTREGA'
      ProviderFlags = [pfInUpdate]
      Size = 15
    end
    object sqlFCFOFAX: TStringField
      FieldName = 'FAX'
      ProviderFlags = [pfInUpdate]
      Size = 15
    end
    object sqlFCFOTELEX: TStringField
      FieldName = 'TELEX'
      ProviderFlags = [pfInUpdate]
      Size = 15
    end
    object sqlFCFOEMAIL: TStringField
      FieldName = 'EMAIL'
      ProviderFlags = [pfInUpdate]
      Size = 60
    end
    object sqlFCFOCONTATO: TStringField
      FieldName = 'CONTATO'
      ProviderFlags = [pfInUpdate]
      Size = 40
    end
    object sqlFCFOCODTCF: TStringField
      FieldName = 'CODTCF'
      ProviderFlags = [pfInUpdate]
      Size = 25
    end
    object sqlFCFOATIVO: TSmallintField
      FieldName = 'ATIVO'
      ProviderFlags = [pfInUpdate]
      Required = True
    end
    object sqlFCFOLIMITECREDITO: TFMTBCDField
      FieldName = 'LIMITECREDITO'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 2
    end
    object sqlFCFOVALORULTIMOLAN: TFMTBCDField
      FieldName = 'VALORULTIMOLAN'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 2
    end
    object sqlFCFOTIPOINSCRCNAB: TSmallintField
      FieldName = 'TIPOINSCRCNAB'
      ProviderFlags = [pfInUpdate]
    end
    object sqlFCFOSIMBMOEDAINDEX: TStringField
      FieldName = 'SIMBMOEDAINDEX'
      ProviderFlags = [pfInUpdate]
      Size = 10
    end
    object sqlFCFODATAULTALTERACAO: TSQLTimeStampField
      FieldName = 'DATAULTALTERACAO'
      ProviderFlags = [pfInUpdate]
    end
    object sqlFCFODATACRIACAO: TSQLTimeStampField
      FieldName = 'DATACRIACAO'
      ProviderFlags = [pfInUpdate]
    end
    object sqlFCFODATAULTMOVIMENTO: TSQLTimeStampField
      FieldName = 'DATAULTMOVIMENTO'
      ProviderFlags = [pfInUpdate]
    end
    object sqlFCFOCONTEVENTOCONTAB: TSmallintField
      FieldName = 'CONTEVENTOCONTAB'
      ProviderFlags = [pfInUpdate]
    end
    object sqlFCFOCAMPOLIVRE: TStringField
      FieldName = 'CAMPOLIVRE'
      ProviderFlags = [pfInUpdate]
      Size = 40
    end
    object sqlFCFOCAMPOALFAOP1: TStringField
      FieldName = 'CAMPOALFAOP1'
      ProviderFlags = [pfInUpdate]
      Size = 40
    end
    object sqlFCFOCAMPOALFAOP2: TStringField
      FieldName = 'CAMPOALFAOP2'
      ProviderFlags = [pfInUpdate]
      Size = 40
    end
    object sqlFCFOCAMPOALFAOP3: TStringField
      FieldName = 'CAMPOALFAOP3'
      ProviderFlags = [pfInUpdate]
      Size = 40
    end
    object sqlFCFOVALOROP1: TFMTBCDField
      FieldName = 'VALOROP1'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 2
    end
    object sqlFCFOVALOROP2: TFMTBCDField
      FieldName = 'VALOROP2'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 2
    end
    object sqlFCFOVALOROP3: TFMTBCDField
      FieldName = 'VALOROP3'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 2
    end
    object sqlFCFODATAOP1: TSQLTimeStampField
      FieldName = 'DATAOP1'
      ProviderFlags = [pfInUpdate]
    end
    object sqlFCFODATAOP2: TSQLTimeStampField
      FieldName = 'DATAOP2'
      ProviderFlags = [pfInUpdate]
    end
    object sqlFCFODATAOP3: TSQLTimeStampField
      FieldName = 'DATAOP3'
      ProviderFlags = [pfInUpdate]
    end
    object sqlFCFOCODTRA: TStringField
      FieldName = 'CODTRA'
      ProviderFlags = [pfInUpdate]
      Size = 5
    end
    object sqlFCFOCHAPA: TStringField
      FieldName = 'CHAPA'
      ProviderFlags = [pfInUpdate]
      Size = 16
    end
    object sqlFCFOSTATUSCOTACAO: TStringField
      FieldName = 'STATUSCOTACAO'
      ProviderFlags = [pfInUpdate]
      Size = 1
    end
    object sqlFCFODTINICATIVIDADES: TSQLTimeStampField
      FieldName = 'DTINICATIVIDADES'
      ProviderFlags = [pfInUpdate]
    end
    object sqlFCFOPATRIMONIO: TFMTBCDField
      FieldName = 'PATRIMONIO'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 2
    end
    object sqlFCFONUMFUNCIONARIOS: TIntegerField
      FieldName = 'NUMFUNCIONARIOS'
      ProviderFlags = [pfInUpdate]
    end
    object sqlFCFOCODCOLCHAVESESTRANG: TSmallintField
      FieldName = 'CODCOLCHAVESESTRANG'
      ProviderFlags = [pfInUpdate]
    end
    object sqlFCFOCODCOLTCF: TSmallintField
      FieldName = 'CODCOLTCF'
      ProviderFlags = [pfInUpdate]
    end
    object sqlFCFOFAXDEDICADO: TSmallintField
      FieldName = 'FAXDEDICADO'
      ProviderFlags = [pfInUpdate]
    end
    object sqlFCFOCODMUNICIPIO: TStringField
      FieldName = 'CODMUNICIPIO'
      ProviderFlags = [pfInUpdate]
    end
    object sqlFCFOCODCOLCONTAGER: TSmallintField
      FieldName = 'CODCOLCONTAGER'
      ProviderFlags = [pfInUpdate]
    end
    object sqlFCFOCODCONTAGER: TStringField
      FieldName = 'CODCONTAGER'
      ProviderFlags = [pfInUpdate]
      Size = 40
    end
    object sqlFCFOFORMAPAGAMENTO: TSmallintField
      FieldName = 'FORMAPAGAMENTO'
      ProviderFlags = [pfInUpdate]
    end
    object sqlFCFOIDENTPORCNPJ: TSmallintField
      FieldName = 'IDENTPORCNPJ'
      ProviderFlags = [pfInUpdate]
    end
    object sqlFCFOINSCRMUNICIPAL: TStringField
      FieldName = 'INSCRMUNICIPAL'
      ProviderFlags = [pfInUpdate]
    end
    object sqlFCFOPESSOAFISOUJUR: TStringField
      FieldName = 'PESSOAFISOUJUR'
      ProviderFlags = [pfInUpdate]
      Required = True
      Size = 1
    end
    object sqlFCFOCONTATOPGTO: TStringField
      FieldName = 'CONTATOPGTO'
      ProviderFlags = [pfInUpdate]
      Size = 40
    end
    object sqlFCFOCONTATOENTREGA: TStringField
      FieldName = 'CONTATOENTREGA'
      ProviderFlags = [pfInUpdate]
      Size = 40
    end
    object sqlFCFOPAIS: TStringField
      FieldName = 'PAIS'
      ProviderFlags = [pfInUpdate]
    end
    object sqlFCFOPAISPAGTO: TStringField
      FieldName = 'PAISPAGTO'
      ProviderFlags = [pfInUpdate]
    end
    object sqlFCFOPAISENTREGA: TStringField
      FieldName = 'PAISENTREGA'
      ProviderFlags = [pfInUpdate]
    end
    object sqlFCFOULTIMODOCUMENTO: TStringField
      FieldName = 'ULTIMODOCUMENTO'
      ProviderFlags = [pfInUpdate]
      Size = 40
    end
    object sqlFCFOCONTRIBUINTE: TSmallintField
      FieldName = 'CONTRIBUINTE'
      ProviderFlags = [pfInUpdate]
    end
    object sqlFCFOCFOIMOB: TSmallintField
      FieldName = 'CFOIMOB'
      ProviderFlags = [pfInUpdate]
    end
    object sqlFCFOTIPODOC: TStringField
      FieldName = 'TIPODOC'
      ProviderFlags = [pfInUpdate]
      Size = 1
    end
    object sqlFCFOCODFINALIDADE: TSmallintField
      FieldName = 'CODFINALIDADE'
      ProviderFlags = [pfInUpdate]
    end
    object sqlFCFOAGRUPCOB: TStringField
      FieldName = 'AGRUPCOB'
      ProviderFlags = [pfInUpdate]
      FixedChar = True
      Size = 1
    end
    object sqlFCFOCODCARGO: TStringField
      FieldName = 'CODCARGO'
      ProviderFlags = [pfInUpdate]
      Size = 3
    end
    object sqlFCFOCODVINCULO: TStringField
      FieldName = 'CODVINCULO'
      ProviderFlags = [pfInUpdate]
      FixedChar = True
      Size = 1
    end
    object sqlFCFOENDCOBC: TStringField
      FieldName = 'ENDCOBC'
      ProviderFlags = [pfInUpdate]
      FixedChar = True
      Size = 1
    end
    object sqlFCFOCIDENTIDADE: TStringField
      FieldName = 'CIDENTIDADE'
      ProviderFlags = [pfInUpdate]
    end
    object sqlFCFOCI_ORGAO: TStringField
      FieldName = 'CI_ORGAO'
      ProviderFlags = [pfInUpdate]
      Size = 10
    end
    object sqlFCFOCI_UF: TStringField
      FieldName = 'CI_UF'
      ProviderFlags = [pfInUpdate]
      Size = 2
    end
    object sqlFCFOCODPROF: TIntegerField
      FieldName = 'CODPROF'
      ProviderFlags = [pfInUpdate]
    end
    object sqlFCFOCODPAGTOGPS: TStringField
      FieldName = 'CODPAGTOGPS'
      ProviderFlags = [pfInUpdate]
      Size = 5
    end
    object sqlFCFOFAXENTREGA: TStringField
      FieldName = 'FAXENTREGA'
      ProviderFlags = [pfInUpdate]
      Size = 15
    end
    object sqlFCFOEMAILENTREGA: TStringField
      FieldName = 'EMAILENTREGA'
      ProviderFlags = [pfInUpdate]
      Size = 60
    end
    object sqlFCFOFAXPGTO: TStringField
      FieldName = 'FAXPGTO'
      ProviderFlags = [pfInUpdate]
      Size = 15
    end
    object sqlFCFOEMAILPGTO: TStringField
      FieldName = 'EMAILPGTO'
      ProviderFlags = [pfInUpdate]
      Size = 60
    end
    object sqlFCFOSATISFACAO: TIntegerField
      FieldName = 'SATISFACAO'
      ProviderFlags = [pfInUpdate]
    end
    object sqlFCFOVALFRETE: TFMTBCDField
      FieldName = 'VALFRETE'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 4
    end
    object sqlFCFOTPTOMADOR: TSmallintField
      FieldName = 'TPTOMADOR'
      ProviderFlags = [pfInUpdate]
    end
    object sqlFCFOCONTRIBUINTEISS: TSmallintField
      FieldName = 'CONTRIBUINTEISS'
      ProviderFlags = [pfInUpdate]
    end
    object sqlFCFONUMDEPENDENTES: TIntegerField
      FieldName = 'NUMDEPENDENTES'
      ProviderFlags = [pfInUpdate]
    end
    object sqlFCFOEMPRESA: TStringField
      FieldName = 'EMPRESA'
      ProviderFlags = [pfInUpdate]
      Size = 60
    end
    object sqlFCFOESTADOCIVIL: TStringField
      FieldName = 'ESTADOCIVIL'
      ProviderFlags = [pfInUpdate]
      Size = 1
    end
    object sqlFCFOCODCOLCXA: TSmallintField
      FieldName = 'CODCOLCXA'
      ProviderFlags = [pfInUpdate]
    end
    object sqlFCFOCODCXA: TStringField
      FieldName = 'CODCXA'
      ProviderFlags = [pfInUpdate]
      Size = 10
    end
    object sqlFCFOPRODUTORRURAL: TStringField
      FieldName = 'PRODUTORRURAL'
      ProviderFlags = [pfInUpdate]
      Size = 1
    end
    object sqlFCFOUSUARIOALTERACAO: TStringField
      FieldName = 'USUARIOALTERACAO'
      ProviderFlags = [pfInUpdate]
    end
    object sqlFCFOSUFRAMA: TStringField
      FieldName = 'SUFRAMA'
      ProviderFlags = [pfInUpdate]
      Size = 14
    end
    object sqlFCFOCODMUNICIPIOPGTO: TStringField
      FieldName = 'CODMUNICIPIOPGTO'
      ProviderFlags = [pfInUpdate]
    end
    object sqlFCFOCODMUNICIPIOENTREGA: TStringField
      FieldName = 'CODMUNICIPIOENTREGA'
      ProviderFlags = [pfInUpdate]
    end
    object sqlFCFOORGAOPUBLICO: TSmallintField
      FieldName = 'ORGAOPUBLICO'
      ProviderFlags = [pfInUpdate]
    end
    object sqlFCFOTELEFONECOMERCIAL: TStringField
      FieldName = 'TELEFONECOMERCIAL'
      ProviderFlags = [pfInUpdate]
      Size = 15
    end
    object sqlFCFOCAIXAPOSTAL: TStringField
      FieldName = 'CAIXAPOSTAL'
      ProviderFlags = [pfInUpdate]
      Size = 10
    end
    object sqlFCFOCAIXAPOSTALENTREGA: TStringField
      FieldName = 'CAIXAPOSTALENTREGA'
      ProviderFlags = [pfInUpdate]
      Size = 10
    end
    object sqlFCFOCAIXAPOSTALPAGAMENTO: TStringField
      FieldName = 'CAIXAPOSTALPAGAMENTO'
      ProviderFlags = [pfInUpdate]
      Size = 10
    end
    object sqlFCFOCATEGORIAAUTONOMO: TSmallintField
      FieldName = 'CATEGORIAAUTONOMO'
      ProviderFlags = [pfInUpdate]
    end
    object sqlFCFOCBOAUTONOMO: TStringField
      FieldName = 'CBOAUTONOMO'
      ProviderFlags = [pfInUpdate]
      Size = 10
    end
    object sqlFCFOCIAUTONOMO: TStringField
      FieldName = 'CIAUTONOMO'
      ProviderFlags = [pfInUpdate]
      Size = 11
    end
    object sqlFCFOIDCFO: TIntegerField
      FieldName = 'IDCFO'
      ProviderFlags = [pfInUpdate]
      Required = True
    end
    object sqlFCFOCODIGOINSS: TStringField
      FieldName = 'CODIGOINSS'
      ProviderFlags = [pfInUpdate]
      Size = 10
    end
    object sqlFCFOVROUTRASDEDUCOESIRRF: TFMTBCDField
      FieldName = 'VROUTRASDEDUCOESIRRF'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 4
    end
    object sqlFCFOCODRECEITA: TStringField
      FieldName = 'CODRECEITA'
      ProviderFlags = [pfInUpdate]
      Size = 10
    end
    object sqlFCFOCEI: TStringField
      FieldName = 'CEI'
      ProviderFlags = [pfInUpdate]
    end
    object sqlFCFOOPTANTEPELOSIMPLES: TSmallintField
      FieldName = 'OPTANTEPELOSIMPLES'
      ProviderFlags = [pfInUpdate]
    end
    object sqlFCFOTIPORUA: TSmallintField
      FieldName = 'TIPORUA'
      ProviderFlags = [pfInUpdate]
    end
    object sqlFCFOTIPOBAIRRO: TSmallintField
      FieldName = 'TIPOBAIRRO'
      ProviderFlags = [pfInUpdate]
    end
    object sqlFCFOREGIMEISS: TStringField
      FieldName = 'REGIMEISS'
      ProviderFlags = [pfInUpdate]
      Size = 1
    end
    object sqlFCFORETENCAOISS: TSmallintField
      FieldName = 'RETENCAOISS'
      ProviderFlags = [pfInUpdate]
    end
    object sqlFCFODTNASCIMENTO: TSQLTimeStampField
      FieldName = 'DTNASCIMENTO'
      ProviderFlags = [pfInUpdate]
    end
    object sqlFCFOUSUARIOCRIACAO: TStringField
      FieldName = 'USUARIOCRIACAO'
      ProviderFlags = [pfInUpdate]
    end
    object sqlFCFOTIPOOPCOMBUSTIVEL: TSmallintField
      FieldName = 'TIPOOPCOMBUSTIVEL'
      ProviderFlags = [pfInUpdate]
    end
    object sqlFCFOINSCRESTADUALST: TStringField
      FieldName = 'INSCRESTADUALST'
      ProviderFlags = [pfInUpdate]
    end
    object sqlFCFOLOCALIDADE: TStringField
      FieldName = 'LOCALIDADE'
      ProviderFlags = [pfInUpdate]
      Size = 40
    end
    object sqlFCFOLOCALIDADEPGTO: TStringField
      FieldName = 'LOCALIDADEPGTO'
      ProviderFlags = [pfInUpdate]
      Size = 40
    end
    object sqlFCFOLOCALIDADEENTREGA: TStringField
      FieldName = 'LOCALIDADEENTREGA'
      ProviderFlags = [pfInUpdate]
      Size = 40
    end
    object sqlFCFOTIPORUAPGTO: TSmallintField
      FieldName = 'TIPORUAPGTO'
      ProviderFlags = [pfInUpdate]
    end
    object sqlFCFOTIPORUAENTREGA: TSmallintField
      FieldName = 'TIPORUAENTREGA'
      ProviderFlags = [pfInUpdate]
    end
    object sqlFCFOTIPOBAIRROPGTO: TSmallintField
      FieldName = 'TIPOBAIRROPGTO'
      ProviderFlags = [pfInUpdate]
    end
    object sqlFCFOTIPOBAIRROENTREGA: TSmallintField
      FieldName = 'TIPOBAIRROENTREGA'
      ProviderFlags = [pfInUpdate]
    end
    object sqlFCFOPORTE: TSmallintField
      FieldName = 'PORTE'
      ProviderFlags = [pfInUpdate]
    end
    object sqlFCFORAMOATIV: TIntegerField
      FieldName = 'RAMOATIV'
      ProviderFlags = [pfInUpdate]
    end
    object sqlFCFONIT: TStringField
      FieldName = 'NIT'
      ProviderFlags = [pfInUpdate]
      Size = 15
    end
    object sqlFCFOCEPCAIXAPOSTAL: TStringField
      FieldName = 'CEPCAIXAPOSTAL'
      ProviderFlags = [pfInUpdate]
      Size = 9
    end
    object sqlFCFONUMDIASATRASO: TIntegerField
      FieldName = 'NUMDIASATRASO'
      ProviderFlags = [pfInUpdate]
    end
    object sqlFCFOIDPAIS: TSmallintField
      FieldName = 'IDPAIS'
      ProviderFlags = [pfInUpdate]
    end
    object sqlFCFOIDPAISPGTO: TSmallintField
      FieldName = 'IDPAISPGTO'
      ProviderFlags = [pfInUpdate]
    end
    object sqlFCFOIDPAISENTREGA: TSmallintField
      FieldName = 'IDPAISENTREGA'
      ProviderFlags = [pfInUpdate]
    end
    object sqlFCFOTIPOCONTRIBUINTEINSS: TSmallintField
      FieldName = 'TIPOCONTRIBUINTEINSS'
      ProviderFlags = [pfInUpdate]
    end
    object sqlFCFOCODCOLCFOFISCAL: TSmallintField
      FieldName = 'CODCOLCFOFISCAL'
      ProviderFlags = [pfInUpdate]
    end
    object sqlFCFOIDCFOFISCAL: TIntegerField
      FieldName = 'IDCFOFISCAL'
      ProviderFlags = [pfInUpdate]
    end
    object sqlFCFOEMAILFISCAL: TStringField
      FieldName = 'EMAILFISCAL'
      ProviderFlags = [pfInUpdate]
      Size = 60
    end
    object sqlFCFOCODUSUARIOACESSO: TStringField
      FieldName = 'CODUSUARIOACESSO'
      ProviderFlags = [pfInUpdate]
    end
    object sqlFCFOIDINTEGRACAO: TStringField
      FieldName = 'IDINTEGRACAO'
      ProviderFlags = [pfInUpdate]
      Size = 100
    end
    object sqlFCFOUSARCUMULATRETENCAOPAGAR: TSmallintField
      FieldName = 'USARCUMULATRETENCAOPAGAR'
      ProviderFlags = [pfInUpdate]
    end
    object sqlFCFONIF: TStringField
      FieldName = 'NIF'
      ProviderFlags = [pfInUpdate]
      Size = 50
    end
    object sqlFCFOSITUACAONIF: TSmallintField
      FieldName = 'SITUACAONIF'
      ProviderFlags = [pfInUpdate]
    end
    object sqlFCFOTIPORENDIMENTO: TStringField
      FieldName = 'TIPORENDIMENTO'
      ProviderFlags = [pfInUpdate]
      Size = 3
    end
    object sqlFCFOFORMATRIBUTACAO: TStringField
      FieldName = 'FORMATRIBUTACAO'
      ProviderFlags = [pfInUpdate]
      Size = 2
    end
    object sqlFCFOTIPOCLIENTE_FORNECEDOR: TStringField
      FieldName = 'TIPOCLIENTE_FORNECEDOR'
      ProviderFlags = []
      Size = 40
    end
    object sqlFCFONOMEESTADO: TStringField
      DisplayLabel = 'Estado'
      FieldName = 'NOMEESTADO'
      ProviderFlags = []
      Size = 40
    end
    object sqlFCFONOMEESTADOENTREGA: TStringField
      FieldName = 'NOMEESTADOENTREGA'
      ProviderFlags = []
      Size = 40
    end
    object sqlFCFONOMEESTADOPGTO: TStringField
      FieldName = 'NOMEESTADOPGTO'
      ProviderFlags = []
      Size = 40
    end
    object sqlFCFODESCRICAOCODRECEITA: TStringField
      DisplayLabel = 'C'#243'digo Receita'
      FieldName = 'DESCRICAOCODRECEITA'
      ProviderFlags = []
      Size = 60
    end
    object sqlFCFOULTIMOMOVIMENTO: TSQLTimeStampField
      FieldName = 'ULTIMOMOVIMENTO'
    end
  end
  object dspFCFO: TDataSetProvider
    DataSet = sqlFCFO
    UpdateMode = upWhereKeyOnly
    OnGetTableName = dspFCFOGetTableName
    Left = 118
    Top = 22
  end
  object cdsFCFO: TClientDataSet
    Aggregates = <>
    Params = <
      item
        DataType = ftInteger
        Name = 'PCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDCRMUSUARIO'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDCRMUSUARIO'
        ParamType = ptInput
      end>
    ProviderName = 'dspFCFO'
    Left = 203
    Top = 22
    object cdsFCFOCODCOLIGADA: TSmallintField
      Tag = 1
      DisplayLabel = 'Coligada'
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object cdsFCFOCODCFO: TStringField
      Tag = 1
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CODCFO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 25
    end
    object cdsFCFONOMEFANTASIA: TStringField
      Tag = 1
      DisplayLabel = 'Nome Fantasia'
      FieldName = 'NOMEFANTASIA'
      ProviderFlags = [pfInUpdate]
      Size = 60
    end
    object cdsFCFONOME: TStringField
      Tag = 1
      DisplayLabel = 'Nome'
      FieldName = 'NOME'
      ProviderFlags = [pfInUpdate]
      Size = 60
    end
    object cdsFCFOCGCCFO: TStringField
      Tag = 1
      DisplayLabel = 'CNPJ/CPF'
      FieldName = 'CGCCFO'
      ProviderFlags = [pfInUpdate]
    end
    object cdsFCFOINSCRESTADUAL: TStringField
      Tag = 1
      DisplayLabel = 'Inscri'#231#227'o Estadual'
      FieldName = 'INSCRESTADUAL'
      ProviderFlags = [pfInUpdate]
    end
    object cdsFCFOPAGREC: TSmallintField
      Tag = 1
      DisplayLabel = 'Pagar/Receber'
      FieldName = 'PAGREC'
      ProviderFlags = [pfInUpdate]
      Required = True
    end
    object cdsFCFORUA: TStringField
      Tag = 1
      DisplayLabel = 'Endere'#231'o'
      FieldName = 'RUA'
      ProviderFlags = [pfInUpdate]
      Size = 100
    end
    object cdsFCFONUMERO: TStringField
      Tag = 1
      DisplayLabel = 'N'#250'mero'
      FieldName = 'NUMERO'
      ProviderFlags = [pfInUpdate]
      Size = 8
    end
    object cdsFCFOCOMPLEMENTO: TStringField
      DisplayLabel = 'Complemento'
      FieldName = 'COMPLEMENTO'
      ProviderFlags = [pfInUpdate]
      Size = 60
    end
    object cdsFCFOBAIRRO: TStringField
      Tag = 1
      DisplayLabel = 'Bairro'
      FieldName = 'BAIRRO'
      ProviderFlags = [pfInUpdate]
      Size = 80
    end
    object cdsFCFOCIDADE: TStringField
      Tag = 1
      DisplayLabel = 'Cidade'
      FieldName = 'CIDADE'
      ProviderFlags = [pfInUpdate]
      Size = 32
    end
    object cdsFCFOCODETD: TStringField
      Tag = 1
      DisplayLabel = 'UF'
      FieldName = 'CODETD'
      ProviderFlags = [pfInUpdate]
      Size = 2
    end
    object cdsFCFOCEP: TStringField
      FieldName = 'CEP'
      ProviderFlags = [pfInUpdate]
      Size = 9
    end
    object cdsFCFOTELEFONE: TStringField
      Tag = 1
      DisplayLabel = 'Telefone'
      FieldName = 'TELEFONE'
      ProviderFlags = [pfInUpdate]
      Size = 15
    end
    object cdsFCFORUAPGTO: TStringField
      DisplayLabel = 'Rua Pgto.'
      FieldName = 'RUAPGTO'
      ProviderFlags = [pfInUpdate]
      Size = 100
    end
    object cdsFCFONUMEROPGTO: TStringField
      DisplayLabel = 'N'#250'mero Pgto.'
      FieldName = 'NUMEROPGTO'
      ProviderFlags = [pfInUpdate]
      Size = 8
    end
    object cdsFCFOCOMPLEMENTOPGTO: TStringField
      DisplayLabel = 'Complemento Pgto.'
      FieldName = 'COMPLEMENTOPGTO'
      ProviderFlags = [pfInUpdate]
      Size = 60
    end
    object cdsFCFOBAIRROPGTO: TStringField
      DisplayLabel = 'Bairro Pgto.'
      FieldName = 'BAIRROPGTO'
      ProviderFlags = [pfInUpdate]
      Size = 80
    end
    object cdsFCFOCIDADEPGTO: TStringField
      DisplayLabel = 'Cidade Pgto.'
      FieldName = 'CIDADEPGTO'
      ProviderFlags = [pfInUpdate]
      Size = 32
    end
    object cdsFCFOCODETDPGTO: TStringField
      DisplayLabel = 'UF Pgto.'
      FieldName = 'CODETDPGTO'
      ProviderFlags = [pfInUpdate]
      Size = 2
    end
    object cdsFCFOCEPPGTO: TStringField
      DisplayLabel = 'CEP Pgto.'
      FieldName = 'CEPPGTO'
      ProviderFlags = [pfInUpdate]
      Size = 9
    end
    object cdsFCFOTELEFONEPGTO: TStringField
      DisplayLabel = 'Telefone Pgto.'
      FieldName = 'TELEFONEPGTO'
      ProviderFlags = [pfInUpdate]
      Size = 15
    end
    object cdsFCFORUAENTREGA: TStringField
      DisplayLabel = 'Rua Entrega'
      FieldName = 'RUAENTREGA'
      ProviderFlags = [pfInUpdate]
      Size = 100
    end
    object cdsFCFONUMEROENTREGA: TStringField
      DisplayLabel = 'N'#250'mero Entrega'
      FieldName = 'NUMEROENTREGA'
      ProviderFlags = [pfInUpdate]
      Size = 8
    end
    object cdsFCFOCOMPLEMENTREGA: TStringField
      DisplayLabel = 'Complemento Entrega'
      FieldName = 'COMPLEMENTREGA'
      ProviderFlags = [pfInUpdate]
      Size = 60
    end
    object cdsFCFOBAIRROENTREGA: TStringField
      DisplayLabel = 'Bairro Entrega'
      FieldName = 'BAIRROENTREGA'
      ProviderFlags = [pfInUpdate]
      Size = 80
    end
    object cdsFCFOCIDADEENTREGA: TStringField
      DisplayLabel = 'Cidade Entrega'
      FieldName = 'CIDADEENTREGA'
      ProviderFlags = [pfInUpdate]
      Size = 32
    end
    object cdsFCFOCODETDENTREGA: TStringField
      DisplayLabel = 'UF Entrega'
      FieldName = 'CODETDENTREGA'
      ProviderFlags = [pfInUpdate]
      Size = 2
    end
    object cdsFCFOCEPENTREGA: TStringField
      DisplayLabel = 'CEP Entrega'
      FieldName = 'CEPENTREGA'
      ProviderFlags = [pfInUpdate]
      Size = 9
    end
    object cdsFCFOTELEFONEENTREGA: TStringField
      DisplayLabel = 'Telefone Entrega'
      FieldName = 'TELEFONEENTREGA'
      ProviderFlags = [pfInUpdate]
      Size = 15
    end
    object cdsFCFOFAX: TStringField
      Tag = 1
      DisplayLabel = 'Fax'
      FieldName = 'FAX'
      ProviderFlags = [pfInUpdate]
      Size = 15
    end
    object cdsFCFOTELEX: TStringField
      Tag = 1
      DisplayLabel = 'Telex'
      FieldName = 'TELEX'
      ProviderFlags = [pfInUpdate]
      Size = 15
    end
    object cdsFCFOEMAIL: TStringField
      Tag = 1
      DisplayLabel = 'E-mail'
      FieldName = 'EMAIL'
      ProviderFlags = [pfInUpdate]
      Size = 60
    end
    object cdsFCFOCONTATO: TStringField
      DisplayLabel = 'Contato'
      FieldName = 'CONTATO'
      ProviderFlags = [pfInUpdate]
      Size = 40
    end
    object cdsFCFOCODTCF: TStringField
      Tag = 1
      DisplayLabel = 'C'#243'd. TCF'
      FieldName = 'CODTCF'
      ProviderFlags = [pfInUpdate]
      Size = 25
    end
    object cdsFCFOATIVO: TSmallintField
      Tag = 1
      DisplayLabel = 'Ativo'
      FieldName = 'ATIVO'
      ProviderFlags = [pfInUpdate]
      Required = True
    end
    object cdsFCFOLIMITECREDITO: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Limite Cr'#233'dito'
      FieldName = 'LIMITECREDITO'
      ProviderFlags = [pfInUpdate]
      DisplayFormat = '###,###,###0.00'
      Precision = 15
      Size = 2
    end
    object cdsFCFOVALORULTIMOLAN: TFMTBCDField
      DisplayLabel = 'Valor '#218'ltimo Lan'#231'amento'
      FieldName = 'VALORULTIMOLAN'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 2
    end
    object cdsFCFOTIPOINSCRCNAB: TSmallintField
      DisplayLabel = 'Tipo Insc. CNAB'
      FieldName = 'TIPOINSCRCNAB'
      ProviderFlags = [pfInUpdate]
    end
    object cdsFCFOSIMBMOEDAINDEX: TStringField
      FieldName = 'SIMBMOEDAINDEX'
      ProviderFlags = [pfInUpdate]
      Size = 10
    end
    object cdsFCFODATAULTALTERACAO: TSQLTimeStampField
      Tag = 1
      DisplayLabel = 'Data Alterou'
      FieldName = 'DATAULTALTERACAO'
      ProviderFlags = [pfInUpdate]
    end
    object cdsFCFODATACRIACAO: TSQLTimeStampField
      Tag = 1
      DisplayLabel = 'Data Criou'
      FieldName = 'DATACRIACAO'
      ProviderFlags = [pfInUpdate]
    end
    object cdsFCFODATAULTMOVIMENTO: TSQLTimeStampField
      DisplayLabel = 'Data '#218'ltimo Movimento'
      FieldName = 'DATAULTMOVIMENTO'
      ProviderFlags = [pfInUpdate]
    end
    object cdsFCFOCONTEVENTOCONTAB: TSmallintField
      FieldName = 'CONTEVENTOCONTAB'
      ProviderFlags = [pfInUpdate]
    end
    object cdsFCFOCAMPOLIVRE: TStringField
      DisplayLabel = 'Campo Livre'
      FieldName = 'CAMPOLIVRE'
      ProviderFlags = [pfInUpdate]
      Size = 40
    end
    object cdsFCFOCAMPOALFAOP1: TStringField
      Tag = 1
      DisplayLabel = 'Campo Alfa Opcional 1'
      FieldName = 'CAMPOALFAOP1'
      ProviderFlags = [pfInUpdate]
      Size = 40
    end
    object cdsFCFOCAMPOALFAOP2: TStringField
      Tag = 1
      DisplayLabel = 'Campo Alfa Opcional 2'
      FieldName = 'CAMPOALFAOP2'
      ProviderFlags = [pfInUpdate]
      Size = 40
    end
    object cdsFCFOCAMPOALFAOP3: TStringField
      Tag = 1
      DisplayLabel = 'Campo Alfa Opcional 3'
      FieldName = 'CAMPOALFAOP3'
      ProviderFlags = [pfInUpdate]
      Size = 40
    end
    object cdsFCFOVALOROP1: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Valor Opcional 1'
      FieldName = 'VALOROP1'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 2
    end
    object cdsFCFOVALOROP2: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Valor Opcional 2'
      FieldName = 'VALOROP2'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 2
    end
    object cdsFCFOVALOROP3: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Valor Opcional 3'
      FieldName = 'VALOROP3'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 2
    end
    object cdsFCFODATAOP1: TSQLTimeStampField
      Tag = 1
      DisplayLabel = 'Data Opcional 1'
      FieldName = 'DATAOP1'
      ProviderFlags = [pfInUpdate]
    end
    object cdsFCFODATAOP2: TSQLTimeStampField
      Tag = 1
      DisplayLabel = 'Data Opcional 2'
      FieldName = 'DATAOP2'
      ProviderFlags = [pfInUpdate]
    end
    object cdsFCFODATAOP3: TSQLTimeStampField
      Tag = 1
      DisplayLabel = 'Data Opcional 3'
      FieldName = 'DATAOP3'
      ProviderFlags = [pfInUpdate]
    end
    object cdsFCFOCODTRA: TStringField
      FieldName = 'CODTRA'
      ProviderFlags = [pfInUpdate]
      Size = 5
    end
    object cdsFCFOCHAPA: TStringField
      FieldName = 'CHAPA'
      ProviderFlags = [pfInUpdate]
      Size = 16
    end
    object cdsFCFOSTATUSCOTACAO: TStringField
      FieldName = 'STATUSCOTACAO'
      ProviderFlags = [pfInUpdate]
      Size = 1
    end
    object cdsFCFODTINICATIVIDADES: TSQLTimeStampField
      FieldName = 'DTINICATIVIDADES'
      ProviderFlags = [pfInUpdate]
    end
    object cdsFCFOPATRIMONIO: TFMTBCDField
      FieldName = 'PATRIMONIO'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 2
    end
    object cdsFCFONUMFUNCIONARIOS: TIntegerField
      FieldName = 'NUMFUNCIONARIOS'
      ProviderFlags = [pfInUpdate]
    end
    object cdsFCFOCODCOLCHAVESESTRANG: TSmallintField
      FieldName = 'CODCOLCHAVESESTRANG'
      ProviderFlags = [pfInUpdate]
    end
    object cdsFCFOCODCOLTCF: TSmallintField
      FieldName = 'CODCOLTCF'
      ProviderFlags = [pfInUpdate]
    end
    object cdsFCFOFAXDEDICADO: TSmallintField
      FieldName = 'FAXDEDICADO'
      ProviderFlags = [pfInUpdate]
    end
    object cdsFCFOCODMUNICIPIO: TStringField
      FieldName = 'CODMUNICIPIO'
      ProviderFlags = [pfInUpdate]
    end
    object cdsFCFOCODCOLCONTAGER: TSmallintField
      FieldName = 'CODCOLCONTAGER'
      ProviderFlags = [pfInUpdate]
    end
    object cdsFCFOCODCONTAGER: TStringField
      FieldName = 'CODCONTAGER'
      ProviderFlags = [pfInUpdate]
      Size = 40
    end
    object cdsFCFOFORMAPAGAMENTO: TSmallintField
      FieldName = 'FORMAPAGAMENTO'
      ProviderFlags = [pfInUpdate]
    end
    object cdsFCFOIDENTPORCNPJ: TSmallintField
      FieldName = 'IDENTPORCNPJ'
      ProviderFlags = [pfInUpdate]
    end
    object cdsFCFOINSCRMUNICIPAL: TStringField
      Tag = 1
      DisplayLabel = 'Inscri'#231#227'o Municipal'
      FieldName = 'INSCRMUNICIPAL'
      ProviderFlags = [pfInUpdate]
    end
    object cdsFCFOPESSOAFISOUJUR: TStringField
      Tag = 1
      DisplayLabel = 'Pessoa F'#237'sica / Jur'#237'dica'
      FieldName = 'PESSOAFISOUJUR'
      ProviderFlags = [pfInUpdate]
      Required = True
      Size = 1
    end
    object cdsFCFOCONTATOPGTO: TStringField
      FieldName = 'CONTATOPGTO'
      ProviderFlags = [pfInUpdate]
      Size = 40
    end
    object cdsFCFOCONTATOENTREGA: TStringField
      FieldName = 'CONTATOENTREGA'
      ProviderFlags = [pfInUpdate]
      Size = 40
    end
    object cdsFCFOPAIS: TStringField
      DisplayLabel = 'Pa'#237's'
      FieldName = 'PAIS'
      ProviderFlags = [pfInUpdate]
    end
    object cdsFCFOPAISPAGTO: TStringField
      DisplayLabel = 'Pa'#237's Pagto'
      FieldName = 'PAISPAGTO'
      ProviderFlags = [pfInUpdate]
    end
    object cdsFCFOPAISENTREGA: TStringField
      DisplayLabel = 'Pa'#237's Entrega'
      FieldName = 'PAISENTREGA'
      ProviderFlags = [pfInUpdate]
    end
    object cdsFCFOULTIMODOCUMENTO: TStringField
      FieldName = 'ULTIMODOCUMENTO'
      ProviderFlags = [pfInUpdate]
      Size = 40
    end
    object cdsFCFOCONTRIBUINTE: TSmallintField
      FieldName = 'CONTRIBUINTE'
      ProviderFlags = [pfInUpdate]
    end
    object cdsFCFOCFOIMOB: TSmallintField
      FieldName = 'CFOIMOB'
      ProviderFlags = [pfInUpdate]
    end
    object cdsFCFOTIPODOC: TStringField
      FieldName = 'TIPODOC'
      ProviderFlags = [pfInUpdate]
      Size = 1
    end
    object cdsFCFOCODFINALIDADE: TSmallintField
      FieldName = 'CODFINALIDADE'
      ProviderFlags = [pfInUpdate]
    end
    object cdsFCFOAGRUPCOB: TStringField
      FieldName = 'AGRUPCOB'
      ProviderFlags = [pfInUpdate]
      FixedChar = True
      Size = 1
    end
    object cdsFCFOCODCARGO: TStringField
      FieldName = 'CODCARGO'
      ProviderFlags = [pfInUpdate]
      Size = 3
    end
    object iii: TStringField
      FieldName = 'CODVINCULO'
      ProviderFlags = [pfInUpdate]
      FixedChar = True
      Size = 1
    end
    object cdsFCFOENDCOBC: TStringField
      FieldName = 'ENDCOBC'
      ProviderFlags = [pfInUpdate]
      FixedChar = True
      Size = 1
    end
    object cdsFCFOCIDENTIDADE: TStringField
      DisplayLabel = 'RG'
      FieldName = 'CIDENTIDADE'
      ProviderFlags = [pfInUpdate]
    end
    object cdsFCFOCI_ORGAO: TStringField
      FieldName = 'CI_ORGAO'
      ProviderFlags = [pfInUpdate]
      Size = 10
    end
    object cdsFCFOCI_UF: TStringField
      FieldName = 'CI_UF'
      ProviderFlags = [pfInUpdate]
      Size = 2
    end
    object cdsFCFOCODPROF: TIntegerField
      FieldName = 'CODPROF'
      ProviderFlags = [pfInUpdate]
    end
    object cdsFCFOCODPAGTOGPS: TStringField
      FieldName = 'CODPAGTOGPS'
      ProviderFlags = [pfInUpdate]
      Size = 5
    end
    object cdsFCFOFAXENTREGA: TStringField
      FieldName = 'FAXENTREGA'
      ProviderFlags = [pfInUpdate]
      Size = 15
    end
    object cdsFCFOEMAILENTREGA: TStringField
      FieldName = 'EMAILENTREGA'
      ProviderFlags = [pfInUpdate]
      Size = 60
    end
    object cdsFCFOFAXPGTO: TStringField
      FieldName = 'FAXPGTO'
      ProviderFlags = [pfInUpdate]
      Size = 15
    end
    object cdsFCFOEMAILPGTO: TStringField
      FieldName = 'EMAILPGTO'
      ProviderFlags = [pfInUpdate]
      Size = 60
    end
    object cdsFCFOSATISFACAO: TIntegerField
      FieldName = 'SATISFACAO'
      ProviderFlags = [pfInUpdate]
    end
    object cdsFCFOVALFRETE: TFMTBCDField
      FieldName = 'VALFRETE'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 4
    end
    object cdsFCFOTPTOMADOR: TSmallintField
      FieldName = 'TPTOMADOR'
      ProviderFlags = [pfInUpdate]
    end
    object cdsFCFOCONTRIBUINTEISS: TSmallintField
      FieldName = 'CONTRIBUINTEISS'
      ProviderFlags = [pfInUpdate]
    end
    object cdsFCFONUMDEPENDENTES: TIntegerField
      FieldName = 'NUMDEPENDENTES'
      ProviderFlags = [pfInUpdate]
    end
    object cdsFCFOEMPRESA: TStringField
      FieldName = 'EMPRESA'
      ProviderFlags = [pfInUpdate]
      Size = 60
    end
    object cdsFCFOESTADOCIVIL: TStringField
      FieldName = 'ESTADOCIVIL'
      ProviderFlags = [pfInUpdate]
      Size = 1
    end
    object cdsFCFOCODCOLCXA: TSmallintField
      FieldName = 'CODCOLCXA'
      ProviderFlags = [pfInUpdate]
    end
    object cdsFCFOCODCXA: TStringField
      FieldName = 'CODCXA'
      ProviderFlags = [pfInUpdate]
      Size = 10
    end
    object cdsFCFOPRODUTORRURAL: TStringField
      FieldName = 'PRODUTORRURAL'
      ProviderFlags = [pfInUpdate]
      Size = 1
    end
    object cdsFCFOUSUARIOALTERACAO: TStringField
      DisplayLabel = 'Usu'#225'rio alterou'
      FieldName = 'USUARIOALTERACAO'
      ProviderFlags = [pfInUpdate]
    end
    object cdsFCFOSUFRAMA: TStringField
      FieldName = 'SUFRAMA'
      ProviderFlags = [pfInUpdate]
      Size = 14
    end
    object cdsFCFOCODMUNICIPIOPGTO: TStringField
      FieldName = 'CODMUNICIPIOPGTO'
      ProviderFlags = [pfInUpdate]
    end
    object cdsFCFOCODMUNICIPIOENTREGA: TStringField
      FieldName = 'CODMUNICIPIOENTREGA'
      ProviderFlags = [pfInUpdate]
    end
    object cdsFCFOORGAOPUBLICO: TSmallintField
      FieldName = 'ORGAOPUBLICO'
      ProviderFlags = [pfInUpdate]
    end
    object cdsFCFOTELEFONECOMERCIAL: TStringField
      FieldName = 'TELEFONECOMERCIAL'
      ProviderFlags = [pfInUpdate]
      Size = 15
    end
    object cdsFCFOCAIXAPOSTAL: TStringField
      FieldName = 'CAIXAPOSTAL'
      ProviderFlags = [pfInUpdate]
      Size = 10
    end
    object cdsFCFOCAIXAPOSTALENTREGA: TStringField
      FieldName = 'CAIXAPOSTALENTREGA'
      ProviderFlags = [pfInUpdate]
      Size = 10
    end
    object cdsFCFOCAIXAPOSTALPAGAMENTO: TStringField
      FieldName = 'CAIXAPOSTALPAGAMENTO'
      ProviderFlags = [pfInUpdate]
      Size = 10
    end
    object cdsFCFOCATEGORIAAUTONOMO: TSmallintField
      FieldName = 'CATEGORIAAUTONOMO'
      ProviderFlags = [pfInUpdate]
    end
    object cdsFCFOCBOAUTONOMO: TStringField
      FieldName = 'CBOAUTONOMO'
      ProviderFlags = [pfInUpdate]
      Size = 10
    end
    object cdsFCFOCIAUTONOMO: TStringField
      FieldName = 'CIAUTONOMO'
      ProviderFlags = [pfInUpdate]
      Size = 11
    end
    object cdsFCFOIDCFO: TIntegerField
      Tag = 1
      DisplayLabel = 'Identificador'
      FieldName = 'IDCFO'
      ProviderFlags = [pfInUpdate]
      Required = True
    end
    object cdsFCFOCODIGOINSS: TStringField
      FieldName = 'CODIGOINSS'
      ProviderFlags = [pfInUpdate]
      Size = 10
    end
    object cdsFCFOVROUTRASDEDUCOESIRRF: TFMTBCDField
      FieldName = 'VROUTRASDEDUCOESIRRF'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 4
    end
    object cdsFCFOCODRECEITA: TStringField
      FieldName = 'CODRECEITA'
      ProviderFlags = [pfInUpdate]
      Size = 10
    end
    object cdsFCFOCEI: TStringField
      Tag = 1
      DisplayLabel = 'Cei'
      FieldName = 'CEI'
      ProviderFlags = [pfInUpdate]
    end
    object cdsFCFOOPTANTEPELOSIMPLES: TSmallintField
      FieldName = 'OPTANTEPELOSIMPLES'
      ProviderFlags = [pfInUpdate]
    end
    object cdsFCFOTIPORUA: TSmallintField
      FieldName = 'TIPORUA'
      ProviderFlags = [pfInUpdate]
    end
    object cdsFCFOTIPOBAIRRO: TSmallintField
      FieldName = 'TIPOBAIRRO'
      ProviderFlags = [pfInUpdate]
    end
    object cdsFCFOREGIMEISS: TStringField
      FieldName = 'REGIMEISS'
      ProviderFlags = [pfInUpdate]
      Size = 1
    end
    object cdsFCFORETENCAOISS: TSmallintField
      FieldName = 'RETENCAOISS'
      ProviderFlags = [pfInUpdate]
    end
    object cdsFCFODTNASCIMENTO: TSQLTimeStampField
      FieldName = 'DTNASCIMENTO'
      ProviderFlags = [pfInUpdate]
    end
    object cdsFCFOUSUARIOCRIACAO: TStringField
      Tag = 1
      DisplayLabel = 'Usu'#225'rio criou'
      FieldName = 'USUARIOCRIACAO'
      ProviderFlags = [pfInUpdate]
    end
    object cdsFCFOTIPOOPCOMBUSTIVEL: TSmallintField
      FieldName = 'TIPOOPCOMBUSTIVEL'
      ProviderFlags = [pfInUpdate]
    end
    object cdsFCFOINSCRESTADUALST: TStringField
      FieldName = 'INSCRESTADUALST'
      ProviderFlags = [pfInUpdate]
    end
    object cdsFCFOLOCALIDADE: TStringField
      FieldName = 'LOCALIDADE'
      ProviderFlags = [pfInUpdate]
      Size = 40
    end
    object cdsFCFOLOCALIDADEPGTO: TStringField
      FieldName = 'LOCALIDADEPGTO'
      ProviderFlags = [pfInUpdate]
      Size = 40
    end
    object cdsFCFOLOCALIDADEENTREGA: TStringField
      FieldName = 'LOCALIDADEENTREGA'
      ProviderFlags = [pfInUpdate]
      Size = 40
    end
    object cdsFCFOTIPORUAPGTO: TSmallintField
      FieldName = 'TIPORUAPGTO'
      ProviderFlags = [pfInUpdate]
    end
    object cdsFCFOTIPORUAENTREGA: TSmallintField
      FieldName = 'TIPORUAENTREGA'
      ProviderFlags = [pfInUpdate]
    end
    object cdsFCFOTIPOBAIRROPGTO: TSmallintField
      FieldName = 'TIPOBAIRROPGTO'
      ProviderFlags = [pfInUpdate]
    end
    object cdsFCFOTIPOBAIRROENTREGA: TSmallintField
      FieldName = 'TIPOBAIRROENTREGA'
      ProviderFlags = [pfInUpdate]
    end
    object cdsFCFOPORTE: TSmallintField
      FieldName = 'PORTE'
      ProviderFlags = [pfInUpdate]
    end
    object cdsFCFORAMOATIV: TIntegerField
      FieldName = 'RAMOATIV'
      ProviderFlags = [pfInUpdate]
      Required = True
    end
    object cdsFCFONIT: TStringField
      FieldName = 'NIT'
      ProviderFlags = [pfInUpdate]
      Size = 15
    end
    object cdsFCFOCEPCAIXAPOSTAL: TStringField
      FieldName = 'CEPCAIXAPOSTAL'
      ProviderFlags = [pfInUpdate]
      Size = 9
    end
    object cdsFCFONUMDIASATRASO: TIntegerField
      FieldName = 'NUMDIASATRASO'
      ProviderFlags = [pfInUpdate]
    end
    object cdsFCFOIDPAIS: TSmallintField
      FieldName = 'IDPAIS'
      ProviderFlags = [pfInUpdate]
    end
    object cdsFCFOIDPAISPGTO: TSmallintField
      FieldName = 'IDPAISPGTO'
      ProviderFlags = [pfInUpdate]
    end
    object cdsFCFOIDPAISENTREGA: TSmallintField
      FieldName = 'IDPAISENTREGA'
      ProviderFlags = [pfInUpdate]
    end
    object cdsFCFOTIPOCONTRIBUINTEINSS: TSmallintField
      FieldName = 'TIPOCONTRIBUINTEINSS'
      ProviderFlags = [pfInUpdate]
      Required = True
    end
    object cdsFCFOCODCOLCFOFISCAL: TSmallintField
      FieldName = 'CODCOLCFOFISCAL'
      ProviderFlags = [pfInUpdate]
    end
    object cdsFCFOIDCFOFISCAL: TIntegerField
      FieldName = 'IDCFOFISCAL'
      ProviderFlags = [pfInUpdate]
    end
    object cdsFCFOEMAILFISCAL: TStringField
      FieldName = 'EMAILFISCAL'
      ProviderFlags = [pfInUpdate]
      Size = 60
    end
    object cdsFCFOCODUSUARIOACESSO: TStringField
      FieldName = 'CODUSUARIOACESSO'
      ProviderFlags = [pfInUpdate]
    end
    object cdsFCFOIDINTEGRACAO: TStringField
      FieldName = 'IDINTEGRACAO'
      ProviderFlags = [pfInUpdate]
      Size = 100
    end
    object cdsFCFOUSARCUMULATRETENCAOPAGAR: TSmallintField
      FieldName = 'USARCUMULATRETENCAOPAGAR'
      ProviderFlags = [pfInUpdate]
    end
    object cdsFCFONIF: TStringField
      FieldName = 'NIF'
      ProviderFlags = [pfInUpdate]
      Size = 50
    end
    object cdsFCFOSITUACAONIF: TSmallintField
      FieldName = 'SITUACAONIF'
      ProviderFlags = [pfInUpdate]
    end
    object cdsFCFOTIPORENDIMENTO: TStringField
      FieldName = 'TIPORENDIMENTO'
      ProviderFlags = [pfInUpdate]
      Size = 3
    end
    object cdsFCFOFORMATRIBUTACAO: TStringField
      FieldName = 'FORMATRIBUTACAO'
      ProviderFlags = [pfInUpdate]
      Size = 2
    end
    object cdsFCFOTIPOCLIENTE_FORNECEDOR: TStringField
      DisplayLabel = 'Tipo Cliente / Fornecedor'
      FieldName = 'TIPOCLIENTE_FORNECEDOR'
      ProviderFlags = []
      Size = 40
    end
    object cdsFCFONOMEESTADO: TStringField
      DisplayLabel = 'Estado'
      FieldName = 'NOMEESTADO'
      ProviderFlags = []
      Size = 40
    end
    object cdsFCFONOMEESTADOENTREGA: TStringField
      FieldName = 'NOMEESTADOENTREGA'
      ProviderFlags = []
      Size = 40
    end
    object cdsFCFONOMEESTADOPGTO: TStringField
      FieldName = 'NOMEESTADOPGTO'
      ProviderFlags = []
      Size = 40
    end
    object cdsFCFODESCRICAOCODRECEITA: TStringField
      DisplayLabel = 'C'#243'digo Receita'
      FieldName = 'DESCRICAOCODRECEITA'
      ProviderFlags = []
      Size = 60
    end
    object cdsFCFOULTIMOMOVIMENTO: TSQLTimeStampField
      DisplayLabel = #218'ltima Compra'
      FieldName = 'ULTIMOMOVIMENTO'
    end
  end
  object dtsFCFO: TDataSource
    DataSet = cdsFCFO
    Left = 287
    Top = 22
  end
end
