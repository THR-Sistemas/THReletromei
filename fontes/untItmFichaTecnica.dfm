inherited frmItmFichaTecnica: TfrmItmFichaTecnica
  Caption = 'CRM - Ficha T'#233'cnica'
  ClientHeight = 509
  ClientWidth = 894
  ExplicitWidth = 900
  ExplicitHeight = 538
  PixelsPerInch = 96
  TextHeight = 13
  inherited StatusBar1: TStatusBar
    Top = 490
    Width = 894
  end
  inherited pnlBotoes: TPanel
    Top = 449
    Width = 894
  end
  inherited pnlPrincipal: TPanel
    Width = 894
    Height = 449
    object cxGrid4: TcxGrid
      Left = 1
      Top = 1
      Width = 892
      Height = 447
      Align = alClient
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      ExplicitLeft = 0
      ExplicitTop = 0
      ExplicitWidth = 368
      ExplicitHeight = 220
      object cxGridDBTableView3: TcxGridDBTableView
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
        DataController.DataSource = dmItmFichaTecnica.dsFichas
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
        OptionsData.Inserting = False
        OptionsSelection.MultiSelect = True
        OptionsView.NoDataToDisplayInfoText = '<Sem dados para exibi'#231#227'o>'
        OptionsView.GroupByBox = False
        OptionsView.Indicator = True
        object cxGridDBTableView3QTDE: TcxGridDBColumn
          DataBinding.FieldName = 'QTDE'
          Width = 57
        end
        object cxGridDBTableView3DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'DESCRICAO'
          Width = 356
        end
        object cxGridDBTableView3DESENHO: TcxGridDBColumn
          DataBinding.FieldName = 'DESENHO'
          Width = 261
        end
        object cxGridDBTableView3DIMENSAO: TcxGridDBColumn
          DataBinding.FieldName = 'DIMENSAO'
        end
        object cxGridDBTableView3ACABAMENTO: TcxGridDBColumn
          DataBinding.FieldName = 'ACABAMENTO'
          Width = 82
        end
        object cxGridDBTableView3CHAPA: TcxGridDBColumn
          DataBinding.FieldName = 'CHAPA'
          Width = 64
        end
      end
      object cxGridLevel3: TcxGridLevel
        GridView = cxGridDBTableView3
      end
    end
  end
end
