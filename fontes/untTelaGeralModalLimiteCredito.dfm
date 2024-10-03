inherited frmTelaGeralModalLimiteCredito: TfrmTelaGeralModalLimiteCredito
  Caption = 'Consulta de Limite de Cr'#233'dito'
  ClientHeight = 524
  ClientWidth = 904
  OnShow = FormShow
  ExplicitWidth = 910
  ExplicitHeight = 553
  PixelsPerInch = 96
  TextHeight = 13
  inherited StatusBar1: TStatusBar
    Top = 505
    Width = 904
    ExplicitTop = 505
    ExplicitWidth = 904
  end
  inherited pnlBotoes: TPanel
    Top = 464
    Width = 904
    ExplicitTop = 464
    ExplicitWidth = 904
    inherited btAtualizar: TJvXPButton
      OnClick = btAtualizarClick
    end
  end
  inherited pnlPrincipal: TPanel
    Width = 904
    Height = 464
    ExplicitWidth = 904
    ExplicitHeight = 464
    object PageControl1: TPageControl
      Left = 1
      Top = 1
      Width = 902
      Height = 462
      ActivePage = tsIdentificacao
      Align = alClient
      TabOrder = 0
      object tsIdentificacao: TTabSheet
        Caption = 'Identifica'#231#227'o'
        object Label3: TLabel
          Left = 104
          Top = 320
          Width = 3
          Height = 13
        end
        object DBText1: TDBText
          Left = 288
          Top = 248
          Width = 50
          Height = 13
          AutoSize = True
          DataField = 'EMAIL'
          DataSource = dmTelaGeralModalLimiteCredito.dtsCliente
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object DBText2: TDBText
          Left = 584
          Top = 199
          Width = 50
          Height = 13
          AutoSize = True
          DataField = 'PAIS'
          DataSource = dmTelaGeralModalLimiteCredito.dtsCliente
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object DBText3: TDBText
          Left = 456
          Top = 199
          Width = 50
          Height = 13
          AutoSize = True
          DataField = 'CODETD'
          DataSource = dmTelaGeralModalLimiteCredito.dtsCliente
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object DBText4: TDBText
          Left = 280
          Top = 199
          Width = 50
          Height = 13
          AutoSize = True
          DataField = 'CIDADE'
          DataSource = dmTelaGeralModalLimiteCredito.dtsCliente
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object DBText5: TDBText
          Left = 104
          Top = 296
          Width = 50
          Height = 13
          AutoSize = True
          DataField = 'CONTATO'
          DataSource = dmTelaGeralModalLimiteCredito.dtsCliente
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object DBText6: TDBText
          Left = 104
          Top = 272
          Width = 50
          Height = 13
          AutoSize = True
          DataField = 'TELEX'
          DataSource = dmTelaGeralModalLimiteCredito.dtsCliente
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object DBText7: TDBText
          Left = 104
          Top = 248
          Width = 50
          Height = 13
          AutoSize = True
          DataField = 'FAX'
          DataSource = dmTelaGeralModalLimiteCredito.dtsCliente
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object DBText8: TDBText
          Left = 104
          Top = 224
          Width = 50
          Height = 13
          AutoSize = True
          DataField = 'TELEFONE'
          DataSource = dmTelaGeralModalLimiteCredito.dtsCliente
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object DBText9: TDBText
          Left = 104
          Top = 199
          Width = 50
          Height = 13
          AutoSize = True
          DataField = 'CEP'
          DataSource = dmTelaGeralModalLimiteCredito.dtsCliente
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object DBText10: TDBText
          Left = 456
          Top = 175
          Width = 57
          Height = 13
          AutoSize = True
          DataField = 'BAIRRO'
          DataSource = dmTelaGeralModalLimiteCredito.dtsCliente
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object DBText18: TDBText
          Left = 280
          Top = 175
          Width = 57
          Height = 13
          AutoSize = True
          DataField = 'COMPLEMENTO'
          DataSource = dmTelaGeralModalLimiteCredito.dtsCliente
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object DBText17: TDBText
          Left = 104
          Top = 175
          Width = 57
          Height = 13
          AutoSize = True
          DataField = 'NUMERO'
          DataSource = dmTelaGeralModalLimiteCredito.dtsCliente
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object DBText16: TDBText
          Left = 104
          Top = 151
          Width = 57
          Height = 13
          AutoSize = True
          DataField = 'RUA'
          DataSource = dmTelaGeralModalLimiteCredito.dtsCliente
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object DBText15: TDBText
          Left = 496
          Top = 127
          Width = 57
          Height = 13
          AutoSize = True
          DataField = 'INSCRESTADUAL'
          DataSource = dmTelaGeralModalLimiteCredito.dtsCliente
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object DBText14: TDBText
          Left = 104
          Top = 127
          Width = 57
          Height = 13
          AutoSize = True
          DataField = 'CGCCFO'
          DataSource = dmTelaGeralModalLimiteCredito.dtsCliente
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object DBText13: TDBText
          Left = 104
          Top = 104
          Width = 57
          Height = 13
          AutoSize = True
          DataField = 'NOME'
          DataSource = dmTelaGeralModalLimiteCredito.dtsCliente
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object DBText12: TDBText
          Left = 104
          Top = 80
          Width = 57
          Height = 13
          AutoSize = True
          DataField = 'NOMEFANTASIA'
          DataSource = dmTelaGeralModalLimiteCredito.dtsCliente
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object DBText11: TDBText
          Left = 104
          Top = 55
          Width = 57
          Height = 13
          AutoSize = True
          DataField = 'CODCFO'
          DataSource = dmTelaGeralModalLimiteCredito.dtsCliente
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label4: TLabel
          Left = 16
          Top = 127
          Width = 73
          Height = 13
          Caption = 'CNPJ/CPF/CEI:'
        end
        object Label5: TLabel
          Left = 16
          Top = 104
          Width = 31
          Height = 13
          Caption = 'Nome:'
        end
        object Label6: TLabel
          Left = 16
          Top = 80
          Width = 75
          Height = 13
          Caption = 'Nome Fantasia:'
        end
        object Label7: TLabel
          Left = 16
          Top = 296
          Width = 43
          Height = 13
          Caption = 'Contato:'
        end
        object Label8: TLabel
          Left = 248
          Top = 248
          Width = 32
          Height = 13
          Caption = 'E-Mail:'
        end
        object Label9: TLabel
          Left = 16
          Top = 272
          Width = 37
          Height = 13
          Caption = 'Celular:'
        end
        object Label10: TLabel
          Left = 16
          Top = 248
          Width = 22
          Height = 13
          Caption = 'Fax:'
        end
        object Label11: TLabel
          Left = 16
          Top = 224
          Width = 46
          Height = 13
          Caption = 'Telefone:'
        end
        object Label12: TLabel
          Left = 552
          Top = 199
          Width = 23
          Height = 13
          Caption = 'Pa'#237's:'
        end
        object Label13: TLabel
          Left = 416
          Top = 199
          Width = 17
          Height = 13
          Caption = 'UF:'
        end
        object Label14: TLabel
          Left = 208
          Top = 199
          Width = 37
          Height = 13
          Caption = 'Cidade:'
        end
        object Label15: TLabel
          Left = 16
          Top = 199
          Width = 23
          Height = 13
          Caption = 'CEP:'
        end
        object Label16: TLabel
          Left = 416
          Top = 175
          Width = 32
          Height = 13
          Caption = 'Bairro:'
        end
        object Label17: TLabel
          Left = 208
          Top = 175
          Width = 69
          Height = 13
          Caption = 'Complemento:'
        end
        object Label18: TLabel
          Left = 16
          Top = 175
          Width = 41
          Height = 13
          Caption = 'N'#250'mero:'
        end
        object Label19: TLabel
          Left = 16
          Top = 151
          Width = 23
          Height = 13
          Caption = 'Rua:'
        end
        object Label20: TLabel
          Left = 16
          Top = 55
          Width = 79
          Height = 13
          Caption = 'C'#243'digo Cli./For.:'
        end
        object Label21: TLabel
          Left = 416
          Top = 127
          Width = 76
          Height = 13
          Caption = 'Inscr. Estadual:'
        end
        object GroupBox1: TGroupBox
          Left = 0
          Top = 321
          Width = 894
          Height = 113
          Align = alBottom
          Caption = ' Serasa '
          TabOrder = 0
          Visible = False
          object dbSerasa: TDBMemo
            Left = 2
            Top = 15
            Width = 890
            Height = 96
            Align = alClient
            Color = clBtnFace
            DataField = 'MSGSERASA'
            DataSource = dmTelaGeralModalLimiteCredito.dtsSerasa
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
            ReadOnly = True
            TabOrder = 0
          end
        end
        object Panel1: TPanel
          Left = 0
          Top = 0
          Width = 894
          Height = 35
          Align = alTop
          BevelInner = bvLowered
          TabOrder = 1
          object sbPesquisa: TJvSpeedButton
            Left = 359
            Top = 6
            Width = 25
            Height = 23
            Hint = 'Pesquisar'
            Flat = True
            Glyph.Data = {
              42020000424D4202000000000000420000002800000010000000100000000100
              10000300000000020000120B0000120B00000000000000000000007C0000E003
              00001F000000FF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7F
              FF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7F
              DE7BFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FBD77F75E
              734EB556BD77FF7FFF7FFF7FDE7B9C737B6F9C73FF7FBD777B6FD65EAA41473D
              73569452D65AFF7FDE7B5A6BD65AB456B456724EB556B556734A893D2441A655
              2B665A6BF75EDE7BD65AD55A1A63DD52DE4EFC56B65694521863185F2B626976
              286AD55E5B6B1863B6565A6BBD4ADF42FF46BF42DF4AD75694529D6FF46AA659
              CA493967FF7FB65638671B5FFE4A7F577F575F4FDF42DE4ED65A185FB55A7256
              BD77FF7FFF7FF75E5A6B3B633E4FBF5F9F5B7F573F4FBF42FA569352D65AFF7B
              FF7FFF7FFF7F18637B6F5B6B3D53DF67BF639F5B5F53BF42DB567352BD77FF7F
              FF7FFF7FFF7F5A6B9C73BC771B5B7F5BBF5F9F5B5F53BF3EDA56B55AFF7FFF7F
              FF7FFF7FFF7F9C737B6FFF7F9C77FB561E4B3F4FDF42BE4AF85E1763FF7FFF7F
              FF7FFF7FFF7FFF7F7B6FBD77FF7F9C733B63FC56FC56185FF75EDE7BFF7FFF7F
              FF7FFF7FFF7FFF7FFF7F7B6F5A6B7B6F5A6B386717635A6BDE7BFF7FFF7FFF7F
              FF7FFF7FFF7FFF7FFF7FFF7FDE7BBD77BD77BD77DE7BFF7FFF7FFF7FFF7FFF7F
              FF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7F
              FF7FFF7FFF7F}
            OnClick = sbPesquisaClick
          end
          object Label1: TLabel
            Left = 8
            Top = 11
            Width = 53
            Height = 13
            Caption = 'Data Inicial'
          end
          object Label2: TLabel
            Left = 184
            Top = 11
            Width = 48
            Height = 13
            Caption = 'Data Final'
          end
          object deDataInicial: TJvDateEdit
            Left = 72
            Top = 7
            Width = 102
            Height = 21
            Date = 39814.000000000000000000
            ShowNullDate = False
            TabOrder = 0
          end
          object deDataFinal: TJvDateEdit
            Left = 248
            Top = 7
            Width = 94
            Height = 21
            Date = 41274.000000000000000000
            ShowNullDate = False
            TabOrder = 1
          end
        end
      end
      object TabSheet2: TTabSheet
        Caption = 'Movimenta'#231#227'o'
        ImageIndex = 1
        TabVisible = False
        object Panel2: TPanel
          Left = 0
          Top = 0
          Width = 894
          Height = 35
          Align = alTop
          BevelInner = bvLowered
          TabOrder = 0
          object sbFiltroMov: TJvSpeedButton
            Left = 6
            Top = 5
            Width = 25
            Height = 25
            Flat = True
            Glyph.Data = {
              42020000424D4202000000000000420000002800000010000000100000000100
              10000300000000020000120B0000120B00000000000000000000007C0000E003
              00001F000000FF7FFF7FFF7F5A6B52465A6BFF7F5A7FDE7FFF7FFF7FFF7FFF7F
              FF7FFF7FFF7FFF7FFF7FFF7F524ACF31534AFF7FF67ED57E9C7FFF7FFF7FFF7F
              FF7FFF7FFF7FFF7FFF7FFF7F185F5346113EDE7BFF7FF67E597FFF7FFF7FFF7F
              FF7FFF7FFF7FFF7FFF7FFF7FDE77103EAE315246BD73BD7F7A7FFF7FFF7FFF7F
              FF7FFF7FFF7FFF7FFF7FFF7F7B6F103EF8565342EF39B5529C6FFF7FFF7FFF7F
              FF7FFF7FFF7FFF7FFF7FFF7F734ED7561A5FF95AB64E5342F0399452BD73FF7F
              FF7FFF7FFF7FFF7FFF7F7B6F734A3A63F95AF95AF95AD852B64E323ECE353246
              7B6FFF7FFF7FFF7FFF7F944ED75A5B67195FD752954A113ECF35F039113A8D2D
              AE35185FFF7FFF7F7B6F734A5B67954E113E113E944ED7563A63195F195B195B
              F8563142BD77FF7F734E944E734A944EF75A7B6B9C6F7B6B195F744AEF35AF31
              313E6B29B5565A6B6B29D65ADE77FF7F7C6BF75A32428C2D0819E8182B21CF31
              CF35091DB5523246D656FF7FDE7BB5568C2D0919E8142A1DAE2D113AF0358D2D
              4B299552DE7B52465A67F75A8D2D091D4C25AE2DF035113ECF356B258D2D3142
              7B6BFF7FFF7FB5524B25AD2DCF35F039CF35AE316C296B29CE35B5527B6FFF7F
              FF7FFF7FFF7F3967081D4B256B296C29AE35324694525A67DE7BFF7FFF7FFF7F
              FF7FFF7FFF7FFF7F7B6F196339677B6FBD77FF7FFF7FFF7FFF7FFF7FFF7FFF7F
              FF7FFF7FFF7F}
          end
          object sbPesquisa1: TJvSpeedButton
            Left = 679
            Top = 6
            Width = 25
            Height = 23
            Hint = 'Pesquisar'
            Flat = True
            Glyph.Data = {
              42020000424D4202000000000000420000002800000010000000100000000100
              10000300000000020000120B0000120B00000000000000000000007C0000E003
              00001F000000FF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7F
              FF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7F
              DE7BFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FBD77F75E
              734EB556BD77FF7FFF7FFF7FDE7B9C737B6F9C73FF7FBD777B6FD65EAA41473D
              73569452D65AFF7FDE7B5A6BD65AB456B456724EB556B556734A893D2441A655
              2B665A6BF75EDE7BD65AD55A1A63DD52DE4EFC56B65694521863185F2B626976
              286AD55E5B6B1863B6565A6BBD4ADF42FF46BF42DF4AD75694529D6FF46AA659
              CA493967FF7FB65638671B5FFE4A7F577F575F4FDF42DE4ED65A185FB55A7256
              BD77FF7FFF7FF75E5A6B3B633E4FBF5F9F5B7F573F4FBF42FA569352D65AFF7B
              FF7FFF7FFF7F18637B6F5B6B3D53DF67BF639F5B5F53BF42DB567352BD77FF7F
              FF7FFF7FFF7F5A6B9C73BC771B5B7F5BBF5F9F5B5F53BF3EDA56B55AFF7FFF7F
              FF7FFF7FFF7F9C737B6FFF7F9C77FB561E4B3F4FDF42BE4AF85E1763FF7FFF7F
              FF7FFF7FFF7FFF7F7B6FBD77FF7F9C733B63FC56FC56185FF75EDE7BFF7FFF7F
              FF7FFF7FFF7FFF7FFF7F7B6F5A6B7B6F5A6B386717635A6BDE7BFF7FFF7FFF7F
              FF7FFF7FFF7FFF7FFF7FFF7FDE7BBD77BD77BD77DE7BFF7FFF7FFF7FFF7FFF7F
              FF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7F
              FF7FFF7FFF7F}
          end
          object Label22: TLabel
            Left = 64
            Top = 11
            Width = 53
            Height = 13
            Caption = 'Data Inicial'
          end
          object Label23: TLabel
            Left = 240
            Top = 11
            Width = 48
            Height = 13
            Caption = 'Data Final'
          end
          object sbAlterarItens: TJvSpeedButton
            Left = 35
            Top = 5
            Width = 25
            Height = 25
            Hint = 'Alterar Colunas de Pedidos'
            Flat = True
            Glyph.Data = {
              36090000424D3609000000000000360000002800000018000000180000000100
              2000000000000009000000000000000000000000000000000000FFFFFF00F5F5
              F500D4D4D400BDBDBD00CCCCCC00E6E6E600F6F6F600FEFEFE00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00DDDEDF00547B
              9300277CB100257FB6002E6B9000526D7C00848C9100B3B3B300D4D4D400EDED
              ED00F9FAFA00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00488AB3003996
              E0004DAEEF0058ADE8004BB5F80045ADEC003397D200297AAB00356886006073
              800094979A00BEBEBE00DDDDDD00F2F2F200FBFBFC00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF003B85B6003D9A
              E7004AA7E900E6947600D19C8D00A0929B0074A3C8005AB9F30052BFFC0048B0
              EA002C7CA8002B678900416478006E7C8500A3A4A400CCCCCC00F3F3F300FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF003B86B7003F9B
              E70047A3E600EDBCAB00FFFFFB00FFF3E900FBCDBD00E8A58F00C08C81009493
              A3005A89A8004D94BC004893BC003B85AB002A71980037607800A1A2A200F3F3
              F300FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF003B87B6003F9C
              E70045A0E400EDBEAB00E7E3EC009793CC00FFF9E400FEF2E500FFF5EB00FBE1
              D600B78C8100A36F6300876563006A748400558EAD004C9FC80037698500CFCF
              CF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF003C88B800409D
              E800429DE300EEC0AE00FDFDF6005259CA007074CC00373EC300FFF1D800F2DC
              C800BCA99A00BCADA200BAADA600B89D9400BE6F59007EB0C9002F86B400C5C5
              C500FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF003D88B700419E
              E900409AE100EFC2B000F2F2F3004753D000081ED100D2CFD500FFDBC600D3A0
              8A0071676000C4B6AF00E6CDBA00F7D1B000FBD1C3007FA6BD003086B400C5C5
              C500FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF003E89B900429E
              E9003E97E000EFC6B200F2F0F500A6A6DA00D9D4E5003B41BF00FFF8E500C9BE
              B100456A890072BEFF00978BA200D1533400E16745007BADC7002F86B400C6C6
              C600FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF003F8AB80042A0
              E9003B93DF00F0C7B500FFFDFB00E5F0DF008CCA8A00F5EEED00FFF2E700F3E9
              DD0072BBFD00B2909B00FD8D6500DE5E3B00D6492400B2766E002D85B600C5C5
              C500FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00408BBA0043A2
              EA003790DD00F0CAB700FDFDFD006FCB7D0031CC5100EFEEE600FFF4EA00FEF7
              EB0093A2C300FC926900F8906D00F8926E00DE5F3C00D94A240092564F009D9D
              9D00F2F2F200FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00408CB90044A2
              EA00358DDB00F0CDB900F6F9F600DBEADB0086D7950085D89500FFE4DB00FBB7
              9D00EBA98B00FECBA500F8947000F9916D00F8926E00DE5D3B00D94B2800A856
              4000A5A5A500F1F1F100FFFFFF00FFFFFF00FFFFFF00FFFFFF00418DBA0044A3
              EB003289DA00F1CFBC00FFFEFE00FFFDFB00FDFAFB0083D19000C7DFC600FFFA
              F500F4C8B500FAC29A00FEC9A200F8947000F9916D00F8926E00DE5D3A00D64D
              2900A6564200A6A6A600F0F0F000FFFFFF00FFFFFF00FFFFFF00418DBA0046A4
              EB002F86D800F2D2BE00FFFEFF00EAF2E9009DD19E00FFFEFF00E3EBDE00FFF8
              F200FFF8F000F3C5B100FAC29B00FEC8A200F8947000F9916D00F8926E00DD5C
              3900D64A27009A61510093939200E1E1E100FFFFFF00FFFFFF00428EBB0047A5
              EC002D82D700F2D4C100FFFFFF0077CD86002EC74D00F2F3EF00FFFAF700FFFC
              F800FFF8F200FFF7F000F3C3B000FAC29B00FEC8A100F8946F00FA916C00E88D
              6F00B39F9500828AB3005E649E0098989700F3F3F300FFFFFF00438FBA0048A6
              EC002980D400F4D7C300F6F9F700C9E4CC0077D68C0091DBA200FFE8E100FAB7
              9F00FBC5B000FCDED000FEF5ED00F3C6B200FAC39C00FEC8A100EA927200C5C1
              BF005363CF001C49FB000C3DFF0034409A00AAAAAA00F5F5F5004490BC0048A7
              EC00277BD200F4D8C500FFFFFF00FFFFFF00FAFAF90072CF8700D4E8D500FFFE
              FD00FEF3ED00FBD8C900FBBDA500FDDACA00F1C1B000FCC29700DDD4C800717D
              D7004C70FF003860FF00214EFF000639FF003E479700D3D3D3004491BD0048A8
              ED002478D000F9DFC700BCBBBB00CAC8C800E0DFDF00FCFBFB00D9E9D900FFFF
              FD00FFFBF800FFF9F500FFF9F400FFF7F100FCDDD1009F868800B6B5CA00708A
              F8006583FF00456AFF001442FF001140FF002E47C900E2E2E2004F93BA005DC1
              F9002077D300829EBF00B1ADAC00DBDBDB00CECDCC00C0BEBE00C1BFBE00D0CF
              CD00EBEAE900FEFCF900FFFCF600FFF7F100FFDCCE006D9EC5007C90BA008EA2
              FA007994FF003A61FF00355DFF003760FF008F90AF00FCFCFC00D0E0EA00318D
              BF0050B2ED002E8EE4007796B500E8E6E500D2D1D100D4D3D200E0DFDF00DEDD
              DD00CECDCC00C2C0BE00C5C2BF00DAD8D400FDDDCF0073A1CA00277DAB007877
              A700859DFB006786FF006A88FF007C82B800F8F8F800FFFFFF00FFFFFF00E8F0
              F5008BB5CD004E93BB003189BB008B9EA800CDCFCE00B9B7B600C4C2C200CCCB
              CA00D5D4D400DFDFDE00E8E8E800C5C5C500F2C4AE0071A1CA00287BAF00C7C7
              C700A7A8CE008D95DF00B2B2CA00FDFDFD00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00F4F8FA00BAD2E10097A5AD00B4B2B000A6A4A200B2B0
              AF00BBBAB900D0CFCF00EFEEEE00C5C4C4008D94A60061A6DD00287BB000D1D1
              D100FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00E5E3E300C7C5C400D7D6D600C9C8
              C700B2B0AF009E9F9F007692A3006497BB00389BE5002483C1007598AD00F9F9
              F900FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F9F9F900D8D7D700BFBE
              BD00C3C3C200AAADAE00CAD0D50094BBD20090ACBC00E0E6EA00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00}
          end
          object deDataInicial1: TJvDateEdit
            Left = 128
            Top = 7
            Width = 105
            Height = 21
            ShowNullDate = False
            TabOrder = 0
          end
          object deDataFinal1: TJvDateEdit
            Left = 304
            Top = 7
            Width = 97
            Height = 21
            ShowNullDate = False
            TabOrder = 1
          end
          object cbPesquisaMov: TComboBox
            Left = 409
            Top = 7
            Width = 128
            Height = 21
            Hint = 'Campo da Pesquisa'
            ParentShowHint = False
            ShowHint = True
            TabOrder = 2
            Items.Strings = (
              '')
          end
          object ePesquisaMov: TEdit
            Left = 544
            Top = 7
            Width = 129
            Height = 21
            Hint = 'Valor da Pesquisa'
            ParentShowHint = False
            ShowHint = True
            TabOrder = 3
          end
        end
        object Panel3: TPanel
          Left = 0
          Top = 360
          Width = 894
          Height = 74
          Align = alBottom
          BevelInner = bvLowered
          TabOrder = 1
          object lbMensagem: TLabel
            Left = 9
            Top = 53
            Width = 5
            Height = 13
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clRed
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object rbEmAberto: TRadioButton
            Left = 528
            Top = 24
            Width = 81
            Height = 17
            Caption = 'Em Aberto'
            TabOrder = 0
          end
          object rbFinalizado: TRadioButton
            Left = 608
            Top = 24
            Width = 72
            Height = 17
            Caption = 'Finalizado'
            TabOrder = 1
          end
          object rbTodos: TRadioButton
            Left = 685
            Top = 24
            Width = 75
            Height = 17
            Caption = 'Todos'
            Checked = True
            TabOrder = 2
            TabStop = True
          end
        end
        object pMovimento: TPanel
          Left = 2
          Top = 36
          Width = 577
          Height = 312
          TabOrder = 2
          Visible = False
          object Pane: TPanel
            Left = 1
            Top = 1
            Width = 575
            Height = 35
            Align = alTop
            BevelInner = bvLowered
            TabOrder = 0
            object Label24: TLabel
              Left = 293
              Top = 3
              Width = 91
              Height = 29
              Caption = 'Entrada'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -24
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object Label25: TLabel
              Left = 5
              Top = 3
              Width = 68
              Height = 29
              Caption = 'Sa'#237'da'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -24
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object sbConfirmaMov: TJvSpeedButton
              Left = 536
              Top = 5
              Width = 25
              Height = 25
              Flat = True
              Glyph.Data = {
                76010000424D7601000000000000760000002800000020000000100000000100
                04000000000000010000120B0000120B00001000000000000000000000000000
                800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
                FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00555555555555
                555555555555555555555555555555555555555555FF55555555555559055555
                55555555577FF5555555555599905555555555557777F5555555555599905555
                555555557777FF5555555559999905555555555777777F555555559999990555
                5555557777777FF5555557990599905555555777757777F55555790555599055
                55557775555777FF5555555555599905555555555557777F5555555555559905
                555555555555777FF5555555555559905555555555555777FF55555555555579
                05555555555555777FF5555555555557905555555555555777FF555555555555
                5990555555555555577755555555555555555555555555555555}
              NumGlyphs = 2
            end
          end
          object cxGrid1: TcxGrid
            Left = 1
            Top = 36
            Width = 298
            Height = 275
            Align = alLeft
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 1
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
            end
            object cxGrid1Level1: TcxGridLevel
              GridView = cxGrid1DBTableView1
            end
          end
          object cxGrid2: TcxGrid
            Left = 299
            Top = 36
            Width = 277
            Height = 275
            Align = alRight
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 2
            object cxGridDBTableView1: TcxGridDBTableView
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
            end
            object cxGridLevel1: TcxGridLevel
              GridView = cxGridDBTableView1
            end
          end
        end
        object cxGrid3: TcxGrid
          Left = 0
          Top = 35
          Width = 894
          Height = 325
          Align = alClient
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 3
          object cxGridDBTableView2: TcxGridDBTableView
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
          end
          object cxGridLevel2: TcxGridLevel
            GridView = cxGridDBTableView2
          end
        end
      end
      object TabSheet3: TTabSheet
        Caption = 'Lan'#231'amentos'
        ImageIndex = 2
        object Panel4: TPanel
          Left = 0
          Top = 0
          Width = 894
          Height = 81
          Align = alTop
          BevelInner = bvRaised
          BevelOuter = bvLowered
          TabOrder = 0
          object Label26: TLabel
            Left = 6
            Top = 37
            Width = 150
            Height = 13
            Caption = 'Data do Cadastro ( 1'#186' Compra ):'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
          end
          object Label27: TLabel
            Left = 162
            Top = 37
            Width = 112
            Height = 13
            Caption = 'Data da '#218'ltima Compra:'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
          end
          object Label28: TLabel
            Left = 293
            Top = 37
            Width = 113
            Height = 13
            Caption = 'Valor da '#218'ltima Compra:'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
          end
          object Label29: TLabel
            Left = 423
            Top = 37
            Width = 68
            Height = 13
            Caption = 'Maior Compra:'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
          end
          object Label30: TLabel
            Left = 550
            Top = 37
            Width = 153
            Height = 13
            Caption = 'Maior Acumulo: M'#234's/Ano - Valor'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
          end
          object Label31: TLabel
            Left = 714
            Top = 37
            Width = 53
            Height = 13
            Caption = 'Qtde Total:'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
            Visible = False
          end
          object lMesAno: TLabel
            Left = 553
            Top = 56
            Width = 5
            Height = 13
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
            Visible = False
          end
          object lClienteLim: TLabel
            Left = 7
            Top = 12
            Width = 6
            Height = 20
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -16
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object edVlUltCompra: TJvValidateEdit
            Left = 293
            Top = 52
            Width = 121
            Height = 21
            CriticalPoints.MaxValueIncluded = False
            CriticalPoints.MinValueIncluded = False
            DisplayFormat = dfFloat
            DecimalPlaces = 2
            Enabled = False
            TabOrder = 2
          end
          object edMaiorCompra: TJvValidateEdit
            Left = 423
            Top = 52
            Width = 121
            Height = 21
            CriticalPoints.MaxValueIncluded = False
            CriticalPoints.MinValueIncluded = False
            DisplayFormat = dfFloat
            DecimalPlaces = 2
            Enabled = False
            TabOrder = 3
          end
          object edMaiorAcumulo: TJvValidateEdit
            Left = 622
            Top = 52
            Width = 83
            Height = 21
            CriticalPoints.MaxValueIncluded = False
            CriticalPoints.MinValueIncluded = False
            DisplayFormat = dfFloat
            DecimalPlaces = 2
            Enabled = False
            TabOrder = 4
          end
          object edQtdeTot: TJvValidateEdit
            Left = 714
            Top = 52
            Width = 121
            Height = 21
            CriticalPoints.MaxValueIncluded = False
            CriticalPoints.MinValueIncluded = False
            DisplayFormat = dfFloat
            DecimalPlaces = 2
            Enabled = False
            TabOrder = 5
            Visible = False
          end
          object edDataCadastro: TJvDateEdit
            Left = 6
            Top = 52
            Width = 147
            Height = 21
            Enabled = False
            ShowNullDate = False
            TabOrder = 0
          end
          object edDataUltcompra: TJvDateEdit
            Left = 162
            Top = 52
            Width = 121
            Height = 21
            Enabled = False
            ShowNullDate = False
            TabOrder = 1
          end
        end
        object rgFiltro: TRadioGroup
          Left = 0
          Top = 81
          Width = 894
          Height = 33
          Align = alTop
          Columns = 5
          ItemIndex = 2
          Items.Strings = (
            'Todos'
            'Em Aberto N'#227'o Vencido'
            'Em Aberto Vencido'
            'Baixados com Atraso'
            'Baixados')
          TabOrder = 1
          OnClick = rgFiltroClick
        end
        object GroupBox2: TGroupBox
          Left = 0
          Top = 397
          Width = 894
          Height = 37
          Align = alBottom
          Caption = ' Mensagem / Total'
          TabOrder = 2
          Visible = False
          object lMensagem1: TLabel
            Left = 145
            Top = 16
            Width = 5
            Height = 13
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clRed
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object Label32: TLabel
            Left = 512
            Top = 16
            Width = 100
            Height = 13
            Caption = 'Limite de Cr'#233'dito:'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clRed
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
            Visible = False
          end
          object lbLimite: TLabel
            Left = 616
            Top = 16
            Width = 89
            Height = 13
            AutoSize = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clRed
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
            Visible = False
          end
          object veTotal: TJvValidateEdit
            Left = 7
            Top = 14
            Width = 121
            Height = 14
            BorderStyle = bsNone
            Color = clBtnFace
            CriticalPoints.MaxValueIncluded = False
            CriticalPoints.MinValueIncluded = False
            DisplayFormat = dfFloat
            DecimalPlaces = 2
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
            ReadOnly = True
            TabOrder = 0
          end
        end
        object cxGrid4: TcxGrid
          Left = 0
          Top = 114
          Width = 894
          Height = 283
          Align = alClient
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 3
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
            DataController.DataSource = dmTelaGeralModalLimiteCredito.dtsFinanceiro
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
            object cxGridDBTableView3COLIGADA: TcxGridDBColumn
              DataBinding.FieldName = 'COLIGADA'
            end
            object cxGridDBTableView3DUPLICATAS: TcxGridDBColumn
              DataBinding.FieldName = 'DUPLICATAS'
            end
            object cxGridDBTableView3REF: TcxGridDBColumn
              DataBinding.FieldName = 'REF'
            end
            object cxGridDBTableView3EMISSAO: TcxGridDBColumn
              DataBinding.FieldName = 'EMISSAO'
              Width = 100
            end
            object cxGridDBTableView3DATAVENCIMENTO: TcxGridDBColumn
              DataBinding.FieldName = 'DATAVENCIMENTO'
              Width = 99
            end
            object cxGridDBTableView3DATABAIXA: TcxGridDBColumn
              DataBinding.FieldName = 'DATABAIXA'
              Width = 109
            end
            object cxGridDBTableView3DIAS: TcxGridDBColumn
              DataBinding.FieldName = 'DIAS'
            end
            object cxGridDBTableView3LIQUIDO: TcxGridDBColumn
              DataBinding.FieldName = 'LIQUIDO'
            end
            object cxGridDBTableView3PAGO: TcxGridDBColumn
              DataBinding.FieldName = 'PAGO'
            end
            object cxGridDBTableView3HISTORICO: TcxGridDBColumn
              DataBinding.FieldName = 'HISTORICO'
            end
          end
          object cxGridLevel3: TcxGridLevel
            GridView = cxGridDBTableView3
          end
        end
      end
      object TabSheet4: TTabSheet
        Caption = 'Hist'#243'rico Financeiro'
        ImageIndex = 3
        object lNomeCliente: TLabel
          Left = 7
          Top = 10
          Width = 6
          Height = 20
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object GroupBox4: TGroupBox
          Left = 368
          Top = 40
          Width = 329
          Height = 289
          Caption = 'Compras'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 0
          object Label33: TLabel
            Left = 16
            Top = 32
            Width = 58
            Height = 13
            Caption = 'Descri'#231#227'o'
          end
          object Label34: TLabel
            Left = 208
            Top = 32
            Width = 43
            Height = 13
            Caption = 'Valores'
          end
          object Label43: TLabel
            Left = 16
            Top = 48
            Width = 305
            Height = 13
            Caption = 
              '----------------------------------------------------------------' +
              '------------'
          end
          object Label44: TLabel
            Left = 16
            Top = 64
            Width = 92
            Height = 13
            Caption = 'Primeira Compra'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object Label45: TLabel
            Left = 16
            Top = 80
            Width = 78
            Height = 13
            Caption = 'Maior Compra'
          end
          object Label46: TLabel
            Left = 16
            Top = 96
            Width = 82
            Height = 13
            Caption = 'Ultima Compra'
          end
          object DBText19: TDBText
            Left = 224
            Top = 64
            Width = 89
            Height = 17
            Alignment = taRightJustify
            DataField = 'LIQUIDO'
            DataSource = dmTelaGeralModalLimiteCredito.dtsPrimeiraCompra
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
          end
          object DBText20: TDBText
            Left = 224
            Top = 80
            Width = 89
            Height = 17
            Alignment = taRightJustify
            DataField = 'LIQUIDO'
            DataSource = dmTelaGeralModalLimiteCredito.dtsMaiorCompra
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
          end
          object DBText21: TDBText
            Left = 224
            Top = 96
            Width = 89
            Height = 17
            Alignment = taRightJustify
            DataField = 'LIQUIDO'
            DataSource = dmTelaGeralModalLimiteCredito.dtsUltimaCompra
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
          end
          object Shape1: TShape
            Left = 8
            Top = 112
            Width = 313
            Height = 169
            Brush.Color = clBtnFace
          end
          object Label47: TLabel
            Left = 16
            Top = 120
            Width = 188
            Height = 13
            Caption = 'Limite de Cr'#233'dito.......................'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object Label48: TLabel
            Left = 16
            Top = 137
            Width = 58
            Height = 13
            Caption = 'Descri'#231#227'o'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object Label49: TLabel
            Left = 16
            Top = 150
            Width = 301
            Height = 13
            Caption = 
              '----------------------------------------------------------------' +
              '-----------'
          end
          object DBText22: TDBText
            Left = 208
            Top = 120
            Width = 105
            Height = 17
            Alignment = taRightJustify
            DataField = 'LIMITE'
            DataSource = dmTelaGeralModalLimiteCredito.dtsLimite
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
          end
          object Label50: TLabel
            Left = 208
            Top = 137
            Width = 43
            Height = 13
            Caption = 'Valores'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object Label51: TLabel
            Left = 16
            Top = 246
            Width = 301
            Height = 13
            Caption = 
              '----------------------------------------------------------------' +
              '-----------'
          end
          object Label52: TLabel
            Left = 16
            Top = 168
            Width = 110
            Height = 13
            Caption = 'Pedidos Pendentes'
          end
          object Label53: TLabel
            Left = 16
            Top = 184
            Width = 87
            Height = 13
            Caption = 'Dupl. Vencidas'
          end
          object Label54: TLabel
            Left = 16
            Top = 200
            Width = 87
            Height = 13
            Caption = 'Dupl. A Vencer'
          end
          object Label55: TLabel
            Left = 16
            Top = 216
            Width = 81
            Height = 13
            Caption = 'Cheques Dev.'
            Visible = False
          end
          object Label56: TLabel
            Left = 16
            Top = 232
            Width = 73
            Height = 13
            Caption = 'Cheques Pr'#233
            Visible = False
          end
          object Label58: TLabel
            Left = 16
            Top = 256
            Width = 99
            Height = 13
            Caption = 'Limite Dispon'#237'vel'
          end
          object DBText23: TDBText
            Left = 224
            Top = 168
            Width = 89
            Height = 17
            Alignment = taRightJustify
            DataField = 'VALOR'
            DataSource = dmTelaGeralModalLimiteCredito.dtsPedidosPendentes
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
          end
          object DBText24: TDBText
            Left = 224
            Top = 184
            Width = 89
            Height = 17
            Alignment = taRightJustify
            DataField = 'VENCIDAS'
            DataSource = dmTelaGeralModalLimiteCredito.dtsDupVencida
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
          end
          object DBText26: TDBText
            Left = 224
            Top = 200
            Width = 89
            Height = 17
            Alignment = taRightJustify
            DataField = 'AVENCER'
            DataSource = dmTelaGeralModalLimiteCredito.dtsDupVencer
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
          end
          object DBText27: TDBText
            Left = 224
            Top = 216
            Width = 89
            Height = 17
            Alignment = taRightJustify
            DataField = 'CHEQUEDEVOLVIDO'
            DataSource = dmTelaGeralModalLimiteCredito.dtsChequeDev
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
            Visible = False
          end
          object DBText28: TDBText
            Left = 224
            Top = 232
            Width = 89
            Height = 17
            Alignment = taRightJustify
            DataField = 'CHEQUEPRE'
            DataSource = dmTelaGeralModalLimiteCredito.dtsChequePre
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
            Visible = False
          end
          object lblLimiteDisp: TLabel
            Left = 208
            Top = 256
            Width = 105
            Height = 13
            Alignment = taRightJustify
            AutoSize = False
            Caption = 'lblLimiteDisp'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
          end
        end
        object GroupBox3: TGroupBox
          Left = 16
          Top = 40
          Width = 329
          Height = 249
          Caption = ' Duplicatas '
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 1
          object Label35: TLabel
            Left = 16
            Top = 32
            Width = 58
            Height = 13
            Caption = 'Descri'#231#227'o'
          end
          object Label36: TLabel
            Left = 136
            Top = 32
            Width = 43
            Height = 13
            Caption = 'Valores'
          end
          object Label37: TLabel
            Left = 248
            Top = 32
            Width = 28
            Height = 13
            Caption = 'Qtde'
          end
          object Label38: TLabel
            Left = 16
            Top = 48
            Width = 305
            Height = 13
            Caption = 
              '----------------------------------------------------------------' +
              '------------'
          end
          object Label39: TLabel
            Left = 16
            Top = 64
            Width = 51
            Height = 13
            Caption = 'Quitadas'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object Label40: TLabel
            Left = 16
            Top = 88
            Width = 53
            Height = 13
            Caption = 'Vencidas'
          end
          object Label41: TLabel
            Left = 16
            Top = 112
            Width = 53
            Height = 13
            Caption = 'A Vencer'
          end
          object Label42: TLabel
            Left = 16
            Top = 128
            Width = 305
            Height = 13
            Caption = 
              '----------------------------------------------------------------' +
              '------------'
          end
          object Label57: TLabel
            Left = 16
            Top = 144
            Width = 30
            Height = 13
            Caption = 'Total'
          end
          object DBText25: TDBText
            Left = 136
            Top = 64
            Width = 89
            Height = 17
            Alignment = taRightJustify
            DataField = 'QUITADAS'
            DataSource = dmTelaGeralModalLimiteCredito.dtsDupQuitVal
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
          end
          object DBText29: TDBText
            Left = 248
            Top = 64
            Width = 65
            Height = 17
            Alignment = taRightJustify
            DataField = 'QTDE'
            DataSource = dmTelaGeralModalLimiteCredito.dtsDupQuitVal
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
          end
          object DBText30: TDBText
            Left = 136
            Top = 88
            Width = 89
            Height = 17
            Alignment = taRightJustify
            DataField = 'VENCIDAS'
            DataSource = dmTelaGeralModalLimiteCredito.dtsDupVencida
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
          end
          object DBText31: TDBText
            Left = 248
            Top = 88
            Width = 65
            Height = 17
            Alignment = taRightJustify
            DataField = 'QTDE'
            DataSource = dmTelaGeralModalLimiteCredito.dtsDupVencida
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
          end
          object DBText32: TDBText
            Left = 136
            Top = 112
            Width = 89
            Height = 17
            Alignment = taRightJustify
            DataField = 'AVENCER'
            DataSource = dmTelaGeralModalLimiteCredito.dtsDupVencer
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
          end
          object DBText33: TDBText
            Left = 248
            Top = 112
            Width = 65
            Height = 17
            Alignment = taRightJustify
            DataField = 'QTDE'
            DataSource = dmTelaGeralModalLimiteCredito.dtsDupVencer
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
          end
          object Label59: TLabel
            Left = 16
            Top = 184
            Width = 150
            Height = 13
            Caption = 'M'#233'dia de atraso (Em Dias)'
            Visible = False
          end
          object Label60: TLabel
            Left = 16
            Top = 208
            Width = 149
            Height = 13
            Caption = 'M'#233'dia de Compras Mensal'
            Visible = False
          end
          object DBText34: TDBText
            Left = 248
            Top = 208
            Width = 65
            Height = 17
            Alignment = taRightJustify
            DataField = 'VALOR'
            DataSource = dmTelaGeralModalLimiteCredito.dtsMediaComp
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
            Visible = False
          end
          object lblValorTotalDup: TLabel
            Left = 136
            Top = 144
            Width = 89
            Height = 13
            Alignment = taRightJustify
            AutoSize = False
            Caption = 'lblValorTotalDup'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
          end
          object lblQtdeTotalDup: TLabel
            Left = 248
            Top = 144
            Width = 68
            Height = 13
            Alignment = taRightJustify
            AutoSize = False
            Caption = 'lblQtdeTotalDup'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
          end
          object lblMediaAtrasoDias: TLabel
            Left = 224
            Top = 184
            Width = 89
            Height = 13
            Alignment = taRightJustify
            AutoSize = False
            Caption = 'lblMediaAtrasoDias'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
            Visible = False
          end
        end
        object GroupBox5: TGroupBox
          Left = 16
          Top = 304
          Width = 329
          Height = 81
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 2
          object Label62: TLabel
            Left = 16
            Top = 16
            Width = 45
            Height = 13
            Caption = 'Limite 1'
          end
          object DBText35: TDBText
            Left = 96
            Top = 16
            Width = 89
            Height = 17
            Alignment = taRightJustify
            DataField = 'LIMITE1'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
          end
          object vAlteraLimite1: TJvValidateEdit
            Left = 208
            Top = 12
            Width = 100
            Height = 21
            CriticalPoints.MaxValueIncluded = False
            CriticalPoints.MinValueIncluded = False
            DisplayFormat = dfFloat
            DecimalPlaces = 2
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
            TabOrder = 0
          end
          object btAtualizarLimites: TJvXPButton
            Left = 208
            Top = 45
            Width = 100
            Height = 26
            CustomHint = dmPrincipal.BalloonHint1
            Caption = 'Atualizar'
            TabOrder = 1
            Glyph.Data = {
              0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000012
              00000012080600000056CE8E570000000467414D410000B18F0BFC6105000000
              097048597300000B0C00000B0C013F4022C80000001874455874536F66747761
              72650041646F62652046697265776F726B734FB31F4E0000039849444154384F
              AD936D4C535718C72FCE6C66D902EA1496290C4645AC5043CB44696C0B8516A4
              56C5DA62C5B80C34ED86D6CA8B528A02C50EB1B4A52E20E5A552B08074650265
              1AD0C6CDB90CADF2C50D32A2D962967D59B27D58966DF1EFE9959662FCB89BFC
              EE3D795E7EE7DC9BE75200FE175E197C57702631698FA98029B328536416496C
              6E7D0A4551CB5FAEA3A84D2B62B21B56D3EBF044ACC8C0E11CEEBC9551EAC48E
              4F07917DC20D5185070555239054BA7F161F73B6BF9D713AED453D45E5A8BA6E
              A51559F94B4471A2FAF4AC32D7BF028D1B5CB50B826343C83DE98144E785F4CC
              248A8C3E68DBEFA2DAFE0D94BAC19E92C6916B6D230FB051DA94BA44C45339EF
              0B3543E01CEEBAB7ADD4D19F5C6896B2E4967D3B8E765F949EFAE25795F536F4
              4E3F2CA38FD0756316FDBE795C1C9941E0B543A2F87C637CE6110778EA3E5789
              F9DB13BB6A26E4C10DE8226AC35B5947EC9555EDBEDF3ABEFA119D37E6D03D35
              8FF383F7F1BEB87E7348942069CA63157D3E53EB9A136ADAA6C5C2939EEDE1A2
              20D13CFD21ABDB8FCB37E7611B9F459D731A8C9D8645D17A91419876B04D16DE
              F4329CFD66EE677D77FF1BBAF3048EA99FD0323A8BB3CEEF9120AE5B14BD976B
              88DC22B7283807AC8A7465AB626BB14DC12BED28DE54685226E41B97C5ED6C7A
              8D7DA0D57CBC6562E0B8C9DB5B76C1DBAB6EF6F62A6B87ED515CFDDA90289A57
              C35459A65077C50FAB6706F68947D0D97D489599D47179E728225A72BA20ABF8
              F569B1E2C6A4C09A0EC4086A98E51D77D03A3E07A7EF314CC37EB0F69BCBC29B
              82882BBFDC526EF77FD8E27DCA4E91DB26D78B1B7981389D5CC3AF61EA7BBE43
              F7E43C7AC8FB5BC8A9E4BAABDE77322A17866F1149F5B84273C97F34573BDCC2
              3ED4F12C3EFF5C5C20BE20AADD6C744DC3F5F5135A641BFB0167FBFD50367891
              59D23DC4909CDF15C1288E8916E8D7F1CB068C5B4B7ADC5C55DFDF645CE6C86C
              D00EFA162DA84DB5791E42DB7AFDA9AA79EC7103F956E59DF750DC7C1B52FD75
              E49009E7AAFAFF4AFFD8F127FB23C73F5CF50044DA6124EFBDB037D01F12A5EC
              3164C9AAAEFC4E4565A6930D36B2A43A6B81B6EF9782D3A3C8AF9E80F8941739
              15A3E0693CD8AE1EC4B6D2CB7F30F2F4E5A43B7020FA67A645EB0415AC651FC8
              B249702521899048C88C64E47C9228D45E62EE368C310B9B6E6E90345C8DE56B
              F4112B93D924FF262192B0280A12965C4388597806E4AB085184407E39E10DC2
              EB8488506FB8289C852B228C57D6BD00D4731EF1BF0F1E15DD8B000000004945
              4E44AE426082}
            ParentShowHint = False
            ShowHint = True
            OnClick = btAtualizarLimitesClick
          end
        end
      end
      object TabSheet5: TTabSheet
        Caption = 'Cliente Por CNPJ'
        ImageIndex = 4
        object lClientePorCNPJ: TLabel
          Left = 15
          Top = 18
          Width = 6
          Height = 20
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object cxGrid5: TcxGrid
          Left = 0
          Top = 0
          Width = 894
          Height = 434
          Align = alClient
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 0
          object cxGridDBTableView4: TcxGridDBTableView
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
            DataController.DataSource = dmTelaGeralModalLimiteCredito.dtsCliPorCNPJ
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
            object cxGridDBTableView4CODCFO: TcxGridDBColumn
              DataBinding.FieldName = 'CODCFO'
            end
            object cxGridDBTableView4NOME: TcxGridDBColumn
              DataBinding.FieldName = 'NOME'
            end
            object cxGridDBTableView4LIMITECREDITO: TcxGridDBColumn
              DataBinding.FieldName = 'LIMITECREDITO'
            end
            object cxGridDBTableView4A_VENCER: TcxGridDBColumn
              DataBinding.FieldName = 'A_VENCER'
            end
            object cxGridDBTableView4VENCIDO: TcxGridDBColumn
              DataBinding.FieldName = 'VENCIDO'
            end
            object cxGridDBTableView4SALDO: TcxGridDBColumn
              DataBinding.FieldName = 'SALDO'
            end
          end
          object cxGridLevel4: TcxGridLevel
            GridView = cxGridDBTableView4
          end
        end
      end
      object TabSheet6: TTabSheet
        Caption = 'Grupo Cliente/Fornecedor'
        ImageIndex = 5
        object Panel5: TPanel
          Left = 0
          Top = 0
          Width = 894
          Height = 32
          Align = alTop
          BevelInner = bvLowered
          TabOrder = 0
          object lGrupoCF: TLabel
            Left = 9
            Top = 6
            Width = 6
            Height = 20
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -16
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
          end
        end
        object cxGrid6: TcxGrid
          Left = 0
          Top = 32
          Width = 894
          Height = 402
          Align = alClient
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 1
          object cxGridDBTableView5: TcxGridDBTableView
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
            DataController.DataSource = dmTelaGeralModalLimiteCredito.dtsGrupoCliente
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
            object cxGridDBTableView5CODCFO: TcxGridDBColumn
              DataBinding.FieldName = 'CODCFO'
            end
            object cxGridDBTableView5GRUPOCF: TcxGridDBColumn
              DataBinding.FieldName = 'GRUPOCF'
            end
            object cxGridDBTableView5NOMEFANTASIA: TcxGridDBColumn
              DataBinding.FieldName = 'NOMEFANTASIA'
            end
            object cxGridDBTableView5LIMITECREDITO: TcxGridDBColumn
              DataBinding.FieldName = 'LIMITECREDITO'
            end
            object cxGridDBTableView5AVENCER: TcxGridDBColumn
              DataBinding.FieldName = 'AVENCER'
            end
            object cxGridDBTableView5VENCIDO: TcxGridDBColumn
              DataBinding.FieldName = 'VENCIDO'
            end
            object cxGridDBTableView5SALDOGERAL: TcxGridDBColumn
              DataBinding.FieldName = 'SALDOGERAL'
            end
            object cxGridDBTableView5CONSIGNADO: TcxGridDBColumn
              DataBinding.FieldName = 'CONSIGNADO'
            end
          end
          object cxGridLevel5: TcxGridLevel
            GridView = cxGridDBTableView5
          end
        end
      end
      object TabSheet7: TTabSheet
        Caption = 'Contatos'
        ImageIndex = 6
        object Panel6: TPanel
          Left = 0
          Top = 0
          Width = 894
          Height = 34
          Align = alTop
          BevelInner = bvLowered
          TabOrder = 0
          object lContatoPrincipal: TLabel
            Left = 133
            Top = 6
            Width = 6
            Height = 20
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -16
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object Panel9: TPanel
            Left = 2
            Top = 2
            Width = 120
            Height = 30
            ParentBackground = False
            ParentColor = True
            TabOrder = 0
            object JvLabel1: TJvLabel
              Left = 1
              Top = 1
              Width = 13
              Height = 28
              Align = alLeft
              Caption = 'GRID'
              Font.Charset = ANSI_CHARSET
              Font.Color = clBlack
              Font.Height = -8
              Font.Name = 'Verdana'
              Font.Style = [fsBold, fsUnderline]
              ParentFont = False
              Transparent = True
              Angle = 90
              HotTrackFont.Charset = ANSI_CHARSET
              HotTrackFont.Color = clWindowText
              HotTrackFont.Height = -8
              HotTrackFont.Name = 'Verdana'
              HotTrackFont.Style = []
              ExplicitHeight = 24
            end
            object btnSalvarGrid: TJvXPButton
              Left = 42
              Top = 3
              Width = 20
              Hint = 'CRMi|Salvar configura'#231#227'o atual do grid|0'
              CustomHint = dmPrincipal.BalloonHint1
              TabOrder = 0
              Glyph.Data = {
                0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
                0000001008060000001FF3FF610000000467414D410000B18E7CFB5193000000
                206348524D00007A25000080830000F9FF000080E9000075300000EA6000003A
                980000176F925FC546000000097048597300000B0C00000B0C013F4022C80000
                014649444154384FD5D3BD4AC3500086E1DE41EC62965E80603B7414A786166D
                9A16743093E0E4EC24E8A0A0223AB54108E2208837D082166909A1050B36C125
                1EF24312A283823790F13327A06049A8E8E4F066FACEC321703200FE54FC999B
                DFDF8C42188653A33BBA9F0420D494C40393D11DDDA702AAAAA6F623605AFFE0
                06D34A051616AFB1BED1C1D1F1084D49434BD2D16CE93839D5A21E209D699065
                3D1D585E5251A9DC41107A1045056B621F8D4617D5EA0D565695E8601F1C770B
                9E5793019E1FA2546AC3F7DFE1796F204F1E8861C236091CCBC4FD700C96DD43
                B178990E705C1BAEFB0A7676278E1804CFBE85C0A3C0080CB3857C5E4E066A11
                502E7760DB2F5F8063D91160C3B50D0C9401B2D96D140AE7C940BD3E8EFE4137
                BEFA2710042E7CC784491EA1F414303314B84804E2C7443B3CB84A2D97DB8D37
                74FF0DF87DC87C009109E1A4CC0C074A0000000049454E44AE426082}
              Layout = blGlyphTop
              ParentShowHint = False
              ShowHint = True
              OnClick = btnSalvarGridClick
            end
            object btnCarregarGrid: TJvXPButton
              Left = 66
              Top = 3
              Width = 20
              Hint = 'CRMi|Carregar configura'#231#227'o salva do grid|0'
              CustomHint = dmPrincipal.BalloonHint1
              TabOrder = 1
              Glyph.Data = {
                0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
                0000001008060000001FF3FF610000000467414D410000B18F0BFC6105000001
                BC49444154384F8D924F6F125114C59FAB622B60EA9F2E544C0CA94697FD1426
                EADE8549E51B688D2616D19A94EE6DC5B6EE9584046146D0A049F503405CF0C7
                BA01752434A550CB024D498EF74C87612C5239995F66DEBD774EDE3B79CA134A
                6B138FDFE2E4DC9BFFC239CE9F5D78A7BA28169F7F6A603957C7EA01B0CF39CE
                FBC20E83638FD2887FDE817F318F0B4F0BB814E9E7A230B9544072BD85E3B293
                33E14CCFC01B4AE1C3D75FB816FD86EB7103D3C92A029AA0F7B829EB1B892A72
                B58E69707A3EA3BABB50A3C114BA0AC4B23812D4E07DA0C31BD271D4826B4F50
                875B187F98C209471ECA35FBDAFC79A3FC05EAAE8648B68E67D94D2C0B2B3907
                5C9BB5BFF3B00DDA5B3531482256FC89734FF272E63CCEFF03D6D9676ECC4FB9
                EEEF19E0770B6A2681F7E5362EBFA8E0CACB0AAE46FB619DFDB54A5B8E99823A
                6CED8052B7E2D6D770627EBC48D6520C6EBF32DFA56211C5526920EC533CBE72
                DF897EF48AC998B81DBAA7990DC330F0DDF83110F629D340E417A6C88895C776
                B38146B33910F629E667DFA8537239EC3C3ABBF2087CEF47EAEC539CB70D78BB
                9C790C23CEDB063E8179B048671E6710EC738EF3CCC0293B8FE150FE3F21E4B4
                833D51EDD80000000049454E44AE426082}
              Layout = blGlyphTop
              ParentShowHint = False
              ShowHint = True
              OnClick = btnCarregarGridClick
            end
            object btnGridPadrao: TJvXPButton
              Left = 90
              Top = 3
              Width = 20
              Hint = 'CRMi|Carregar configura'#231#227'o padr'#227'o do grid|0'
              CustomHint = dmPrincipal.BalloonHint1
              TabOrder = 2
              Glyph.Data = {
                0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
                0000001008060000001FF3FF610000000467414D410000B18E7CFB5193000000
                206348524D00007A25000080830000F9FF000080E9000075300000EA6000003A
                980000176F925FC546000000097048597300000B0C00000B0C013F4022C80000
                023C49444154384F6D93E14B1A611CC7FD13FC13F6B61791BD880A842446311A
                380846395F88364BD791EC86A5E1A64E0A9CB06A5039186DAC318C8D2C74494C
                84231848DC21DBD81CB281C2608A182A080A7EF73CA79E5EF5851FC7DDF37C3E
                BFDF03F72800287A3334A457AAD5F3879393CE045D23EF20552275A3BD459E5E
                410B360B4EC717783CBF118F032BCBFFC0305FA944D3DE26CF25C19E6BF50C81
                404E12783DC0C2BC00B57A894EE16E6FEDA623A0B0DD1EC5EE6E5E126C6EFE05
                CB66313B13C5F0B0098383D374128194528468DAE7DC73B962D8DFBF900996ED
                3F61349C6264C444402DB45A23FAFBA7A8E40F299524D0E9FC08876B5704566B
                02A3A32D98E7BFA1D96CC2EBDD405FDF4D2AA147D2888281016D8961DEC904AE
                D5EF049E93C18D4603E57299343B814A758BACE9200A9EFAD630363683890916
                7EFF0FACAFFFC2F8387B05AE542AC8E7F3C866B3482438C2DC162441A9740187
                E39968D56816C5313B702E57C0CB5731385CAFC19DF148A7D348A552B8A7D777
                27E8241C3E85CFB7459E31A93385A7EEB8C53A8E70229C4C26AF17F486C2D56A
                153BC1A824F870F85984398E930B789E6F51EDD0EE142E140A78B17D2409DE87
                3E89709CFC659280E689DB83F3F3AE84762F168BE4FC396C6C7D94046FDE1EE1
                2416433018940B68A8E438121105F57A5D8433990C02CF0FA09D7E8CBBB32B60
                1F3971DF6C168CA63983C16854CA043454120A1DA056AB411004327208F4DB22
                C30816EB03DB82C522BF9597053414E894ED216B5BB2D9AEBFCA0A85E23FF3A9
                43CDCF71BE430000000049454E44AE426082}
              Layout = blGlyphTop
              ParentShowHint = False
              ShowHint = True
              OnClick = btnGridPadraoClick
            end
            object btnColunas: TJvXPButton
              Left = 18
              Top = 3
              Width = 20
              Hint = 'CRMi|Configurar Colunas|0'
              CustomHint = dmPrincipal.BalloonHint1
              TabOrder = 3
              Glyph.Data = {
                0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
                0000001008060000001FF3FF610000000467414D410000B18F0BFC6105000000
                E449444154384FCD923F0AC23018C5BF511DD4C13F17E80D1CD4833955947A0B
                059D9D455B570F20B8B551BC408D4A05E7CFEFA5DAB12D997CF04802EF1792BC
                5073EA6FBAB33DB7BD805B9E2F63BED34CC060C0524726ABD393E7476DBC28F0
                2F07062C4EC0FEF5CDFDE58507E261819141160C58AA8D776C2BB05475D30DCE
                51C82A8A5829956FC9200B81CD4EF0D2374EB4E6E45E60C9200B9913E01EB632
                6F803A6C6B84090BDB1AC1FE418D15776B162A0C39928ACA1859086CF60F1E71
                CCBAA49185CC3FA84FEC6B044B8DD1FA804955EE831DCD98E76F060C581239E2
                9E9DC9F900D899FECFC51A3EA30000000049454E44AE426082}
              Layout = blGlyphTop
              ParentShowHint = False
              ShowHint = True
              OnClick = btnColunasClick
            end
          end
        end
        object cxGrid7: TcxGrid
          Left = 0
          Top = 34
          Width = 894
          Height = 400
          Align = alClient
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 1
          object cxGridDBTableView6: TcxGridDBTableView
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
            DataController.DataSource = dmTelaGeralModalLimiteCredito.dtsContato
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
            object cxGridDBTableView6CODCOLIGADA: TcxGridDBColumn
              DataBinding.FieldName = 'CODCOLIGADA'
            end
            object cxGridDBTableView6CODCFO: TcxGridDBColumn
              DataBinding.FieldName = 'CODCFO'
            end
            object cxGridDBTableView6IDCONTATO: TcxGridDBColumn
              DataBinding.FieldName = 'IDCONTATO'
            end
            object cxGridDBTableView6NOME: TcxGridDBColumn
              DataBinding.FieldName = 'NOME'
            end
            object cxGridDBTableView6EMAIL: TcxGridDBColumn
              DataBinding.FieldName = 'EMAIL'
            end
            object cxGridDBTableView6TELEFONE: TcxGridDBColumn
              DataBinding.FieldName = 'TELEFONE'
            end
            object cxGridDBTableView6RAMAL: TcxGridDBColumn
              DataBinding.FieldName = 'RAMAL'
            end
            object cxGridDBTableView6FAX: TcxGridDBColumn
              DataBinding.FieldName = 'FAX'
            end
            object cxGridDBTableView6FUNCAO: TcxGridDBColumn
              DataBinding.FieldName = 'FUNCAO'
            end
            object cxGridDBTableView6OBSERVACAO: TcxGridDBColumn
              DataBinding.FieldName = 'OBSERVACAO'
            end
            object cxGridDBTableView6CODUSUARIO: TcxGridDBColumn
              DataBinding.FieldName = 'CODUSUARIO'
            end
            object cxGridDBTableView6RUA: TcxGridDBColumn
              DataBinding.FieldName = 'RUA'
            end
            object cxGridDBTableView6NUMERO: TcxGridDBColumn
              DataBinding.FieldName = 'NUMERO'
            end
            object cxGridDBTableView6COMPLEMENTO: TcxGridDBColumn
              DataBinding.FieldName = 'COMPLEMENTO'
            end
            object cxGridDBTableView6BAIRRO: TcxGridDBColumn
              DataBinding.FieldName = 'BAIRRO'
            end
            object cxGridDBTableView6CIDADE: TcxGridDBColumn
              DataBinding.FieldName = 'CIDADE'
            end
            object cxGridDBTableView6CODETD: TcxGridDBColumn
              DataBinding.FieldName = 'CODETD'
            end
            object cxGridDBTableView6CEP: TcxGridDBColumn
              DataBinding.FieldName = 'CEP'
            end
            object cxGridDBTableView6PAIS: TcxGridDBColumn
              DataBinding.FieldName = 'PAIS'
            end
            object cxGridDBTableView6USUARIOALTERACAO: TcxGridDBColumn
              DataBinding.FieldName = 'USUARIOALTERACAO'
            end
            object cxGridDBTableView6DATAALTERACAO: TcxGridDBColumn
              DataBinding.FieldName = 'DATAALTERACAO'
            end
            object cxGridDBTableView6ATIVO: TcxGridDBColumn
              DataBinding.FieldName = 'ATIVO'
            end
            object cxGridDBTableView6DATANASCIMENTO: TcxGridDBColumn
              DataBinding.FieldName = 'DATANASCIMENTO'
            end
            object cxGridDBTableView6DEFAUTPARAEMAIL: TcxGridDBColumn
              DataBinding.FieldName = 'DEFAUTPARAEMAIL'
            end
            object cxGridDBTableView6CODAPLIC: TcxGridDBColumn
              DataBinding.FieldName = 'CODAPLIC'
            end
            object cxGridDBTableView6CODMUNICIPIO: TcxGridDBColumn
              DataBinding.FieldName = 'CODMUNICIPIO'
            end
            object cxGridDBTableView6LOCALIDADE: TcxGridDBColumn
              DataBinding.FieldName = 'LOCALIDADE'
            end
            object cxGridDBTableView6CODUSUARIOACESSO: TcxGridDBColumn
              DataBinding.FieldName = 'CODUSUARIOACESSO'
            end
            object cxGridDBTableView6RECCREATEDBY: TcxGridDBColumn
              DataBinding.FieldName = 'RECCREATEDBY'
            end
            object cxGridDBTableView6RECCREATEDON: TcxGridDBColumn
              DataBinding.FieldName = 'RECCREATEDON'
            end
            object cxGridDBTableView6RECMODIFIEDBY: TcxGridDBColumn
              DataBinding.FieldName = 'RECMODIFIEDBY'
            end
            object cxGridDBTableView6RECMODIFIEDON: TcxGridDBColumn
              DataBinding.FieldName = 'RECMODIFIEDON'
            end
            object cxGridDBTableView6IDINTEGRACAO: TcxGridDBColumn
              DataBinding.FieldName = 'IDINTEGRACAO'
            end
          end
          object cxGridLevel6: TcxGridLevel
            GridView = cxGridDBTableView6
          end
        end
      end
      object TabSheet8: TTabSheet
        Caption = 'Produtos'
        ImageIndex = 7
        object Panel7: TPanel
          Left = 0
          Top = 0
          Width = 894
          Height = 41
          Align = alTop
          TabOrder = 0
          object Label63: TLabel
            Left = 377
            Top = 14
            Width = 48
            Height = 13
            Align = alCustom
            Alignment = taCenter
            Caption = 'Data Final'
            Transparent = True
          end
          object Label64: TLabel
            Left = 173
            Top = 14
            Width = 53
            Height = 13
            Align = alCustom
            Alignment = taCenter
            Caption = 'Data Inicial'
            Transparent = True
          end
          object Label65: TLabel
            Left = 624
            Top = 14
            Width = 68
            Height = 13
            Caption = 'Total Bruto:'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object dtInicial: TJvDateEdit
            Left = 241
            Top = 10
            Width = 121
            Height = 21
            ShowNullDate = False
            TabOrder = 0
          end
          object dtFinal: TJvDateEdit
            Left = 440
            Top = 10
            Width = 121
            Height = 21
            ShowNullDate = False
            TabOrder = 1
          end
          object cmbFiltro1: TcxImageComboBox
            Left = 17
            Top = 10
            EditValue = 0
            Properties.Items = <
              item
                Description = 'Todos'
                ImageIndex = 11
                Value = 0
              end
              item
                Description = 'Or'#231'amento'
                ImageIndex = 0
                Value = 1
              end
              item
                Description = 'Pedido de Venda'
                ImageIndex = 1
                Value = 2
              end
              item
                Description = 'Or'#231'amento Perdido'
                ImageIndex = 13
                Value = 3
              end
              item
                Description = 'Cancelado'
                ImageIndex = 3
                Value = 6
              end>
            TabOrder = 2
            Width = 141
          end
          object btnFiltrar: TJvXPButton
            Left = 567
            Top = 10
            Width = 22
            Height = 22
            CustomHint = dmPrincipal.BalloonHint1
            TabOrder = 3
            Glyph.Data = {
              0A544A504547496D61676509030000FFD8FFE000104A46494600010101006000
              600000FFDB004300080606070605080707070909080A0C140D0C0B0B0C191213
              0F141D1A1F1E1D1A1C1C20242E2720222C231C1C2837292C30313434341F2739
              3D38323C2E333432FFDB0043010909090C0B0C180D0D1832211C213232323232
              3232323232323232323232323232323232323232323232323232323232323232
              32323232323232323232323232FFC00011080010001003012200021101031101
              FFC4001F0000010501010101010100000000000000000102030405060708090A
              0BFFC400B5100002010303020403050504040000017D01020300041105122131
              410613516107227114328191A1082342B1C11552D1F02433627282090A161718
              191A25262728292A3435363738393A434445464748494A535455565758595A63
              6465666768696A737475767778797A838485868788898A92939495969798999A
              A2A3A4A5A6A7A8A9AAB2B3B4B5B6B7B8B9BAC2C3C4C5C6C7C8C9CAD2D3D4D5D6
              D7D8D9DAE1E2E3E4E5E6E7E8E9EAF1F2F3F4F5F6F7F8F9FAFFC4001F01000301
              01010101010101010000000000000102030405060708090A0BFFC400B5110002
              0102040403040705040400010277000102031104052131061241510761711322
              328108144291A1B1C109233352F0156272D10A162434E125F11718191A262728
              292A35363738393A434445464748494A535455565758595A636465666768696A
              737475767778797A82838485868788898A92939495969798999AA2A3A4A5A6A7
              A8A9AAB2B3B4B5B6B7B8B9BAC2C3C4C5C6C7C8C9CAD2D3D4D5D6D7D8D9DAE2E3
              E4E5E6E7E8E9EAF2F3F4F5F6F7F8F9FAFFDA000C03010002110311003F00ECEC
              CDD6B9E25D5348B6D4EEEC85A89840B04EC889B2408A368380B838C0C56044DE
              22B5D760B7D5351BFC26A9696935B4B3BC91CF1CC5F390C70CA4211D3BF6C559
              D36FB55D07C65AEEA89A06A77D15C19FECB25B5ABC91C81E40E8DB80C1520672
              335420B8F115FEBB6B3EA5A3EA681F55B4BB9EEA7B678A382388BEEC96185501
              F3D7B7BD7B8E5A3B5AD65DAF7EA79694B9D5EFCD77DCFFD9}
            ParentShowHint = False
            ShowHint = True
            OnClick = btnFiltrarClick
          end
          object dbTOTALGERAL: TDBEdit
            Left = 696
            Top = 10
            Width = 153
            Height = 21
            TabStop = False
            Color = clSilver
            DataField = 'TOTALBRUTO'
            ReadOnly = True
            TabOrder = 4
          end
        end
        object cxGrid8: TcxGrid
          Left = 0
          Top = 41
          Width = 894
          Height = 393
          Align = alClient
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 1
          object cxGridDBTableView7: TcxGridDBTableView
            OnDblClick = cxGridDBTableView7DblClick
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
            DataController.DataSource = dmTelaGeralModalLimiteCredito.dtsItemPedido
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
            object cxGridDBTableView7NUMEROMOV: TcxGridDBColumn
              DataBinding.FieldName = 'NUMEROMOV'
              Width = 87
            end
            object cxGridDBTableView7CODIGOAUXILIAR: TcxGridDBColumn
              DataBinding.FieldName = 'CODIGOAUXILIAR'
              Width = 101
            end
            object cxGridDBTableView7DESCRICAO: TcxGridDBColumn
              DataBinding.FieldName = 'DESCRICAO'
              Width = 400
            end
            object cxGridDBTableView7DATAEMISSAO: TcxGridDBColumn
              DataBinding.FieldName = 'DATAEMISSAO'
              Width = 90
            end
            object cxGridDBTableView7DATAFECHAMENTO: TcxGridDBColumn
              DataBinding.FieldName = 'DATAFECHAMENTO'
            end
            object cxGridDBTableView7QUANTIDADE: TcxGridDBColumn
              DataBinding.FieldName = 'QUANTIDADE'
              Width = 80
            end
            object cxGridDBTableView7VALORUNITARIO: TcxGridDBColumn
              DataBinding.FieldName = 'VALORUNITARIO'
            end
            object cxGridDBTableView7VALORTOTAL: TcxGridDBColumn
              DataBinding.FieldName = 'VALORTOTAL'
            end
          end
          object cxGridLevel7: TcxGridLevel
            GridView = cxGridDBTableView7
          end
        end
      end
      object tsFollowUp: TTabSheet
        Caption = 'Follow up'
        ImageIndex = 8
        OnShow = tsFollowUpShow
        object Panel8: TPanel
          Left = 0
          Top = 0
          Width = 894
          Height = 44
          Align = alTop
          TabOrder = 0
          object btInserirFollowUp: TJvXPButton
            Left = 8
            Top = 9
            Width = 22
            Height = 22
            Hint = 'CRMi|Inserir FollowUp'
            CustomHint = dmPrincipal.BalloonHint1
            TabOrder = 0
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
            OnClick = btInserirFollowUpClick
          end
          object btEditarFollowUp: TJvXPButton
            Left = 34
            Top = 9
            Width = 22
            Height = 22
            Hint = 'CRMi|Editar FollowUp'
            CustomHint = dmPrincipal.BalloonHint1
            TabOrder = 1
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
            OnClick = btEditarFollowUpClick
          end
          object btExcluirFollowUp: TJvXPButton
            Left = 60
            Top = 9
            Width = 22
            Height = 22
            Hint = 'CRMi|Excluir FollowUp'
            CustomHint = dmPrincipal.BalloonHint1
            TabOrder = 2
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
            OnClick = btExcluirFollowUpClick
          end
          object btnAtualizarFollowUp: TJvXPButton
            Left = 86
            Top = 9
            Width = 22
            Height = 22
            Hint = 'CRMi|Atualizar FollowUp'
            CustomHint = dmPrincipal.BalloonHint1
            TabOrder = 3
            Glyph.Data = {
              0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000012
              00000012080600000056CE8E570000000467414D410000B18F0BFC6105000000
              097048597300000B0C00000B0C013F4022C80000001874455874536F66747761
              72650041646F62652046697265776F726B734FB31F4E0000039849444154384F
              AD936D4C535718C72FCE6C66D902EA1496290C4645AC5043CB44696C0B8516A4
              56C5DA62C5B80C34ED86D6CA8B528A02C50EB1B4A52E20E5A552B08074650265
              1AD0C6CDB90CADF2C50D32A2D962967D59B27D58966DF1EFE9959662FCB89BFC
              EE3D795E7EE7DC9BE75200FE175E197C57702631698FA98029B328536416496C
              6E7D0A4551CB5FAEA3A84D2B62B21B56D3EBF044ACC8C0E11CEEBC9551EAC48E
              4F07917DC20D5185070555239054BA7F161F73B6BF9D713AED453D45E5A8BA6E
              A51559F94B4471A2FAF4AC32D7BF028D1B5CB50B826343C83DE98144E785F4CC
              248A8C3E68DBEFA2DAFE0D94BAC19E92C6916B6D230FB051DA94BA44C45339EF
              0B3543E01CEEBAB7ADD4D19F5C6896B2E4967D3B8E765F949EFAE25795F536F4
              4E3F2CA38FD0756316FDBE795C1C9941E0B543A2F87C637CE6110778EA3E5789
              F9DB13BB6A26E4C10DE8226AC35B5947EC9555EDBEDF3ABEFA119D37E6D03D35
              8FF383F7F1BEB87E7348942069CA63157D3E53EB9A136ADAA6C5C2939EEDE1A2
              20D13CFD21ABDB8FCB37E7611B9F459D731A8C9D8645D17A91419876B04D16DE
              F4329CFD66EE677D77FF1BBAF3048EA99FD0323A8BB3CEEF9120AE5B14BD976B
              88DC22B7283807AC8A7465AB626BB14DC12BED28DE54685226E41B97C5ED6C7A
              8D7DA0D57CBC6562E0B8C9DB5B76C1DBAB6EF6F62A6B87ED515CFDDA90289A57
              C35459A65077C50FAB6706F68947D0D97D489599D47179E728225A72BA20ABF8
              F569B1E2C6A4C09A0EC4086A98E51D77D03A3E07A7EF314CC37EB0F69BCBC29B
              82882BBFDC526EF77FD8E27DCA4E91DB26D78B1B7981389D5CC3AF61EA7BBE43
              F7E43C7AC8FB5BC8A9E4BAABDE77322A17866F1149F5B84273C97F34573BDCC2
              3ED4F12C3EFF5C5C20BE20AADD6C744DC3F5F5135A641BFB0167FBFD50367891
              59D23DC4909CDF15C1288E8916E8D7F1CB068C5B4B7ADC5C55DFDF645CE6C86C
              D00EFA162DA84DB5791E42DB7AFDA9AA79EC7103F956E59DF750DC7C1B52FD75
              E49009E7AAFAFF4AFFD8F127FB23C73F5CF50044DA6124EFBDB037D01F12A5EC
              3164C9AAAEFC4E4565A6930D36B2A43A6B81B6EF9782D3A3C8AF9E80F8941739
              15A3E0693CD8AE1EC4B6D2CB7F30F2F4E5A43B7020FA67A645EB0415AC651FC8
              B249702521899048C88C64E47C9228D45E62EE368C310B9B6E6E90345C8DE56B
              F4112B93D924FF262192B0280A12965C4388597806E4AB085184407E39E10DC2
              EB8488506FB8289C852B228C57D6BD00D4731EF1BF0F1E15DD8B000000004945
              4E44AE426082}
            ParentShowHint = False
            ShowHint = True
            OnClick = btnAtualizarFollowUpClick
          end
        end
        object cxGrid9: TcxGrid
          Left = 0
          Top = 44
          Width = 894
          Height = 390
          Align = alClient
          TabOrder = 1
          object cxGridDBTableView8: TcxGridDBTableView
            OnDblClick = cxGridDBTableView8DblClick
            Navigator.Buttons.CustomButtons = <>
            DataController.DataModeController.SmartRefresh = True
            DataController.DataSource = dmTelaGeralModalLimiteCredito.dtsFollowUp
            DataController.Summary.DefaultGroupSummaryItems = <>
            DataController.Summary.FooterSummaryItems = <>
            DataController.Summary.SummaryGroups = <>
            OptionsData.Deleting = False
            OptionsData.Editing = False
            OptionsData.Inserting = False
            OptionsSelection.MultiSelect = True
            OptionsSelection.UnselectFocusedRecordOnExit = False
            OptionsView.GroupByBox = False
            OptionsView.Indicator = True
            object cxGridDBTableView1ATIVOPASSIVO: TcxGridDBColumn
              DataBinding.FieldName = 'ATIVOPASSIVO'
              Width = 89
            end
            object cxGridDBTableView1CONTATO: TcxGridDBColumn
              DataBinding.FieldName = 'CONTATO'
              Width = 129
            end
            object cxGridDBTableView1DESCRICAO: TcxGridDBColumn
              DataBinding.FieldName = 'DESCRICAO'
              Width = 585
            end
            object cxGridDBTableView1DATA: TcxGridDBColumn
              DataBinding.FieldName = 'DATA'
              Width = 119
            end
            object cxGridDBTableView1IDMOVPEDIDO: TcxGridDBColumn
              DataBinding.FieldName = 'IDMOVPEDIDO'
              Width = 112
            end
          end
          object cxGridLevel8: TcxGridLevel
            GridView = cxGridDBTableView8
          end
        end
      end
    end
  end
end
