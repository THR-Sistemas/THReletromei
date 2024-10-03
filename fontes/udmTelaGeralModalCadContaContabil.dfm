object dmTelaGeralModalCadContaContabil: TdmTelaGeralModalCadContaContabil
  OldCreateOrder = False
  Height = 163
  Width = 454
  object sqlContaContabil: TSQLDataSet
    CommandText = 'SELECT *'#13#10' FROM CCONTA'
    MaxBlobSize = 1
    Params = <>
    SQLConnection = dmPrincipal.Conn
    Left = 43
    Top = 22
    object sqlContaContabilCODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
      Required = True
    end
    object sqlContaContabilCODCONTA: TStringField
      FieldName = 'CODCONTA'
      Required = True
      Size = 40
    end
    object sqlContaContabilREDUZIDO: TStringField
      FieldName = 'REDUZIDO'
    end
    object sqlContaContabilDESCRICAO: TStringField
      FieldName = 'DESCRICAO'
      Size = 40
    end
    object sqlContaContabilANALITICA: TSmallintField
      FieldName = 'ANALITICA'
    end
    object sqlContaContabilRATEIO: TSmallintField
      FieldName = 'RATEIO'
    end
    object sqlContaContabilNATUREZA: TSmallintField
      FieldName = 'NATUREZA'
    end
    object sqlContaContabilTIPOCORRECAO: TSmallintField
      FieldName = 'TIPOCORRECAO'
    end
    object sqlContaContabilTIPOCONTA: TSmallintField
      FieldName = 'TIPOCONTA'
    end
    object sqlContaContabilCONTA8200: TStringField
      FieldName = 'CONTA8200'
      Size = 40
    end
    object sqlContaContabilBITMAP: TSmallintField
      FieldName = 'BITMAP'
    end
    object sqlContaContabilHISTLCTATIVO: TStringField
      FieldName = 'HISTLCTATIVO'
      Size = 40
    end
    object sqlContaContabilOPCIONAL: TSmallintField
      FieldName = 'OPCIONAL'
    end
    object sqlContaContabilCODHISTP: TStringField
      FieldName = 'CODHISTP'
      Size = 10
    end
    object sqlContaContabilCODCOLHISTP: TSmallintField
      FieldName = 'CODCOLHISTP'
    end
    object sqlContaContabilMOEDAVENDA: TStringField
      FieldName = 'MOEDAVENDA'
      Size = 10
    end
    object sqlContaContabilMOEDACOMPRA: TStringField
      FieldName = 'MOEDACOMPRA'
      Size = 10
    end
    object sqlContaContabilINATIVA: TSmallintField
      FieldName = 'INATIVA'
    end
    object sqlContaContabilDATAINATIVA: TSQLTimeStampField
      FieldName = 'DATAINATIVA'
    end
    object sqlContaContabilUSUARIOINCLU: TStringField
      FieldName = 'USUARIOINCLU'
    end
    object sqlContaContabilDATAINCLU: TSQLTimeStampField
      FieldName = 'DATAINCLU'
    end
    object sqlContaContabilUSUARIOALTER: TStringField
      FieldName = 'USUARIOALTER'
    end
    object sqlContaContabilDATAALTER: TSQLTimeStampField
      FieldName = 'DATAALTER'
    end
    object sqlContaContabilCODCOLCONTAESTORNO: TSmallintField
      FieldName = 'CODCOLCONTAESTORNO'
    end
    object sqlContaContabilCONTAESTORNO: TStringField
      FieldName = 'CONTAESTORNO'
      Size = 40
    end
    object sqlContaContabilNATSPED: TStringField
      FieldName = 'NATSPED'
      Size = 3
    end
  end
  object dspContaContabil: TDataSetProvider
    DataSet = sqlContaContabil
    UpdateMode = upWhereKeyOnly
    Left = 150
    Top = 22
  end
  object cdsContaContabil: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspContaContabil'
    AfterInsert = cdsContaContabilAfterInsert
    AfterPost = cdsContaContabilAfterPost
    Left = 259
    Top = 22
    object cdsContaContabilCODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
      Required = True
    end
    object cdsContaContabilCODCONTA: TStringField
      FieldName = 'CODCONTA'
      Required = True
      Size = 40
    end
    object cdsContaContabilREDUZIDO: TStringField
      FieldName = 'REDUZIDO'
    end
    object cdsContaContabilDESCRICAO: TStringField
      FieldName = 'DESCRICAO'
      Size = 40
    end
    object cdsContaContabilANALITICA: TSmallintField
      FieldName = 'ANALITICA'
    end
    object cdsContaContabilRATEIO: TSmallintField
      FieldName = 'RATEIO'
    end
    object cdsContaContabilNATUREZA: TSmallintField
      FieldName = 'NATUREZA'
    end
    object cdsContaContabilTIPOCORRECAO: TSmallintField
      FieldName = 'TIPOCORRECAO'
    end
    object cdsContaContabilTIPOCONTA: TSmallintField
      FieldName = 'TIPOCONTA'
    end
    object cdsContaContabilCONTA8200: TStringField
      FieldName = 'CONTA8200'
      Size = 40
    end
    object cdsContaContabilBITMAP: TSmallintField
      FieldName = 'BITMAP'
    end
    object cdsContaContabilHISTLCTATIVO: TStringField
      FieldName = 'HISTLCTATIVO'
      Size = 40
    end
    object cdsContaContabilOPCIONAL: TSmallintField
      FieldName = 'OPCIONAL'
    end
    object cdsContaContabilCODHISTP: TStringField
      FieldName = 'CODHISTP'
      Size = 10
    end
    object cdsContaContabilCODCOLHISTP: TSmallintField
      FieldName = 'CODCOLHISTP'
    end
    object cdsContaContabilMOEDAVENDA: TStringField
      FieldName = 'MOEDAVENDA'
      Size = 10
    end
    object cdsContaContabilMOEDACOMPRA: TStringField
      FieldName = 'MOEDACOMPRA'
      Size = 10
    end
    object cdsContaContabilINATIVA: TSmallintField
      FieldName = 'INATIVA'
    end
    object cdsContaContabilDATAINATIVA: TSQLTimeStampField
      FieldName = 'DATAINATIVA'
    end
    object cdsContaContabilUSUARIOINCLU: TStringField
      FieldName = 'USUARIOINCLU'
    end
    object cdsContaContabilDATAINCLU: TSQLTimeStampField
      FieldName = 'DATAINCLU'
    end
    object cdsContaContabilUSUARIOALTER: TStringField
      FieldName = 'USUARIOALTER'
    end
    object cdsContaContabilDATAALTER: TSQLTimeStampField
      FieldName = 'DATAALTER'
    end
    object cdsContaContabilCODCOLCONTAESTORNO: TSmallintField
      FieldName = 'CODCOLCONTAESTORNO'
    end
    object cdsContaContabilCONTAESTORNO: TStringField
      FieldName = 'CONTAESTORNO'
      Size = 40
    end
    object cdsContaContabilNATSPED: TStringField
      FieldName = 'NATSPED'
      Size = 3
    end
  end
  object dtsContaContabil: TDataSource
    DataSet = cdsContaContabil
    Left = 367
    Top = 22
  end
  object sqlUltimas: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 'SELECT TOP 50 CODCONTA, REDUZIDO, DESCRICAO'#13#10'FROM CCONTA'
    MaxBlobSize = 1
    Params = <>
    SQLConnection = dmPrincipal.Conn
    Left = 43
    Top = 94
  end
  object dspUltimas: TDataSetProvider
    DataSet = sqlUltimas
    UpdateMode = upWhereKeyOnly
    Left = 150
    Top = 94
  end
  object cdsUltimas: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspContaContabil'
    Left = 259
    Top = 94
    object cdsUltimasCODCOLIGADA: TSmallintField
      DisplayLabel = 'Coligada'
      FieldName = 'CODCOLIGADA'
      Required = True
    end
    object cdsUltimasCODCONTA: TStringField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CODCONTA'
      Required = True
      Size = 40
    end
    object cdsUltimasREDUZIDO: TStringField
      DisplayLabel = 'Reduzido'
      FieldName = 'REDUZIDO'
    end
    object cdsUltimasDESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DESCRICAO'
      Size = 40
    end
  end
  object dtsUltimas: TDataSource
    DataSet = cdsUltimas
    Left = 367
    Top = 94
  end
end
