[StagingDefinition = [Kind = "FastCopy"]]
section Section1;
[DataDestinations = {[Definition = [Kind = "Reference", QueryName = "Titanic_DataDestination", IsNewTarget = true], Settings = [Kind = "Automatic", TypeSettings = [Kind = "Table"]]]}]
shared Titanic = let
  Source = Excel.Workbook(Web.Contents("https://codenai-my.sharepoint.com/personal/nadir_codenai_onmicrosoft_com/Documents/Apps/Microsoft Power Query/Uploaded Files/Titanic 2.xlsx"), null, true),
  #"Navigation 1" = Source{[Item = "Titanic", Kind = "Sheet"]}[Data],
  #"Promoted headers" = Table.PromoteHeaders(#"Navigation 1", [PromoteAllScalars = true]),
  #"Changed column type" = Table.TransformColumnTypes(#"Promoted headers", {{"survived", Int64.Type}, {"pclass", Int64.Type}, {"sex", type text}, {"age", Int64.Type}, {"sibsp", Int64.Type}, {"parch", Int64.Type}, {"fare", type number}, {"embarked", type text}, {"class", type text}, {"who", type text}, {"adult_male", type logical}, {"embark_town", type text}, {"alone", type logical}})
in
  #"Changed column type";
shared Titanic_DataDestination = let
  Pattern = Lakehouse.Contents([CreateNavigationProperties = false, EnableFolding = false, HierarchicalNavigation = null, PreserveOrder = null]),
  Navigation_1 = Pattern{[workspaceId = "13f58150-d5e2-4e79-847f-e113e9d97e1e"]}[Data],
  Navigation_2 = Navigation_1{[lakehouseId = "5367578c-0a99-4edf-8bb1-c0eb3e492902"]}[Data],
  TableNavigation = Navigation_2{[Id = "Titanic", ItemKind = "Table"]}?[Data]?
in
  TableNavigation;
