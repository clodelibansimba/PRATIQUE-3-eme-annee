unit Simplex_UI;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.UITypes, System.Variants,
  System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls, Vcl.ComCtrls;

type
  TMainFrm = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    Panel3: TPanel;
    LB_File: TLabel;
    PageCtrl1: TPageControl;
    OpenDialog1: TOpenDialog;
    SaveDialog1: TSaveDialog;
    TabSheet1: TTabSheet;
    LvInput: TListView;
    btReadSimplexData: TButton;
    Label1: TLabel;
    Label2: TLabel;
    btReadDataTransport: TButton;
    LbInputData: TLabel;
    btSolveSimplex: TButton;
    procedure btReadSimplexDataClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure btReadDataTransportClick(Sender: TObject);
    procedure btSolveSimplexClick(Sender: TObject);
  private
    { Private declarations }

    function OpenFileNameDlg(var fName: string): boolean;
    function SaveFileNameDlg(var fName: string): boolean;

  public
    { Public declarations }
  end;

var
  MainFrm: TMainFrm;

implementation

{$R *.dfm}

uses
  ST_TypesVars, CalcUnit;


function TMainFrm.SaveFileNameDlg(var fName: string): boolean;
begin
  SaveDialog1.DefaultExt := '*.txt';
  SaveDialog1.Filter := 'Text files (*.txt)|*.TXT';
  SaveDialog1.FilterIndex := 1;
  // имя файла для записи по умолчанию
  SaveDialog1.FileName := 'Data_Out.txt';
  if boolean(SaveDialog1.Execute) then
  begin
    fName := SaveDialog1.FileName;
    result := true;
  end
  else
    result := false;
end;

procedure TMainFrm.FormCreate(Sender: TObject);
var
  InitDataTextName: string;
begin
  ReportMemoryLeaksOnShutdown := True;
  formatsettings.DecimalSeparator := '.'; { SetSysConst; }
  formatsettings.DateSeparator := '.';
  PageCtrl1.ActivePage.Caption := 'Общая задача линейного программирования';
end;

function TMainFrm.OpenFileNameDlg(var fName: string): boolean;
begin
  try
    OpenDialog1.DefaultExt := '*.txt';
    OpenDialog1.Filter := 'Text files (*.txt)|*.TXT|Any file (*.*)|*.*';
    OpenDialog1.FilterIndex := 1;
    OpenDialog1.FileName := fName;
    if boolean(OpenDialog1.Execute) then
    begin
      fName := OpenDialog1.FileName;
      result := true;
    end
    else
      result := false;
  finally
  end;
end;

procedure FillDataForSimplexMethod(iSource, iDestination: integer;
  dataSource, DataDestination: TeVector; Prices: teMatrix);
var
  i, j, k: integer;
begin
  iTable := iSource;
  jTable := iDestination;
  TransportProblem := true;
  // Пересылка данных закрытой транспортной задачи в набор входных данных
  // симплекс-метода

  setLength(Prices, succ(iSource), succ(iDestination));
  NumberOfVariables := iSource * iDestination;
  NumberOfInequalitiesGreater := 0; // Пока
  NumberOfInequalitiesLess := 0;
  NumberOfEqualities := iSource + iDestination;
  // ' Number of = equalities.....: ')
  TotalNumberOfConstraints := NumberOfInequalitiesLess +
    NumberOfInequalitiesGreater + NumberOfEqualities;
  { Total number of constraints }
  setLength(aa, succ(TotalNumberOfConstraints + 2),
    succ(NumberOfVariables + 1));
  setLength(bb, succ(TotalNumberOfConstraints + 2),
    succ(NumberOfVariables + 1));
  for i := 1 to TotalNumberOfConstraints + 2 do
    for j := 1 to NumberOfVariables + 1 do
    begin
      aa[i, j] := 0.0;
      bb[i, j] := 0.0;
    end;
  // На входе максимизируемая функция записывается в первой строке
  // передавемой матрицы: первый элемент - свободный член (константа),
  // далее по порядку коэффициенты перед соответствующими переменными
  aa[1, 1] := 0; // (' Constant term : ');
  k := 1;
  FOR i := 1 TO iSource DO
  begin
    FOR j := 1 TO iDestination DO
    begin
      inc(k);
      aa[1, k] := -Prices[i, j];
      aa[i + 1, j + 1 + (i - 1) * iDestination] := -1; // Свободные члены
    end;
    aa[i + 1, 1] := dataSource[i]; // Свободные члены
  end;

  FOR j := 1 TO iDestination DO
  begin
    // inc(k);
    aa[iSource + j + 1, 1] := DataDestination[j]; // Свободные члены
    FOR i := 1 TO iSource DO
    begin
      aa[iSource + j + 1, 2 + (i - 1) * iDestination + j - 1] := -1;
      // Свободные члены
    end;
  end;

  { input constraints }
  // На входе функции ограничения записываются в последующих строках
  // передавемой матрицы: первый элемент - свободный член (константа),
  // далее по порядку коэффициенты перед соответствующими переменными
  // inc(k);

  for i := 1 to TotalNumberOfConstraints + 2 do
    for j := 1 to NumberOfVariables + 1 do
    begin
      bb[i, j] := aa[i, j];
    end;

