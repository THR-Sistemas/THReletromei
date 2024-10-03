inherited frmPainelPlanejamento: TfrmPainelPlanejamento
  Caption = 'CRM - Painel de Planejamento'
  ClientHeight = 474
  ClientWidth = 789
  WindowState = wsMaximized
  ExplicitWidth = 795
  ExplicitHeight = 503
  PixelsPerInch = 96
  TextHeight = 13
  inherited StatusBar1: TStatusBar
    Top = 455
    Width = 789
    Visible = False
    ExplicitTop = 455
    ExplicitWidth = 789
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 789
    Height = 455
    Align = alClient
    TabOrder = 1
    object Panel3: TPanel
      Left = 1
      Top = 1
      Width = 787
      Height = 35
      Align = alTop
      Caption = 'PAINEL DE PLANEJAMENTO'
      Color = clGray
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -19
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentBackground = False
      ParentFont = False
      TabOrder = 0
    end
    object Panel5: TPanel
      Left = 1
      Top = 36
      Width = 787
      Height = 245
      Align = alTop
      TabOrder = 1
      object cxGrid1: TcxGrid
        Left = 1
        Top = 1
        Width = 785
        Height = 243
        Align = alClient
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        object cxGrid1DBTableView1: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          Navigator.Buttons.PriorPage.Enabled = False
          Navigator.Buttons.PriorPage.Visible = False
          Navigator.Buttons.Prior.Visible = True
          Navigator.Buttons.NextPage.Enabled = False
          Navigator.Buttons.NextPage.Visible = False
          Navigator.Buttons.Insert.Enabled = False
          Navigator.Buttons.Insert.Visible = False
          Navigator.Buttons.Append.Enabled = False
          Navigator.Buttons.Delete.Enabled = False
          Navigator.Buttons.Delete.Visible = False
          Navigator.Buttons.Edit.Enabled = False
          Navigator.Buttons.Edit.Visible = False
          Navigator.Buttons.Post.Enabled = False
          Navigator.Buttons.Post.Visible = False
          Navigator.Buttons.Cancel.Enabled = False
          Navigator.Buttons.Cancel.Visible = False
          Navigator.Buttons.Refresh.Enabled = False
          Navigator.Buttons.Refresh.Visible = False
          Navigator.Buttons.SaveBookmark.Enabled = False
          Navigator.Buttons.SaveBookmark.Visible = False
          Navigator.Buttons.GotoBookmark.Enabled = False
          Navigator.Buttons.GotoBookmark.Visible = False
          Navigator.Buttons.Filter.Enabled = False
          Navigator.Buttons.Filter.Visible = False
          FilterBox.CustomizeDialog = False
          DataController.DataSource = dmPainelPlanejamento.dsMov
          DataController.Filter.Options = [fcoCaseInsensitive]
          DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding]
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          DateTimeHandling.IgnoreTimeForFiltering = True
          DateTimeHandling.DateFormat = 'DD/MM/YYYY'
          DateTimeHandling.Grouping = dtgByDate
          DateTimeHandling.HourFormat = 'HH:NN:SS'
          OptionsData.Deleting = False
          OptionsData.DeletingConfirmation = False
          OptionsData.Editing = False
          OptionsData.Inserting = False
          OptionsSelection.InvertSelect = False
          OptionsView.NoDataToDisplayInfoText = '<Sem dados para exibi'#231#227'o>'
          OptionsView.GroupByBox = False
          OptionsView.Indicator = True
          object cxGrid1DBTableView1NUMEROMOV: TcxGridDBColumn
            DataBinding.FieldName = 'NUMEROMOV'
            Width = 87
          end
          object cxGrid1DBTableView1CLIENTE: TcxGridDBColumn
            DataBinding.FieldName = 'CLIENTE'
            Width = 275
          end
          object cxGrid1DBTableView1DATAENTREGA: TcxGridDBColumn
            DataBinding.FieldName = 'DATAENTREGA'
            Width = 99
          end
          object cxGrid1DBTableView1T200: TcxGridDBColumn
            DataBinding.FieldName = 'T200'
            Width = 104
          end
          object cxGrid1DBTableView1T3000: TcxGridDBColumn
            DataBinding.FieldName = 'T3000'
            Width = 86
          end
          object cxGrid1DBTableView1LASER: TcxGridDBColumn
            DataBinding.FieldName = 'LASER'
            Width = 101
          end
        end
        object cxGrid1Level1: TcxGridLevel
          GridView = cxGrid1DBTableView1
        end
      end
    end
    object Panel2: TPanel
      Left = 1
      Top = 281
      Width = 787
      Height = 173
      Align = alClient
      TabOrder = 2
      object DBChart1: TDBChart
        Left = 1
        Top = 1
        Width = 785
        Height = 171
        Title.Text.Strings = (
          'Hora/M'#225'quina')
        Legend.LegendStyle = lsValues
        Legend.TextStyle = ltsValue
        Legend.Visible = False
        Align = alClient
        TabOrder = 0
        DefaultCanvas = 'TGDIPlusCanvas'
        ColorPaletteIndex = 13
        object Series1: TBarSeries
          Marks.Style = smsLegend
          DataSource = dmPainelPlanejamento.cdsGeral
          ValueFormat = 'dd/MM/yyyy'
          XLabelsSource = 'MAQUINA'
          XValues.DateTime = True
          XValues.Name = 'X'
          XValues.Order = loAscending
          YValues.DateTime = True
          YValues.Name = 'Bar'
          YValues.Order = loNone
          YValues.ValueSource = 'HORA'
        end
      end
    end
  end
end
