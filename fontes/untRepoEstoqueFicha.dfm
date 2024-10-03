inherited frmRepoEstoqueFicha: TfrmRepoEstoqueFicha
  Caption = 'CRM - Reposi'#231#227'o de Estoque de Ficha T'#233'cnica'
  ClientHeight = 530
  ClientWidth = 880
  ExplicitWidth = 886
  ExplicitHeight = 559
  PixelsPerInch = 96
  TextHeight = 13
  inherited StatusBar1: TStatusBar
    Top = 511
    Width = 880
  end
  inherited pnlBotoes: TPanel
    Height = 511
    inherited PageControl1: TPageControl
      Height = 482
      inherited tbs1: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 108
        ExplicitHeight = 369
        inherited Panel1: TPanel
          Height = 454
        end
      end
      inherited tbs2: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 108
        ExplicitHeight = 454
        inherited Panel2: TPanel
          Height = 454
          ExplicitHeight = 454
        end
      end
    end
    inherited pnlMovimento: TPanel
      Top = 482
    end
  end
  inherited pnlTrabalho: TPanel
    Width = 764
    Height = 511
    object PageControl2: TPageControl
      Left = 0
      Top = 0
      Width = 764
      Height = 162
      ActivePage = TabSheet1
      Align = alTop
      TabOrder = 0
      ExplicitWidth = 789
      object TabSheet1: TTabSheet
        Caption = 'Identifica'#231#227'o'
        ExplicitWidth = 781
        ExplicitHeight = 179
        object Label3: TLabel
          Left = 16
          Top = 8
          Width = 70
          Height = 13
          Caption = '&1. Identificador'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          ParentShowHint = False
          ShowHint = True
          Transparent = True
        end
        object Label6: TLabel
          Left = 128
          Top = 8
          Width = 42
          Height = 13
          Caption = '&2. Status'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          ParentShowHint = False
          ShowHint = True
          Transparent = True
        end
        object Label4: TLabel
          Left = 424
          Top = 8
          Width = 92
          Height = 13
          Caption = '&4. Data de Emiss'#227'o'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          ParentShowHint = False
          ShowHint = True
          Transparent = True
        end
        object dbIdentificador: TDBEdit
          Left = 16
          Top = 24
          Width = 97
          Height = 21
          Hint = 'Identificador'
          TabStop = False
          Color = clBtnFace
          DataField = 'IDMOV'
          DataSource = dmPedido.dtsPedido
          ReadOnly = True
          TabOrder = 0
        end
        object dbStatus: TJvDBComboBox
          Left = 128
          Top = 24
          Width = 265
          Height = 21
          Color = clInfoBk
          DataField = 'STATUS'
          DataSource = dmPedido.dtsPedido
          Items.Strings = (
            'Reposi'#231#227'o de Estoque')
          TabOrder = 1
          Values.Strings = (
            'Or'#231'amento'
            'Or'#231'amento Perdido'
            'Or'#231'amento/Compra'
            'Cancelado'
            'Pedido de Venda'
            'Bloqueado')
          ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
          ListSettings.OutfilteredValueFont.Color = clRed
          ListSettings.OutfilteredValueFont.Height = -11
          ListSettings.OutfilteredValueFont.Name = 'MS Sans Serif'
          ListSettings.OutfilteredValueFont.Style = []
        end
        object dbDataEmissao: TJvDBDateEdit
          Left = 424
          Top = 24
          Width = 121
          Height = 21
          DataField = 'DATAEMISSAO'
          DataSource = dmPedido.dtsPedido
          Color = clInfoBk
          ShowNullDate = False
          TabOrder = 2
        end
        object GroupBox1: TGroupBox
          Left = 16
          Top = 61
          Width = 625
          Height = 54
          TabOrder = 3
          object Label23: TLabel
            Left = 16
            Top = 11
            Width = 91
            Height = 13
            Caption = 'Usu'#225'rio Cria'#231#227'o'
            Font.Charset = ANSI_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object DBText1: TDBText
            Left = 17
            Top = 29
            Width = 164
            Height = 17
            DataField = 'USUARIOCRIACAO'
            DataSource = dmPedido.dtsPedido
            Enabled = False
            Font.Charset = ANSI_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object Label26: TLabel
            Left = 168
            Top = 11
            Width = 75
            Height = 13
            Caption = 'Data Cria'#231#227'o'
            Font.Charset = ANSI_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object DBText2: TDBText
            Left = 169
            Top = 29
            Width = 164
            Height = 17
            DataField = 'DATACRIACAO'
            DataSource = dmPedido.dtsPedido
            Enabled = False
            Font.Charset = ANSI_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object Label27: TLabel
            Left = 320
            Top = 11
            Width = 102
            Height = 13
            Caption = 'Usu'#225'rio Altera'#231#227'o'
            Font.Charset = ANSI_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object DBText3: TDBText
            Left = 321
            Top = 29
            Width = 164
            Height = 17
            DataField = 'USUARIOALTERACAO'
            DataSource = dmPedido.dtsPedido
            Enabled = False
            Font.Charset = ANSI_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object Label28: TLabel
            Left = 480
            Top = 11
            Width = 86
            Height = 13
            Caption = 'Data Altera'#231#227'o'
            Font.Charset = ANSI_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object DBText4: TDBText
            Left = 481
            Top = 30
            Width = 164
            Height = 17
            DataField = 'DATAALTERACAO'
            DataSource = dmPedido.dtsPedido
            Enabled = False
            Font.Charset = ANSI_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
          end
        end
      end
    end
    object Panel3: TPanel
      Left = 0
      Top = 162
      Width = 764
      Height = 349
      Align = alClient
      Caption = 'Panel3'
      Color = clWindow
      ParentBackground = False
      TabOrder = 1
      ExplicitLeft = 189
      ExplicitTop = 320
      ExplicitWidth = 185
      ExplicitHeight = 41
      object pSpBotoes: TPanel
        Left = 1
        Top = 1
        Width = 762
        Height = 45
        Align = alTop
        TabOrder = 0
        ExplicitLeft = 2
        ExplicitTop = 9
        object btEditarItem: TJvXPButton
          Left = 39
          Top = 9
          Width = 28
          Height = 28
          Hint = 'CRMi|Editar Item'
          CustomHint = dmPrincipal.BalloonHint1
          TabOrder = 0
          AutoGray = False
          Glyph.Data = {
            0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000020
            000000200806000000737A7AF4000000206348524D00007A25000080830000F9
            FF000080E9000075300000EA6000003A980000176F925FC54600000009704859
            7300000B0C00000B0C013F4022C8000001A0494441545847C5D2B16A5A511CC7
            F194746F87DEBAA8E8031807A7BC426E8B8383431C2C38483088AFD03181AC3E
            400D66CBAB94DBFB14DAA943B859FCE77BC2B920F2D35C359C0A1FBC7EE5F03B
            822766F65FC918928C21C918928C21C918928CC79A4C269FF0417DB749C66330
            1C21C1B4C825643CD4783CFE82DF306F8A9D9790F150A3D1E8122BD89A29B65E
            42C67D0D87C30863FF7C8D156CCD8FCD3339198B1A0C069F112181E1C6F72BAC
            7C9BE174F36C4EC6A2FAFD7E84047F7107C3EB2578BFC22F6C1D77642CA2D7EB
            4548B044136D9877ABCE2832BEA5DBED4648B0441317C860DE0376FEF29C8CBB
            743A9D087FB0441331329837C747755691719B76BBFD15299668224606F3E628
            3CEEC8A8C4715C428A05CEE05E19CC9B63AF7147C64DAD56AB84140B34102383
            7973EC3DEEC8B8AE5EAF9790628106BE218379F728F4875364CCD56AB553A478
            4203DFF10CF3EE71F0B82363AE5AAD9EC3F0841B3CFBCFCE0C478D3B32E62A95
            CA4F9830C3D1E38E8C3946D405DE6DDC91715DB95CFEE73D6280771B77640C49
            C690640C49C690640C49C690640CC74E5E00167D0673DB624922000000004945
            4E44AE426082}
          ParentShowHint = False
          ShowHint = True
        end
        object btExcluirItem: TJvXPButton
          Left = 70
          Top = 9
          Width = 28
          Height = 28
          Hint = 'CRMi|Excluir Item'
          CustomHint = dmPrincipal.BalloonHint1
          TabOrder = 1
          AutoGray = False
          Glyph.Data = {
            0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
            0000001008060000001FF3FF610000000467414D410000B18F0BFC6105000000
            D949444154384FADD3CB0AC2301085E122DE51C1D7D7A5B815EF82B7857801D1
            67D2FF40A74CD314453CF02D4C93493AA6C9BF52C5182BB434509236D618A2A2
            01CB08AFD416B1225A7C80CD1B20CB1EF64034510B2CE16259228B76DCC14FB8
            A0872ECEE99899A18E5C3A38C14FBCE31A8C69A3D23EC54EE2CD51D8398C4EF2
            40B858AFE4FB521A1578222C70C3C7027DC4161B35534D8D26D644FDFEAA89FA
            BB74443F71821AD43435CF3F2B9CE4083F41D7B5014BEC222D90C55FE50D9A08
            A3227EA3DC55D6C7A42253C4165B54441B6871EE63FA3149F206063963A70004
            1AB30000000049454E44AE426082}
          ParentShowHint = False
          ShowHint = True
        end
        object btInserirItem: TJvXPButton
          Left = 8
          Top = 9
          Width = 28
          Height = 28
          Hint = 'CRMi|Inserir Item'
          CustomHint = dmPrincipal.BalloonHint1
          TabOrder = 2
          AutoGray = False
          Glyph.Data = {
            0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
            0000001008060000001FF3FF610000000467414D410000B18F0BFC6105000000
            5449444154384F63C003BE01F17F28F60109900A609A41381424402A18490620
            8736A9181C3BD82488C5609761932016830D700462172C18596113540C1D0B03
            314E806CC0208F465C60E00D408E1D1CA1CDC00000BC0C598CE4C3FD39000000
            0049454E44AE426082}
          ParentShowHint = False
          ShowHint = True
        end
      end
      object cxGrid1: TcxGrid
        Left = 1
        Top = 46
        Width = 762
        Height = 302
        Align = alClient
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 1
        ExplicitLeft = 0
        ExplicitTop = 45
        ExplicitWidth = 931
        ExplicitHeight = 198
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
          DataController.DataSource = dmPedido.dtsItemPedido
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
          OptionsSelection.MultiSelect = True
          OptionsView.NoDataToDisplayInfoText = '<Sem dados para exibi'#231#227'o>'
          OptionsView.GroupByBox = False
          OptionsView.Indicator = True
          object cxGrid1DBTableView1CODCOLIGADA: TcxGridDBColumn
            DataBinding.FieldName = 'CODCOLIGADA'
          end
          object cxGrid1DBTableView1IDMOV: TcxGridDBColumn
            DataBinding.FieldName = 'IDMOV'
            Width = 78
          end
          object cxGrid1DBTableView1NSEQITEM: TcxGridDBColumn
            DataBinding.FieldName = 'NSEQITEM'
          end
          object cxGrid1DBTableView1IDPRD: TcxGridDBColumn
            DataBinding.FieldName = 'IDPRD'
          end
          object cxGrid1DBTableView1CODUND: TcxGridDBColumn
            DataBinding.FieldName = 'CODUND'
          end
          object cxGrid1DBTableView1DESCRICAO: TcxGridDBColumn
            DataBinding.FieldName = 'DESCRICAO'
          end
          object cxGrid1DBTableView1QUANTIDADE: TcxGridDBColumn
            DataBinding.FieldName = 'QUANTIDADE'
          end
          object cxGrid1DBTableView1SELECAOPRECO: TcxGridDBColumn
            DataBinding.FieldName = 'SELECAOPRECO'
          end
          object cxGrid1DBTableView1VALORUNITARIO: TcxGridDBColumn
            DataBinding.FieldName = 'VALORUNITARIO'
          end
          object cxGrid1DBTableView1VALORTOTAL: TcxGridDBColumn
            DataBinding.FieldName = 'VALORTOTAL'
          end
          object cxGrid1DBTableView1DATAENTREGA: TcxGridDBColumn
            DataBinding.FieldName = 'DATAENTREGA'
          end
          object cxGrid1DBTableView1PERCENTUALDESCONTO: TcxGridDBColumn
            DataBinding.FieldName = 'PERCENTUALDESCONTO'
          end
          object cxGrid1DBTableView1VALORDESCONTO: TcxGridDBColumn
            DataBinding.FieldName = 'VALORDESCONTO'
          end
          object cxGrid1DBTableView1DESENHO: TcxGridDBColumn
            DataBinding.FieldName = 'DESENHO'
          end
          object cxGrid1DBTableView1HISTORICO: TcxGridDBColumn
            DataBinding.FieldName = 'HISTORICO'
          end
          object cxGrid1DBTableView1BASEICMS: TcxGridDBColumn
            DataBinding.FieldName = 'BASEICMS'
          end
          object cxGrid1DBTableView1ALIQUOTAICMS: TcxGridDBColumn
            DataBinding.FieldName = 'ALIQUOTAICMS'
          end
          object cxGrid1DBTableView1VALORICMS: TcxGridDBColumn
            DataBinding.FieldName = 'VALORICMS'
          end
          object cxGrid1DBTableView1BASEIPI: TcxGridDBColumn
            DataBinding.FieldName = 'BASEIPI'
          end
          object cxGrid1DBTableView1ALIQUOTAIPI: TcxGridDBColumn
            DataBinding.FieldName = 'ALIQUOTAIPI'
          end
          object cxGrid1DBTableView1VALORIPI: TcxGridDBColumn
            DataBinding.FieldName = 'VALORIPI'
          end
          object cxGrid1DBTableView1BASEST: TcxGridDBColumn
            DataBinding.FieldName = 'BASEST'
          end
          object cxGrid1DBTableView1ALIQUOTAST: TcxGridDBColumn
            DataBinding.FieldName = 'ALIQUOTAST'
          end
          object cxGrid1DBTableView1VALORST: TcxGridDBColumn
            DataBinding.FieldName = 'VALORST'
          end
          object cxGrid1DBTableView1CODGRUPO: TcxGridDBColumn
            DataBinding.FieldName = 'CODGRUPO'
          end
          object cxGrid1DBTableView1CODSUBGRUPO: TcxGridDBColumn
            DataBinding.FieldName = 'CODSUBGRUPO'
          end
          object cxGrid1DBTableView1VALORQUILO: TcxGridDBColumn
            DataBinding.FieldName = 'VALORQUILO'
          end
          object cxGrid1DBTableView1VALORUNITORIGINAL: TcxGridDBColumn
            DataBinding.FieldName = 'VALORUNITORIGINAL'
          end
          object cxGrid1DBTableView1MEDIDAS: TcxGridDBColumn
            DataBinding.FieldName = 'MEDIDAS'
          end
          object cxGrid1DBTableView1valormanual: TcxGridDBColumn
            DataBinding.FieldName = 'valormanual'
          end
          object cxGrid1DBTableView1obsOPC: TcxGridDBColumn
            DataBinding.FieldName = 'obsOPC'
          end
          object cxGrid1DBTableView1obsDigitada: TcxGridDBColumn
            DataBinding.FieldName = 'obsDigitada'
          end
          object cxGrid1DBTableView1PESOLIQUIDO: TcxGridDBColumn
            DataBinding.FieldName = 'PESOLIQUIDO'
          end
          object cxGrid1DBTableView1CODIGOPRD: TcxGridDBColumn
            DataBinding.FieldName = 'CODIGOPRD'
          end
          object cxGrid1DBTableView1NOMEFANTASIA: TcxGridDBColumn
            DataBinding.FieldName = 'NOMEFANTASIA'
          end
          object cxGrid1DBTableView1CODIGOAUXILIAR: TcxGridDBColumn
            DataBinding.FieldName = 'CODIGOAUXILIAR'
          end
          object cxGrid1DBTableView1DESCRICAOGRUPO: TcxGridDBColumn
            DataBinding.FieldName = 'DESCRICAOGRUPO'
          end
          object cxGrid1DBTableView1DESCRICAOSUBGRUPO: TcxGridDBColumn
            DataBinding.FieldName = 'DESCRICAOSUBGRUPO'
          end
        end
        object cxGrid1Level1: TcxGridLevel
          GridView = cxGrid1DBTableView1
        end
      end
    end
  end
end
