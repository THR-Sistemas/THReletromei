object dmMensagem: TdmMensagem
  OldCreateOrder = False
  Height = 91
  Width = 356
  object sqlMensagem: TSQLDataSet
    SchemaName = 'dbo'
    CommandText = 'SELECT * FROM CRMMENSAGEM'#13#10' WHERE CODCOLIGADA = :PCOLIGADA'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftSmallint
        Name = 'PCOLIGADA'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 35
    Top = 22
    object sqlMensagemCODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
      Required = True
    end
    object sqlMensagemCODMEN: TStringField
      FieldName = 'CODMEN'
      Required = True
      Size = 5
    end
    object sqlMensagemDESCRICAO: TStringField
      FieldName = 'DESCRICAO'
      ProviderFlags = [pfInUpdate]
      Size = 100
    end
    object sqlMensagemDESCRICAOMEMO: TMemoField
      FieldName = 'DESCRICAOMEMO'
      ProviderFlags = [pfInUpdate]
      BlobType = ftMemo
      Size = 1
    end
  end
  object dspMensagem: TDataSetProvider
    DataSet = sqlMensagem
    Left = 118
    Top = 22
  end
  object cdsMensagem: TClientDataSet
    Aggregates = <>
    Params = <
      item
        DataType = ftSmallint
        Name = 'PCOLIGADA'
        ParamType = ptInput
      end>
    ProviderName = 'dspMensagem'
    AfterInsert = cdsMensagemAfterInsert
    AfterApplyUpdates = cdsMensagemAfterApplyUpdates
    Left = 203
    Top = 22
    object cdsMensagemCODCOLIGADA: TSmallintField
      Tag = 1
      DisplayLabel = 'Coligada'
      FieldName = 'CODCOLIGADA'
      Required = True
    end
    object cdsMensagemCODMEN: TStringField
      Tag = 1
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CODMEN'
      Required = True
      Size = 5
    end
    object cdsMensagemDESCRICAO: TStringField
      Tag = 1
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DESCRICAO'
      ProviderFlags = [pfInUpdate]
      Size = 100
    end
    object cdsMensagemDESCRICAOMEMO: TMemoField
      Tag = 1
      DisplayLabel = 'Descri'#231#227'o Longa'
      FieldName = 'DESCRICAOMEMO'
      ProviderFlags = [pfInUpdate]
      BlobType = ftMemo
      Size = 1
    end
  end
  object dtsMensagem: TDataSource
    DataSet = cdsMensagem
    OnStateChange = dtsMensagemStateChange
    Left = 287
    Top = 22
  end
end
