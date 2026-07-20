[DefaultOutputDestinationSettings = [DestinationDefinition = [Kind = "Reference", QueryName = "DefaultDestination", IsNewTarget = true], UpdateMethod = [Kind = "Append"], DestinationTypeSettings = [Kind = "Table"]], StagingDefinition = [Kind = "FastCopy"]]
section Section1;
shared DefaultDestination = Fabric.Warehouse([CreateNavigationProperties = false]){[workspaceId = "13f58150-d5e2-4e79-847f-e113e9d97e1e"]}[Data]{[warehouseId = "75d61eb4-720f-448a-809f-c97057fd0b5b"]}[Data];
[DataDestinations = {[Definition = [Kind = "Reference", QueryName = "Employees_DataDestination", IsNewTarget = true], Settings = [Kind = "Manual", AllowCreation = true, ColumnSettings = [Mappings = {[SourceColumnName = "EmployeeID", DestinationColumnName = "EmployeeID"], [SourceColumnName = "FirstName", DestinationColumnName = "FirstName"], [SourceColumnName = "LastName", DestinationColumnName = "LastName"], [SourceColumnName = "Department", DestinationColumnName = "Department"], [SourceColumnName = "Salary", DestinationColumnName = "Salary"], [SourceColumnName = "JoiningDate", DestinationColumnName = "JoiningDate"]}], DynamicSchema = false, UpdateMethod = [Kind = "Replace"], TypeSettings = [Kind = "Table"]]]}]
shared Employees = let
  Source = Sql.Database("EIT-6-HRADIKPRA", "DQDB"),
  #"Navigation 1" = Source{[Schema = "dbo", Item = "Employees"]}[Data]
in
  #"Navigation 1";
shared Employees_DataDestination = let
  Pattern = Fabric.Warehouse([CreateNavigationProperties = false, HierarchicalNavigation = true]),
  Navigation_1 = Pattern{[workspaceId = "13f58150-d5e2-4e79-847f-e113e9d97e1e"]}[Data],
  Navigation_2 = Navigation_1{[warehouseId = "75d61eb4-720f-448a-809f-c97057fd0b5b"]}[Data],
  Navigation_3 = Navigation_2{[Schema = "dbo"]}[Data],
  TableNavigation = Navigation_3{[Name = "Employees"]}?[Data]?
in
  TableNavigation;
