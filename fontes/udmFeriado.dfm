object dmFeriado: TdmFeriado
  OldCreateOrder = False
  Height = 111
  Width = 376
  object sqlFeriado: TSQLDataSet
    SchemaName = 'dbo'
    CommandText = 'SELECT * FROM CRMFERIADO '#13#10'WHERE CODCOLIGADA = :PCOLIGADA'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftInteger
        Name = 'PCOLIGADA'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 35
    Top = 22
    object sqlFeriadoCODCOLIGADA: TIntegerField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlFeriadoDATA: TDateField
      FieldName = 'DATA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlFeriadoNOME: TStringField
      FieldName = 'NOME'
      Size = 40
    end
    object sqlFeriadoFLAGANUAL: TIntegerField
      FieldName = 'FLAGANUAL'
    end
    object sqlFeriadoDATACRIACAO: TSQLTimeStampField
      FieldName = 'DATACRIACAO'
    end
    object sqlFeriadoUSUARIOCRIACAO: TStringField
      FieldName = 'USUARIOCRIACAO'
      Size = 30
    end
    object sqlFeriadoDATAALTERACAO: TSQLTimeStampField
      FieldName = 'DATAALTERACAO'
    end
    object sqlFeriadoUSUARIOALTERACAO: TStringField
      FieldName = 'USUARIOALTERACAO'
      Size = 30
    end
  end
  object dspFeriado: TDataSetProvider
    DataSet = sqlFeriado
    UpdateMode = upWhereKeyOnly
    Left = 118
    Top = 22
  end
  object cdsFeriado: TClientDataSet
    Aggregates = <>
    Params = <
      item
        DataType = ftInteger
        Name = 'PCOLIGADA'
        ParamType = ptInput
      end>
    ProviderName = 'dspFeriado'
    AfterInsert = cdsFeriadoAfterInsert
    BeforePost = cdsFeriadoBeforePost
    AfterApplyUpdates = cdsFeriadoAfterApplyUpdates
    Left = 203
    Top = 22
    object cdsFeriadoCODCOLIGADA: TIntegerField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object cdsFeriadoDATA: TDateField
      DisplayLabel = 'Data'
      FieldName = 'DATA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object cdsFeriadoNOME: TStringField
      DisplayLabel = 'Nome'
      FieldName = 'NOME'
      Size = 40
    end
    object cdsFeriadoFLAGANUAL: TIntegerField
      FieldName = 'FLAGANUAL'
    end
    object cdsFeriadoDATACRIACAO: TSQLTimeStampField
      FieldName = 'DATACRIACAO'
    end
    object cdsFeriadoUSUARIOCRIACAO: TStringField
      FieldName = 'USUARIOCRIACAO'
      Size = 30
    end
    object cdsFeriadoDATAALTERACAO: TSQLTimeStampField
      FieldName = 'DATAALTERACAO'
    end
    object cdsFeriadoUSUARIOALTERACAO: TStringField
      FieldName = 'USUARIOALTERACAO'
      Size = 30
    end
  end
  object dsFeriado: TDataSource
    DataSet = cdsFeriado
    OnStateChange = dsFeriadoStateChange
    Left = 287
    Top = 22
  end
end
