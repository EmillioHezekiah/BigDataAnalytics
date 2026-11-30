/* sample rows standing in for the Online Retail extract in work.datastore */
data work.datastore;
   length InvoiceNo $8 StockCode $8 Description $30 Country $14;
   input InvoiceNo $ StockCode $ Description $ Quantity InvoiceDate :date9. UnitPrice CustomerID Country $;
   format InvoiceDate date9.;
   datalines;
536365 85123A WHITE_HANGING_HEART 6 01DEC2010 2.55 17850 United_Kingdom
536365 71053 WHITE_METAL_LANTERN 6 01DEC2010 3.39 17850 United_Kingdom
536366 22633 HAND_WARMER_UNION_JACK 6 01DEC2010 1.85 17850 United_Kingdom
536367 84879 ASSORTED_COLOUR_BIRD 32 01DEC2010 1.69 13047 United_Kingdom
536368 22960 JAM_MAKING_SET 6 01DEC2010 4.25 13047 France
536369 21730 GLASS_STAR_FROSTED 6 01DEC2010 4.25 13047 Germany
536370 22728 ALARM_CLOCK_BAKELIKE 24 01DEC2010 3.75 12583 France
536371 22727 ALARM_CLOCK_BAKELIKE_RED 24 01DEC2010 3.75 . France
536372 22745 POPPYS_PLAYHOUSE 6 01DEC2010 2.1 12583 Spain
536373 22748 POPPYS_PLAYHOUSE_KITCHEN 6 01DEC2010 2.1 12583 Spain
;
run;

data work.datastore;
   set work.datastore(obs=250000);
run;

proc means data=work.datastore nmiss;
run;


data work.datastore;
   set work.datastore;
   where not missing(InvoiceNo)
   and not missing(StockCode)
   and not missing(Description)
   and not missing(Quantity)
   and not missing(InvoiceDate)
   and not missing(UnitPrice)
   and not missing(CustomerID)
   and not missing(Country);
run;

data work.datastore;
  set work.datastore;
  sales = Quantity * UnitPrice;
  output;
run;


data _null_;
	file "rawfile.txt";
	set work.datastore;
	put _all_;
run;

data work.datastore;
	set work.datastore;
	row_num = _N_;
run;