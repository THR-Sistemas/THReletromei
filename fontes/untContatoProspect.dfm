inherited frmContatoProspect: TfrmContatoProspect
  Caption = 'CRM - Contatos'
  ClientHeight = 415
  ClientWidth = 701
  ExplicitWidth = 707
  ExplicitHeight = 443
  PixelsPerInch = 96
  TextHeight = 13
  inherited StatusBar1: TStatusBar
    Top = 396
    Width = 701
    ExplicitTop = 396
    ExplicitWidth = 701
  end
  inherited pnlBotoes: TPanel
    Height = 396
    ExplicitHeight = 396
    inherited PageControl1: TPageControl
      Height = 396
      ExplicitHeight = 396
      inherited tbs2: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 6
        ExplicitWidth = 108
        ExplicitHeight = 386
        inherited Panel2: TPanel
          Height = 386
          ExplicitHeight = 386
        end
      end
    end
  end
  object PageControl2: TPageControl
    Left = 116
    Top = 0
    Width = 585
    Height = 396
    ActivePage = TabSheet1
    Align = alClient
    TabOrder = 2
    object TabSheet1: TTabSheet
      Caption = 'Identifica'#231#227'o'
      object GroupBox1: TGroupBox
        Left = 4
        Top = 0
        Width = 541
        Height = 117
        Caption = 'Gerais'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 0
        object Label1: TLabel
          Left = 8
          Top = 18
          Width = 27
          Height = 13
          Caption = 'Nome'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label3: TLabel
          Left = 8
          Top = 66
          Width = 35
          Height = 13
          Caption = 'Fun'#231#227'o'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object DBEdtNome: TDBEdit
          Tag = 1
          Left = 8
          Top = 34
          Width = 465
          Height = 21
          Hint = 'Nome'
          CharCase = ecUpperCase
          Color = clInfoBk
          DataField = 'NOME'
          DataSource = dmProspect.DsContato
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          TabOrder = 0
        end
        object DBEdit1: TDBEdit
          Left = 8
          Top = 82
          Width = 257
          Height = 21
          CharCase = ecUpperCase
          DataField = 'FUNCAO'
          DataSource = dmProspect.DsContato
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          TabOrder = 1
        end
      end
      object GroupBox2: TGroupBox
        Left = 4
        Top = 116
        Width = 541
        Height = 116
        Caption = 'Contato'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 1
        object Label4: TLabel
          Left = 8
          Top = 16
          Width = 42
          Height = 13
          Caption = 'Telefone'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label5: TLabel
          Left = 264
          Top = 16
          Width = 18
          Height = 13
          Caption = 'Fax'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label6: TLabel
          Left = 8
          Top = 64
          Width = 24
          Height = 13
          Caption = 'Email'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label7: TLabel
          Left = 136
          Top = 16
          Width = 29
          Height = 13
          Caption = 'Ramal'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object DBEdtFone: TDBEdit
          Tag = 1
          Left = 8
          Top = 32
          Width = 121
          Height = 21
          Hint = 'Telefone'
          CharCase = ecUpperCase
          Color = clInfoBk
          DataField = 'FONE'
          DataSource = dmProspect.DsContato
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          TabOrder = 0
        end
        object DBEdit4: TDBEdit
          Left = 264
          Top = 32
          Width = 121
          Height = 21
          CharCase = ecUpperCase
          DataField = 'FAX'
          DataSource = dmProspect.DsContato
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          TabOrder = 2
        end
        object DBEdit5: TDBEdit
          Left = 8
          Top = 80
          Width = 297
          Height = 21
          CharCase = ecUpperCase
          DataField = 'EMAIL'
          DataSource = dmProspect.DsContato
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          TabOrder = 3
        end
        object DBEdit3: TDBEdit
          Left = 136
          Top = 32
          Width = 121
          Height = 21
          CharCase = ecUpperCase
          DataField = 'RAMAL'
          DataSource = dmProspect.DsContato
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          TabOrder = 1
        end
      end
      object GroupBox3: TGroupBox
        Left = 5
        Top = 232
        Width = 540
        Height = 64
        Caption = 'Observa'#231#227'o'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 2
        object DBMemo1: TDBMemo
          Left = 8
          Top = 16
          Width = 521
          Height = 43
          DataField = 'OBS'
          DataSource = dmProspect.DsContato
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          TabOrder = 0
        end
      end
    end
    object TabSheet2: TTabSheet
      Caption = 'Endere'#231'o'
      ImageIndex = 1
      object GroupBox4: TGroupBox
        Left = 3
        Top = 6
        Width = 546
        Height = 287
        Caption = 'Endere'#231'os'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 0
        object Label8: TLabel
          Left = 8
          Top = 24
          Width = 19
          Height = 13
          Caption = 'Rua'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label9: TLabel
          Left = 264
          Top = 24
          Width = 12
          Height = 13
          Caption = 'N'#176
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label10: TLabel
          Left = 328
          Top = 24
          Width = 28
          Height = 13
          Caption = 'Bairro'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label11: TLabel
          Left = 8
          Top = 70
          Width = 65
          Height = 13
          Caption = 'Complemento'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label13: TLabel
          Left = 8
          Top = 120
          Width = 19
          Height = 13
          Caption = 'CEP'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label17: TLabel
          Left = 305
          Top = 70
          Width = 33
          Height = 13
          Caption = 'Cidade'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label18: TLabel
          Left = 245
          Top = 70
          Width = 13
          Height = 13
          Caption = 'UF'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object DBEdit6: TDBEdit
          Left = 8
          Top = 40
          Width = 249
          Height = 21
          CharCase = ecUpperCase
          DataField = 'RUA'
          DataSource = dmProspect.DsContato
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          TabOrder = 0
        end
        object DBEdit7: TDBEdit
          Left = 264
          Top = 40
          Width = 57
          Height = 21
          CharCase = ecUpperCase
          DataField = 'NUMERO'
          DataSource = dmProspect.DsContato
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          TabOrder = 1
        end
        object DBEdit8: TDBEdit
          Left = 328
          Top = 40
          Width = 169
          Height = 21
          CharCase = ecUpperCase
          DataField = 'BAIRRO'
          DataSource = dmProspect.DsContato
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          TabOrder = 2
        end
        object DBEdit9: TDBEdit
          Left = 6
          Top = 86
          Width = 227
          Height = 21
          CharCase = ecUpperCase
          DataField = 'COMPLEMENTO'
          DataSource = dmProspect.DsContato
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          TabOrder = 3
        end
        object DBEdit11: TDBEdit
          Left = 8
          Top = 136
          Width = 145
          Height = 21
          CharCase = ecUpperCase
          DataField = 'CEP'
          DataSource = dmProspect.DsContato
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          TabOrder = 4
        end
        object lcbEtd: TJvDBComboBox
          Left = 244
          Top = 86
          Width = 53
          Height = 21
          DataField = 'UF'
          DataSource = dmProspect.DsContato
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ItemHeight = 13
          Items.Strings = (
            'AC'
            'AL'
            'AP'
            'AM'
            'BA'
            'CE'
            'DF'
            'GO'
            'ES'
            'MA'
            'MT'
            'MS'
            'MG'
            'PA'
            'PB'
            'PR'
            'PE'
            'PI'
            'RJ'
            'RN'
            'RS'
            'RO'
            'RR'
            'SP'
            'SC'
            'SE'
            'TO')
          ParentFont = False
          ParentShowHint = False
          ShowHint = False
          TabOrder = 5
          Values.Strings = (
            'AC'
            'AL'
            'AP'
            'AM'
            'BA'
            'CE'
            'DF'
            'GO'
            'ES'
            'MA'
            'MT'
            'MS'
            'MG'
            'PA'
            'PB'
            'PR'
            'PE'
            'PI'
            'RJ'
            'RN'
            'RS'
            'RO'
            'RR'
            'SP'
            'SC'
            'SE'
            'TO')
          ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
          ListSettings.OutfilteredValueFont.Color = clRed
          ListSettings.OutfilteredValueFont.Height = -11
          ListSettings.OutfilteredValueFont.Name = 'MS Sans Serif'
          ListSettings.OutfilteredValueFont.Style = []
          OnChange = lcbEtdChange
        end
        object cxDBLookupComboBox3: TcxDBLookupComboBox
          Left = 306
          Top = 86
          DataBinding.DataField = 'CIDADE'
          DataBinding.DataSource = dmProspect.DsContato
          ParentFont = False
          Properties.DropDownAutoSize = True
          Properties.KeyFieldNames = 'NOMEMUNICIPIO'
          Properties.ListColumns = <
            item
              FieldName = 'NOMEMUNICIPIO'
            end>
          Properties.ListSource = dmProspect.DsCidadeContato
          Style.Font.Charset = ANSI_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -11
          Style.Font.Name = 'Tahoma'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          TabOrder = 6
          Width = 213
        end
      end
    end
  end
end