end;

procedure fillResulTable(LvInput: TListView; var aa: teMatrix);
var
  // Ok: boolean;
  // OpenedFile: TextFile;
  // DataTextName: string;
  i, j: integer;
  ListItem: TListItem;
begin
  with LvInput do
  begin
    ListItem := Items.Add;
    ListItem.Caption := 'Переменных: ' + IntToStr(NumberOfVariables);
    ListItem := Items.Add;
    ListItem.Caption := 'Ограничений: ' + IntToStr(TotalNumberOfConstraints);
    ListItem.SubItems.Add('Типа >= ' + floatToStr(NumberOfInequalitiesGreater));
    ListItem.SubItems.Add('Типа <= ' + floatToStr(NumberOfInequalitiesLess));
    ListItem.SubItems.Add('Типа = ' + floatToStr(NumberOfEqualities));
    ListItem := Items.Add;
    ListItem.Caption := 'Целевая функция: '; // + IntToStr(IDES);
    for i := 2 to NumberOfVariables + 1 do
      ListItem.SubItems.Add(floatToStr(aa[1, i]));

    ListItem := Items.Add;
    ListItem.Caption := 'Ограничения: ';
    FOR i := 1 TO NumberOfVariables DO // объемы грузов у поставщиков
      ListItem.SubItems.Add('x[' + IntToStr(i) + ']');

    FOR i := 2 TO TotalNumberOfConstraints+1 DO
    begin
      ListItem := Items.Add;
      ListItem.Caption := '#' + IntToStr(i)+'   '+floatToStr(aa[i, 1]);
      FOR j := 1 TO NumberOfVariables DO // объемы грузов у поставщиков
        ListItem.SubItems.Add(floatToStr(aa[i, j+1]));
    end;

  end;
end;

procedure TMainFrm.btReadDataTransportClick(Sender: TObject);
var
  Ok: boolean;
  OpenedFile: TextFile;
  DataTextName: string;
  i, j: integer;
  ListItem: TListItem;
