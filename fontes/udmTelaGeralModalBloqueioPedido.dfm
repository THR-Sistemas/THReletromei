object dmTelaGeralModalBloqueioPedido: TdmTelaGeralModalBloqueioPedido
  OldCreateOrder = False
  Height = 90
  Width = 495
  object sqlMotivoBloqueio: TSQLDataSet
    SchemaName = 'dbo'
    CommandText = 
      'SELECT MOTIVOBLOQUEIO,MOTIVODESBLOQUEIO,'#13#10'USUARIOBLOQUEIO,DATABL' +
      'OQUEIO,'#13#10'USUARIODESBLOQUEIO,DATADESBLOQUEIO'#13#10'FROM CRMMOVIMENTO'#13#10 +
      'WHERE IDMOV =:P_IDMOV'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftSmallint
        Name = 'P_IDMOV'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 75
    Top = 22
  end
  object dspMotivoBloqueio: TDataSetProvider
    DataSet = sqlMotivoBloqueio
    Left = 174
    Top = 22
  end
  object cdsMotivoBloqueio: TClientDataSet
    Aggregates = <>
    Params = <
      item
        DataType = ftSmallint
        Name = 'P_IDMOV'
        ParamType = ptInput
      end>
    ProviderName = 'dspMotivoBloqueio'
    Left = 275
    Top = 22
  end
  object dtsMotivoBloqueio: TDataSource
    DataSet = cdsMotivoBloqueio
    Left = 383
    Top = 22
  end
end
