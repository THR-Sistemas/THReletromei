inherited frmVisaoMotivos: TfrmVisaoMotivos
  Caption = 'Vis'#227'o de Motivos'
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlBotoes: TPanel
    inherited Panel1: TPanel
      inherited JvLabel1: TJvLabel
        Height = 27
      end
    end
    inherited PageControl1: TPageControl
      inherited tbs1: TTabSheet
        inherited Panel2: TPanel
          inherited btnFiltrar: TJvXPButton
            Top = 188
            ExplicitTop = 188
          end
          inherited JvXPButton1: TJvXPButton
            Top = 229
            ExplicitTop = 229
          end
        end
      end
    end
  end
  inherited pnlTrabalho: TPanel
    inherited cxGrid1: TcxGrid
      inherited cxGrid1DBTableView1: TcxGridDBTableView
        DataController.DataSource = dmMotivos.dtsMotivos
        object cxGrid1DBTableView1CODCOLIGADA: TcxGridDBColumn
          DataBinding.FieldName = 'CODCOLIGADA'
        end
        object cxGrid1DBTableView1IDMOTIVO: TcxGridDBColumn
          DataBinding.FieldName = 'IDMOTIVO'
        end
        object cxGrid1DBTableView1DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'DESCRICAO'
          Width = 498
        end
        object cxGrid1DBTableView1TIPO: TcxGridDBColumn
          DataBinding.FieldName = 'TIPO'
          Width = 61
        end
      end
    end
  end
end
