# Urdu Guide (Roman Urdu): Bank Customer Churn Prediction Project

Ye file poore project ki asaan Roman Urdu wazahat hai (English technical words wahi rakhe hain jo interview mein bolne hote hain). Is mein 3 cheezein hain:

1. **START HERE**: project kya hai, kaun si file kis kaam ki hai (aur kis tool se khulti hai), aur kaam kis tarteeb se karna hai.
2. **Poori Step-by-Step wazahat**: data se le kar Model aur Power BI tak.
3. **Appendix A**: 16 DAX formulas ki wazahat, **Appendix B**: interview ke sawal jawab, **Appendix C**: glossary.

> Mashwara: interview se pehle Appendix B zaroor parhein aur project ke numbers (20.4% churn, 0.871 ROC-AUC, 62.9%) yaad kar lein.

---

# START HERE (yahan se shuru karein)

## 1. Project ek line mein
Ek bank ke 10,000 customers ke data se pata lagaya gaya ke **kaun se customers bank chhor jate hain**, aur ek Machine Learning Model banaya gaya jo batata hai ke **agla customer kaun sa ja sakta hai**.

## 2. Paanch minute ka khulasa

| Cheez | Nateeja |
|---|---|
| Kul customers | 10,000 |
| Bank chhorne walay | 2,037 (20.4%) |
| Sab se ziada churn wala mulk | Germany (32.4%) |
| Sab se ziada churn wali umar | 51 se 60 saal (56.2%) |
| Best Model | Gradient Boosting |
| Accuracy / ROC-AUC (test data) | 87.0% / 0.871 |
| Precision / Recall (50% cut-off) | 79.3% / 48.9% |
| Risk Levels | Low 7,932, Medium 1,098, High 970 |
| High aur Medium group mein asal churners | 62.9% |
| Power BI | 2 pages, 16 DAX measures |
| SQL | 10 queries |

## 3. Folder mein kya hai?

Project **Hospital project jaisi tarteeb** mein hai: har qism ki files ka apna ek folder hai, aur kisi folder ke andar koi ghair zaroori folder nahi. Sirf `powerbi` ke andar `.pbip` ke 2 zaroori folders hain (inhein na kholein, na hatayein, na naam badlein).

```
Bank_Customer_Churn_Project/
├── README.md, Urdu_Guide.md, LICENSE.txt, requirements.txt, .gitignore
├── data/        3 CSV files
├── docs/        6 documents + PowerBI_Dashboard_Guide.md
├── images/      Charts aur Dashboard ki tasveerein
├── notebooks/   2 Jupyter notebooks + churn_model.joblib
├── dax/         DAX_Measures.dax
├── sql/         SQL_Queries.sql
└── powerbi/     Bank_Churn_Dashboard.pbip + 2 zaroori folders
```

| File | Kaam | Kis tool mein kholein |
|---|---|---|
| `README.md` | Project ka English taaruf (GitHub par sab se pehle yahi dikhti hai) | Notepad / VS Code / GitHub |
| `Urdu_Guide.md` | Ye file | Notepad / VS Code |
| `LICENSE.txt` | License | Notepad |
| `requirements.txt` | Zaroori Python libraries ki list | Terminal (`pip install -r requirements.txt`) |
| `data/Bank_Customer_Churn_Prediction.csv` | Asal data | Excel |
| `data/bank_churn_cleaned.csv` | Notebook 1 ka nateeja (saaf data) | Excel |
| `data/churn_predictions.csv` | Notebook 2 ka nateeja (har customer ka probability aur risk level) | Excel |
| `notebooks/01_data_cleaning_and_eda.ipynb` | Safai, Statistics, Charts | VS Code (Jupyter extension) ya Jupyter Notebook |
| `notebooks/02_churn_model.ipynb` | Machine Learning, Prediction aur SQL (Step 11) | VS Code ya Jupyter Notebook |
| `notebooks/churn_model.joblib` | Train kiya hua Model (notebook 2 banata hai) | Python (`joblib.load`) |
| `sql/SQL_Queries.sql` | 10 SQL queries | VS Code, DB Browser for SQLite ya koi SQL editor |
| `dax/DAX_Measures.dax` | 16 DAX measures aur un ki expected values | VS Code / Notepad (Power BI mein ek ek formula copy karein) |
| `docs/` | Sawalat, insights, cleaning log, data dictionary, faislay, model card aur `PowerBI_Dashboard_Guide.md` | Notepad / VS Code |
| `powerbi/Bank_Churn_Dashboard.pbip` | **Power BI Dashboard: isay double-click karein** | Power BI Desktop |
| `powerbi/Bank_Churn_Dashboard.Report` aur `.SemanticModel` (2 folders) | `.pbip` ko chalne ke liye zaroori | Kisi mein nahi |
| `images/` | Charts aur Dashboard ki tasveerein (PNG) | Image viewer |

---

## 4. Kaam ki tarteeb (Checklist)

**Qadam 1: Python chalana**
```bash
pip install -r requirements.txt
jupyter notebook
```
`notebooks` folder mein pehle `01_data_cleaning_and_eda.ipynb` kholein aur oopar se neeche tak tamam cells chalayein (Run All). Phir `02_churn_model.ipynb` ke saath yahi karein. Tarteeb na badlein, kyunke dusra notebook pehle notebook ki banayi hui file parhta hai. Notebooks ko `notebooks` folder mein hi rehne dein: wo `data`, `images` aur `sql` folders khud dhoond lete hain, aur trained model usi `notebooks` folder mein save hota hai. Dobara chalane par wahi nateeje aate hain (hum ne khud chala kar check kiya).

`pip install` wali command notebook ke andar nahi, **Terminal** mein likhein (VS Code mein: Terminal > New Terminal).

