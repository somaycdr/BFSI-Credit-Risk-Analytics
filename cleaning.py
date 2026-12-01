import pandas as pd
cols=['TARGET',
'NAME_FAMILY_STATUS',
'DAYS_EMPLOYED',
'SK_ID_CURR',
'REGION_RATING_CLIENT',
'ORGANIZATION_TYPE',
'AMT_INCOME_TOTAL',
'EXT_SOURCE_2',
'DAYS_BIRTH',
'AMT_ANNUITY',
'AMT_CREDIT',
'CODE_GENDER',
'EXT_SOURCE_3',
'NAME_INCOME_TYPE',
'NAME_CONTRACT_TYPE'
]

df = pd.read_csv('application_train.csv', usecols=cols)

print("Shape:", df.shape)
print("\nDefault Rate (%):\n", df['TARGET'].value_counts(normalize=True) * 100)
print("\nMissing Values:\n", df.isnull().sum())
print("\n365243 Count:", (df['DAYS_EMPLOYED'] == 365243).sum())