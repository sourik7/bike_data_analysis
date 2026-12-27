
import pandas as pd 
from sqlalchemy import create_engine 

# read from csv to dataframe 
def extract(filepath):
    try:
        df=pd.read_csv(filepath)
        print("csv file extract success done ")
        return df 
    except Exception as e:
        print("Error in extraction:", e) 

# transformation 

def transform(df):
    try:
        df=df.dropna() 
        df=df.drop_duplicates() 
        df.columns = [col.lower() for col in df.columns]
        df = df.apply(lambda x: x.str.strip() if x.dtype == "object" else x)
        print("total null values available:",df.isnull().sum())
        print("tranformation done success")
        return df 
    except Exception as e:
        print("Error in extraction:", e)   

#loading into database 
def loading(df):
    try:
        engine=create_engine("mysql+pymysql://root:root123@localhost:3306/datadb")
        df.to_sql("rebike",con=engine,if_exists='append',index=False) 
        print("Data Loaded success ..!")
    except Exception as e:
        print("Error in extraction:", e)

#etl pipelining 
def run_etl():
    filep='Royal_Enfield_All_in_One_Sales_Analysis.csv'
    df1=extract(filep) 
    if df1 is not None:
        df1=transform(df1)
        loading(df1)
        print("ETL loading success..!") 

if __name__ == "__main__":
    run_etl()