**Qadam 2: Power BI Dashboard kholna**
1. Project ko unzip karein (zip ke andar se na kholein). `powerbi` folder kholein. `Bank_Churn_Dashboard.pbip` aur uske saath walay dono folders isi folder mein rahein.
2. `Bank_Churn_Dashboard.pbip` par double-click karein (Power BI Desktop mein khulegi).
3. Agar "preview feature" ka message aaye: **File > Options and settings > Options > Preview features** mein ye teen on karein: Power BI Project (.pbip) save option, Store semantic model using TMDL format, Store reports using enhanced metadata format (PBIR). Power BI band kar ke dobara kholein.
4. **Home > Refresh** dabayein. Data file ke andar hi mehfooz hai, is liye koi path ya folder set nahi karna.
5. Numbers check karein (koi slicer na chuna ho): Total Customers 10,000, Churned 2,037, Churn Rate 20.4%; doosre page par High Risk Customers 970 aur Expected Balance Loss 185,060,005. Saari expected values `dax/DAX_Measures.dax` mein hain.
6. **File > Save as** se `.pbix` ki ek file bana lein. Phir chahein to `.pbip` aur dono folders hata sakti hain.
7. Ikhtiyari: dono pages ke screenshots `images/09_dashboard_page1_overview.png` aur `images/10_dashboard_page2_risk.png` ke naam se purani tasveeron ki jagah rakh dein. (Purani tasveerein Dashboard ki definition aur isi data se bani hain, Power BI ka screenshot nahi.)

Agar `.pbip` na khule to `docs/PowerBI_Dashboard_Guide.md` ka Part C dekhein: us mein haath se dashboard banane ke steps hain.

**Qadam 3: GitHub par upload karna**
Asaan tareeqa (website se):
1. github.com par **New repository** banayein, naam `bank-customer-churn-prediction`, **Public** rakhein.
2. **uploading an existing file** par click karein aur folder ke andar ki tamam files aur folders drag kar ke daal dein.
3. **Commit changes** dabayein.

Git se:
```bash
git init
git add .
git commit -m "Bank customer churn prediction project"
git branch -M main
git remote add origin https://github.com/YOUR-USERNAME/bank-customer-churn-prediction.git
git push -u origin main
```
Repository ki Description mein likhein: "Predicting bank customer churn with Python, scikit-learn and Power BI". Topics mein: `data-science`, `machine-learning`, `churn-prediction`, `power-bi`, `python`.

**Qadam 4: LinkedIn**
Profile ke Projects section mein project ka GitHub link daalein. Post ki misaal (English):

> I built an end-to-end customer churn project: data cleaning, EDA, statistical tests, a Gradient Boosting model (ROC-AUC 0.871), 10 SQL queries and a 2-page Power BI dashboard with 16 DAX measures. Key finding: customers aged 51-60 and customers in Germany churn the most. Code and dashboard on GitHub: [link]

**Qadam 5: Interview ki tayyari**
- Appendix B ke tamam sawal parhein.
- Notebook 2 mein Step 4 aur Step 6 ke nateeje khud samajh kar bayan karna seekhein.
- Har DAX formula (Appendix A) ka matlab apne lafzon mein batana seekhein.
- `docs/model_card.md` parh lein: us mein model ka khulasa ek jagah hai.

## 5. Imaandari ki baat: Dataset ke baare mein
Ye ek mashhoor **public practice dataset** hai (France, Germany, Spain ke customers). Is ka asal source wazeh nahi, aur `estimated_salary` column taqreeban bilkul barabar phaila hua hai (Uniform test ki p-value 0.841), jo asal salaries mein kam hota hai. Is liye:
- Interview mein ye na kahein ke ye kisi ek asal bank ka asal data hai.
- Ye kahein: "Ye ek public dataset hai jis par maine poora data science process kar ke dikhaya."
- Salary column se koi nateeja nahi nikala gaya.

---

# Hissa 1: Ye project kis masle ko hal karta hai?

**Churn** ka matlab hai ke customer bank chhor de. Naya customer laana mehnga hota hai, purane customer ko rokna sasta. Is liye bank teen sawal poochta hai:

1. Kaun se customers ja rahe hain?
2. Wo kyun ja sakte hain (kaun si cheezein churn se judi hain)?
3. Agle kaun se customers ja sakte hain aur kis se pehle rabta karna chahiye?

Pehle do sawalon ka jawab **EDA aur Statistics** dete hain, teesre ka jawab **Machine Learning** aur **Power BI** dete hain.

---

# Hissa 2: Dataset aur Columns

File: `data/Bank_Customer_Churn_Prediction.csv`. 10,000 rows aur 12 columns. Koi missing value ya duplicate nahi.

| Column | Matlab |
|---|---|
| customer_id | Customer ka unique number (Model mein istemal nahi hota) |
| credit_score | Credit score (350 se 850) |
| country | France, Germany ya Spain |
| gender | Male ya Female |
| age | Umar |
| tenure | Bank ke saath kitne saal |
| balance | Account mein raqam |
| products_number | Bank ki kitni products (1 se 4) |
| credit_card | 1 = card hai, 0 = nahi |
| active_member | 1 = Active, 0 = Inactive |
| estimated_salary | Andaazan salana tankhwah |
| **churn** | **Target:** 1 = bank chhor diya, 0 = ruk gaya |

**Target** wo cheez hai jo Model ko predict karni hai (churn). Baaqi columns ko **Features** kehte hain.

---

# Hissa 3: Data Cleaning (Notebook 1)

Cleaning ka maqsad hai ke Model ko ghalat ya kharab data na mile. Hum ne ye cheezein check kin:

