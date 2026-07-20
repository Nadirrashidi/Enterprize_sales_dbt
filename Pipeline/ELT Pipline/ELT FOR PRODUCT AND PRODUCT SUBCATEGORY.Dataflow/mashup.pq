[StagingDefinition = [Kind = "FastCopy"]]
section Section1;
shared AdventureWorks_Product_Categories = let
  Source = Lakehouse.Contents([HierarchicalNavigation = null]),
  #"Navigation 1" = Source{[workspaceId = "13f58150-d5e2-4e79-847f-e113e9d97e1e"]}[Data],
  #"Navigation 2" = #"Navigation 1"{[lakehouseId = "dea4f12e-4a91-439a-b217-9ddae769951c"]}[Data],
  #"Navigation 3" = #"Navigation 2"{[Id = "Files", ItemKind = "Folder"]}[Data],
  #"Navigation 4" = #"Navigation 3"{[Name = "RawData"]}[Content],
  #"Navigation 5" = #"Navigation 4"{[Name = "AdventureWorks_Product_Categories"]}[Content],
  Navigation = #"Navigation 5"{[Name = "AdventureWorks_Product_Categories.csv"]}[Content],
  #"Imported CSV" = Csv.Document(Navigation, [Delimiter = ",", Columns = 2, QuoteStyle = QuoteStyle.None]),
  #"Promoted headers" = Table.PromoteHeaders(#"Imported CSV", [PromoteAllScalars = true]),
  #"Changed column type" = Table.TransformColumnTypes(#"Promoted headers", {{"ProductCategoryKey", Int64.Type}, {"CategoryName", type text}})
in
  #"Changed column type";
shared Product_Subcategories = let
  Source = Lakehouse.Contents([HierarchicalNavigation = null]),
  #"Navigation 1" = Source{[workspaceId = "13f58150-d5e2-4e79-847f-e113e9d97e1e"]}[Data],
  #"Navigation 2" = #"Navigation 1"{[lakehouseId = "dea4f12e-4a91-439a-b217-9ddae769951c"]}[Data],
  #"Navigation 3" = #"Navigation 2"{[Id = "Files", ItemKind = "Folder"]}[Data],
  #"Navigation 4" = #"Navigation 3"{[Name = "RawData"]}[Content],
  #"Navigation 5" = #"Navigation 4"{[Name = "Product_Subcategories"]}[Content],
  Navigation = #"Navigation 5"{[Name = "AdventureWorks_Product_Subcategories.csv"]}[Content],
  #"Imported CSV" = Csv.Document(Navigation, [Delimiter = ",", Columns = 3, QuoteStyle = QuoteStyle.None]),
  #"Promoted headers" = Table.PromoteHeaders(#"Imported CSV", [PromoteAllScalars = true]),
  #"Changed column type" = Table.TransformColumnTypes(#"Promoted headers", {{"ProductSubcategoryKey", Int64.Type}, {"SubcategoryName", type text}, {"ProductCategoryKey", Int64.Type}})
in
  #"Changed column type";
[DataDestinations = {[Definition = [Kind = "Reference", QueryName = "Cleaned_Prod_Cat_Subcat_DataDestination", IsNewTarget = true], Settings = [Kind = "Automatic", TypeSettings = [Kind = "Table"]]]}]
shared Cleaned_Prod_Cat_Subcat = let
  Source = Table.NestedJoin(AdventureWorks_Product_Categories, {"ProductCategoryKey"}, Product_Subcategories, {"ProductCategoryKey"}, "Product_Subcategories", JoinKind.LeftOuter),
  #"Expanded Product_Subcategories" = Table.ExpandTableColumn(Source, "Product_Subcategories", {"ProductSubcategoryKey", "SubcategoryName", "ProductCategoryKey"}, {"ProductSubcategoryKey", "SubcategoryName", "ProductCategoryKey.1"})
in
  #"Expanded Product_Subcategories";
shared Cleaned_Prod_Cat_Subcat_DataDestination = let
  Pattern = Lakehouse.Contents([HierarchicalNavigation = null, CreateNavigationProperties = false, EnableFolding = false]),
  Navigation_1 = Pattern{[workspaceId = "13f58150-d5e2-4e79-847f-e113e9d97e1e"]}[Data],
  Navigation_2 = Navigation_1{[lakehouseId = "dea4f12e-4a91-439a-b217-9ddae769951c"]}[Data],
  TableNavigation = Navigation_2{[Id = "Cleaned_Prod_Cat_Subcat", ItemKind = "Table"]}?[Data]?
in
  TableNavigation;
