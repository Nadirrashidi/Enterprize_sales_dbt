[DefaultOutputDestinationSettings = [DestinationDefinition = [Kind = "Reference", QueryName = "DefaultDestination", IsNewTarget = true], UpdateMethod = [Kind = "Replace"], DestinationTypeSettings = [Kind = "Table"]], StagingDefinition = [Kind = "FastCopy"]]
section Section1;
shared DefaultDestination = Lakehouse.Contents([EnableFolding = false]){[workspaceId = "13f58150-d5e2-4e79-847f-e113e9d97e1e"]}[Data]{[lakehouseId = "dd2f0124-3b8e-4372-8d62-96a1c4bf7b99"]}[Data];
[BindToDefaultDestination = true]
shared ApplicationLogs = let
  Source = Sql.Database("EIT-6-HRADIKPRA", "KQLLearnDataBase"),
  #"Navigation 1" = Source{[Schema = "dbo", Item = "ApplicationLogs"]}[Data]
in
  #"Navigation 1";
[BindToDefaultDestination = true]
shared CustomerJourney = let
  Source = Sql.Database("EIT-6-HRADIKPRA", "KQLLearnDataBase"),
  #"Navigation 1" = Source{[Schema = "dbo", Item = "CustomerJourney"]}[Data]
in
  #"Navigation 1";
[BindToDefaultDestination = true]
shared ECommerceSales = let
  Source = Sql.Database("EIT-6-HRADIKPRA", "KQLLearnDataBase"),
  #"Navigation 1" = Source{[Schema = "dbo", Item = "ECommerceSales"]}[Data]
in
  #"Navigation 1";
[BindToDefaultDestination = true]
shared IoT_SensorData = let
  Source = Sql.Database("EIT-6-HRADIKPRA", "KQLLearnDataBase"),
  #"Navigation 1" = Source{[Schema = "dbo", Item = "IoT_SensorData"]}[Data]
in
  #"Navigation 1";
[BindToDefaultDestination = true]
shared ServerMetrics = let
  Source = Sql.Database("EIT-6-HRADIKPRA", "KQLLearnDataBase"),
  #"Navigation 1" = Source{[Schema = "dbo", Item = "ServerMetrics"]}[Data]
in
  #"Navigation 1";