| Check | Nateeja | Kyun zaroori hai |
|---|---|---|
| Missing values | 0 | Khali khanay Model ko tod sakte hain |
| Duplicate rows aur IDs | 0 | Ek customer do baar ginna jata |
| Ghalat qeematein | Koi nahi (umar 18 se 92, credit score 350 se 850, binary columns sirf 0 aur 1) | Na-mumkin qeematein nateeje kharab karti hain |
| Outliers (IQR rule) | Umar mein 359, credit score mein 15 | Bohat bari ya chhoti qeematein |
| Salary check | 59 customers ki salary 1,000 se kam; salary barabar phaili hui | Is column par ehtiyat |

**Outliers ke saath kya kiya?** Hataya nahi. Boorhay customers haqeeqi log hain aur Gradient Boosting jaise tree models outliers se ziada mutasir nahi hotay.

**IQR rule:** Q1 aur Q3 ke darmiyan faasla IQR kehlata hai. Jo qeemat Q1 - 1.5 x IQR se neeche ya Q3 + 1.5 x IQR se oopar ho, wo outlier kehlati hai.

**Feature Engineering (naye columns):**
- `age_group`: 18-30, 31-40, 41-50, 51-60, 61+
- `credit_score_band`: Poor (579 tak), Fair, Good, Very Good, Excellent (standard FICO ranges)
- `balance_status`: Zero balance ya Has balance
- `churn_label`, `active_member_label`, `credit_card_label`: parhne mein aasan alfaaz (Stayed/Churned wagaira), jo charts aur Power BI mein kaam aate hain.

Saaf file `data/bank_churn_cleaned.csv` mein mehfooz hoti hai. Mazeed tafseel: `docs/cleaning_log.md`.

---

# Hissa 4: Statistics aur Data Analysis

**Ausat (Mean) ka muqabla:** Jo customers gaye un ki ausat umar **44.8** saal thi, jo ruk gaye un ki **37.4** saal.

**T-test (umar aur churn):**
- Sawal: Kya chalay janay walon ki ausat umar rukne walon se waqai mukhtalif hai?
- Nateeja: p-value = 4.71e-179 (yani taqreeban zero).

**Chi-square test (mulk aur churn):**
- Sawal: Kya churn ka mulk se talluq hai?
- Nateeja: p-value = 3.83e-66.

**p-value kya hai?** Ye batati hai ke agar koi farq hota hi na, to itna bara farq ittefaqan nazar aane ka imkan kitna hai. **0.05 se kam** p-value ka matlab hai ke farq ittefaqi nahi, haqeeqi hai. Yahan dono p-values bohat chhoti hain, is liye umar aur mulk ka farq haqeeqi hai.

---

# Hissa 5: EDA: Data se milne wali Insights

**Churn Rate** = kisi group ke customers mein se kitne feesad gaye.

| Group | Churn Rate |
|---|---|
| Poore customers | **20.4%** |
| Germany / France / Spain | **32.4%** / 16.2% / 16.7% |
| Female / Male | 25.1% / 16.5% |
| Umar 18-30 / 31-40 / 41-50 / 51-60 / 61+ | 7.5% / 12.1% / 34.0% / **56.2%** / 24.8% |
| 1 product / 2 products | 27.7% / **7.6%** |
| 3 products / 4 products | 82.7% / 100% (magar sirf 266 aur 60 customers) |
| Inactive / Active | 26.9% / 14.3% |
| Credit score band | Taqreeban sab 19% se 22% (koi khaas farq nahi) |

**Ek aham ehtiyat (Balance aur Country):** Jane walay customers ka ausat balance ziada hai (taqreeban 91,109 muqabla 72,745), magar Germany mein koi customer zero balance wala nahi, jabke France aur Spain mein taqreeban 48% hain. Yani balance aur country ka asar aapas mein mila hua hai. Is liye balance ko alag se churn ki wajah na kahein.

**Correlation Heatmap:** Ye dikhata hai ke kaun se numbers ek saath barhte ghatte hain. +1 ya -1 ke qareeb qeemat mazboot talluq hai, 0 ke qareeb matlab koi talluq nahi.

## In Insights se kaun se faislay liye ja sakte hain?
1. 41 se 60 saal ke customers aur Germany ke liye khaas retention offers banayein.
2. Inactive customers ko dobara active karne ki muhim chalayein.
3. Ek product walay customers ko doosri product lene ki targheeb dein (2 products walay sab se kam jate hain).
4. 3 aur 4 products walay customers kyun ja rahe hain, is ki alag tehqeeq karein.
5. Asal **wajah** janne ke liye customers ka survey karein, kyunke ye data sirf "kya hua" batata hai, "kyun" nahi.

---

# Hissa 6: Machine Learning Model (Notebook 2)

## 6.1 Train/Test Split
- 8,000 customers (80%) se Model seekhta hai, 2,000 customers (20%) **chhupa kar** rakhe jate hain taake aakhir mein Model ka munsifana imtihaan liya ja sake.
- `stratify=y`: dono hisson mein churn ka tanasub aik jaisa rehta hai (20.4% aur 20.3%).
- `random_state=42`: har baar aik jaisa split, taake nateeje dohraye ja sakein.

## 6.2 Data ki tayyari (Preprocessing)
Model sirf numbers samajhta hai, is liye:
- **StandardScaler:** numeric columns ko aik jaisay paimane par laya jata hai (taake salary jaisay bare numbers tenure jaisay chhote numbers par haavi na hon).
- **OneHotEncoder:** `country` aur `gender` jaisay alfaaz ko 0/1 columns mein badla jata hai.
- 0/1 walay columns jaisay hain waisay rehte hain.

Ye sab **Pipeline** ke andar hai. Is se scaler aur encoder sirf training data se seekhte hain, aur test data ki maloomat Model tak nahi pohanchti. Ise **Data Leakage** se bachao kehte hain.

