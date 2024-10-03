object dmTelaGeralModalClientes: TdmTelaGeralModalClientes
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  Height = 150
  Width = 328
  object sqlCliente: TSQLDataSet
    SchemaName = 'dbo'
    CommandText = 
      'SELECT DISTINCT FCFO.CODCOLIGADA, FCFO.CODCFO, FCFO.NOME, FCFO.N' +
      'OMEFANTASIA, FCFO.CIDADE, FCFO.CGCCFO, FCFO.TELEFONE, FCFO.PESSO' +
      'AFISOUJUR, FCFO.CODETD,ATIVO,'#13#10'TRPR.CODRPR,TRPR.NOME NOMEREPRESE' +
      'NTANTE'#13#10'FROM FCFO'#13#10'LEFT OUTER JOIN FCFODEF ON (FCFO.CODCOLIGADA ' +
      '= FCFODEF.CODCOLCFO AND FCFO.CODCFO = FCFODEF.CODCFO)'#13#10'LEFT OUTE' +
      'R JOIN TRPR ON (TRPR.CODCOLIGADA = FCFODEF.CODCOLIGADA AND TRPR.' +
      'CODRPR = FCFODEF.CODRPR AND TRPR.INATIVO = 0)'#13#10'WHERE (FCFO.CODCO' +
      'LIGADA = 0 OR FCFO.CODCOLIGADA =:P_CODCOLIGADA)'#13#10'      AND FCFO.' +
      'PAGREC IN (1,3)'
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
  object dspCliente: TDataSetProvider
    DataSet = sqlCliente
    Left = 103
    Top = 30
  end
  object cdsCliente: TClientDataSet
    Aggregates = <>
    Params = <
      item
        DataType = ftSmallint
        Name = 'P_CODCOLIGADA'
        ParamType = ptInput
      end>
    ProviderName = 'dspCliente'
    Left = 180
    Top = 30
    object cdsClienteCODCOLIGADA: TSmallintField
      DisplayLabel = 'Coligada'
      FieldName = 'CODCOLIGADA'
      Required = True
    end
    object cdsClienteCODCFO: TStringField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CODCFO'
      Required = True
      Size = 25
    end
    object cdsClienteNOME: TStringField
      DisplayLabel = 'Nome'
      FieldName = 'NOME'
      Size = 60
    end
    object cdsClienteNOMEFANTASIA: TStringField
      DisplayLabel = 'Nome Fantasia'
      FieldName = 'NOMEFANTASIA'
      Size = 60
    end
    object cdsClienteCIDADE: TStringField
      DisplayLabel = 'Cidade'
      FieldName = 'CIDADE'
      Size = 32
    end
    object cdsClienteCGCCFO: TStringField
      DisplayLabel = 'CNPJ / CPF'
      FieldName = 'CGCCFO'
    end
    object cdsClienteTELEFONE: TStringField
      DisplayLabel = 'Telefone'
      FieldName = 'TELEFONE'
      Size = 15
    end
    object cdsClientePESSOAFISOUJUR: TStringField
      DisplayLabel = 'Jur'#237'dica/F'#237'sica'
      FieldName = 'PESSOAFISOUJUR'
      Required = True
      Size = 1
    end
    object cdsClienteCODETD: TStringField
      DisplayLabel = 'UF'
      FieldName = 'CODETD'
      Size = 2
    end
    object cdsClienteATIVO: TSmallintField
      DisplayLabel = 'Ativo'
      FieldName = 'ATIVO'
      Required = True
    end
    object cdsClienteCODRPR: TStringField
      DisplayLabel = 'C'#243'd.Representante'
      FieldName = 'CODRPR'
      Size = 15
    end
    object cdsClienteNOMEREPRESENTANTE: TStringField
      DisplayLabel = 'Representante'
      FieldName = 'NOMEREPRESENTANTE'
      Size = 40
    end
  end
  object dtsCliente: TDataSource
    DataSet = cdsCliente
    Left = 261
    Top = 30
  end
end
