object MainFrm: TMainFrm
  Left = 0
  Top = 0
  Caption = #1057#1080#1084#1087#1083#1077#1082#1089' - '#1084#1077#1090#1086#1076
  ClientHeight = 817
  ClientWidth = 1319
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OnCreate = FormCreate
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 733
    Width = 1319
    Height = 84
    Align = alBottom
    TabOrder = 0
    ExplicitTop = 558
    ExplicitWidth = 1143
    object LB_File: TLabel
      Left = 32
      Top = 48
      Width = 69
      Height = 13
      Caption = 'Data from file:'
    end
    object LbInputData: TLabel
      Left = 5
      Top = 3
      Width = 71
      Height = 13
      Caption = 'LbInputData'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 0
    Width = 265
    Height = 733
    Align = alLeft
    TabOrder = 1
    ExplicitHeight = 558
    object Label1: TLabel
      Left = 16
      Top = 17
      Width = 168
      Height = 26
      Caption = #1058#1077#1089#1090#1080#1088#1086#1074#1072#1085#1080#1077' '#1089#1080#1084#1087#1083#1077#1082#1089'-'#1084#1077#1090#1086#1076#1072', '#1076#1072#1085#1085#1099#1077' - '#1074' '#1082#1072#1085#1086#1085#1080#1095#1077#1089#1082#1086#1084' '#1074#1080#1076#1077
      WordWrap = True
    end
    object Label2: TLabel
      Left = 16
      Top = 97
      Width = 184
      Height = 13
      Caption = #1058#1077#1089#1090#1080#1088#1086#1074#1072#1085#1080#1077' '#1090#1088#1072#1085#1089#1087#1086#1088#1090#1085#1086#1081' '#1079#1072#1076#1072#1095#1080
    end
    object btReadSimplexData: TButton
      Left = 5
      Top = 51
      Width = 243
      Height = 25
      Caption = #1063#1090#1077#1085#1080#1077' '#1080#1089#1093#1086#1076#1085#1099#1093' '#1076#1072#1085#1085#1099#1093' ('#1089#1080#1084#1087#1083#1077#1082'-'#1084#1077#1090#1086#1076')'
      TabOrder = 0
      OnClick = btReadSimplexDataClick
    end
    object btReadDataTransport: TButton
      Left = 5
      Top = 116
      Width = 248
      Height = 25
      Caption = #1047#1072#1075#1088#1091#1079#1082#1072' '#1080#1089#1093#1086#1076#1085#1099#1093' '#1076#1072#1085#1085#1099#1093' ('#1090#1088#1072#1085#1089#1087'. '#1079#1072#1076#1072#1095#1072')'
      TabOrder = 1
      OnClick = btReadDataTransportClick
    end
    object btSolveSimplex: TButton
      Left = 16
      Top = 176
      Width = 232
      Height = 73
      Caption = #1056#1077#1096#1077#1085#1080#1077' '#1074#1099#1073#1088#1072#1085#1085#1086#1081' '#1079#1072#1076#1072#1095#1080' ('#1089#1080#1084#1087#1083#1077#1082#1089'-'#1084#1077#1090#1086#1076#1086#1084')'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold, fsItalic]
      ParentFont = False
      TabOrder = 2
      WordWrap = True
      OnClick = btSolveSimplexClick
    end
  end
  object Panel3: TPanel
    Left = 265
    Top = 0
    Width = 1054
    Height = 733
    Align = alClient
    Caption = 'Panel3'
    TabOrder = 2
    ExplicitWidth = 878
    ExplicitHeight = 558
    object PageCtrl1: TPageControl
      Left = 1
      Top = 1
      Width = 1052
      Height = 731
      ActivePage = TabSheet1
      Align = alClient
      TabOrder = 0
      ExplicitWidth = 876
      ExplicitHeight = 556
      object TabSheet1: TTabSheet
        Caption = 'TabSheet1'
        object LvInput: TListView
          Left = 0
          Top = 0
          Width = 1036
          Height = 690
          Align = alClient
          Columns = <
            item
              Caption = #8470' '#1087'.'#1087
              Width = 150
            end
            item
              Caption = '#1'
              Width = 100
            end
            item
              Caption = '#2'
              Width = 100
            end
            item
              Caption = '#3'
              Width = 100
            end
            item
              Caption = '#4'
              Width = 100
            end
            item
              Caption = '#5'
              Width = 100
            end
            item
              Caption = '#6'
              Width = 100
            end
            item
              Caption = '#7'
              Width = 100
            end
            item
              Caption = '#8'
              Width = 100
            end
            item
              Caption = '#9'
              Width = 100
            end
            item
              Caption = '#10'
              Width = 100
            end
            item
              Caption = '#11'
              Width = 100
            end
            item
              Caption = '#12'
              Width = 100
            end
            item
              Caption = '#13'
              Width = 100
            end
            item
              Caption = '#14'
              Width = 100
            end
            item
              Caption = '#15'
            end
            item
              Caption = '#16'
            end
            item
              Caption = '#17'
            end
            item
              Caption = '#18'
            end
            item
              Caption = '#19'
            end
            item
              Caption = '#20'
            end>
          GridLines = True
          Items.ItemData = {
            052F0000000100000000000000FFFFFFFFFFFFFFFF01000000FFFFFFFF000000
            00044E0061006D00650003310032003300F863EC1FFFFF}
          TabOrder = 0
          ViewStyle = vsReport
          ExplicitWidth = 870
          ExplicitHeight = 547
        end
      end
    end
  end
  object OpenDialog1: TOpenDialog
    Left = 728
    Top = 608
  end
  object SaveDialog1: TSaveDialog
    Left = 840
    Top = 608
  end
end