## 6.3 Teen Models
| Model | Asaan wazahat |
|---|---|
| Logistic Regression | Saada Model, jo har feature ka wazan nikal kar imkan batata hai. Baseline ke taur par |
| Random Forest | Bohat se decision trees, jo mil kar vote dete hain |
| Gradient Boosting | Trees aik ke baad aik banate hain aur har naya tree pichlay ki ghaltiyan theek karta hai |

**Class Imbalance:** Sirf 20% customers jate hain. Is liye Logistic Regression aur Random Forest mein `class_weight="balanced"` lagaya taake Model jane walay customers par ziada tawajjo de.

## 6.4 Metrics ko kaise samjhein
| Metric | Matlab |
|---|---|
| Accuracy | Kul predictions mein se kitni durust hain (yahan akeli gumrah-kun hai, kyunke "koi nahi jayega" kehne wala Model bhi taqreeban 80% durust hota) |
| Precision | Jin ko Model ne "jane wala" kaha, un mein se kitne waqai gaye |
| Recall | Jo waqai gaye, un mein se kitnon ko Model ne pakra |
| F1 | Precision aur Recall ka mutawazin aik number |
| ROC-AUC | Model jane walon aur rukne walon ko kitna alag kar pata hai. 0.5 = andaza, 1.0 = bilkul durust |

ROC-AUC = 0.871 ka matlab hai: aik jane wala aur aik rukne wala customer uthayein to Model taqreeban 87% baar jane wale ko ziada khatre mein rakhta hai.

## 6.5 Nateeje (test data par)

| Model | Accuracy | Precision | Recall | F1 | ROC-AUC | CV ROC-AUC (train) |
|---|---|---|---|---|---|---|
| Logistic Regression | 0.714 | 0.387 | 0.700 | 0.499 | 0.777 | 0.767 |
| Random Forest | 0.802 | 0.508 | 0.742 | 0.603 | 0.865 | 0.861 |
| **Gradient Boosting** | **0.870** | **0.793** | **0.489** | **0.605** | **0.871** | **0.865** |

**Best Model ka intikhab:** Hum ne **training data par Cross-Validation** se chuna (aakhri column), test data se nahi. Wajah: test data ko aakhir tak "naya imtihaan" rakhna hai, warna nateeja thora khush-fehmi wala ho jata hai. Gradient Boosting ka CV score 0.865 sab se ziada hai.

**Cross-Validation:** Training data ko 5 hisson mein baant kar 5 baar Model azmaya jata hai. 5 scores: 0.858, 0.870, 0.847, 0.869, 0.880. Ausat 0.865 (farq sirf +/- 0.011), yani Model mustahkam hai. Test score (0.871) bhi iske qareeb hai, is liye Overfitting ka koi bara shuba nahi.

## 6.6 Confusion Matrix (test data, 2,000 customers)
| | Model: rukega | Model: jayega |
|---|---|---|
| **Asal mein ruka** | 1,541 (durust) | 52 (ghalat alarm) |
| **Asal mein gaya** | 208 (chhoot gaye) | 199 (durust pakray) |

Model ne 407 mein se 199 jane walon ko pakra (Recall 48.9%), aur jin 251 ko "jayega" kaha un mein se 199 sahi thay (Precision 79.3%).

## 6.7 Cut-off badalne ka asar
Default mein 50% ya ziada imkan walay ko "jane wala" kaha jata hai. Cut-off kam karein to ziada churners pakray jate hain magar ghalat alarm bhi barhte hain:

| Cut-off | Flagged customers | Precision | Recall | F1 |
|---|---|---|---|---|
| 0.5 | 251 | 0.793 | 0.489 | 0.605 |
| 0.4 | 316 | 0.712 | 0.553 | 0.622 |
| 0.3 | 419 | 0.635 | 0.654 | 0.644 |
| 0.2 | 612 | 0.515 | 0.774 | 0.618 |

Bank apne budget ke mutabiq cut-off chunta hai. Agar rabta karna sasta ho to kam cut-off behtar hai.

## 6.8 Kaun si Features sab se aham hain?
**Permutation Importance:** Aik column ko mila diya jata hai (shuffle); agar Model ki karkardagi bohat gir jaye to wo column aham hai.

| Feature | Ahmiyat |
|---|---|
| age | 0.1237 |
| products_number | 0.1093 |
| active_member | 0.0317 |
| balance | 0.0292 |
| country | 0.0195 |
| gender | 0.0070 |
| Baaqi (credit_score, tenure, credit_card, salary) | Taqreeban 0 |

## 6.9 Naye Customer ki Prediction
Notebook 2 ke Step 8 mein aik misali customer (umar 52, Germany, 1 product, inactive, balance 120,000) ke liye Model ne **90.7%** churn imkan bataya, yani "jane ka imkan bohat ziada". Model `notebooks/churn_model.joblib` mein mehfooz hai aur `joblib.load` se dobara istemal ho sakta hai. Mehfooz Model sirf 80% training data par train hua hai (wahi Model jis ke test nateeje upar hain).

## 6.10 Risk Levels aur Predictions ki file
Har customer ko teen cheezein milin:
- `churn_probability`: jane ka imkan
- `risk_level`: Low (30% ya kam), Medium (30% se ziada aur 60% tak), High (60% se ziada)
- `balance_at_risk`: balance x churn_probability (bank ki mumkina raqam ka nuqsan)

**Predictions munsifana kaise hain?** `cross_val_predict` se har customer ki prediction aise Model se li gayi jis ne us customer ko kabhi nahi dekha.

