object dmRevisaoOrcamento: TdmRevisaoOrcamento
  OldCreateOrder = False
  Height = 111
  Width = 436
  object sqlRevisaoOrcamento: TSQLDataSet
    SchemaName = 'dbo'
    CommandText = 
      'SELECT * FROM CRMREVISAOORCAMENTO '#13#10'WHERE CODCOLIGADA = :PCOLIGA' +
      'DA'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftInteger
        Name = 'PCOLIGADA'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 43
    Top = 30
    object sqlRevisaoOrcamentoCODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlRevisaoOrcamentoIDREVISAOORCAMENTO: TIntegerField
      FieldName = 'IDREVISAOORCAMENTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlRevisaoOrcamentoDESCRICAO: TStringField
      FieldName = 'DESCRICAO'
      ProviderFlags = [pfInUpdate]
      Size = 200
    end
  end
  object dspRevisaoOrcamento: TDataSetProvider
    DataSet = sqlRevisaoOrcamento
    UpdateMode = upWhereKeyOnly
    Left = 142
    Top = 46
  end
  object cdsRevisaoOrcamento: TClientDataSet
    Aggregates = <>
    Params = <
      item
        DataType = ftInteger
        Name = 'PCOLIGADA'
        ParamType = ptInput
      end>
    ProviderName = 'dspRevisaoOrcamento'
    AfterInsert = cdsRevisaoOrcamentoAfterInsert
    BeforePost = cdsRevisaoOrcamentoBeforePost
    AfterApplyUpdates = cdsRevisaoOrcamentoAfterApplyUpdates
    Left = 243
    Top = 30
    object cdsRevisaoOrcamentoCODCOLIGADA: TSmallintField
      Tag = 1
      DisplayLabel = 'Coligada'
      FieldName = 'CODCOLIGADA'
      Required = True
    end
    object cdsRevisaoOrcamentoIDREVISAOORCAMENTO: TIntegerField
      Tag = 1
      DisplayLabel = 'C'#243'digo'
      FieldName = 'IDREVISAOORCAMENTO'
      Required = True
    end
    object cdsRevisaoOrcamentoDESCRICAO: TStringField
      Tag = 1
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DESCRICAO'
      Size = 200
    end
  end
  object dtsRevisaoOrcamento: TDataSource
    DataSet = cdsRevisaoOrcamento
    OnStateChange = dtsRevisaoOrcamentoStateChange
    Left = 351
    Top = 38
  end
end
