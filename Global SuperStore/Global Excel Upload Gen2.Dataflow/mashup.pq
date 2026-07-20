[StagingDefinition = [Kind = "FastCopy"]]
section Section1;
[DataDestinations = {[Definition = [Kind = "Reference", QueryName = "Global-Superstore - Copy_DataDestination", IsNewTarget = true], Settings = [Kind = "Automatic", TypeSettings = [Kind = "Table"]]]}]
shared #"Global-Superstore - Copy" = let
  Source = Excel.Workbook(Web.Contents("https://codenai-my.sharepoint.com/personal/nadir_codenai_onmicrosoft_com/Documents/Apps/Microsoft Power Query/Uploaded Files/Global-Superstore 2.xlsx"), null, true),
  #"Navigation 1" = Source{[Item = "Global-Superstore - Copy", Kind = "Sheet"]}[Data],
  #"Promoted headers" = Table.PromoteHeaders(#"Navigation 1", [PromoteAllScalars = true]),
  #"Changed column type" = Table.TransformColumnTypes(#"Promoted headers", {{"Row ID", Int64.Type}, {"Order ID", type text}, {"Order Date", type date}, {"Ship Date", type date}, {"Ship Mode", type text}, {"Customer ID", type text}, {"Customer Name", type text}, {"Segment", type text}, {"City", type text}, {"State", type text}, {"Country", type text}, {"Postal Code", Int64.Type}, {"Market", type text}, {"Region", type text}, {"Product ID", type text}, {"Category", type text}, {"Sub-Category", type text}, {"Product Name", type text}, {"Sales", type number}, {"Quantity", Int64.Type}, {"Discount", type number}, {"Profit", type number}, {"Shipping Cost", type number}, {"Order Priority", type text}}),
  #"Renamed columns" = Table.RenameColumns(#"Changed column type", {{"Sub-Category", "SubCategory"}, {"Row ID", "RowID"}, {"Order ID", "OrderID"}, {"Order Date", "OrderDate"}, {"Ship Date", "ShipDate"}, {"Ship Mode", "ShipMode"}, {"Customer ID", "CustomerID"}, {"Customer Name", "CustomerName"}, {"Postal Code", "PostalCode"}, {"Product ID", "ProductID"}, {"Product Name", "ProductName"}, {"Shipping Cost", "ShippingCost"}, {"Order Priority", "OrderPriority"}})
in
  #"Renamed columns";
shared #"Global-Superstore - Copy_DataDestination" = let
  Pattern = Lakehouse.Contents([CreateNavigationProperties = false, EnableFolding = false, HierarchicalNavigation = null]),
  Navigation_1 = Pattern{[workspaceId = "."]}[Data],
  Navigation_2 = Navigation_1{[lakehouseName = "Globallake"]}[Data],
  TableNavigation = Navigation_2{[Id = "Global-Superstore", ItemKind = "Table"]}?[Data]?
in
  TableNavigation;