| Risk Level | Customers | Haqeeqat mein jane ki sharah |
|---|---|---|
| Low | 7,932 | 9.5% |
| Medium | 1,098 | 42.5% |
| High | 970 | 83.9% |

Ye saboot hai ke risk levels kaam karte hain: High walon mein se 83.9% waqai gaye. High aur Medium group mein kul jane walon ka **62.9%** aa jata hai. Nateeja `data/churn_predictions.csv` mein mehfooz hai, jo Power BI mein jata hai.

## 6.11 SQL (Notebook 2 ka Step 11)
**SQL** data se sawal poochne ki zubaan hai. Notebook 2 ke aakhir mein dono CSV files (`bank_churn_cleaned.csv` aur `churn_predictions.csv`) ko aik chhote SQLite database (memory mein) ki do tables `customers` aur `predictions` mein daala jata hai, aur `sql/SQL_Queries.sql` ki 10 queries khud chalti hain. Wahi jawab aate hain jo charts mein hain:

| Query | Sawal | Jawab |
|---|---|---|
| Q1 | Kitne feesad customers gaye? | 20.4% (2,037 / 10,000) |
| Q2 | Kis mulk mein churn sab se ziada? | Germany 32.4%, Spain 16.7%, France 16.2% |
| Q3 | Umar ka asar | 51-60 mein 56.2%, 18-30 mein 7.5% |
| Q4 | Male / Female | Female 25.1%, Male 16.5% |
| Q5 | Products ki tadaad | 2 products mein sab se kam (7.6%) |
| Q6 | Inactive customers | 26.9% muqabla Active 14.3% |
| Q7 | Credit score band | Har band mein taqreeban aik jaisa (18.6% se 22.0%) |
| Q8 | Jane walon ka ausat balance / umar | 91,109 / 44.8 muqabla 72,745 / 37.4 |
| Q9 | Kya risk levels theek hain? (JOIN) | Low 9.5%, Medium 42.5%, High 83.9% |
| Q10 | Pehle kin 10 customers se rabta karein? | Sab se ziada `balance_at_risk` walay |

**JOIN kyun?** `customers` aur `predictions` dono mein `customer_id` hai, is liye Q9 mein dono tables ko jor kar asal churn aur model ka risk level saath dekha gaya.

---

# Hissa 7: Power BI Dashboard

## 7.1 Dashboard ka dhancha
Dashboard ke **do pages** hain: **Page 1: Portfolio Overview aur EDA** (data batata hai ke kaun jata hai) aur **Page 2: ML Risk Scoring aur Expected Balance Loss** (Model batata hai ke agla kaun ja sakta hai aur bank ki kitni raqam khatre mein hai). Dono pages `churn_predictions.csv` ke data par chalte hain, jo `.pbip` ke andar mehfooz hai.

**Expected Balance Loss** = har customer ka Balance x us ke jane ka imkan (Churn Probability), phir sab ka jama.

## 7.2 Page 1: Portfolio Overview and EDA
- 6 Cards: Total Customers, Churned Customers, Churn Rate %, Total Balance, Average Balance, Average Age
- Charts: mulk, umar, products, activity ke lihaz se Churn Rate; gender ke lihaz se Churned Customers; rukne aur jane walon ka Average Balance
- Slicers: Country, Gender, Age Group
- 2 chhotay Cards: Retained Customers aur Average Credit Score

**Note:** Mulk ke liye Map ki jagah Bar chart rakha gaya hai, kyunke Maps ko Bing/Azure Maps aur online sign-in ki zaroorat pad sakti hai aur wo har computer par nahi chalte. Teen mulkon ke liye Bar chart ziada wazeh bhi hai.

## 7.3 Page 2: ML Risk Scoring and Expected Loss
- 6 Cards: High Risk Customers, High Risk %, Avg Churn Probability, Expected Balance Loss, Expected Loss %, Churners Caught in High and Medium %
- Risk Level ka Donut, Risk Level ke lihaz se asal Churn Rate, mulk ke lihaz se Expected Balance Loss
- Slicers: Risk Level, Country, Products, Activity
- Table: "Pehle kin customers se rabta karein" (churn_probability ke hisab se tarteeb)

## 7.4 Aham numbers (Dashboard par yehi nazar aane chahiye)
Total Customers = 10,000, Churn Rate = 20.4%, Total Balance = 764,858,893, High Risk Customers = 970, Expected Balance Loss = 185,060,005. Agar aap ke Dashboard par ye numbers mukhtalif hon to **Home > Refresh** dabayein aur dekhein ke slicers khali (All) hain.

**Imaandari:** `.pbip` file is mahol mein bani aur jaanchi gayi jahan Power BI Desktop nahi tha, is liye isay Desktop mein khol kar nahi azmaya ja saka. Is ka dhancha Microsoft ki sarkari JSON schemas se jaancha gaya hai, aur dashboard ki tasveerein isi definition aur isi data se banayi gayi hain. Agar koi visual khali ya ghalat dikhe to `docs/PowerBI_Dashboard_Guide.md` ka masla hal karne wala jadwal aur Part C dekhein.

---

# Hissa 8: Hudood (Limitations)
- Data aik hi waqt ki tasveer hai; us mein waqt ki maloomat nahi, is liye "kyun" aur "kab" nahi bata sakta.
- Sirf 10,000 customers.
- Model ki hyperparameter tuning nahi ki.
- 3 aur 4 products walay groups chhote hain (326 customers), un ke 83% aur 100% nateejon par ziada bharosa na karein.
- Dataset ka asal source wazeh nahi aur salary column ghair-maamooli hai.

**Aagay ki behtari:** hyperparameter tuning, mazeed features, SHAP se explanation, aur Model ko web app ke zariye istemal ke qabil banana.

---

# Appendix A: 16 DAX Formulas