begin
  LbInputData.Caption := 'Transport Model';
  for i := LvInput.Items.Count - 1 downto 1 do
    LvInput.Items.delete(i);

  DataTextName := Application.ExeName;
  // для определения текущего каталога
  if OpenFileNameDlg(DataTextName) then
  // если задано имя файла для чтения, то
  begin
{$I-}
    // открываем файл для чтения ' TRANSPORT MODEL')
    AssignFile(OpenedFile, DataTextName);
    Reset(OpenedFile);
{$I+}
    Ok := (IoResult = 0); // открылся?
    try
      if Ok then // открылся
      begin
        // ' NUMBER OF SOURCES ?  readln(ISOU);  из первой строки два числа
        Read(OpenedFile, ISOU);
        // ' NUMBER OF DESTINATIONS ? '); readln(IDES);
        ReadLn(OpenedFile, IDES);
        // ' INPUT THE AVAILABLE SOURCE QUANTITIES:');
        setLength(DAO, succ(ISOU)); // Source
        FOR i := 1 TO ISOU DO // Из второй строки - объемы грузов у поставщиков
        begin
          // write('  SOURCE #',I,' ? ');
          Read(OpenedFile, DAO[i]);
        end;
        ReadLn(OpenedFile);
        // writeln(' INPUT THE REQUIRED DESTINATION QUANTITIES:');
        setLength(RAD, succ(IDES)); // Destination
        FOR i := 1 TO IDES DO
        // Из третьей строки - требуемые объемы грузов получателей
        begin
          // '  DESTINATION #',I,' ? ');
          Read(OpenedFile, RAD[i]);
        end;
        ReadLn(OpenedFile);
        // ' INPUT TRANSPORT COSTS MATRIX:');
        setLength(cEmptyPrice, succ(ISOU), succ(IDES));
        // чтение данных, определяющих время передвижения от станции к станции
        setLength(DaysOfRoute, succ(ISOU), succ(IDES)); // ?????????

        FOR i := 1 TO ISOU DO
        // далее ISOU строк стоимостей перегона вагонов из пункта i (номер строки) в
        // пункт j (номер столбца от 1 до IDES
        begin

          FOR j := 1 TO IDES DO
          // в каждой строке стоимость перегона вагонов из пункта i (номер строки) в
          // пункт j (номер столбца от 1 до IDES
          begin
            // write('  FROM SOURCE #',I,' TO DESTINATION #',J,' ? ');
            Read(OpenedFile, cEmptyPrice[i, j]);
          end;
          ReadLn(OpenedFile);
        end;

        // Пример
        {
          3       4
          5000    10000   6000
          2000    11000   4000    4000
          200     700     800     9999
          400     400     500     500
          400     500     600     600
          Решение
           TRANSPORTS:
              FROM SOURCE #1 TO DESTINATION #1:  2000.00
              FROM SOURCE #1 TO DESTINATION #3:  3000.00
              FROM SOURCE #2 TO DESTINATION #2:  5000.00
              FROM SOURCE #2 TO DESTINATION #3:  1000.00
              FROM SOURCE #2 TO DESTINATION #4:  4000.00
              FROM SOURCE #3 TO DESTINATION #2:  6000.00

           TOTAL TRANSPORT COST:   10300000.0
        }
      end
      else
      begin
        MessageDlg('Could not open file', mtInformation, [mbOk], 0);
      end;
    finally
      if Ok then
        CloseFile(OpenedFile);
    end;
  end;

  FillDataForSimplexMethod(ISOU, IDES, DAO, RAD, cEmptyPrice);

  with LvInput do
  begin
    ListItem := Items.Add;
    ListItem.Caption := 'Поставщики: ' + IntToStr(ISOU);

    FOR i := 1 TO ISOU DO // объемы грузов у поставщиков
    begin
      ListItem.SubItems.Add(floatToStr(DAO[i]));
    end;

    ListItem := Items.Add;
    ListItem.Caption := 'Получатели: ' + IntToStr(IDES);
    FOR i := 1 TO IDES DO
    // Из третьей строки - требуемые объемы грузов получателей
    begin
      ListItem.SubItems.Add(floatToStr(RAD[i]));
    end;
    ListItem := Items.Add;
    ListItem.Caption := ' ';
    // ListItem.SubItems.Add(' ');
    ListItem.SubItems.Add('Стоимость перевозки');
    ListItem := Items.Add;
    ListItem.Caption := ' ';
    ListItem.SubItems.Add(' ');
    ListItem.SubItems.Add('Получатели');
    ListItem := Items.Add;
    ListItem.Caption := ' ';
    FOR i := 1 TO IDES DO
      ListItem.SubItems.Add(' #' + IntToStr(i));
    FOR i := 1 TO ISOU DO
    // далее ISOU строк стоимостей перегона вагонов из пункта i (номер строки) в
    // пункт j (номер столбца от 1 до IDES
    begin
      ListItem := Items.Add;
      ListItem.Caption := 'Поставщик №: ' + IntToStr(i);

      FOR j := 1 TO IDES DO
      // в каждой строке стоимость перегона вагонов из пункта i (номер строки) в
      // пункт j (номер столбца от 1 до IDES
      begin
        ListItem.SubItems.Add(floatToStr(cEmptyPrice[i, j]));
      end;
    end;
  end;
  PageCtrl1.ActivePage.Caption := 'Транспортная задача';
  LB_File.Caption := 'Data from file: ' + DataTextName;
end;



procedure TMainFrm.btReadSimplexDataClick(Sender: TObject);
var
  Ok: boolean;
  OpenedFile: TextFile;
  DataTextName: string;
  i, j: integer;
