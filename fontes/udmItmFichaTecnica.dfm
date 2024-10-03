object dmItmFichaTecnica: TdmItmFichaTecnica
  OldCreateOrder = False
  Height = 77
  Width = 319
  object sqlFichas: TSQLDataSet
    SchemaName = 'SELECT DESCRICAO,ACABAMENTO,CHAPA,DESENHO,DIMENSAO,QTDE '
    CommandText = 
      'SELECT DESCRICAO,ACABAMENTO,CHAPA,DESENHO,DIMENSAO,QTDE '#13#10'FROM C' +
      'RMITMFICHATECNICA I'#13#10'INNER JOIN CRMFICHATECNICA F ON F.IDFICHATE' +
      'CNICA = I.IDFICHATECNICA AND F.CODCOLIGADA = I.CODCOLIGADA'#13#10'WHER' +
      'E I.CODCOLIGADA = :CODCOLIGADA'#13#10'AND IDPRD = :IDPRD'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftSmallint
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDPRD'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 177
    Top = 15
    object sqlFichasDESCRICAO: TStringField
      FieldName = 'DESCRICAO'
      Size = 200
    end
    object sqlFichasACABAMENTO: TStringField
      FieldName = 'ACABAMENTO'
      Size = 10
    end
    object sqlFichasCHAPA: TFMTBCDField
      FieldName = 'CHAPA'
      Precision = 15
      Size = 5
    end
    object sqlFichasDESENHO: TStringField
      FieldName = 'DESENHO'
      Size = 60
    end
    object sqlFichasDIMENSAO: TStringField
      FieldName = 'DIMENSAO'
      Size = 30
    end
    object sqlFichasQTDE: TFMTBCDField
      FieldName = 'QTDE'
      Precision = 15
      Size = 4
    end
  end
  object dspFicha: TDataSetProvider
    DataSet = sqlFichas
    UpdateMode = upWhereKeyOnly
    Left = 97
    Top = 15
  end
  object cdsFicha: TClientDataSet
    Aggregates = <>
    AggregatesActive = True
    Params = <>
    ProviderName = 'dspFicha'
    Left = 25
    Top = 15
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
    object cdsFichaQTDE: TFMTBCDField
      DisplayLabel = 'Qtde'
      FieldName = 'QTDE'
      Precision = 15
      Size = 4
    end
  end
  object dsFichas: TDataSource
    DataSet = cdsFicha
    Left = 257
    Top = 15
  end
end
