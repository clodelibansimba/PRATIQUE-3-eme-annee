unit ST_TypesVars;

interface

Type
  TIntVector = array of Integer;
  TIntMatrix = array of TIntVector;

  TeVector = array of double;
  TeMatrix = array of TeVector;

Var
  TransportProblem: boolean;
  NumberOfVariables: Integer;
  TotalNumberOfConstraints, NumberOfInequalitiesLess,
    NumberOfInequalitiesGreater, NumberOfEqualities: Integer;
  aa, bb: TeMatrix;
  IPOSV, IZROV: TIntVector;
  IDES, ISOU: Integer;
  DAO, RAD: TeVector;
  DaysOfRoute: TIntMatrix;
  cEmptyPrice, XM, R: TeMatrix;
  icase: integer;
  iTable, jTable: integer;
  iPriceIndex, jPriceIndex: integer;

implementation

end.
