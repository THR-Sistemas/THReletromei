object dmScriptTM: TdmScriptTM
  OldCreateOrder = False
  Height = 150
  Width = 215
  object DsScriptTM: TDataSource
    DataSet = cdsScriptTM
    OnStateChange = DsScriptTMStateChange
    Left = 144
    Top = 80
  end
  object cdsScriptTM: TClientDataSet
    Aggregates = <>
    Params = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    ProviderName = 'dspScriptTM'
    BeforePost = cdsScriptTMBeforePost
    OnNewRecord = cdsScriptTMNewRecord
    Left = 40
    Top = 80
    object cdsScriptTMIDSCRIPTTM: TIntegerField
      Tag = 1
      DisplayLabel = 'ID'
      FieldName = 'IDSCRIPTTM'
      Required = True
    end
    object cdsScriptTMCODCOLIGADA: TIntegerField
      FieldName = 'CODCOLIGADA'
      Required = True
    end
    object cdsScriptTMTITULO: TStringField
      Tag = 1
      DisplayLabel = 'T'#237'tulo'
      FieldName = 'TITULO'
      Size = 60
    end
    object cdsScriptTMDESCRICAO: TMemoField
      Tag = 1
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DESCRICAO'
      BlobType = ftMemo
      Size = 1
    end
  end
  object sqlScriptTM: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT  *  FROM CRMSCRIPTTM WHERE'#13#10' (CODCOLIGADA = :CODCOLIGADA ' +
      'OR CODCOLIGADA = 0)'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 40
    Top = 16
    object sqlScriptTMIDSCRIPTTM: TIntegerField
      Tag = 1
      DisplayLabel = 'ID'
      FieldName = 'IDSCRIPTTM'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlScriptTMCODCOLIGADA: TIntegerField
      FieldName = 'CODCOLIGADA'
      Required = True
    end
    object sqlScriptTMTITULO: TStringField
      Tag = 1
      DisplayLabel = 'T'#237'tulo'
      FieldName = 'TITULO'
      Size = 60
    end
    object sqlScriptTMDESCRICAO: TMemoField
      FieldName = 'DESCRICAO'
      BlobType = ftMemo
      Size = 1
    end
  end
  object dspScriptTM: TDataSetProvider
    DataSet = sqlScriptTM
    Left = 144
    Top = 16
  end
end
