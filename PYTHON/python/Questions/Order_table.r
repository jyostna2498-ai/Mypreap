Order_table

id amount      date
1   100     01-01-2024
1   200     10-01-2024
2   300     01-02-2024
2   300     10-02-2024
3   500     05-03-2024
3   400     10-03-2024
3   700     15-03-2024

id and amt is repeating that is duplicate

2   300     01-02-2024
2   300     10-02-2024


with cte as (select *, row_number over(partitionby id,amount,date orderby id) as rn from orders),
select * from cte where rn > 1


Order_table

id amount      date
1   100     01-01-2024
1   200     10-01-2024
2   300     01-02-2024
2   300     01-02-2024
3   500     05-03-2024
3   400     10-03-2024
3   700     15-03-2024
---------------------------


id amount      date        amt
1   100     01-01-2024    100
1   200     10-01-2024    300
2   300     01-02-2024    600
2   300     10-02-2024
3   500     05-03-2024
3   400     10-03-2024
3   700     15-03-2024

with cte as (select *, lag(amount) as prev_amt from orders)
select id,amt,date, (amount + prev_amt) as amt from cte

silver layer

1   100     01-01-2024
2   300     01-02-2024 
3   500     05-03-2024

separate col 

id amount      date        increaseing_trend
1   100     01-01-2024             No
1   200     10-01-2024             yes
2   300     01-02-2024             NO    
2   300     10-02-2024              No
3   500     05-03-2024                  NO
3   400     10-03-2024              No
3   700     15-03-2024              yes




with cte as (select * , lag(amount)  over(partition by id order by id) as next_ent from orders)
select id,amount,date,
     case when amt <= next_ent then "No"
       else "Yes" end as increaseing_trend 
       from cte
    


name = "Example"

def change_name():
    name = "Sample"
    print(name)    # 

#execute function
change_name()
print(name)    # 

l1 = [1,2,3,4]
l2 = l1
l1.pop()
print(l1)
print(l2)



any app virtual env for the same 
what are modules and packages

id amount      date
1   100     01-01-2024
1   200     10-01-2024
2   300     01-02-2024
2   300     10-02-2024
3   500     05-03-2024
3   400     10-03-2024
3   700     15-03-2024  


3   700     15-03-2024

Unity Catalog