Table ka naam `churn_predictions` hai. **Measure** wo hisaab hai jo Dashboard ke filters ke mutabiq khud badalta rehta hai. Ye sab formulas `.pbip` mein pehle se mojood hain aur `dax/DAX_Measures.dax` mein expected values ke saath hain.

### 1. Total Customers
```DAX
Total Customers = COUNTROWS(churn_predictions)
```
**Matlab:** Table ki rows ginta hai, yani customers ki tadaad. **Nateeja:** 10,000.

### 2. Churned Customers
```DAX
Churned Customers = CALCULATE([Total Customers], churn_predictions[churn_label] = "Churned")
```
**Matlab:** `CALCULATE` filter badal kar hisaab karta hai; yahan sirf wo customers ginay jate hain jin ka `churn_label` "Churned" hai. **Nateeja:** 2,037.

### 3. Retained Customers
```DAX
Retained Customers = [Total Customers] - [Churned Customers]
```
**Matlab:** Kul mein se jane walay nikal dein to rukne walay bachte hain. **Nateeja:** 7,963.

### 4. Churn Rate %
```DAX
Churn Rate % = DIVIDE([Churned Customers], [Total Customers])
```
**Matlab:** Jane walon ko kul se taqseem kiya. `DIVIDE` zero se taqseem ki ghalti se bachata hai. **Nateeja:** 20.4%. Yehi measure har chart mein group ke hisab se badal jata hai.

### 5. Total Balance
```DAX
Total Balance = SUM(churn_predictions[balance])
```
**Matlab:** Tamam balances ka jama. **Nateeja:** 764,858,893.

### 6. Average Balance
```DAX
Average Balance = AVERAGE(churn_predictions[balance])
```
**Matlab:** Per customer ausat balance. **Nateeja:** 76,486.

### 7. Average Age
```DAX
Average Age = AVERAGE(churn_predictions[age])
```
**Matlab:** Ausat umar. **Nateeja:** 38.9 saal.

### 8. Average Credit Score
```DAX
Average Credit Score = AVERAGE(churn_predictions[credit_score])
```
**Matlab:** Ausat credit score. **Nateeja:** 651.

### 9. Avg Churn Probability
```DAX
Avg Churn Probability = AVERAGE(churn_predictions[churn_probability])
```
**Matlab:** Model ke bataye hue imkanat ki ausat. **Nateeja:** 20.3%, jo asal churn rate (20.4%) ke qareeb hai, yani Model ka majmooi andaza theek hai.

### 10. High Risk Customers
```DAX
High Risk Customers = CALCULATE([Total Customers], churn_predictions[risk_level] = "High")
```
**Matlab:** Sirf High risk walay customers ki tadaad. **Nateeja:** 970.

### 11. High Risk %
```DAX
High Risk % = DIVIDE([High Risk Customers], [Total Customers])
```
**Matlab:** Kul customers mein High risk ka tanasub. **Nateeja:** 9.7%.

### 12. Expected Balance Loss
```DAX
Expected Balance Loss = SUMX(churn_predictions, churn_predictions[balance] * churn_predictions[churn_probability])
```
**Matlab:** `SUMX` har row mein balance x churn_probability nikalta hai aur phir sab ko jama karta hai. Is tarah har customer ki apni probability istemal hoti hai. **Nateeja:** 185,060,005.

### 13. Expected Loss %
```DAX
Expected Loss % = DIVIDE([Expected Balance Loss], [Total Balance])
```
**Matlab:** Mumkina nuqsan kul balance ka kitna hissa hai. **Nateeja:** 24.2%.

### 14. High Risk Balance
```DAX
High Risk Balance = CALCULATE([Total Balance], churn_predictions[risk_level] = "High")
```
**Matlab:** High risk customers ke paas kul kitni raqam hai. **Nateeja:** 90,649,841.

### 15. Actual Churn Rate in High Risk
```DAX
Actual Churn Rate in High Risk = CALCULATE([Churn Rate %], churn_predictions[risk_level] = "High")
```
**Matlab:** High risk kehlane walon mein se asal mein kitne feesad gaye. Ye Model ki durustgi ka saboot hai. **Nateeja:** 83.9%.

### 16. Churners Caught in High and Medium %
```DAX
Churners Caught in High and Medium % = DIVIDE(CALCULATE([Churned Customers], churn_predictions[risk_level] IN {"High", "Medium"}), [Churned Customers])
```
**Matlab:** `IN {"High","Medium"}` se dono groups liye. Un mein asal jane walon ko kul jane walon se taqseem kiya. **Nateeja:** 62.9%. Yani sirf 20% customers (High + Medium) se rabta kar ke taqreeban 63% jane walon tak pohancha ja sakta hai.

---

# Appendix B: Interview ke sawal jawab

Har jawab ke baad "English mein kahein" wali line interview ke liye hai.

### 1. Apne project ke baare mein ek minute mein batayein.
Maine ek bank ke 10,000 customers ke data par churn prediction ka project kiya. Pehle data saaf kiya aur Statistics aur charts se dekha ke kaun jata hai. Phir teen Models banaye aur Gradient Boosting chuna (ROC-AUC 0.871). Har customer ko Low/Medium/High risk diya, 10 SQL queries likhin aur Power BI mein 2 pages ka dashboard banaya.
**English mein kahein:** "I built an end-to-end churn project on 10,000 bank customers: cleaning, EDA, statistical tests, three models compared with cross-validation, SQL queries and a Power BI dashboard. The final Gradient Boosting model reached a 0.871 ROC-AUC, and the High and Medium risk groups contain 63% of the customers who actually left."

### 2. Business masla kya hai?
Bank customers kho raha hai. Naya customer laana mehnga hai, is liye bank jaanna chahta hai ke kaun ja sakta hai taake pehle se rabta kare.

