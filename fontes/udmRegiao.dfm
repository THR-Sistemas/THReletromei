object dmRegiao: TdmRegiao
  OldCreateOrder = False
  Height = 176
  Width = 434
  object dspRegiao: TDataSetProvider
    DataSet = sqlRegiao
    UpdateMode = upWhereKeyOnly
    Left = 140
    Top = 22
  end
  object dtsRegiao: TDataSource
    DataSet = cdsRegiao
    OnStateChange = dtsRegiaoStateChange
    Left = 309
    Top = 22
  end
  object dspMunicipio: TDataSetProvider
    DataSet = sqlMunicipio
    UpdateMode = upWhereKeyOnly
    Left = 140
    Top = 102
  end
  object dsMunicipio: TDataSource
    DataSet = cdsMunicipio
    OnStateChange = dtsRegiaoStateChange
    Left = 309
    Top = 102
  end
  object cdsMunicipio: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspMunicipio'
    BeforePost = cdsMunicipioBeforePost
    AfterPost = cdsMunicipioAfterPost
    Left = 224
    Top = 104
    object cdsMunicipioIDREGIAO: TIntegerField
      FieldName = 'IDREGIAO'
      Required = True
    end
    object cdsMunicipioCODMUNICIPIO: TStringField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CODMUNICIPIO'
      Required = True
    end
    object cdsMunicipioNOMEMUNICIPIO: TStringField
      DisplayLabel = 'Munic'#237'pio'
      FieldName = 'NOMEMUNICIPIO'
      Size = 32
    end
    object cdsMunicipioCODETDMUNICIPIO: TStringField
      DisplayLabel = 'UF'
      FieldName = 'CODETDMUNICIPIO'
      Required = True
      FixedChar = True
      Size = 2
    end
  end
  object sqlMunicipio: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT C.*,G.NOMEMUNICIPIO  FROM CRMMUNICIPIOREGIAO C '#13#10'INNER JO' +
      'IN GMUNICIPIO G ON G.CODMUNICIPIO = C.CODMUNICIPIO AND G.CODETDM' +
      'UNICIPIO = C.CODETDMUNICIPIO'#13#10'WHERE C.IDREGIAO = :IDREGIAO'
    MaxBlobSize = -1
    Params = <
      item
        DataType = ftInteger
        Name = 'IDREGIAO'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 56
    Top = 104
    object sqlMunicipioIDREGIAO: TIntegerField
      FieldName = 'IDREGIAO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlMunicipioCODMUNICIPIO: TStringField
      FieldName = 'CODMUNICIPIO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlMunicipioNOMEMUNICIPIO: TStringField
      FieldName = 'NOMEMUNICIPIO'
      ProviderFlags = [pfInWhere]
      Size = 32
    end
    object sqlMunicipioCODETDMUNICIPIO: TStringField
      FieldName = 'CODETDMUNICIPIO'
      Required = True
      FixedChar = True
      Size = 2
    end
  end
  object cdsRegiao: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspRegiao'
    BeforePost = cdsRegiaoBeforePost
    AfterScroll = cdsRegiaoAfterScroll
    Left = 224
    Top = 24
    object cdsRegiaoIDREGIAO: TIntegerField
      FieldName = 'IDREGIAO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object cdsRegiaoCODREGIAO: TStringField
      Tag = 1
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CODREGIAO'
      Size = 15
    end
    object cdsRegiaoDESCRICAO: TStringField
      Tag = 1
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DESCRICAO'
      Size = 60
    end
  end
  object sqlRegiao: TSQLDataSet
    CommandText = 'SELECT * FROM CRMREGIAO'
    MaxBlobSize = -1
    Params = <>
    SQLConnection = dmPrincipal.Conn
    Left = 48
    Top = 16
    object sqlRegiaoIDREGIAO: TIntegerField
      FieldName = 'IDREGIAO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlRegiaoCODREGIAO: TStringField
      FieldName = 'CODREGIAO'
      Size = 15
    end
    object sqlRegiaoDESCRICAO: TStringField
      FieldName = 'DESCRICAO'
      Size = 60
    end
  end
end
