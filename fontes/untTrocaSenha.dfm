inherited frmTrocaSenha: TfrmTrocaSenha
  Caption = 'CRMi - Trocar Senha'
  ClientHeight = 246
  ClientWidth = 483
  ExplicitWidth = 489
  ExplicitHeight = 274
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel [0]
    Left = 140
    Top = 12
    Width = 27
    Height = 13
    Caption = 'Nome'
  end
  inherited StatusBar1: TStatusBar
    Top = 227
    Width = 483
    ExplicitTop = 227
    ExplicitWidth = 483
  end
  inherited pnlBotoes: TPanel
    Height = 227
    ExplicitHeight = 227
    inherited PageControl1: TPageControl
      Height = 227
      ExplicitHeight = 227
      inherited tbs2: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 6
        ExplicitWidth = 108
        ExplicitHeight = 217
        inherited Panel2: TPanel
          Height = 217
          Color = clBtnFace
          ExplicitHeight = 217
          inherited Label2: TLabel
            Color = clBtnFace
          end
          inherited btnConfirmar: TJvXPButton
            Top = 25
            Height = 34
            Glyph.Data = {
              0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000020
              000000200806000000737A7AF40000000467414D410000AFC837058AE9000000
              1974455874536F6674776172650041646F626520496D616765526561647971C9
              653C00000135494441545847EDD5BD6AC2601406600D22780BF9D99D1CBC800E
              593304C99025D014328410484397521C5DBC007771E8D4ADD05BE83D38390ABD
              00C7E31B3070860FCD9F470A191E947CEAFBE678D001110D1EE9A1E1C58DF705
              FEEF04F23C9FC137B368B2CC8D279065990DC4BC891648D3D40662640BC4716C
              0331B205A228B28198FB1708C35083E9C5331E8959B3B371D57DA8BD8441102C
              81AED8E06C78B702C507FBBEBF0652D8E19A5635BCD54FB1E7791B20E60BCF47
              75C25B15705D57832D10FC40E5EF9D97ACBD03FCCD8EE38C600993BA775EBEBE
              5581A6A19D4DA02FD0F9042CCB7A813F011FCA254470022460A52C609A660224
              405DC0308C04080EF0CB9C2ED78BB32EDC2CF0CA170CA1FB8E82CBF2370B7C22
              30648E2205745D4F8004A82780E039BC0B78EAFF0BFA0994133803F336207BB1
              8129EF0000000049454E44AE426082}
            ExplicitTop = 25
            ExplicitHeight = 34
          end
          inherited btnCancelar: TJvXPButton
            Top = 63
            Height = 34
            Glyph.Data = {
              0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000020
              000000200806000000737A7AF40000000467414D410000AFC837058AE9000000
              1974455874536F6674776172650041646F626520496D616765526561647971C9
              653C00000193494441545847EDD5B14B02511CC07103A1B9554F51A8A1A6C086
              C606697130B84108870B8E878320D216B4B4F537545B5B43A3635043104D41BC
              36FF015DACFDD757B8C6F3DDCF2748E2F0E159F7BBBBAF2FED7222925BA6A5DE
              7CFAC6D701FF6F07FAFD7E1E0738459C38633DC296F603ADDA81E4269655524C
              F8FD8526227340AFD7DBC304235CA28EFDC4216B847708CEB346640EE876BBD7
              18633BEDE21CCB6380E1C2033A9DCE236E5D1766E618824DD76CA6FF03711CDF
              C1E21BA3E4F5F4E734438E09BEF0899D592133FF0451148590C433EB83C22439
              EF8975232D626640BBDDBEC20B04F52C5BFA37C3BCC51837D89D2B607A52ABD5
              3210A80298B7F870453BBF0561181A085401CC5BF807349B4D03812A80790BFF
              8046A361205005306FE11F50ABD50C04AA00E62DFC03AAD5AA814015C0BC857F
              40A5523110A80298B7F00F2897CB06025500F316FE01A552C940A00A60DE6205
              0282203010A87680790BFF1D28168B06025500F316AB15F0C63B1A28FC2C6407
              0A85C2095EE774EFFD34745DC0F7B8F371EC7B03D7F9EB805F606AE282A44DC5
              1D0000000049454E44AE426082}
            ExplicitTop = 63
            ExplicitHeight = 34
          end
        end
      end
    end
  end
  object edtNome: TEdit
    Left = 140
    Top = 26
    Width = 313
    Height = 21
    TabStop = False
    CharCase = ecUpperCase
    Color = clSilver
    ReadOnly = True
    TabOrder = 2
    Text = 'EDTNOME'
  end
  object grbLogin: TGroupBox
    Left = 140
    Top = 61
    Width = 313
    Height = 125
    Caption = '[ Login ]'
    TabOrder = 3
    object Label7: TLabel
      Left = 16
      Top = 25
      Width = 36
      Height = 13
      Caption = 'Usu'#225'rio'
    end
    object Label6: TLabel
      Left = 16
      Top = 75
      Width = 30
      Height = 13
      Caption = 'Senha'
    end
    object Label5: TLabel
      Left = 164
      Top = 75
      Width = 68
      Height = 13
      Caption = 'Repetir Senha'
    end
    object edtSenha2: TEdit
      Left = 164
      Top = 89
      Width = 121
      Height = 21
      PasswordChar = '*'
      TabOrder = 2
    end
    object edtUsuario: TEdit
      Left = 16
      Top = 38
      Width = 121
      Height = 21
      CharCase = ecLowerCase
      Color = clSilver
      ReadOnly = True
      TabOrder = 0
    end
    object edtSenha: TEdit
      Left = 16
      Top = 90
      Width = 121
      Height = 21
      PasswordChar = '*'
      TabOrder = 1
    end
  end
  object btCript: TJvXPButton
    Left = 425
    Top = 200
    Width = 52
    Height = 22
    Hint = 'CRMi|Confirmar Opera'#231#227'o|0'
    CustomHint = dmPrincipal.BalloonHint1
    Caption = 'Cript'
    TabOrder = 4
    Glyph.Data = {
      0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
      0000001008060000001FF3FF610000000467414D410000B18F0BFC6105000001
      4C49444154384F8593BF4AC37010C70305A1D062A9D6E7100A9D9C044110B2E5
      01B274CD1BE4093239FC886EC1B563C149F0015C32654A410808660881ECE7F7
      CE26FC7A6DD2E1C3DDEFFEFD2EF9DD3944E4F4B1BD99AE87FCECEB92378BE908
      7C82DB36093AD4FF0BA0AFC007C7D9450F6E7FBBBE74C10F902290520072057E
      C1A3EEE8A8FDD7AB990B76600C5EC00414E028F9E013ECCACFF3D95C9DB99593
      FF4A8C499218400A73CE271DC4716C00354D43755D0BACB38D03FA7C9C2705A2
      28A2AAAA88A542026033DAD7C64B81300C29CF736279EECDD9AFE39D2008284D
      5362A9900E6033DAD7C64B07BEEF1B405996515114425996C4360E60C9E7D6C7
      716CE3BCEE193DCF3380141230E4EB9D03ECC085FD3F705E0CCE81EDC4ACDF83
      1D18833598806FE09E2AA277E1613FF3776A1796FB1D79EADD05CCFA087C0149
      66A0774F0B7D09DE39CE2EF207E7389003A11C60B60000000049454E44AE4260
      82}
    ParentShowHint = False
    ShowHint = True
    Visible = False
    OnClick = btCriptClick
  end
end
