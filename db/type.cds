type Amount : Decimal(11, 2);
type Rate : Decimal(18, 6);
type Percent : Decimal(5, 2);
type ExpenseType : String(20) enum {
Hotel;
Transport;
Meals;
Other;
}