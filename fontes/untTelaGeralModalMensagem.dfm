inherited frmTelaGeralModalMensagem: TfrmTelaGeralModalMensagem
  Caption = 'Mensagem'
  ClientHeight = 330
  ClientWidth = 772
  OnShow = FormShow
  ExplicitWidth = 778
  ExplicitHeight = 359
  PixelsPerInch = 96
  TextHeight = 13
  inherited StatusBar1: TStatusBar
    Top = 311
    Width = 772
    ExplicitTop = 311
    ExplicitWidth = 772
  end
  inherited pnlBotoes: TPanel
    Top = 270
    Width = 772
    ExplicitTop = 270
    ExplicitWidth = 772
    inherited btOK: TJvXPButton
      OnClick = btOKClick
    end
  end
  inherited pnlPrincipal: TPanel
    Width = 772
    Height = 270
    ExplicitWidth = 772
    ExplicitHeight = 270
    object cxGrid1: TcxGrid
      Left = 1
      Top = 1
      Width = 770
      Height = 268
      Align = alClient
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      object cxGrid1DBTableView1: TcxGridDBTableView
        OnDblClick = cxGrid1DBTableView1DblClick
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
        DataController.DataSource = dmTelaGeralModalMensagem.dtsMensagem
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
        OptionsView.Indicator = True
        object cxGrid1DBTableView1CODMEN: TcxGridDBColumn
          DataBinding.FieldName = 'CODMEN'
          Width = 63
        end
        object cxGrid1DBTableView1DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'DESCRICAO'
        end
      end
      object cxGrid1Level1: TcxGridLevel
        GridView = cxGrid1DBTableView1
      end
    end
  end
end