### 3. Dataset kya hai? Kya ye asal data hai?
Ye ek public practice dataset hai: 10,000 customers aur 12 columns (France, Germany, Spain). Is ka asal source wazeh nahi, aur salary column bilkul barabar phaila hua hai jo asal data mein kam hota hai, is liye main ise ek asal bank ka data nahi kehta aur salary se nateeja nahi nikalta.
**English mein kahein:** "It is a public practice dataset. Its origin is not documented, and the salary column looks uniformly distributed, so I used it to demonstrate the process and did not draw conclusions from salary."

### 4. Target variable kya hai?
`churn`: 1 ka matlab customer gaya, 0 ka matlab ruk gaya. Ye Classification masla hai (do classes).

### 5. Data cleaning mein kya kiya?
Missing values, duplicates, ghalat qeematein aur outliers check kiye. Data pehle se saaf tha (0 missing, 0 duplicates). Outliers (umar mein 359) haqeeqi customers thay is liye rakhe. Salary column ko bhi check kiya aur us ki ghair-maamooli sakht note ki.

### 6. Outliers ka kya kiya?
IQR rule se ginay magar hataye nahi, kyunke wo haqeeqi customers hain aur tree-based Models un se kam mutasir hotay hain.

### 7. Feature Engineering kya ki?
`age_group`, `credit_score_band`, `balance_status` aur parhne mein aasan labels. In se charts aur Power BI slicers aasan hotay hain. Model mein asal numeric columns hi istemal hue.

### 8. Class Imbalance kya hai? Kaise sambhala?
Sirf 20% customers jate hain, yani classes barabar nahi. Logistic Regression aur Random Forest mein `class_weight="balanced"` lagaya. Aur accuracy ke bajaye Precision, Recall aur ROC-AUC bhi dekhe.

### 9. Train/Test Split kyun? Stratify kyun?
Model ko naye data par azmane ke liye 20% data chhupa kar rakha. `stratify` se dono hisson mein churn ka tanasub barabar rehta hai (20.4% aur 20.3%).

### 10. Scaling aur One-Hot Encoding kyun?
Models numbers samajhte hain; One-Hot alfaaz ko 0/1 banata hai. Scaling se bare numbers (salary) chhote numbers par haavi nahi hotay, jo Logistic Regression ke liye khaas taur par zaroori hai.

### 11. Pipeline kyun istemal kiya?
Pipeline mein preprocessing aur Model saath hain, is liye scaler/encoder sirf training data se seekhte hain. Ye **Data Leakage** rokta hai aur naye customer ki prediction aik hi code se ho jati hai.
**English mein kahein:** "I used a pipeline so preprocessing is fitted only on training data, which prevents data leakage."

### 12. Teen Models kyun?
Logistic Regression saada baseline hai, Random Forest aur Gradient Boosting mazboot tree Models hain. Teen ka muqabla dikhata hai ke maine ek Model par andha aitemad nahi kiya.

### 13. Random Forest aur Gradient Boosting mein farq?
Random Forest mein bohat se trees **azadana** bante hain aur vote dete hain. Gradient Boosting mein trees **aik ke baad aik** bante hain aur har naya tree pichlay ki ghaltiyan theek karta hai.

### 14. Best Model kaise chuna?
Training data par 5-fold cross-validation ke ROC-AUC se. Gradient Boosting ka 0.865 sab se achha tha. Test data sirf aakhri imtihaan ke liye rakha, taake nateeja munsifana rahe.

### 15. Accuracy kaafi kyun nahi?
Chunke 80% customers ruk jate hain, "koi nahi jayega" kehne wala Model bhi taqreeban 80% accurate hota magar bekaar hota. Is liye Precision, Recall aur ROC-AUC dekhe.

### 16. Precision aur Recall mein farq?
**Precision:** Jin ko Model ne jane wala kaha un mein se kitne waqai gaye (79.3%). **Recall:** Jo waqai gaye un mein se kitne pakray (48.9%). Bank ke liye Recall aham hai kyunke chhoota hua churner khoya hua customer hai.

### 17. ROC-AUC kya hai?
Ye batata hai ke Model jane walon aur rukne walon ko kitna alag karta hai. 0.5 andaza, 1.0 mukammal durust. Mera 0.871 hai. Ye cut-off par munhasir nahi hota.

### 18. Confusion Matrix samjhayein.
Test ke 2,000 customers mein: 1,541 rukne walay durust pehchane, 52 ghalat alarm, 208 jane walay chhoot gaye, 199 jane walay pakray gaye.

### 19. Recall sirf 48.9% hai, aap ne kya kiya?
Do cheezein: (1) cut-off ka tajzia: 0.3 par Recall 65.4% aur Precision 63.5% ho jata hai. (2) Risk Levels: High aur Medium group mein 62.9% asal churners aa jate hain. Bank apne budget ke mutabiq cut-off chun sakta hai.

### 20. Cross-Validation kya hai?
Training data ko 5 hisson mein baant kar 5 baar Model azmana (har baar aik hissa test). Is se pata chalta hai ke nateeja qismat nahi. Mere scores 0.847 se 0.880 ke darmiyan thay.

### 21. Overfitting kya hai? Aap ne kaise check kiya?
Jab Model training data ratt le magar naye data par kharab ho. Maine cross-validation score (0.865) aur test score (0.871) ka muqabla kiya; dono qareeb hain, is liye bara overfitting nahi.

### 22. Feature Importance kaise nikali?
Permutation importance se: aik column ko shuffle kar ke dekha ke ROC-AUC kitna girta hai. Sab se aham age aur products_number nikle, phir activity, balance aur country.

