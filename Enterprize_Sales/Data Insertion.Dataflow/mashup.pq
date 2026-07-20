[DefaultOutputDestinationSettings = [DestinationDefinition = [Kind = "Reference", QueryName = "DefaultDestination", IsNewTarget = true], UpdateMethod = [Kind = "Append"], DestinationTypeSettings = [Kind = "Table"]], StagingDefinition = [Kind = "FastCopy"]]
section Section1;
shared DefaultDestination = Fabric.Warehouse([CreateNavigationProperties = false]){[workspaceId = "13f58150-d5e2-4e79-847f-e113e9d97e1e"]}[Data]{[warehouseId = "9b425076-ffa0-46ac-a2fd-9b474e0a7525"]}[Data];
[BindToDefaultDestination = true]
shared DimCustomer = let
  Source = Csv.Document(Web.Contents("https://codenai-my.sharepoint.com/personal/nadir_codenai_onmicrosoft_com/Documents/Apps/Microsoft Power Query/Uploaded Files/DimCustomer.csv"), [Delimiter = ",", Columns = 4, Encoding = 65001, QuoteStyle = QuoteStyle.None]),
  #"Promoted headers" = Table.PromoteHeaders(Source, [PromoteAllScalars = true])
in
  #"Promoted headers";
[BindToDefaultDestination = true]
shared DimGeography = let
  Source = Csv.Document(Web.Contents("https://codenai-my.sharepoint.com/personal/nadir_codenai_onmicrosoft_com/Documents/Apps/Microsoft Power Query/Uploaded Files/DimGeography.csv"), [Delimiter = ",", Columns = 5, Encoding = 65001, QuoteStyle = QuoteStyle.None]),
  #"Promoted headers" = Table.PromoteHeaders(Source, [PromoteAllScalars = true])
in
  #"Promoted headers";
[BindToDefaultDestination = true]
shared DimProduct = let
  Source = Csv.Document(Web.Contents("https://codenai-my.sharepoint.com/personal/nadir_codenai_onmicrosoft_com/Documents/Apps/Microsoft Power Query/Uploaded Files/DimProduct.csv"), [Delimiter = ",", Columns = 6, Encoding = 65001, QuoteStyle = QuoteStyle.None]),
  #"Promoted headers" = Table.PromoteHeaders(Source, [PromoteAllScalars = true]),
  #"Changed column type" = Table.TransformColumnTypes(#"Promoted headers", {{"ProductID", type text}, {"Category", type text}, {"Subcategory", type text}, {"ProductName", type text}, {"StandardCost", type number}, {"ListPrice", Int64.Type}})
in
  #"Changed column type";
[BindToDefaultDestination = true]
shared FactSales = let
  Source = Csv.Document(Web.Contents("https://codenai-my.sharepoint.com/personal/nadir_codenai_onmicrosoft_com/Documents/Apps/Microsoft Power Query/Uploaded Files/FactSales.csv"), [Delimiter = ",", Columns = 14, Encoding = 65001, QuoteStyle = QuoteStyle.None]),
  #"Promoted headers" = Table.PromoteHeaders(Source, [PromoteAllScalars = true]),
  #"Changed column type" = Table.TransformColumnTypes(#"Promoted headers", {{"SalesLineID", type text}, {"OrderID", type text}, {"OrderDateKey", Int64.Type}, {"OrderDate", type date}, {"CustomerID", type text}, {"ProductID", type text}, {"GeographyID", type text}, {"Quantity", Int64.Type}, {"UnitPrice", type number}, {"GrossSales", type number}, {"DiscountAmount", type number}, {"NetSales", type number}, {"TotalCost", type number}, {"Profit", type number}})
in
  #"Changed column type";
