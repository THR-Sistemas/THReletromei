object dmDefaultsContabeis: TdmDefaultsContabeis
  OldCreateOrder = False
  Height = 150
  Width = 412
  object sqlDebito: TSQLDataSet
    SchemaName = 'dbo'
    CommandText = 
      'SELECT A.IDCFOCONT, A.CODCONTA, B.REDUZIDO, B.DESCRICAO, A.PERCE' +
      'NTUAL,'#13#10' A.CODFILIAL, A.CODHISTP, A.CLASSCONTA '#13#10'FROM FCFOCONT A' +
      #13#10'INNER JOIN CCONTA B ON A.CODCONTA = B.CODCONTA AND A.CODCOLCON' +
      'TA = B.CODCOLIGADA'#13#10'WHERE  A.PAGREC = 1 '#13#10' AND A.TIPO = 1 '#13#10'AND ' +
      'A.CODCFO = '#39#39#13#10'  AND A.CODCOLCFO = 0'
    MaxBlobSize = 1
    Params = <>
    SQLConnection = dmPrincipal.Conn
    Left = 35
    Top = 22
  end
  object dspDebito: TDataSetProvider
    DataSet = sqlDebito
    OnGetTableName = dspDebitoGetTableName
    Left = 118
    Top = 22
  end
  object cdsDebito: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspDebito'
    Left = 203
    Top = 22
    object cdsDebitoIDCFOCONT: TIntegerField
      FieldName = 'IDCFOCONT'
      Required = True
    end
    object cdsDebitoCODCONTA: TStringField
      DisplayLabel = 'Conta Cont'#225'bil'
      FieldName = 'CODCONTA'
      Required = True
      Size = 40
    end
    object cdsDebitoREDUZIDO: TStringField
      DisplayLabel = 'Reduzido'
      FieldName = 'REDUZIDO'
    end
    object cdsDebitoDESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DESCRICAO'
      Size = 40
    end
    object cdsDebitoPERCENTUAL: TFMTBCDField
      DisplayLabel = 'Percentual'
      FieldName = 'PERCENTUAL'
      Precision = 15
      Size = 4
    end
    object cdsDebitoCODFILIAL: TSmallintField
      DisplayLabel = 'Filial'
      FieldName = 'CODFILIAL'
    end
    object cdsDebitoCODHISTP: TStringField
      DisplayLabel = 'Hist'#243'rico Padr'#227'o'
      FieldName = 'CODHISTP'
      Size = 10
    end
    object cdsDebitoCLASSCONTA: TStringField
      DisplayLabel = 'Classifica'#231#227'o da Conta'
      FieldName = 'CLASSCONTA'
      Size = 10
    end
  end
  object dtsDebito: TDataSource
    DataSet = cdsDebito
    Left = 287
    Top = 22
  end
  object sqlCredito: TSQLDataSet
    SchemaName = 'dbo'
    CommandText = 
      'SELECT A.IDCFOCONT, A.CODCONTA, B.REDUZIDO, B.DESCRICAO, A.PERCE' +
      'NTUAL,'#13#10'A.CODFILIAL, A.CODHISTP, A.CLASSCONTA '#13#10'FROM FCFOCONT A,' +
      ' CCONTA B '#13#10'WHERE A.CODCONTA = B.CODCONTA '#13#10'AND A.CODCOLCONTA = ' +
      'b.CODCOLIGADA '#13#10'AND A.PAGREC = 1 '#13#10' AND A.TIPO = 2 '#13#10'AND A.CODCF' +
      'O = '#39#39#13#10'  AND A.CODCOLCFO = 0'
    MaxBlobSize = 1
    Params = <>
    SQLConnection = dmPrincipal.Conn
    Left = 35
    Top = 86
  end
  object dspCredito: TDataSetProvider
    DataSet = sqlCredito
    OnGetTableName = dspCreditoGetTableName
    Left = 118
    Top = 86
  end
  object cdsCredito: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspCredito'
    Left = 203
    Top = 86
    object cdsCreditoIDCFOCONT: TIntegerField
      FieldName = 'IDCFOCONT'
      Required = True
    end
    object cdsCreditoCODCONTA: TStringField
      DisplayLabel = 'Conta Cont'#225'bil'
      FieldName = 'CODCONTA'
      Required = True
      Size = 40
    end
    object cdsCreditoREDUZIDO: TStringField
      DisplayLabel = 'Reduzido'
      FieldName = 'REDUZIDO'
    end
    object cdsCreditoDESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DESCRICAO'
      Size = 40
    end
    object cdsCreditoPERCENTUAL: TFMTBCDField
      DisplayLabel = 'Percentual'
      FieldName = 'PERCENTUAL'
      Precision = 15
      Size = 4
    end
    object cdsCreditoCODFILIAL: TSmallintField
      DisplayLabel = 'Filial'
      FieldName = 'CODFILIAL'
    end
    object cdsCreditoCODHISTP: TStringField
      DisplayLabel = 'Hist'#243'rico Padr'#227'o'
      FieldName = 'CODHISTP'
      Size = 10
    end
    object cdsCreditoCLASSCONTA: TStringField
      DisplayLabel = 'Classifica'#231#227'o da Conta'
      FieldName = 'CLASSCONTA'
      Size = 10
    end
  end
  object dtsCredito: TDataSource
    DataSet = cdsCredito
    Left = 287
    Top = 86
  end
end
