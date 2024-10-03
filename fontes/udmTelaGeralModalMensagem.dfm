object dmTelaGeralModalMensagem: TdmTelaGeralModalMensagem
  OldCreateOrder = False
  Height = 150
  Width = 333
  object sqlMensagem: TSQLDataSet
    SchemaName = 'dbo'
    CommandText = 
      'SELECT *'#13#10'FROM CRMMENSAGEM'#13#10'WHERE CODCOLIGADA = :P_CODCOLIGADA'#13#10 +
      'ORDER BY CODMEN'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftSmallint
        Name = 'P_CODCOLIGADA'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 28
    Top = 30
  end
  object dspMensagem: TDataSetProvider
    DataSet = sqlMensagem
    Left = 103
    Top = 30
  end
  object cdsMensagem: TClientDataSet
    Aggregates = <>
    Params = <
      item
        DataType = ftSmallint
        Name = 'P_CODCOLIGADA'
        ParamType = ptInput
      end>
    ProviderName = 'dspMensagem'
    Left = 180
    Top = 30
    object cdsMensagemCODCOLIGADA: TSmallintField
      DisplayLabel = 'Coligada'
      FieldName = 'CODCOLIGADA'
      Required = True
    end
    object cdsMensagemCODMEN: TStringField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CODMEN'
      Required = True
      Size = 5
    end
    object cdsMensagemDESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DESCRICAO'
      Size = 100
    end
    object cdsMensagemDESCRICAOMEMO: TMemoField
      FieldName = 'DESCRICAOMEMO'
      BlobType = ftMemo
      Size = 1
    end
  end
  object dtsMensagem: TDataSource
    DataSet = cdsMensagem
    Left = 261
    Top = 30
  end
end
