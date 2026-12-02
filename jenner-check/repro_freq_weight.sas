/* Exercise 5: "Weight the frequency of the SKU by the quantity sold."
   Small made-up rows with the variable names of is_prod_bask_sup. */
data is_prod_bask_sup;
	input Supplier_Name :$12. Quantity;
	datalines;
Alpha 1
Alpha 1
Alpha 1
Alpha 1
Beta 20
Beta 30
Gamma 5
;
run;

title 'As in Project_code.sas: counts invoice lines';
proc freq data=is_prod_bask_sup;
	tables Supplier_Name;
run;

title 'With WEIGHT Quantity: counts units sold';
proc freq data=is_prod_bask_sup;
	tables Supplier_Name;
	weight Quantity;
run;
