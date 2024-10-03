object DmTipoAcao: TDmTipoAcao
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  Height = 228
  Width = 450
  object DsTipoAcao: TDataSource
    DataSet = cdsTipoAcao
    OnStateChange = DsTipoAcaoStateChange
    Left = 24
    Top = 112
  end
  object cdsTipoAcao: TClientDataSet
    Aggregates = <>
    Params = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    ProviderName = 'dspMaster'
    BeforePost = cdsTipoAcaoBeforePost
    AfterCancel = cdsTipoAcaoAfterCancel
    BeforeDelete = cdsTipoAcaoBeforeDelete
    OnNewRecord = cdsTipoAcaoNewRecord
    Left = 24
    Top = 64
    object cdsTipoAcaoIDTIPOACAO: TIntegerField
      Tag = 1
      DisplayLabel = 'ID'
      FieldName = 'IDTIPOACAO'
      Required = True
    end
    object cdsTipoAcaoDESCRICAO: TStringField
      Tag = 1
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DESCRICAO'
      Size = 60
    end
    object cdsTipoAcaoCODCOLIGADA: TIntegerField
      FieldName = 'CODCOLIGADA'
      Required = True
    end
    object cdsTipoAcaoIDSCRIPTTM: TIntegerField
      Tag = 1
      DisplayLabel = 'ID.Script'
      FieldName = 'IDSCRIPTTM'
    end
    object cdsTipoAcaoSCRIPTTM: TStringField
      Tag = 1
      DisplayLabel = 'Script TM'
      FieldKind = fkLookup
      FieldName = 'SCRIPTTM'
      LookupDataSet = SdsScriptTM
      LookupKeyFields = 'IDSCRIPTTM'
      LookupResultField = 'TITULO'
      KeyFields = 'IDSCRIPTTM'
      ProviderFlags = []
      Size = 60
      Lookup = True
    end
    object cdsTipoAcaoSqlResulTipoAcao: TDataSetField
      FieldName = 'SqlResulTipoAcao'
    end
  end
  object sqlTipoAcao: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT IDTIPOACAO,T.DESCRICAO,T.CODCOLIGADA,T.IDSCRIPTTM,S.TITUL' +
      'O SCRIPTTM'#13#10'FROM  CRMTIPOACAO T'#13#10'LEFT JOIN CRMSCRIPTTM S ON S.ID' +
      'SCRIPTTM = T.IDSCRIPTTM AND S.CODCOLIGADA = T.CODCOLIGADA'#13#10'WHERE' +
      '  (T.CODCOLIGADA = :CODCOLIGADA OR T.CODCOLIGADA = 0)'
    MaxBlobSize = -1
    Params = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 24
    Top = 8
    object sqlTipoAcaoIDTIPOACAO: TIntegerField
      FieldName = 'IDTIPOACAO'
      Required = True
    end
    object sqlTipoAcaoDESCRICAO: TStringField
      FieldName = 'DESCRICAO'
      Size = 60
    end
    object sqlTipoAcaoCODCOLIGADA: TIntegerField
      FieldName = 'CODCOLIGADA'
      Required = True
    end
    object sqlTipoAcaoIDSCRIPTTM: TIntegerField
      FieldName = 'IDSCRIPTTM'
    end
    object sqlTipoAcaoSCRIPTTM: TStringField
      FieldName = 'SCRIPTTM'
      LookupDataSet = SdsScriptTM
      LookupKeyFields = 'IDSCRIPTTM'
      LookupResultField = 'TITULO'
      KeyFields = 'IDSCRIPTTM'
      ProviderFlags = []
      Size = 60
    end
  end
  object dspMaster: TDataSetProvider
    DataSet = sqlTipoAcao
    Options = [poCascadeDeletes, poUseQuoteChar]
    Left = 24
    Top = 168
  end
  object dsResulTipoAcao: TDataSource
    DataSet = cdsResulTipoAcao
    Left = 104
    Top = 112
  end
  object cdsResulTipoAcao: TClientDataSet
    Aggregates = <>
    DataSetField = cdsTipoAcaoSqlResulTipoAcao
    Params = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    BeforeInsert = cdsResulTipoAcaoBeforeInsert
    OnNewRecord = cdsResulTipoAcaoNewRecord
    Left = 104
    Top = 64
    object cdsResulTipoAcaoIDTIPOACAO: TIntegerField
      Tag = 1
      DisplayLabel = 'ID'
      FieldName = 'IDTIPOACAO'
      Required = True
    end
    object cdsResulTipoAcaoNSEQ: TIntegerField
      Tag = 1
      DisplayLabel = 'SEQ'
      FieldName = 'NSEQ'
      Required = True
    end
    object cdsResulTipoAcaoCODCOLIGADA: TIntegerField
      FieldName = 'CODCOLIGADA'
      Required = True
    end
    object cdsResulTipoAcaoDESCRICAO: TStringField
      Tag = 1
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DESCRICAO'
      Size = 60
    end
  end
  object SqlResulTipoAcao: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT * FROM CRMRESULTIPOACAO'#13#10'WHERE (CODCOLIGADA = :CODCOLIGAD' +
      'A OR CODCOLIGADA = 0)'#13#10'AND IDTIPOACAO = :IDTIPOACAO'
    DataSource = DSMAsterDetail
    MaxBlobSize = -1
    Params = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDTIPOACAO'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 104
    Top = 8
  end
  object DSMAsterDetail: TDataSource
    DataSet = sqlTipoAcao
    Left = 104
    Top = 168
  end
  object SdsScriptTM: TSimpleDataSet
    Aggregates = <>
    Connection = dmPrincipal.Conn
    DataSet.CommandText = 
      'SELECT TITULO,IDSCRIPTTM FROM CRMSCRIPTTM'#13#10'WHERE  (CODCOLIGADA =' +
      ' :CODCOLIGADA OR CODCOLIGADA = 0)'
    DataSet.MaxBlobSize = -1
    DataSet.Params = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    Params = <>
    Left = 216
    Top = 8
    object SdsScriptTMTITULO: TStringField
      DisplayLabel = 'T'#237'tulo'
      FieldName = 'TITULO'
      Size = 60
    end
    object SdsScriptTMIDSCRIPTTM: TIntegerField
      DisplayLabel = 'ID'
      FieldName = 'IDSCRIPTTM'
      Required = True
    end
  end
  object DsScriptTm: TDataSource
    DataSet = SdsScriptTM
    Left = 288
    Top = 8
  end
end
