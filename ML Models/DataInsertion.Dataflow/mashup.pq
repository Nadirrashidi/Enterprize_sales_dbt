[DefaultOutputDestinationSettings = [DestinationDefinition = [Kind = "Reference", QueryName = "DefaultDestination", IsNewTarget = true], UpdateMethod = [Kind = "Replace"], DestinationTypeSettings = [Kind = "Table"]], StagingDefinition = [Kind = "FastCopy"]]
section Section1;
shared DefaultDestination = Lakehouse.Contents([EnableFolding = false]){[workspaceId = "13f58150-d5e2-4e79-847f-e113e9d97e1e"]}[Data]{[lakehouseId = "ff966589-7d26-47cd-a4a1-5cd14972061e"]}[Data];
[BindToDefaultDestination = true]
shared CustomerOrders = let
  Source = Sql.Database("EIT-6-HRADIKPRA", "FabricLearningDB"),
  #"Navigation 1" = Source{[Schema = "dbo", Item = "CustomerOrders"]}[Data]
in
  #"Navigation 1";
[BindToDefaultDestination = true]
shared Customers = let
  Source = Sql.Database("EIT-6-HRADIKPRA", "FabricLearningDB"),
  #"Navigation 1" = Source{[Schema = "dbo", Item = "Customers"]}[Data]
in
  #"Navigation 1";
[BindToDefaultDestination = true]
shared DailySales = let
  Source = Sql.Database("EIT-6-HRADIKPRA", "FabricLearningDB"),
  #"Navigation 1" = Source{[Schema = "dbo", Item = "DailySales"]}[Data]
in
  #"Navigation 1";
[BindToDefaultDestination = true]
shared Products = let
  Source = Sql.Database("EIT-6-HRADIKPRA", "FabricLearningDB"),
  #"Navigation 1" = Source{[Schema = "dbo", Item = "Products"]}[Data]
in
  #"Navigation 1";
[BindToDefaultDestination = true]
shared Purchases = let
  Source = Sql.Database("EIT-6-HRADIKPRA", "FabricLearningDB"),
  #"Navigation 1" = Source{[Schema = "dbo", Item = "Purchases"]}[Data]
in
  #"Navigation 1";
[BindToDefaultDestination = true]
shared SalesPredictionData = let
  Source = Sql.Database("EIT-6-HRADIKPRA", "FabricLearningDB"),
  #"Navigation 1" = Source{[Schema = "dbo", Item = "SalesPredictionData"]}[Data]
in
  #"Navigation 1";
[BindToDefaultDestination = true]
shared SystemMetrics = let
  Source = Sql.Database("EIT-6-HRADIKPRA", "FabricLearningDB"),
  #"Navigation 1" = Source{[Schema = "dbo", Item = "SystemMetrics"]}[Data]
in
  #"Navigation 1";
