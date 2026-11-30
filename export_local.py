import os, csv
import mysql.connector

def main():
    db = mysql.connector.connect(host='localhost', user=os.getenv('DB_USER','root'), password=os.environ['DB_PASSWORD'], database='shop')
    try:
        with db.cursor() as cur:
            cur.execute('SELECT order_id, SUM(quantity*unit_price) AS revenue FROM order_items GROUP BY order_id ORDER BY order_id')
            with open('revenue.csv','w',newline='') as f:
                writer=csv.writer(f)
                writer.writerow(cur.column_names)
                writer.writerows(cur)
    finally:
        db.close()
    print('Exported revenue.csv')
if __name__ == '__main__': main()
