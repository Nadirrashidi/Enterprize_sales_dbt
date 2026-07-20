[DefaultOutputDestinationSettings = [DestinationDefinition = [Kind = "Reference", QueryName = "DefaultDestination", IsNewTarget = true], UpdateMethod = [Kind = "Replace"], DestinationTypeSettings = [Kind = "Table"]], StagingDefinition = [Kind = "FastCopy"]]
section Section1;
shared DefaultDestination = Lakehouse.Contents([EnableFolding = false]){[workspaceId = "13f58150-d5e2-4e79-847f-e113e9d97e1e"]}[Data]{[lakehouseId = "227047a2-e24f-4004-a249-3aee1b7922b9"]}[Data];
[BindToDefaultDestination = true]
shared Employees = let
  Source = Sql.Database("EIT-6-HRADIKPRA", "DQDB"),
  #"Navigation 1" = Source{[Schema = "dbo", Item = "Employees"]}[Data]
in
  #"Navigation 1";
