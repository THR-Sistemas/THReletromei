object dmAcessos: TdmAcessos
  OldCreateOrder = False
  Height = 217
  Width = 269
  object dspAcessos: TDataSetProvider
    DataSet = sqlAcessos
    Left = 87
    Top = 10
  end
  object cdsAcessos: TClientDataSet
    Aggregates = <>
    Params = <
      item
        DataType = ftInteger
        Name = 'PCOLIG'
        ParamType = ptInput
      end>
    ProviderName = 'dspAcessos'
    Left = 152
    Top = 10
    object cdsAcessosCOLIG: TIntegerField
      DisplayLabel = 'Coligada'
      FieldName = 'COLIG'
      Required = True
    end
    object cdsAcessosPERF: TStringField
      DisplayLabel = 'Perfil'
      FieldName = 'PERF'
      Required = True
      Size = 10
    end
    object cdsAcessosNOME: TStringField
      DisplayLabel = 'Nome'
      FieldName = 'NOME'
      Size = 50
    end
    object cdsAcessosCODUSUARIO: TStringField
      Tag = 1
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'CODUSUARIO'
      Size = 30
    end
    object cdsAcessosCODCOLIGADA: TIntegerField
      Tag = 1
      DisplayLabel = 'Coligada'
      FieldName = 'CODCOLIGADA'
    end
    object cdsAcessosCODPERFIL: TStringField
      Tag = 1
      DisplayLabel = 'C'#243'd.Perfil'
      FieldName = 'CODPERFIL'
      Size = 10
    end
    object cdsAcessosAPLICACAO: TStringField
      Tag = 1
      DisplayLabel = 'Aplica'#231#227'o'
      FieldName = 'APLICACAO'
      Size = 2
    end
    object cdsAcessosNOMEUSU: TStringField
      DisplayLabel = 'Nome Usu'#225'rio'
      FieldName = 'NOMEUSU'
      Size = 50
    end
  end
  object sqlAcessos: TSQLDataSet
    SchemaName = 'dbo'
    CommandText = 
      'SELECT P.CODCOLIGADA AS COLIG,'#13#10'       P.CODPERFIL AS PERF,'#13#10'   ' +
      '    P.NOME,'#13#10'       A.CODUSUARIO,'#13#10'       A.CODCOLIGADA,'#13#10'      ' +
      ' A.CODPERFIL,'#13#10'       A.APLICACAO,'#13#10'       U.NOME AS NOMEUSU'#13#10'  ' +
      'FROM CRMPERFIL P LEFT OUTER JOIN CRMACESSO A ON((P.CODCOLIGADA =' +
      ' A.CODCOLIGADA OR P.CODCOLIGADA = 0) AND P.CODPERFIL = A.CODPERF' +
      'IL)'#13#10'       LEFT OUTER JOIN CRMUSUARIO U ON(A.CODUSUARIO= U.CODU' +
      'SUARIO)'#13#10' WHERE (P.CODCOLIGADA = :PCOLIG OR P.CODCOLIGADA = 0)'#13#10 +
      '   AND A.CODPERFIL IS NOT NULL'#13#10' ORDER BY  A.CODPERFIL'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftInteger
        Name = 'PCOLIG'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 27
    Top = 10
    object sqlAcessosCOLIG: TIntegerField
      FieldName = 'COLIG'
      Required = True
    end
    object sqlAcessosPERF: TStringField
      FieldName = 'PERF'
      Required = True
      Size = 10
    end
    object sqlAcessosNOME: TStringField
      FieldName = 'NOME'
      Size = 50
    end
    object sqlAcessosCODUSUARIO: TStringField
      FieldName = 'CODUSUARIO'
      Size = 30
    end
    object sqlAcessosCODCOLIGADA: TIntegerField
      FieldName = 'CODCOLIGADA'
    end
    object sqlAcessosCODPERFIL: TStringField
      FieldName = 'CODPERFIL'
      Size = 10
    end
    object sqlAcessosAPLICACAO: TStringField
      FieldName = 'APLICACAO'
      Size = 2
    end
    object sqlAcessosNOMEUSU: TStringField
      FieldName = 'NOMEUSU'
      Size = 50
    end
  end
  object dtsAcessos: TDataSource
    AutoEdit = False
    DataSet = cdsAcessos
    Left = 217
    Top = 10
  end
  object dspUsu: TDataSetProvider
    DataSet = sqlUsu
    UpdateMode = upWhereKeyOnly
    Left = 80
    Top = 100
  end
  object cdsUsu: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspUsu'
    AfterScroll = cdsUsuAfterScroll
    Left = 146
    Top = 100
    object cdsUsuCODUSUARIO: TStringField
      FieldName = 'CODUSUARIO'
      Required = True
      Size = 30
    end
    object cdsUsuNOME: TStringField
      FieldName = 'NOME'
      Size = 50
    end
    object cdsUsuSENHA: TStringField
      FieldName = 'SENHA'
      Size = 100
    end
  end
  object sqlUsu: TSQLDataSet
    SchemaName = 'dbo'
    CommandText = 'select CODUSUARIO,'#13#10'NOME, '#13#10'SENHA'#13#10'from CRMUSUARIO'
    MaxBlobSize = -1
    Params = <>
    SQLConnection = dmPrincipal.Conn
    Left = 21
    Top = 100
    object sqlUsuCODUSUARIO: TStringField
      FieldName = 'CODUSUARIO'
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
  end
  object dtsUsu: TDataSource
    AutoEdit = False
    DataSet = cdsUsu
    Left = 210
    Top = 104
  end
  object dspAcess: TDataSetProvider
    DataSet = sqlAcess
    Left = 79
    Top = 150
  end
  object cdsAcess: TClientDataSet
    Aggregates = <>
    Params = <
      item
        DataType = ftInteger
        Name = 'PUSU'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'PCOLIG'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'PUSU'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'PCOLIG'
        ParamType = ptInput
      end>
    ProviderName = 'dspAcess'
    BeforePost = cdsAcessBeforePost
    OnNewRecord = cdsAcessNewRecord
    Left = 144
    Top = 150
    object cdsAcessCODCOLIGADA: TIntegerField
      FieldName = 'CODCOLIGADA'
      Required = True
    end
    object cdsAcessCODPERFIL: TStringField
      FieldName = 'CODPERFIL'
      Required = True
      Size = 10
    end
    object cdsAcessNOME: TStringField
      FieldName = 'NOME'
      Size = 50
    end
    object cdsAcessSELECIONADO: TStringField
      FieldName = 'SELECIONADO'
      Required = True
      Size = 1
    end
  end
  object sqlAcess: TSQLDataSet
    SchemaName = 'dbo'
    CommandText = 
      'SELECT G.CODCOLIGADA,'#13#10'       G.CODPERFIL,'#13#10'       G.CODPERFIL,'#13 +
      #10'       G.NOME,'#13#10'       '#39'S'#39' SELECIONADO'#13#10'FROM CRMPERFIL G'#13#10'WHERE' +
      ' G.CODPERFIL IN(SELECT A.CODPERFIL FROM CRMACESSO A WHERE A.CODU' +
      'SUARIO = :PUSU)'#13#10'     AND (G.CODCOLIGADA = :PCOLIG OR G.CODCOLIG' +
      'ADA = 0)'#13#10#13#10'UNION ALL'#13#10#13#10'SELECT G.CODCOLIGADA,'#13#10'       G.CODPERF' +
      'IL,'#13#10'       G.CODPERFIL,'#13#10'       G.NOME,'#13#10'       '#39'N'#39' SELECIONADO' +
      #13#10'FROM CRMPERFIL G'#13#10'WHERE G.CODPERFIL NOT IN(SELECT A.CODPERFIL ' +
      'FROM CRMACESSO A WHERE A.CODUSUARIO = :PUSU)'#13#10'     AND ( G.CODCO' +
      'LIGADA = :PCOLIG OR G.CODCOLIGADA = 0)'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftInteger
        Name = 'PUSU'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'PCOLIG'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'PUSU'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'PCOLIG'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 19
    Top = 150
    object sqlAcessCODCOLIGADA: TIntegerField
      FieldName = 'CODCOLIGADA'
      Required = True
    end
    object sqlAcessCODPERFIL: TStringField
      FieldName = 'CODPERFIL'
      Required = True
      Size = 10
    end
    object sqlAcessNOME: TStringField
      FieldName = 'NOME'
      Size = 50
    end
    object sqlAcessSELECIONADO: TStringField
      FieldName = 'SELECIONADO'
      Required = True
      Size = 1
    end
  end
  object dtsAcess: TDataSource
    DataSet = cdsAcess
    Left = 209
    Top = 150
  end
end
