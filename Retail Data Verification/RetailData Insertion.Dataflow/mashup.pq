[StagingDefinition = [Kind = "FastCopy"]]
section Section1;
[DataDestinations = {[Definition = [Kind = "Reference", QueryName = "retail_sales_dataset_DataDestination", IsNewTarget = true], Settings = [Kind = "Automatic", TypeSettings = [Kind = "Table"]]]}]
shared retail_sales_dataset = let
  Source = Csv.Document(Web.Contents("https://codenai-my.sharepoint.com/personal/nadir_codenai_onmicrosoft_com/Documents/Apps/Microsoft Power Query/Uploaded Files/retail_sales_dataset.csv"), [Delimiter = ",", Columns = 9, QuoteStyle = QuoteStyle.None]),
  #"Promoted headers" = Table.PromoteHeaders(Source, [PromoteAllScalars = true]),
  #"Changed column type" = Table.TransformColumnTypes(#"Promoted headers", {{"Transaction ID", Int64.Type}, {"Date", type date}, {"Customer ID", type text}, {"Gender", type text}, {"Age", Int64.Type}, {"Product Category", type text}, {"Quantity", Int64.Type}, {"Price per Unit", Int64.Type}, {"Total Amount", Int64.Type}})
in
  #"Changed column type";
shared retail_sales_dataset_DataDestination = let
  Pattern = Lakehouse.Contents([CreateNavigationProperties = false, EnableFolding = false, HierarchicalNavigation = null, PreserveOrder = null]),
  Navigation_1 = Pattern{[workspaceId = "13f58150-d5e2-4e79-847f-e113e9d97e1e"]}[Data],
  Navigation_2 = Navigation_1{[lakehouseId = "5f830b2d-95c4-4a60-9f63-ba6c405f270b"]}[Data],
  TableNavigation = Navigation_2{[Id = "retail_sales", ItemKind = "Table"]}?[Data]?
in
  TableNavigation;
