[DefaultOutputDestinationSettings = [DestinationDefinition = [Kind = "Reference", QueryName = "DefaultDestination", IsNewTarget = true], UpdateMethod = [Kind = "Replace"], DestinationTypeSettings = [Kind = "Table"]], StagingDefinition = [Kind = "FastCopy"]]
section Section1;
shared DefaultDestination = Lakehouse.Contents([EnableFolding = false]){[workspaceId = "13f58150-d5e2-4e79-847f-e113e9d97e1e"]}[Data]{[lakehouseId = "8a80baaa-ffdf-47ed-8060-8fdf39a5f92b"]}[Data];
[DataDestinations = {[Definition = [Kind = "Reference", QueryName = "Employees_DataDestination", IsNewTarget = true], Settings = [Kind = "Automatic", TypeSettings = [Kind = "Table"]]]}]
shared Employees = let
  Source = Sql.Database("EIT-6-HRADIKPRA", "DQDB"),
  #"Navigation 1" = Source{[Schema = "dbo", Item = "Employees"]}[Data]
in
  #"Navigation 1";
shared Employees_DataDestination = let
  Pattern = Lakehouse.Contents([CreateNavigationProperties = false, EnableFolding = false, HierarchicalNavigation = true, EnableVorder = true, OutputMetadataRefresh = true]),
  Navigation_1 = Pattern{[workspaceId = "13f58150-d5e2-4e79-847f-e113e9d97e1e"]}[Data],
  Navigation_2 = Navigation_1{[lakehouseId = "8a80baaa-ffdf-47ed-8060-8fdf39a5f92b"]}[Data],
  Navigation_3 = Navigation_2{[Id = "dbo", ItemKind = "Schema"]}[Data],
  TableNavigation = Navigation_3{[Id = "Employees", ItemKind = "Table"]}?[Data]?
in
  TableNavigation;
