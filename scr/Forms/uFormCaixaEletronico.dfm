object frmCaixaEletronico: TfrmCaixaEletronico
  Left = 0
  Top = 0
  Caption = 'Caixa Eletr'#244'nico'
  ClientHeight = 587
  ClientWidth = 765
  Color = clBtnFace
  Constraints.MinHeight = 590
  Constraints.MinWidth = 750
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  KeyPreview = True
  Position = poScreenCenter
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  OnKeyDown = FormKeyDown
  TextHeight = 15
  object pnlCaixaEletronico: TPanel
    AlignWithMargins = True
    Left = 3
    Top = 3
    Width = 759
    Height = 581
    Align = alClient
    TabOrder = 0
    ExplicitWidth = 755
    ExplicitHeight = 580
    object grpLog: TGroupBox
      AlignWithMargins = True
      Left = 4
      Top = 350
      Width = 751
      Height = 227
      Align = alBottom
      Caption = 'Eventos'
      TabOrder = 0
      ExplicitTop = 349
      ExplicitWidth = 747
      object mmLog: TMemo
        AlignWithMargins = True
        Left = 5
        Top = 20
        Width = 741
        Height = 202
        Align = alClient
        ReadOnly = True
        ScrollBars = ssVertical
        TabOrder = 0
        ExplicitWidth = 737
      end
    end
    object grpConta: TGroupBox
      AlignWithMargins = True
      Left = 4
      Top = 4
      Width = 751
      Height = 70
      Align = alTop
      Caption = 'Conta'
      TabOrder = 1
      ExplicitWidth = 747
      object lblConta: TLabel
        Left = 16
        Top = 32
        Width = 62
        Height = 15
        Caption = 'ID da Conta'
      end
      object lblSaldo: TLabel
        Left = 350
        Top = 32
        Width = 72
        Height = 15
        Caption = 'Saldo: R$ 0,00'
      end
      object edtConta: TEdit
        Left = 90
        Top = 28
        Width = 120
        Height = 23
        NumbersOnly = True
        TabOrder = 0
      end
      object btnEntrar: TButton
        Left = 225
        Top = 27
        Width = 90
        Height = 25
        Caption = 'Entrar'
        TabOrder = 1
        OnClick = btnEntrarClick
      end
    end
    object grpInventario: TGroupBox
      AlignWithMargins = True
      Left = 383
      Top = 80
      Width = 372
      Height = 264
      Align = alClient
      Caption = 'Invent'#225'rio'
      TabOrder = 2
      ExplicitWidth = 368
      ExplicitHeight = 263
      object btnCarregar: TButton
        Left = 16
        Top = 94
        Width = 100
        Height = 25
        Caption = 'Carregar'
        TabOrder = 0
        OnClick = btnCarregarClick
      end
      object btnDescarregar: TButton
        Left = 126
        Top = 94
        Width = 100
        Height = 25
        Caption = 'Remover'
        TabOrder = 1
        OnClick = btnDescarregarClick
      end
      object cbbCedula: TComboBox
        Left = 16
        Top = 27
        Width = 169
        Height = 23
        Style = csDropDownList
        TabOrder = 2
        Items.Strings = (
          '200'
          '100'
          '50'
          '20'
          '10'
          '5'
          '2'
          '1')
      end
      object edtQuantidade: TEdit
        Left = 16
        Top = 56
        Width = 169
        Height = 23
        NumbersOnly = True
        TabOrder = 3
      end
      object stgEstoque: TStringGrid
        AlignWithMargins = True
        Left = 5
        Top = 136
        Width = 362
        Height = 123
        Align = alBottom
        Anchors = [akLeft, akTop, akRight, akBottom]
        TabOrder = 4
        ExplicitWidth = 358
        ExplicitHeight = 122
      end
    end
    object grpSaque: TGroupBox
      AlignWithMargins = True
      Left = 4
      Top = 80
      Width = 373
      Height = 264
      Align = alLeft
      Caption = 'Saque'
      TabOrder = 3
      ExplicitHeight = 263
      object lblValor: TLabel
        Left = 16
        Top = 30
        Width = 26
        Height = 15
        Caption = 'Valor'
      end
      object edtValor: TEdit
        Left = 62
        Top = 27
        Width = 120
        Height = 23
        TabOrder = 0
      end
      object rgEstrategia: TRadioGroup
        Left = 16
        Top = 60
        Width = 337
        Height = 70
        Caption = 'Estrat'#233'gia'
        ItemIndex = 0
        Items.Strings = (
          'Menor quantidade de c'#233'dulas'
          'Preservar c'#233'dulas grandes')
        TabOrder = 1
      end
      object btnSacar: TButton
        Left = 16
        Top = 138
        Width = 120
        Height = 25
        Caption = 'Realizar Saque'
        TabOrder = 2
        OnClick = btnSacarClick
      end
    end
  end
end