begin
  TransportProblem := false;
  for i := LvInput.Items.Count - 1 downto 0 do
    LvInput.Items.delete(i);
  DataTextName := Application.ExeName; // для определения текущего каталога
  if OpenFileNameDlg(DataTextName) then // если задано имя файла для чтения, то
  begin
{$I-}
    // открываем файл для чтения
    AssignFile(OpenedFile, DataTextName);
    Reset(OpenedFile);
{$I+}
    Ok := (IoResult = 0); // открылся?
    try
      if Ok then // открылся
      begin
        Read(OpenedFile, NumberOfVariables);
        // ' Number of variables in E.F.: ')

        Read(OpenedFile, NumberOfInequalitiesGreater);
        // ' Number of >= inequalities..: ')

        Read(OpenedFile, NumberOfInequalitiesLess);
        // ' Number of <= inequalities..: ')

        ReadLn(OpenedFile, NumberOfEqualities);
        // ' Number of = equalities.....: ')
        TotalNumberOfConstraints := NumberOfInequalitiesLess +
          NumberOfInequalitiesGreater + NumberOfEqualities;
        { Total number of constraints }
        setLength(aa, succ(TotalNumberOfConstraints + 2),
          succ(NumberOfVariables + 1));
        setLength(bb, succ(TotalNumberOfConstraints + 2),
          succ(NumberOfVariables + 1));
        for i := 1 to TotalNumberOfConstraints + 2 do
          for j := 1 to NumberOfVariables + 1 do
          begin
            aa[i, j] := 0.0;
            bb[i, j] := 0.0;
          end;
        {
          * Input Table:                                                 *
          *    0.00    1.00    1.00    3.00   -0.50                      *
          *  740.00   -1.00    0.00   -2.00    0.00                      *
          *    0.00    0.00   -2.00    0.00    7.00                      *
          *    0.50    0.00   -1.00    1.00   -2.00                      *
          *    9.00   -1.00   -1.00   -1.00   -1.00                      *

          * Maximize z = x1 + x2 + 3x3 -0.5x4 with conditions:           *
          *          x1  + 2x3 <= 740          ==> 740-x1-2x3>=0         *
          *          2x2 - 7x4 <= 0            ==> 0-2x2+7x4 >=0         *
          *          x2  - x3 + 2x4 >= 0.5     ==> 0.5-x2+x3-2x4<=0      *
          *          x1 + x2 + x3 +x4 = 9      ==> 9-x1-x2-x3-x4=0       *
          *          and all x's >=0.                                    *
        }
        // (' Input Economic Function:');
        // На входе максимизируемая функция записывается в первой строке
        // передавемой матрицы: первый элемент - свободный член (константа),
        // далее по порядку коэффициенты перед соответствующими переменными
        // (' Constant term : ');
        read(OpenedFile, aa[1, 1]);
        for i := 2 to NumberOfVariables + 1 do
        begin
          // write(' Coefficient #', i - 1, ': ');
          read(OpenedFile, aa[1, i]);
        end;
        ReadLn(OpenedFile);
        { input constraints }
        // На входе функции ограничения записываются в последующих строках
        // передавемой матрицы: первый элемент - свободный член (константа),
        // далее по порядку коэффициенты перед соответствующими переменными
        for i := 1 to TotalNumberOfConstraints do
        begin
          // (' Input constraint #', i, ':');
          // (' Constant term : ');
          read(OpenedFile, aa[i + 1, 1]);
          for j := 2 to NumberOfVariables + 1 do
          begin
            // (' Coefficient #', j - 1, ': ');
            read(OpenedFile, aa[i + 1, j]);
          end;
          ReadLn(OpenedFile);
        end;

        for i := 1 to TotalNumberOfConstraints + 2 do
          for j := 1 to NumberOfVariables + 1 do
          begin
            bb[i, j] := aa[i, j];
          end;

      end
      else
      begin
        MessageDlg('Could not open file', mtInformation, [mbOk], 0);
      end;
    finally
      if Ok then
        CloseFile(OpenedFile);
    end;
  end;

  PageCtrl1.ActivePage.Caption := 'Общая задача линейного программирования';
  fillResulTable(LvInput, aa);
  LB_File.Caption := 'Data from file: ' + DataTextName;
end;

procedure btsaveTransportClick(Optimum: real);
var
  Ok: boolean;
  SaveFile: TextFile;
  DataTextName: string;
  i, j: integer;
begin
  DataTextName := Application.ExeName; // для определения текущего каталога
  DataTextName := 'Data_Transport.txt';
  // if SaveFileNameDlg(DataTextName) then // если выбрали имя файла для записи, то
  begin
    {
      * DAO(ISOU)     : AVAILABLE SOURCE QUANTITIES               *
      * RAD(IDES)     : REQUIRED DESTINATION QUANTITIES           *
    }

