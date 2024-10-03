object dmOutrosProdutos: TdmOutrosProdutos
  OldCreateOrder = False
  Height = 118
  Width = 311
  object dspProduto: TDataSetProvider
    DataSet = sqlProduto
    Left = 94
    Top = 30
  end
  object cdsProduto: TClientDataSet
    Aggregates = <>
    Params = <
      item
        DataType = ftSmallint
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    ProviderName = 'dspProduto'
    Left = 171
    Top = 30
    object cdsProdutoIDPRD: TIntegerField
      DisplayLabel = 'Id'
      FieldName = 'IDPRD'
      Required = True
    end
    object cdsProdutoCODCOLIGADA: TSmallintField
      DisplayLabel = 'Coligada'
      FieldName = 'CODCOLIGADA'
      Required = True
    end
    object cdsProdutoVALOR: TFMTBCDField
      DisplayLabel = 'Valor'
      FieldName = 'VALOR'
      DisplayFormat = '###,###0.00'
      Precision = 15
      Size = 4
    end
    object cdsProdutoCODIGOPRD: TStringField
      DisplayLabel = 'C'#243'd. Produto'
      FieldName = 'CODIGOPRD'
      Size = 30
    end
    object cdsProdutoNUMNOFABRIC: TStringField
      DisplayLabel = 'Fabricante'
      FieldName = 'NUMNOFABRIC'
      Size = 100
    end
    object cdsProdutoDESPRD: TStringField
      DisplayLabel = 'Produto'
      FieldName = 'DESPRD'
      Size = 240
    end
    object cdsProdutoNOMEFANTASIA: TStringField
      DisplayLabel = 'Nome Fantasia'
      FieldName = 'NOMEFANTASIA'
      Size = 100
    end
    object cdsProdutoCODIGOAUXILIAR: TStringField
      DisplayLabel = 'C'#243'd. Auxiliar'
      FieldName = 'CODIGOAUXILIAR'
    end
  end
  object dtsProduto: TDataSource
    DataSet = cdsProduto
    Left = 247
    Top = 30
  end
  object sqlProduto: TSQLQuery
    MaxBlobSize = -1
    Params = <
      item
        DataType = ftSmallint
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    SQL.Strings = (
      'SELECT '
      '       P.IDPRD,'
      '       P.CODCOLIGADA,       '
      '       P.PRECO1 VALOR,'
      '       P.CODIGOPRD,'
      '       P.NUMNOFABRIC,'
      '       P.DESCRICAO AS DESPRD,'
      '       P.NOMEFANTASIA,'
      'P.CODIGOAUXILIAR'
      '  FROM TPRD P (NOLOCK)'
      ' WHERE P.CODCOLIGADA =:CODCOLIGADA'
      'AND INATIVO = 0 AND ULTIMONIVEL = 1'
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      '')
    SQLConnection = dmPrincipal.Conn
    Left = 24
    Top = 24
  end
end
