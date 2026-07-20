[StagingDefinition = [Kind = "FastCopy"]]
section Section1;
[DataDestinations = {[Definition = [Kind = "Reference", QueryName = "restaurant_DataDestination", IsNewTarget = true], Settings = [Kind = "Automatic", TypeSettings = [Kind = "Table"]]]}]
shared restaurant = let
  Source = Csv.Document(Web.Contents("https://codenai-my.sharepoint.com/personal/nadir_codenai_onmicrosoft_com/Documents/Apps/Microsoft Power Query/Uploaded Files/restaurant.csv"), [Delimiter = ",", Columns = 18, Encoding = 65001, QuoteStyle = QuoteStyle.None]),
  #"Promoted headers" = Table.PromoteHeaders(Source, [PromoteAllScalars = true]),
  #"Changed column type" = Table.TransformColumnTypes(#"Promoted headers", {{"RestaurantID", Int64.Type}, {"CountryCode", Int64.Type}, {"City", type text}, {"Locality", type text}, {"LocalityVerbose", type text}, {"", type text}, {"Cuisines", type text}, {"Currency", type text}, {"HasTablebooking", type text}, {"HasOnlinedelivery", type text}, {"Isdeliveringnow", type text}, {"Switchtoordermenu", type text}, {"Pricerange", Int64.Type}, {"Votes", Int64.Type}, {"AverageCostfortwo", Int64.Type}, {"Rating", type number}, {"DatekeyOpening", type text}, {"Cuisines 1", type text}}),
  #"Choose columns" = Table.SelectColumns(#"Changed column type", {"RestaurantID", "CountryCode", "City", "Locality", "LocalityVerbose", "Cuisines", "Currency", "HasTablebooking", "HasOnlinedelivery", "Isdeliveringnow", "Switchtoordermenu", "Pricerange", "Votes", "AverageCostfortwo", "Rating", "DatekeyOpening", "Cuisines 1"})
in
  #"Choose columns";
shared restaurant_DataDestination = let
  Pattern = Lakehouse.Contents([CreateNavigationProperties = false, EnableFolding = false, HierarchicalNavigation = null, PreserveOrder = null]),
  Navigation_1 = Pattern{[workspaceId = "13f58150-d5e2-4e79-847f-e113e9d97e1e"]}[Data],
  Navigation_2 = Navigation_1{[lakehouseId = "783ac1da-c39d-4f40-b349-ad8710bc07ae"]}[Data],
  TableNavigation = Navigation_2{[Id = "restaurant", ItemKind = "Table"]}?[Data]?
in
  TableNavigation;
[DataDestinations = {[Definition = [Kind = "Reference", QueryName = "Country_DataDestination", IsNewTarget = true], Settings = [Kind = "Automatic", TypeSettings = [Kind = "Table"]]]}]
shared Country = let
  Source = Csv.Document(Web.Contents("https://codenai-my.sharepoint.com/personal/nadir_codenai_onmicrosoft_com/Documents/Apps/Microsoft Power Query/Uploaded Files/Country.csv"), [Delimiter = ",", Columns = 2, Encoding = 65001, QuoteStyle = QuoteStyle.None]),
  #"Promoted headers" = Table.PromoteHeaders(Source, [PromoteAllScalars = true]),
  #"Changed column type" = Table.TransformColumnTypes(#"Promoted headers", {{"countryID", Int64.Type}, {"country name", type text}})
in
  #"Changed column type";
shared Country_DataDestination = let
  Pattern = Lakehouse.Contents([CreateNavigationProperties = false, EnableFolding = false, HierarchicalNavigation = null, PreserveOrder = null]),
  Navigation_1 = Pattern{[workspaceId = "13f58150-d5e2-4e79-847f-e113e9d97e1e"]}[Data],
  Navigation_2 = Navigation_1{[lakehouseId = "783ac1da-c39d-4f40-b349-ad8710bc07ae"]}[Data],
  TableNavigation = Navigation_2{[Id = "Country", ItemKind = "Table"]}?[Data]?
in
  TableNavigation;