{$I-}
    // открываем файл для записи
    AssignFile(SaveFile, DataTextName);
    Rewrite(SaveFile);
{$I+}
    Ok := (IoResult = 0); // открылся?
    try
      if Ok then // открылся
      begin
        writeln(SaveFile, ' TRANSPORTS:');
        FOR i := 1 TO ISOU DO
          FOR j := 1 TO IDES DO
          begin
            IF XM[i, j] <> 0 THEN
              writeln(SaveFile, '    FROM SOURCE #', i, ' TO DESTINATION #', j,
                ': ', XM[i, j]:8:2);
            // IF aa[i, j] <> 0 THEN
            // writeln(SaveFile, '    FROM SOURCE #', i, ' TO DESTINATION #', j,
            // ': ', aa[i, j]:8:2);
          end;
        writeln(SaveFile);
        writeln(SaveFile, ' TOTAL TRANSPORT COST: ', Optimum:12:1);
      end
      else
      begin
        MessageDlg('Файл не открылся', mtInformation, [mbOk], 0);
      end;
    finally
      if Ok then
        CloseFile(SaveFile);
    end;
  end;
end;



procedure TMainFrm.btSolveSimplexClick(Sender: TObject);
var
  ListItem: TListItem;
  i, j, k: integer;
//  StopWatch: TStopwatch;
  ElapsedMillseconds: Int64;
  Sw: string;
  SolutionArray: TeVector;
begin
  // for I := LvInput.Items.Count-1 downto 0 do
  // LvInput.Items.Delete(I);

//  lb_TimeExecution.Caption := '';
  setLength(IPOSV, succ(TotalNumberOfConstraints));
  setLength(IZROV, succ(NumberOfVariables));
//  StopWatch := TStopwatch.StartNew;
  // do something that requires measurement
  Calc_SimplexProblem(NumberOfVariables, NumberOfInequalitiesGreater,
    NumberOfInequalitiesLess, NumberOfEqualities, aa, IPOSV, IZROV, icase);
//  ElapsedMillseconds := StopWatch.ElapsedMilliseconds;

//  lb_TimeExecution.Caption := 'Done. Time = ' +
//    IntToStr(ElapsedMillseconds) + 'ms';
  with LvInput do
  begin
    ListItem := Items.Add;
    if icase = 0 then { result ok. }
    begin
      setLength(SolutionArray, succ(NumberOfVariables));
      if TransportProblem then
        Sw := 'Оптимум: = ' + floatToStr(-aa[1, 1])
      else
        Sw := 'Максимум : = ' + floatToStr(aa[1, 1]);
      ListItem.Caption := Sw;
      // Выбор ненулевых компонент решения
      for i := 1 to NumberOfVariables do
      begin
        for j := 1 to TotalNumberOfConstraints do
          if IPOSV[j] = i then
          begin
            SolutionArray[i] := aa[j + 1, 1];
          end
      end;
      // Выбор нулевых компонент решения
      for j := 1 to NumberOfVariables do
      begin
        if (IZROV[j] >= 1) and (IZROV[j] <= NumberOfVariables) then
          SolutionArray[IZROV[j]] := 0.0;
      end;
      ListItem := Items.Add;
      if NumberOfVariables < 30 then
        for i := 1 to NumberOfVariables do
        begin
          ListItem.SubItems.Add('x[' + IntToStr(i) + '] = ' +
            floatToStr(SolutionArray[i]));
        end;

      if TransportProblem then
      begin
        // Вводим массив XM компонент решения
        // кол-во вагонов от i-го поставщика j-му потребителю
        setLength(XM, succ(iTable), succ(jTable));
        for i := 1 to iTable do
          for j := 1 to jTable do
            XM[i, j] := 0;

        k := 0;
        for i := 1 to iTable do
        begin
          ListItem := Items.Add;
          for j := 1 to jTable do
          begin
            inc(k);
            if SolutionArray[k] > 0 then
            begin
              ListItem.SubItems.Add('x[' + IntToStr(i) + ',' + IntToStr(j) +
                '] = ' + floatToStr(SolutionArray[k]));
              XM[i, j] := SolutionArray[k];
            end
            else
              ListItem.SubItems.Add(' ');

          end;
        end;
        btsaveTransportClick(-aa[1, 1]);
      end;
      SolutionArray := nil;
    end
    else
      ListItem.Caption := 'Решение не найдено : = ' + '(error code = )' +
        IntToStr(icase);
  end;
  // for I := LvInput.Items.Count-1 downto 1 do
  // LvInput.Items.Delete(I);
end;



end.
