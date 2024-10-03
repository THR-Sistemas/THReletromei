object dmUsuarios: TdmUsuarios
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  Height = 235
  Width = 415
  object dspUsu: TDataSetProvider
    DataSet = sqlUsu
    Options = [poCascadeDeletes, poUseQuoteChar]
    UpdateMode = upWhereKeyOnly
    Left = 96
    Top = 16
  end
  object cdsUsu: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspUsu'
    BeforePost = cdsUsuBeforePost
    AfterScroll = cdsUsuAfterScroll
    OnReconcileError = cdsUsuReconcileError
    Left = 162
    Top = 16
    object cdsUsuCODUSUARIO: TStringField
      Tag = 1
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CODUSUARIO'
      Required = True
      Size = 30
    end
    object cdsUsuNOME: TStringField
      Tag = 1
      DisplayLabel = 'Nome'
      FieldName = 'NOME'
      Size = 50
    end
    object cdsUsuSENHA: TStringField
      Tag = 1
      DisplayLabel = 'Senha'
      FieldName = 'SENHA'
      Size = 100
    end
    object cdsUsuEMAIL: TStringField
      Tag = 1
      DisplayLabel = 'E-mail'
      FieldName = 'EMAIL'
      Size = 255
    end
    object cdsUsuCODRPR: TStringField
      Tag = 1
      DisplayLabel = 'C'#243'd.Representante'
      FieldName = 'CODRPR'
      Size = 15
    end
    object cdsUsuAPMENU: TSmallintField
      Tag = 1
      FieldName = 'APMENU'
    end
    object cdsUsuAPSTATUS: TSmallintField
      Tag = 1
      FieldName = 'APSTATUS'
    end
    object cdsUsuESCONDEMENU: TSmallintField
      Tag = 1
      DisplayLabel = 'Esconde Menu'
      FieldName = 'ESCONDEMENU'
    end
    object cdsUsuALTERALIMITE: TIntegerField
      Tag = 1
      DisplayLabel = 'Altera Limite'
      FieldName = 'ALTERALIMITE'
    end
    object cdsUsuATIVO: TIntegerField
      FieldName = 'ATIVO'
    end
    object cdsUsuID_CRMUSUARIO: TIntegerField
      FieldName = 'ID_CRMUSUARIO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
    end
    object cdsUsuORCAMENTISTA: TSmallintField
      FieldName = 'ORCAMENTISTA'
    end
    object cdsUsuVENDEDOR: TSmallintField
      FieldName = 'VENDEDOR'
    end
  end
  object sqlUsu: TSQLDataSet
    SchemaName = 'dbo'
    CommandText = 'SELECT * FROM '#13#10'CRMUSUARIO'
    MaxBlobSize = -1
    Params = <>
    SQLConnection = dmPrincipal.Conn
    Left = 45
    Top = 16
    object sqlUsuCODUSUARIO: TStringField
      FieldName = 'CODUSUARIO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 30
    end
    object sqlUsuNOME: TStringField
      FieldName = 'NOME'
      Size = 50
    end
    object sqlUsuSENHA: TStringField
      FieldName = 'SENHA'
      Size = 100
    end
    object sqlUsuEMAIL: TStringField
      FieldName = 'EMAIL'
      Size = 255
    end
    object sqlUsuCODRPR: TStringField
      FieldName = 'CODRPR'
      Size = 15
    end
    object sqlUsuAPMENU: TSmallintField
      FieldName = 'APMENU'
    end
    object sqlUsuAPSTATUS: TSmallintField
      FieldName = 'APSTATUS'
    end
    object sqlUsuESCONDEMENU: TSmallintField
      FieldName = 'ESCONDEMENU'
    end
    object sqlUsuALTERALIMITE: TIntegerField
      FieldName = 'ALTERALIMITE'
    end
    object sqlUsuID_CRMUSUARIO: TIntegerField
      FieldName = 'ID_CRMUSUARIO'
    end
    object sqlUsuSENHANFE: TStringField
      FieldName = 'SENHANFE'
    end
    object sqlUsuATIVONFE: TSmallintField
      FieldName = 'ATIVONFE'
    end
    object sqlUsuUSERNAME: TStringField
      FieldName = 'USERNAME'
      Size = 30
    end
    object sqlUsuMASTERUSER: TStringField
      FieldName = 'MASTERUSER'
      FixedChar = True
      Size = 1
    end
    object sqlUsuTEMPOESPERA: TIntegerField
      FieldName = 'TEMPOESPERA'
    end
    object sqlUsuUSUARIORM: TStringField
      FieldName = 'USUARIORM'
    end
    object sqlUsuSENHARM: TStringField
      FieldName = 'SENHARM'
      Size = 50
    end
    object sqlUsuATIVO: TIntegerField
      FieldName = 'ATIVO'
    end
    object sqlUsuORCAMENTISTA: TSmallintField
      FieldName = 'ORCAMENTISTA'
    end
    object sqlUsuVENDEDOR: TSmallintField
      FieldName = 'VENDEDOR'
    end
  end
  object dtsUsu: TDataSource
    DataSet = cdsUsu
    OnStateChange = dtsUsuStateChange
    Left = 222
    Top = 16
  end
  object sqlRegiao: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT U.IDREGIAO,R.CODREGIAO,R.DESCRICAO  FROM CRMREGIAOUSUARIO' +
      ' U'#13#10'INNER JOIN CRMREGIAO R ON R.IDREGIAO =  U.IDREGIAO'#13#10'WHERE ID' +
      '_CRMUSUARIO = :IDUSUARIO'
    MaxBlobSize = -1
    Params = <
      item
        DataType = ftInteger
        Name = 'IDUSUARIO'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 32
    Top = 80
    object sqlRegiaoIDREGIAO: TIntegerField
      FieldName = 'IDREGIAO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlRegiaoCODREGIAO: TStringField
      FieldName = 'CODREGIAO'
      ProviderFlags = [pfInWhere]
      Size = 15
    end
    object sqlRegiaoDESCRICAO: TStringField
      FieldName = 'DESCRICAO'
      ProviderFlags = [pfInWhere]
      Size = 60
    end
  end
  object dspRegiao: TDataSetProvider
    DataSet = sqlRegiao
    Left = 96
    Top = 80
  end
  object cdsRegiao: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspRegiao'
    Left = 160
    Top = 72
    object cdsRegiaoIDREGIAO: TIntegerField
      FieldName = 'IDREGIAO'
      Required = True
    end
    object cdsRegiaoCODREGIAO: TStringField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CODREGIAO'
      Size = 15
    end
    object cdsRegiaoDESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DESCRICAO'
      Size = 60
    end
  end
  object dsRegiao: TDataSource
    DataSet = cdsRegiao
    Left = 224
    Top = 80
  end
  object cdsRegiaoUsu: TClientDataSet
    Aggregates = <>
    Params = <>
    BeforePost = cdsRegiaoUsuBeforePost
    Left = 40
    Top = 160
    object cdsRegiaoUsuSEL: TIntegerField
      DisplayLabel = '    '
      FieldKind = fkInternalCalc
      FieldName = 'SEL'
    end
    object cdsRegiaoUsuCODIGO: TStringField
      DisplayLabel = 'C'#243'digo'
      DisplayWidth = 15
      FieldName = 'CODIGO'
      Size = 15
    end
    object cdsRegiaoUsuDESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DESCRICAO'
      Size = 60
    end
    object cdsRegiaoUsuIDREGIAO: TIntegerField
      FieldName = 'IDREGIAO'
    end
  end
  object dsRegiaoUsu: TDataSource
    DataSet = cdsRegiaoUsu
    Left = 128
    Top = 152
  end
end
