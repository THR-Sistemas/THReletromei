object dmTelaGeralModalFichaTecnica: TdmTelaGeralModalFichaTecnica
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  Height = 280
  Width = 480
  object sqlItem: TSQLDataSet
    SchemaName = 'dbo'
    MaxBlobSize = 1
    Params = <>
    SQLConnection = dmPrincipal.Conn
    Left = 177
    Top = 31
    object sqlItemCODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlItemIDITMSEQ: TIntegerField
      FieldName = 'IDITMSEQ'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
    end
    object sqlItemIDFICHATECNICA: TIntegerField
      FieldName = 'IDFICHATECNICA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
    end
    object sqlItemIDPRD: TIntegerField
      FieldName = 'IDPRD'
    end
    object sqlItemIDMOV: TIntegerField
      FieldName = 'IDMOV'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
    end
    object sqlItemIDEXTRA: TIntegerField
      FieldName = 'IDEXTRA'
    end
    object sqlItemQTDE: TFMTBCDField
      FieldName = 'QTDE'
      Precision = 15
      Size = 4
    end
    object sqlItemDESCRICAO: TStringField
      FieldName = 'DESCRICAO'
      ProviderFlags = [pfInWhere]
      Size = 200
    end
    object sqlItemACABAMENTO: TStringField
      FieldName = 'ACABAMENTO'
      ProviderFlags = [pfInWhere]
      Size = 10
    end
    object sqlItemCHAPA: TFMTBCDField
      FieldName = 'CHAPA'
      ProviderFlags = [pfInWhere]
      Precision = 15
      Size = 5
    end
    object sqlItemDESENHO: TStringField
      FieldName = 'DESENHO'
      ProviderFlags = [pfInWhere]
      Size = 60
    end
    object sqlItemDIMENSAO: TStringField
      FieldName = 'DIMENSAO'
      ProviderFlags = [pfInWhere]
      Size = 30
    end
    object sqlItemPERMITEMULTIPLO: TIntegerField
      FieldName = 'PERMITEMULTIPLO'
    end
    object sqlItemESTOQUE: TIntegerField
      FieldName = 'ESTOQUE'
      ProviderFlags = [pfInWhere]
    end
    object sqlItemESTOQUEROTATIVO: TStringField
      FieldName = 'ESTOQUEROTATIVO'
      ProviderFlags = [pfInWhere]
      FixedChar = True
      Size = 1
    end
    object sqlItemINCLUSAOMANUAL: TIntegerField
      FieldName = 'INCLUSAOMANUAL'
    end
    object sqlItemDATACRIACAO: TSQLTimeStampField
      FieldName = 'DATACRIACAO'
    end
    object sqlItemUSUARIOCRIACAO: TStringField
      FieldName = 'USUARIOCRIACAO'
      Size = 30
    end
    object sqlItemDATAALTERACAO: TSQLTimeStampField
      FieldName = 'DATAALTERACAO'
    end
    object sqlItemUSUARIOALTERACAO: TStringField
      FieldName = 'USUARIOALTERACAO'
      Size = 30
    end
    object sqlItemMATERIAL: TStringField
      FieldName = 'MATERIAL'
      Size = 100
    end
    object sqlItemPROCESSO: TStringField
      FieldName = 'PROCESSO'
      Size = 100
    end
  end
  object dspItem: TDataSetProvider
    DataSet = sqlItem
    Constraints = False
    Options = [poPropogateChanges, poUseQuoteChar]
    UpdateMode = upWhereKeyOnly
    Left = 97
    Top = 23
  end
  object cdsItem: TClientDataSet
    Aggregates = <>
    AggregatesActive = True
    Params = <>
    ProviderName = 'dspItem'
    BeforePost = cdsItemBeforePost
    AfterPost = cdsItemAfterPost
    OnCalcFields = cdsItemCalcFields
    OnNewRecord = cdsItemNewRecord
    Left = 33
    Top = 31
    object cdsItemIDITMSEQ: TIntegerField
      FieldName = 'IDITMSEQ'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
    end
    object cdsItemCODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object cdsItemIDFICHATECNICA: TIntegerField
      FieldName = 'IDFICHATECNICA'
    end
    object cdsItemIDPRD: TIntegerField
      FieldName = 'IDPRD'
    end
    object cdsItemIDMOV: TIntegerField
      FieldName = 'IDMOV'
    end
    object cdsItemIDEXTRA: TIntegerField
      FieldName = 'IDEXTRA'
    end
    object cdsItemDESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DESCRICAO'
      Size = 200
    end
    object cdsItemACABAMENTO: TStringField
      DisplayLabel = 'Acabamento'
      FieldName = 'ACABAMENTO'
      Size = 10
    end
    object cdsItemCHAPA: TFMTBCDField
      DisplayLabel = 'Chapa'
      FieldName = 'CHAPA'
      Precision = 15
      Size = 5
    end
    object cdsItemDESENHO: TStringField
      DisplayLabel = 'Desenho'
      FieldName = 'DESENHO'
      Size = 60
    end
    object cdsItemDIMENSAO: TStringField
      DisplayLabel = 'Dimens'#227'o'
      FieldName = 'DIMENSAO'
      Size = 30
    end
    object cdsItemQTDE: TFMTBCDField
      DisplayLabel = 'Qtde Unit.'
      FieldName = 'QTDE'
      Precision = 15
      Size = 4
    end
    object cdsItemQTDETOTAL: TFloatField
      DisplayLabel = 'Qtde Total'
      FieldKind = fkCalculated
      FieldName = 'QTDETOTAL'
      ProviderFlags = []
      Calculated = True
    end
    object cdsItemPERMITEMULTIPLO: TIntegerField
      FieldName = 'PERMITEMULTIPLO'
    end
    object cdsItemESTOQUE: TIntegerField
      DisplayLabel = 'Estoque'
      FieldName = 'ESTOQUE'
    end
    object cdsItemESTOQUEROTATIVO: TStringField
      FieldName = 'ESTOQUEROTATIVO'
      FixedChar = True
      Size = 1
    end
    object cdsItemINCLUSAOMANUAL: TIntegerField
      FieldName = 'INCLUSAOMANUAL'
    end
    object cdsItemDATACRIACAO: TSQLTimeStampField
      DisplayLabel = 'Data Cria'#231#227'o'
      FieldName = 'DATACRIACAO'
    end
    object cdsItemUSUARIOCRIACAO: TStringField
      DisplayLabel = 'Usu'#225'rio Cria'#231#227'o'
      FieldName = 'USUARIOCRIACAO'
      Size = 30
    end
    object cdsItemDATAALTERACAO: TSQLTimeStampField
      DisplayLabel = 'Data Altera'#231#227'o'
      FieldName = 'DATAALTERACAO'
    end
    object cdsItemUSUARIOALTERACAO: TStringField
      DisplayLabel = 'Usu'#225'rio Altera'#231#227'o'
      FieldName = 'USUARIOALTERACAO'
      Size = 30
    end
    object cdsItemMATERIAL: TStringField
      DisplayLabel = 'Material'
      FieldName = 'MATERIAL'
      Size = 100
    end
    object cdsItemPROCESSO: TStringField
      DisplayLabel = 'Processo'
      FieldName = 'PROCESSO'
      Size = 100
    end
  end
  object dsItem: TDataSource
    DataSet = cdsItem
    Left = 257
    Top = 15
  end
  object sqlFicha: TSQLDataSet
    SchemaName = 'dbo'
    CommandText = 
      'SELECT *  FROM CRMFICHATECNICA'#13#10'   WHERE CODCOLIGADA = :CODCOLIG' +
      'ADA'#13#10'    --1=1'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftSmallint
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 105
    Top = 96
    object sqlFichaCODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlFichaIDFICHATECNICA: TIntegerField
      FieldName = 'IDFICHATECNICA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlFichaDESCRICAO: TStringField
      FieldName = 'DESCRICAO'
      Size = 200
    end
    object sqlFichaACABAMENTO: TStringField
      FieldName = 'ACABAMENTO'
      Size = 10
    end
    object sqlFichaCHAPA: TFMTBCDField
      FieldName = 'CHAPA'
      Precision = 15
      Size = 5
    end
    object sqlFichaDESENHO: TStringField
      FieldName = 'DESENHO'
      Size = 60
    end
    object sqlFichaDIMENSAO: TStringField
      FieldName = 'DIMENSAO'
      Size = 30
    end
    object sqlFichaPERMITEMULTIPLO: TIntegerField
      FieldName = 'PERMITEMULTIPLO'
    end
    object sqlFichaUTILIZAITEMEXTRA: TIntegerField
      FieldName = 'UTILIZAITEMEXTRA'
    end
    object sqlFichaESTOQUE: TIntegerField
      FieldName = 'ESTOQUE'
    end
    object sqlFichaESTOQUEMINIMO: TIntegerField
      FieldName = 'ESTOQUEMINIMO'
    end
    object sqlFichaESTOQUEROTATIVO: TStringField
      FieldName = 'ESTOQUEROTATIVO'
      FixedChar = True
      Size = 1
    end
    object sqlFichaMATERIAL: TStringField
      FieldName = 'MATERIAL'
      Size = 100
    end
    object sqlFichaPROCESSO: TStringField
      FieldName = 'PROCESSO'
      Size = 100
    end
  end
  object dspFicha: TDataSetProvider
    DataSet = sqlFicha
    UpdateMode = upWhereKeyOnly
    Left = 260
    Top = 102
  end
  object cdsFicha: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspFicha'
    BeforePost = cdsFichaBeforePost
    OnNewRecord = cdsFichaNewRecord
    Left = 25
    Top = 102
    object cdsFichaCODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
      Required = True
    end
    object cdsFichaIDFICHATECNICA: TIntegerField
      FieldName = 'IDFICHATECNICA'
      Required = True
    end
    object cdsFichaDESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DESCRICAO'
      Size = 200
    end
    object cdsFichaACABAMENTO: TStringField
      DisplayLabel = 'Acabamento'
      FieldName = 'ACABAMENTO'
      Size = 10
    end
    object cdsFichaCHAPA: TFMTBCDField
      DisplayLabel = 'Chapa'
      FieldName = 'CHAPA'
      Precision = 15
      Size = 5
    end
    object cdsFichaDESENHO: TStringField
      DisplayLabel = 'Desenho'
      FieldName = 'DESENHO'
      Size = 60
    end
    object cdsFichaDIMENSAO: TStringField
      DisplayLabel = 'Dimens'#227'o'
      FieldName = 'DIMENSAO'
      Size = 30
    end
    object cdsFichaQTDE: TFloatField
      FieldKind = fkInternalCalc
      FieldName = 'QTDE'
    end
    object cdsFichaPERMITEMULTIPLO: TIntegerField
      FieldName = 'PERMITEMULTIPLO'
    end
    object cdsFichaUTILIZAITEMEXTRA: TIntegerField
      FieldName = 'UTILIZAITEMEXTRA'
    end
    object cdsFichaESTOQUE: TIntegerField
      FieldName = 'ESTOQUE'
    end
    object cdsFichaESTOQUEMINIMO: TIntegerField
      FieldName = 'ESTOQUEMINIMO'
    end
    object cdsFichaESTOQUEROTATIVO: TStringField
      FieldName = 'ESTOQUEROTATIVO'
      FixedChar = True
      Size = 1
    end
    object cdsFichaMATERIAL: TStringField
      DisplayLabel = 'Material'
      FieldName = 'MATERIAL'
      Size = 100
    end
    object cdsFichaPROCESSO: TStringField
      DisplayLabel = 'Processo'
      FieldName = 'PROCESSO'
      Size = 100
    end
  end
  object dsFicha: TDataSource
    DataSet = cdsFicha
    OnStateChange = dsFichaStateChange
    Left = 181
    Top = 102
  end
  object sqlDesc: TSQLDataSet
    SchemaName = 'dbo'
    CommandText = 
      'SELECT'#13#10'  D.CODCOLIGADA, D.IDFICHATECNICA ,D.IDMOV, D.TIPO, D.ID' +
      'ITEM,'#13#10'  D.DESCRICAO,D.IDITEMORIG, D.ACABAMENTO,'#13#10'  D.CHAPA,'#13#10'  ' +
      'D.DESENHO,'#13#10'  D.DIMENSAO,D.INCLUSAOPC, D.MATERIAL,'#13#10'  D.PROCESSO' +
      ','#13#10'  IDITMSEQ,'#13#10'  D.QTDE,'#13#10'  F.ESTOQUE'#13#10'FROM CRMITMFICHATECNICAD' +
      'ESC D'#13#10'LEFT JOIN CRMFICHATECNICA F ON D.CODCOLIGADA = F.CODCOLIG' +
      'ADA AND D.IDFICHATECNICA = F.IDFICHATECNICA'#13#10'WHERE D.CODCOLIGADA' +
      ' = :CODCOLIGADA'#13#10'AND D.IDFICHATECNICA = :IDFICHATECNICA'#13#10'AND D.I' +
      'DMOV = :IDMOV'#13#10'AND D.TIPO = :TIPO'#13#10'AND D.IDITEM = :IDITEM'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftSmallint
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDFICHATECNICA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDMOV'
        ParamType = ptInput
      end
      item
        DataType = ftWideString
        Name = 'TIPO'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = 'IDITEM'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 177
    Top = 167
    object sqlDescCODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlDescIDFICHATECNICA: TIntegerField
      FieldName = 'IDFICHATECNICA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlDescIDMOV: TIntegerField
      FieldName = 'IDMOV'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlDescTIPO: TStringField
      FieldName = 'TIPO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      FixedChar = True
      Size = 1
    end
    object sqlDescIDITEM: TIntegerField
      FieldName = 'IDITEM'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlDescDESCRICAO: TStringField
      FieldName = 'DESCRICAO'
      Size = 100
    end
    object sqlDescIDITEMORIG: TIntegerField
      FieldName = 'IDITEMORIG'
    end
    object sqlDescACABAMENTO: TStringField
      FieldName = 'ACABAMENTO'
      Size = 10
    end
    object sqlDescCHAPA: TFMTBCDField
      FieldName = 'CHAPA'
      Precision = 15
      Size = 5
    end
    object sqlDescDESENHO: TStringField
      FieldName = 'DESENHO'
      Size = 60
    end
    object sqlDescDIMENSAO: TStringField
      FieldName = 'DIMENSAO'
      Size = 30
    end
    object sqlDescINCLUSAOPC: TSmallintField
      FieldName = 'INCLUSAOPC'
    end
    object sqlDescIDITMSEQ: TIntegerField
      FieldName = 'IDITMSEQ'
    end
    object sqlDescESTOQUE: TIntegerField
      FieldName = 'ESTOQUE'
      ProviderFlags = [pfInWhere]
    end
    object sqlDescQTDE: TFMTBCDField
      FieldName = 'QTDE'
      Precision = 15
      Size = 5
    end
  end
  object dspDesc: TDataSetProvider
    DataSet = sqlDesc
    UpdateMode = upWhereKeyOnly
    Left = 97
    Top = 191
  end
  object cdsDesc: TClientDataSet
    Aggregates = <>
    AggregatesActive = True
    Params = <
      item
        DataType = ftSmallint
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDFICHATECNICA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDMOV'
        ParamType = ptInput
      end
      item
        DataType = ftWideString
        Name = 'TIPO'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = 'IDITEM'
        ParamType = ptInput
      end>
    ProviderName = 'dspDesc'
    AfterPost = cdsDescAfterPost
    AfterDelete = cdsDescAfterPost
    OnNewRecord = cdsDescNewRecord
    Left = 25
    Top = 191
    object cdsDescCODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object cdsDescIDFICHATECNICA: TIntegerField
      FieldName = 'IDFICHATECNICA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object cdsDescIDMOV: TIntegerField
      FieldName = 'IDMOV'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object cdsDescTIPO: TStringField
      FieldName = 'TIPO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      FixedChar = True
      Size = 1
    end
    object cdsDescIDITEM: TIntegerField
      FieldName = 'IDITEM'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object cdsDescDESCRICAO: TStringField
      FieldName = 'DESCRICAO'
      Size = 100
    end
    object cdsDescIDITEMORIG: TIntegerField
      FieldName = 'IDITEMORIG'
    end
    object cdsDescACABAMENTO: TStringField
      FieldName = 'ACABAMENTO'
      Size = 10
    end
    object cdsDescCHAPA: TFMTBCDField
      FieldName = 'CHAPA'
      Precision = 15
      Size = 5
    end
    object cdsDescDESENHO: TStringField
      FieldName = 'DESENHO'
      Size = 60
    end
    object cdsDescDIMENSAO: TStringField
      FieldName = 'DIMENSAO'
      Size = 30
    end
    object cdsDescINCLUSAOPC: TSmallintField
      FieldName = 'INCLUSAOPC'
    end
    object cdsDescIDITMSEQ: TIntegerField
      FieldName = 'IDITMSEQ'
    end
    object cdsDescESTOQUE: TIntegerField
      FieldName = 'ESTOQUE'
      ProviderFlags = [pfInWhere]
    end
    object cdsDescQTDE: TFMTBCDField
      FieldName = 'QTDE'
      Precision = 15
      Size = 5
    end
  end
  object dsDesc: TDataSource
    DataSet = cdsDesc
    Left = 257
    Top = 191
  end
  object sqlFichaPadrao: TSQLDataSet
    SchemaName = 'dbo'
    MaxBlobSize = 1
    Params = <>
    SQLConnection = dmPrincipal.Conn
    Left = 393
    Top = 24
  end
  object sqlFichaExtra: TSQLDataSet
    SchemaName = 'dbo'
    MaxBlobSize = 1
    Params = <>
    SQLConnection = dmPrincipal.Conn
    Left = 409
    Top = 136
  end
  object sqlAux: TSQLDataSet
    SchemaName = 'dbo'
    MaxBlobSize = 1
    Params = <>
    SQLConnection = dmPrincipal.Conn
    Left = 401
    Top = 72
  end
end