### 23. `cross_val_predict` kyun?
Taake sab 10,000 customers ki prediction aise Model se ho jis ne us customer ko training mein nahi dekha. Warna Model apne seekhay hue customers par bohat achha nazar aata aur dashboard ke numbers jhoote hotay.

### 24. Risk Levels ki hudood (30% aur 60%) kaise chunein?
Ye business faisla hai, phir un ki tasdeeq ki: Low mein asal churn 9.5%, Medium mein 42.5%, High mein 83.9%. Yani levels waqai khatre ki tarteeb ke mutabiq hain. Bank zaroorat ke mutabiq ye hudood badal sakta hai.

### 25. T-test, Chi-square aur p-value kya hain?
T-test do groups ke ausat ka muqabla karta hai (jane aur rukne walon ki umar: 44.8 muqabla 37.4). Chi-square do categories ka talluq dekhta hai (mulk aur churn). p-value 0.05 se kam ho to farq ittefaqi nahi. Dono mein p-value taqreeban zero thi.

### 26. Sab se aham Insights aur faislay kya hain?
Germany (32.4%) aur 41 se 60 saal ki umar walon mein churn sab se ziada hai; inactive customers taqreeban double jate hain; 2 products walay sab se kam jate hain. Faislay: in groups ke liye retention offers, inactive ke liye re-engagement muhim, aur aik product walon ko doosri product ki targheeb.

### 27. Germany mein churn ziada kyun hai?
Data ye nahi batata. Ye sirf dikhata hai ke aisa hai. Aik uljhan ye hai ke Germany mein koi customer zero balance wala nahi jabke France aur Spain mein taqreeban 48% hain. Asal wajah janne ke liye customer survey ya mazeed data chahiye.
**English mein kahein:** "The data shows that it happens, not why. Germany also has no zero-balance customers, so country and balance effects are mixed. I would run a survey to find the reasons."

### 28. 3 aur 4 products walon ka churn 83% aur 100% mushkook kyun hai?
Ye groups bohat chhote hain (266 aur 60 customers) aur itni intehai sharahein ghair-maamooli hain, is liye main is par mazboot daawa nahi karta aur ise alag tehqeeq ki sifarish ke taur par rakhta hoon.

### 29. Power BI mein aap ne kya banaya?
2 pages: pehle mein KPI cards, mulk, umar, products, activity ke lihaz se churn rate; doosray mein Risk Levels, Expected Balance Loss aur "pehle kin customers se rabta karein" ki table. 16 DAX measures likhe.

### 30. Expected Balance Loss kaise nikla? SUM aur SUMX mein farq?
`SUMX` har row mein balance x churn_probability nikal kar phir jama karta hai. `SUM` sirf aik column jama karta hai. Har customer ki apni probability istemal karne ke liye `SUMX` zaroori hai. Kul nateeja 185,060,005 hai, yani kul balance ka 24.2%.

### 31. CALCULATE kya karta hai?
Ye kisi measure ka hisaab **badlay hue filter** ke saath karta hai, jaise `CALCULATE([Total Customers], risk_level = "High")` sirf High risk walon ko ginta hai.

### 32. SQL mein aap ne kya kiya?
10 queries likhin: churn rate, mulk/umar/gender/products/activity ke hisab se churn, credit score band, jane aur rukne walon ka ausat balance, aur risk levels. Q9 mein `JOIN` se `customers` aur `predictions` tables ko `customer_id` par jora; Q10 mein `ORDER BY balance_at_risk DESC LIMIT 10` se pehle rabta karne walay customers nikalay.

### 33. Model ki hudood kya hain?
Data aik waqt ki tasveer hai, "kyun" nahi batata; Model tune nahi hua; kuch groups chhote hain; saved Model sirf 80% training data par train hua; aur dataset ka source wazeh nahi.

### 34. Aagay kya behtari karenge?
Hyperparameter tuning, mazeed features, SHAP se har prediction ki wazahat, final Model ko poore data par train karna, aur Model ko aik saada web app ya API ke zariye istemal ke qabil banana.

### 35. Model ko istemal mein kaise layenge?
`joblib` se mehfooz Model load kar ke naye customer ka data daalein to probability milti hai. Notebook 2 mein is ki misaal mojood hai (90.7% probability).

### 36. Is project mein sab se mushkil kya tha?
(Apne alfaaz mein batayein. Misal ke taur par:) Recall kam hone ka masla samajhna aur us ka business hal (cut-off aur risk levels) nikalna.

---

# Appendix C: Istilahat (Glossary)

| Istilah | Matlab |
|---|---|
| Churn | Customer ka bank chhor dena |
| Target | Wo cheez jo Model ko predict karni hai |
| Feature | Model ko di jane wali maloomat (age, balance wagaira) |
| EDA | Data ko charts aur numbers se samajhna |
| Outlier | Bohat bari ya chhoti ghair-maamooli qeemat |
| Train/Test Split | Data ko seekhne aur imtihaan ke hisson mein baantna |
| Pipeline | Preprocessing aur Model ki aik zanjeer |
| Data Leakage | Test data ki maloomat ka Model tak pohanch jana |
| Cross-Validation | Data ke mukhtalif hisson par baar baar azmana |
| Overfitting | Model ka training data ratt lena |
| Precision / Recall / F1 | Model ki durustgi ke paimane |
| ROC-AUC | Model ki alag karne ki salahiyat (0.5 se 1.0) |
| Cut-off | Wo imkan jis ke oopar Model "jayega" kehta hai |
| SQL / JOIN | Data se sawal poochne ki zubaan / do tables ko jorna |
| Measure (DAX) | Power BI ka khud badalne wala hisaab |
| .pbip / .pbix | Power BI Project folder / Power BI ki aik file |
