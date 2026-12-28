# Urdu Guide: US Hospital Quality Project (Roman Urdu mein, asaan zubaan)

Ye file sirf aap ke liye hai taake aap poora project **samajh** saken aur interview mein confidence se bol saken.
Is mein 3 hisse hain:

1. **START HERE**: kaun si file kis program se khulti hai, aur kaam kis tarteeb se karna hai.
2. **Poora project step by step** (hissa 1 se 10): data, cleaning, SQL, Power BI, nateeje.
3. **Appendix A**: 16 DAX formulas ki wazahat. **Appendix B**: interview ke sawal aur jawab. **Appendix C**: masle aur hal.

Parhne ka tareeqa: ek section parhein, phir notebook mein wohi step khud chala kar dekhein.

---

# START HERE

## 1. Sab se pehle kya parhein
1. `README.md` (project ka English summary, GitHub par sab se pehle yahi dikhti hai)
2. Ye file `Urdu_Guide.md`

## 2. Folder mein kya kya hai
```
US_Hospital_Quality_Project/
├── README.md                  English summary
├── Urdu_Guide.md              ye file
├── LICENSE                    licence aur data credit
├── requirements.txt           Python ki zaroori libraries
├── .gitignore                 GitHub ke liye (Power BI ki faltu files na jayen)
├── data/                      4 CSV files: 3 asal CMS files + 1 saaf shuda table
├── notebooks/                 Data_Cleaning_and_Analysis.ipynb (Python notebook)
├── sql/                       SQL_Queries.sql (10 sawal)
├── dax/                       DAX_Measures.dax (16 formulas)
├── images/                    dashboard ki 2 tasveerein aur 6 charts
└── powerbi/                   Power BI project (.pbip file kholein)
```
`powerbi` ke andar 2 folders (`.Report` aur `.SemanticModel`) Power BI ki apni zaroori banawat hain. Unhein na kholein, na hataein, na naam badlein. Baqi poora project sirf ek level ke folders mein hai.

## 3. Kaun si file kis program se khulti hai

| File | Kis se kholein |
|---|---|
| `.pbip` (powerbi folder mein) | **Power BI Desktop** (free, sirf Windows). Double-click |
| `.ipynb` (notebook) | **VS Code** (Jupyter extension ke saath) ya Jupyter Notebook |
| `.sql` | VS Code, DB Browser for SQLite, ya koi SQL editor |
| `.dax` | VS Code ya Notepad. Power BI ise seedha nahi kholta: har formula copy karke Power BI mein **Home > New measure** mein paste karein |
| `.csv` | Excel ya VS Code |
| `.md` (README, ye guide) | VS Code ya Notepad. GitHub par ye sundar dikhti hain |
| `.png` | koi bhi image viewer |
| `.tmdl`, `.pbism`, `.pbir`, `.json` (powerbi ke andar) | Power BI khud banata hai. Haath se edit na karein |

Agar double-click par file na khule: file par right-click, **Open with**, phir VS Code ya Notepad chunein.

## 4. Notebook chalane se pehle (sirf ek baar)
**Terminal** mein (VS Code: Terminal > New Terminal) ye likhein:
```
python -m pip install -r requirements.txt
```
(Ye command notebook ke andar nahi, terminal mein likhni hai.) Phir VS Code band karke dobara kholein, `notebooks/Data_Cleaning_and_Analysis.ipynb` kholein, upar right par Python kernel chunein aur **Run All** dabayein. Python 3.11 ya 3.12 sab se safe hai. Notebook `data`, `sql` aur `images` folders khud dhoondh leta hai.

## 5. Power BI kholna
1. Zip ko unzip karein (zip ke andar se na kholein).
2. `powerbi` folder mein `US_Hospital_Quality.pbip` par double-click.
3. Agar "preview features" ka message aaye: **File > Options and settings > Options > Preview features** mein ye 3 on karein: *Power BI Project (.pbip) save option*, *Store semantic model using TMDL format*, *Store reports using enhanced metadata format (PBIR)*. Power BI band karke dobara kholein.
4. **Home > Refresh** dabayein. Data file ke andar hi hai, koi path set nahi karna.
5. Koi slicer select na karein aur KPI cards check karein: Hospitals **5,421** | Average star **3.08** | 4-5 star **36.7%** | Recommend **70.6%** | Readmission **14.98%**.
6. Chahein to **File > Save as** se ek single `.pbix` file bana lein.

## 6. Kaam ki tarteeb (checklist)
1. README aur ye guide parhein.
2. Notebook cell by cell chalayein, har step ka output dekhein (hissa 5 se milayein).
3. `sql/SQL_Queries.sql` ke 10 sawal parhein (hissa 6).
4. Power BI kholein, har chart par click karke dekhein ke wo kaun si column ya measure use karta hai (hissa 7).
5. Appendix A mein 16 DAX formulas samjhein.
6. Appendix B ke interview sawal zubani yaad karein.
7. GitHub par upload karein (neeche).

## 7. GitHub par upload
1. github.com par **New repository** banayein, naam `US-Hospital-Quality-Dashboard`, **Public**.
2. **uploading an existing file** par click karein aur folder ke **andar ki** saari files aur folders ek saath ghaseet kar daal dein (`data`, `notebooks`, `sql`, `dax`, `images`, `powerbi`, `README.md`, `Urdu_Guide.md`, `LICENSE`, `requirements.txt`, `.gitignore`).
3. **Commit changes** dabayein.
4. Is project ki saari files 25 MB se chhoti hain, is liye web upload chal jata hai.
5. Repository ki Description: "US hospital quality dashboard: Python, SQL and Power BI on CMS Care Compare data". Topics: `data-analysis`, `power-bi`, `sql`, `python`, `healthcare`.

---

# Hissa 1: Ye project hai kya? (30 second mein)

America mein har hospital ke baare mein government (Medicare, jis ka idara **CMS** hai) public data deta hai: hospital ko kitne star mile, marizon ne kya kaha, aur mareez kitni dafa dobara admit hue.
Maine **5,421 hospitals** ka data liya, saaf kiya, ek table mein joda, SQL se sawalon ke jawab nikale, aur Power BI mein 2 page ka dashboard banaya.

**Teen sawal jin ka jawab dena hai:**
1. Hospitals ki star rating kaisi hai, aur kaun se group (ownership, state, type) behtar ya kharab hain?
2. Kya behtar rating wale hospitals mein mareez zyada khush hote hain?
3. Readmission (mareez ka 30 din mein dobara hospital aana) kitna hai, aur kaun qaumi (national) average se kharab hai?

---

# Hissa 2: Zaroori alfaaz (glossary)

| Lafz | Matlab |
|---|---|
| **CMS** | Centers for Medicare & Medicaid Services, US government ka idara jo ye data deta hai |
| **Care Compare** | CMS ki website jahan hospitals compare hote hain |
| **Overall star rating** | 1 se 5 star. 5 sab se achha. Bohat se hospitals ko rating nahi milti (data kam ho ya hospital ki qisam aisi ho) |
| **HCAHPS** | Mareez ke survey ka naam (discharge ke baad poochte hain: nurse ne achhe se baat ki? kamra saaf tha?) |
| **Would definitely recommend** | Kitne % mareez kehte hain "haan, main is hospital ko zaroor recommend karunga" |
| **Readmission** | Discharge ke 30 din ke andar mareez ka dobara hospital mein aana (unplanned). Kam rate behtar hai |
| **Ownership** | Hospital ka maalik: non-profit, for-profit, government, physician-owned |
| **Critical access hospital** | Chhota dehi hospital |
| **Birthing friendly** | CMS ka tag: zachgi (delivery) ki achhi care |
| **KPI** | Aham number jo dashboard ke upar cards mein dikhta hai |
| **DAX** | Power BI ki formula ki zubaan (Excel formulas jaisi) |
| **Slicer** | Dashboard ka filter dabba (jaise State chunna) |
| **Semantic model** | Power BI ke andar data ki table aur formulas ka hissa |

---

# Hissa 3: Data kahan se aya

Teen official CMS files (`data/` folder mein):

1. **Hospital General Information** (5,421 hospitals): naam, shehar, state, qisam, maalik, emergency service, overall star rating.
2. **HCAHPS Patient Survey**: mareezon ke survey ke jawab. Period: Apr 2024 se Mar 2025.
3. **Unplanned Hospital Visits**: readmission rates. Hospital-wide: Jul 2023 se Jun 2024. Dil ka daura, dil ki nakami, nimoniya: Jul 2021 se Jun 2024.

**Dhyan rahe (interview mein sach bolein):**
- Teeno files ka waqt (period) alag alag hai. Isliye ye "snapshot" hai, time trend nahi.
- Jab project banaya gaya to CMS ki download site khuli nahi, isliye in official CMS files ki public copies use hui. Dataset ke ID (`xubh-q36u`, `dgck-syfz`, `632h-zaca`) aur naam CMS Provider Data Catalog se milte hain. Interview mein kahein: "Data CMS ka hai; public copies use hui; ID CMS catalog se match karte hain."
- Tasdeeq ke liye Facility ID `010001` (Southeast Health Medical Center) ko CMS site par dekhein: 4 star, 77% recommend, readmission 15.1%.
- HCAHPS ki asal file 105 MB ki hai, isliye folder mein sirf wo 8 measures rakhe jo kaam mein aate hain (values ko chheda nahi). Unplanned Visits mein sirf 4 readmission measures rakhe.

---

# Hissa 4: Notebook ka naqsha

`notebooks/Data_Cleaning_and_Analysis.ipynb` mein 7 sections hain: Setup, 3 raw files load, har file ki cleaning, teeno ka join, checks, saaf file save, aur SQL + 6 charts. Notebook ke aakhir mein ye teen cheezein khud ban jati hain: `data/hospital_data_clean.csv`, SQL ke 10 nateeje, aur `images/` mein 6 charts.

---

# Hissa 5: Saaf karna (cleaning): step by step aur WAJAH

| # | Kya kiya | Kyun |
|---|---|---|
| 1 | Facility ID ko **text** padha, number nahi | ID `010001` ko number banao to `10001` ban jata hai (zero gir jata hai) aur join toot jata hai |
| 2 | "Not Available" ko khali (missing) banaya | Warna Python usay text samjhta hai aur average nikal nahi sakta |
| 3 | Text columns ko numbers banaya | Average, sum tabhi mumkin hai |
| 4 | 12 qisam ke ownership ko 4 groups mein samait diya (Non-profit, For-profit, Government, Physician-owned) | Chart mein 12 bars parhna mushkil hai. Government mein VA, DoD aur Tribal bhi shamil |
| 5 | State ke 2 harfi code se poora naam banaya (TX = Texas) | Dashboard par poora naam behtar aur map-ready |
| 6 | Survey file "pivot" ki: har measure ek column | Asal file mein ek hospital ki 8 rows thin (ek measure ek row). Dashboard ko ek hospital = ek row chahiye |
| 7 | Readmission file ke saath bhi wohi pivot | Wajah wohi |
| 8 | Teeno ko **left join** kiya (General file base) | Har hospital rakhna tha, chahe survey ya readmission na ho. 9 survey hospitals aur 26 readmission hospitals General file mein nahi the, wo hat gaye |
| 9 | Khali values **bhari nahi** (koi zero ya guess nahi) | Jhoota data banane se behtar hai khali rehna. Power BI khali ko average mein shamil nahi karta |
| 10 | Checks (assert): ID unique, star 1-5, % 0-100, readmission 5-30 | Galti pakri jaye, warna chup chap ghalat dashboard banta |
| 11 | Saaf file `data/hospital_data_clean.csv` save ki | Power BI isi data ko padhta hai |

**Bohat se khali (missing) kyun hain?** (sach bolein, ye data ki sachchai hai)
- Overall star rating 47.1% hospitals ki khali: saare 626 psychiatric hospitals aur 1,375 critical access hospitals mein se 1,162 ko CMS rating deta hi nahi.
- Readmission (hospital-wide) 22.4% khali; dil ke daure ki readmission 66.4% khali (chhote hospitals mein cases kam hote hain).

**Humne kya check kiya:** clean file ko raw files se bilkul alag code se dobara banaya aur dono ke har column ke har khane barabar nikle. Notebook ko khali jagah se dobara chalane par bhi wahi clean file banti hai.

---

# Hissa 6: SQL (10 sawal) aur nateeje

SQL notebook ke andar chalti hai (in-memory SQLite, koi installation nahi). Har query ke upar sawal likha hai.

| Query | Sawal | Nateeja |
|---|---|---|
| Q1 | Har qisam ke kitne hospitals | Acute care 3,120; Critical access 1,375; Psychiatric 626 |
| Q2 | Star ratings ka phailao | 3 star sab se zyada (937); 1:229, 2:649, 4:765, 5:289 |
| Q3 | Ownership ke hisaab se average star | For-profit 2.64; Government 3.13; Non-profit 3.18 |
| Q4 | Top 10 states (kam az kam 15 rated hospitals) | Utah 4.09, Colorado 3.87, Minnesota 3.80 |
| Q5 | Bottom 10 states | New Mexico 2.45, Mississippi 2.49, New York 2.53 |
| Q6 | Behtar rating = khush mareez? | Haan: 1 star par 57.9% recommend, 5 star par 77.4% |
| Q7 | Emergency service ka asar | Haan 3.08, Nahi 3.19: bohat farq nahi |
| Q8 | Birthing friendly (sirf acute care) | 3.05 vs 2.95 |
| Q9 | Qaumi rate se kharab readmission, ownership ke hisaab se | For-profit 7.5%, Non-profit 4.1%, Government 3.1% |
| Q10 | Sab se kam recommend wale 10 hospitals (300+ surveys) | Oroville Hospital CA 34%, Hemet Global Medical Center CA 34% |

**SQL ki 3 khaas cheezein (interview ke liye):**
- `GROUP BY` + `COUNT/AVG`: group bana kar ginti ya average (Q1, Q3).
- `HAVING`: group banne ke **baad** shart lagana (Q4, Q5: kam az kam 15 hospitals). `WHERE` group se pehle rows chhantta hai.
- `SUM(COUNT(*)) OVER ()`: window function; har group ka hissa kul mein se nikalta hai (Q2 ka `pct_of_rated`).

Q4/Q5 mein "kam az kam 15 hospitals" ki shart isliye hai ke 2-3 hospitals wali state ka average bharosemand nahi hota.

---

# Hissa 7: Power BI dashboard

### Dashboard ki banawat
- `powerbi/US_Hospital_Quality.pbip` ek **Power BI Project** hai: report (pages aur charts) aur data model alag folders mein text files ki shakal mein hain. Isi liye GitHub par save karna asaan hai.
- **Data model:** ek table `hospitals` (5,421 rows, 27 columns; data file ke andar hi mojood hai) aur ek table `_Measures` jis mein 16 DAX formulas hain.
- 2 pages, kul 27 visuals. Page 1 aur page 2 dono par 3 slicers hain (State, Hospital type, Ownership). Dono pages ke slicers **alag alag** hain: page 1 ka slicer page 2 ko nahi badalta.

### Page 1: Hospital Overview
- **3 slicers** (dropdown): State, Hospital type, Ownership. Kisi ko select karein to poora page badal jata hai.
- **5 cards**: Hospitals, Average star, % 4-5 star, Recommend %, Readmission rate.
- **Charts**: star rating ke hisaab se hospitals (is mein "Not rated" ka bara bar 2,552 hospitals ka hai: aadhe hospitals ki rating hai hi nahi); ownership ke hisaab se average star; state ke hisaab se average star; hospital type; readmission qaumi rate ke muqable mein.

### Page 2: Patient Experience
- 5 cards: Recommend %, nurse, doctor, safai, kharab readmission wale hospitals %.
- Charts: star ke hisaab se recommend %; ownership ke hisaab se readmission; scatter (har dot ek hospital); neeche table (column header par click karke sort karein).

### Dashboard ko sahi parhne ki 2 ehtiyatein
1. **State chart:** is mein har state aur territory hai, isliye jin states mein bohat kam hospitals hain un ka average bohat uchhalta hai (jaise South Dakota 4.08). README aur SQL ki ranking sirf un states ki hai jin ke 15+ rated hospitals hain. Is liye chart ke title mein "small states swing a lot" likha hai.
2. **Hospital table:** ye "would definitely recommend %" ke hisaab se sort hai. Chhote hospital sirf 25-50 surveys par 100% tak pahunch jate hain, isliye `completed_surveys` column bhi dekhein (SQL Q10 mein 300+ surveys ki shart hai).

### Average ka matlab
`Avg ...` measures mein "har hospital ka barabar wazan" hota hai. Bade aur chhote hospital ek jaise gine jate hain (mareezon ke hisaab se weighted nahi).

---

# Hissa 8: Nateeje (insights)

1. Sirf **52.9%** hospitals (2,869) ki star rating hai.
2. Beech ki taraf jhukao: 3 star sab se zyada. 36.7% hospitals 4-5 star, 30.6% 1-2 star.
3. **For-profit** hospitals ki average rating kam (2.64 vs 3.18 non-profit). Sirf 22.5% for-profit 4-5 star, non-profit mein 39.7%.
4. **State ka bara farq**: Utah 4.09 vs New Mexico 2.45.
5. Rating barhne par mareez ka recommend % barhta hai (57.9% se 77.4%).
6. Readmission: average 14.98%; 4.3% hospitals qaumi rate se kharab (for-profit 7.5%).
7. Khush mareez aur kam readmission ka halka rishta: correlation -0.22 (kamzor).

**Ehtiyat:** ye *rishta* hai, *wajah* nahi. Hospital ki size, mareezon ki bimari aur sehat ki halat bhi farq daalti hai. Interview mein "for-profit kharab hote hain" na kahein; kahein "data mein for-profit ki average rating kam hai".

## In nateejon se kaunse faislay ho sakte hain?
- **Hospital leaders:** kam rating wale groups (for-profit, kam rating wali states) mein nurse aur doctor communication aur safai par kaam karna, kyunke inhi cheezon ka recommend % se rishta hai.
- **Bimah companies (insurers):** hospitals ko compare karte waqt star rating ke saath readmission aur patient experience bhi dekhein, aur yaad rakhein ke aadhe hospitals ki rating hai hi nahi.
- **Mareez:** rating na ho to survey aur readmission ke numbers dekhein.

---

# Hissa 9: Hadood (limitations)
- Teeno files ka waqt alag hai: ye snapshot hai.
- Survey sirf unka jo jawab dete hain (response rate ~22.5%).
- Bohat se hospitals mein rating ya score nahi, wo khali chhode.
- Sirf correlation, causation nahi.
- Average mein har hospital ka barabar wazan hai (bade aur chhote ek jaise).
- State chart mein chhoti states ke average uchhalte hain (hissa 7 dekhein).
- Dashboard dekhne ke liye Power BI Desktop (Windows) chahiye. Dashboard ki `.pbip` file Power BI Desktop mein khol kar dekhni zaroori hai; is guide ke saath di gayi images Python se banai gayi preview hain.

---

# Hissa 10: Aap ne kya seekha (skills jo recruiter ko nazar aani chahiye)
Python (pandas) se data cleaning aur join, SQL (GROUP BY, HAVING, window function), Power BI (data model, 16 DAX measures, slicers), data quality checks, healthcare analytics ki samajh, aur sahi limitations bayan karna.

---

# Appendix A: 16 DAX formulas (asaan lafzon mein)

Table ka naam `hospitals` hai. **Measure** wo hisab hai jo dashboard ke filter (slicer) ke mutabiq khud badalta rehta hai. "Expected" wo qeemat hai jo koi slicer select na karne par nazar aani chahiye. Ye saare formulas `.pbip` ke andar pehle se maujood hain aur `dax/DAX_Measures.dax` mein bhi.

### 1. Hospitals
```DAX
Hospitals = COUNTROWS ( hospitals )
```
**Matlab:** table ki rows gino, yani hospitals ki tadaad. **Expected:** 5,421.

### 2. Rated Hospitals
```DAX
Rated Hospitals = COUNT ( hospitals[overall_star_rating] )
```
**Matlab:** `COUNT` sirf un rows ko ginta hai jin mein number maujood hai. Yani jin hospitals ki rating hai. **Expected:** 2,869.

### 3. Avg Star Rating
```DAX
Avg Star Rating = AVERAGE ( hospitals[overall_star_rating] )
```
**Matlab:** star ka average (khali rows nazar-andaz). **Expected:** 3.08.

### 4. % 4-5 Star Hospitals
```DAX
% 4-5 Star Hospitals =
    DIVIDE ( CALCULATE ( COUNTROWS ( hospitals ), hospitals[overall_star_rating] IN { 4, 5 } ), [Rated Hospitals] ) * 100
```
**Matlab:** `CALCULATE` filter badal kar ginti karta hai: sirf 4 ya 5 star wale hospitals. Phir rated hospitals se taqseem aur 100 se zarb. `DIVIDE` zero se taqseem ki ghalti se bachata hai. **Expected:** 36.7%.

### 5. % 1-2 Star Hospitals
```DAX
% 1-2 Star Hospitals =
    DIVIDE ( CALCULATE ( COUNTROWS ( hospitals ), hospitals[overall_star_rating] IN { 1, 2 } ), [Rated Hospitals] ) * 100
```
**Matlab:** upar wali hi baat, lekin 1 ya 2 star wale. **Expected:** 30.6%.

### 6. Avg Recommend %
```DAX
Avg Recommend % = AVERAGE ( hospitals[recommend_definitely_pct] )
```
**Matlab:** "zaroor recommend karunga" kehne wale mareezon ke % ka average. **Expected:** 70.6%.

### 7. Avg Rating 9-10 %
```DAX
Avg Rating 9-10 % = AVERAGE ( hospitals[rating_9_10_pct] )
```
**Matlab:** hospital ko 10 mein se 9 ya 10 dene wale mareezon ka average %. **Expected:** 71.9%.

### 8. Avg Nurse Communication %
```DAX
Avg Nurse Communication % = AVERAGE ( hospitals[nurse_always_pct] )
```
**Matlab:** "nurses hamesha achhe se baat karti thin" kehne walon ka average %. **Expected:** 79.8%.

### 9. Avg Doctor Communication %
```DAX
Avg Doctor Communication % = AVERAGE ( hospitals[doctor_always_pct] )
```
**Matlab:** wohi, doctors ke liye. **Expected:** 79.7%.

### 10. Avg Cleanliness %
```DAX
Avg Cleanliness % = AVERAGE ( hospitals[clean_always_pct] )
```
**Matlab:** "kamra aur bathroom hamesha saaf" kehne walon ka average %. **Expected:** 73.6%.

### 11. Avg Quietness %
```DAX
Avg Quietness % = AVERAGE ( hospitals[quiet_always_pct] )
```
**Matlab:** "raat ko kamre ke aas-paas khamoshi thi" kehne walon ka average %. **Expected:** 60.4%.

### 12. Avg Survey Response Rate %
```DAX
Avg Survey Response Rate % = AVERAGE ( hospitals[response_rate_pct] )
```
**Matlab:** kitne % mareezon ne survey ka jawab diya (average). **Expected:** 22.5%.

### 13. Avg Readmission Rate %
```DAX
Avg Readmission Rate % = AVERAGE ( hospitals[readmission_rate_pct] )
```
**Matlab:** hospital-wide 30 din ki readmission rate ka average. Kam behtar hai. **Expected:** 14.98%.

### 14. % Worse Than National Readmission
```DAX
% Worse Than National Readmission =
    DIVIDE (
        CALCULATE ( COUNTROWS ( hospitals ), hospitals[readmission_vs_national] = "Worse" ),
        CALCULATE ( COUNTROWS ( hospitals ), hospitals[readmission_vs_national] IN { "Better", "No different", "Worse" } )
    ) * 100
```
**Matlab:** pehla `CALCULATE` "Worse" wale hospitals ginta hai; doosra un sab ko jin ka qaumi rate se muqabla mojood hai ("Not enough data" shamil nahi). Taqseem se % milta hai. **Expected:** 4.3%.

### 15. % With Emergency Services
```DAX
% With Emergency Services =
    DIVIDE ( CALCULATE ( COUNTROWS ( hospitals ), hospitals[emergency_services] = "Yes" ), [Hospitals] ) * 100
```
**Matlab:** kitne % hospitals mein emergency service hai. **Expected:** 83.1%.

### 16. Birthing Friendly Hospitals
```DAX
Birthing Friendly Hospitals = CALCULATE ( COUNTROWS ( hospitals ), hospitals[birthing_friendly] = "Yes" )
```
**Matlab:** "birthing friendly" tag wale hospitals ki ginti. **Expected:** 2,264.

**Teen buniyadi DAX cheezein jo yaad rakhein:** `COUNTROWS` (rows ginna), `AVERAGE` (khali ko chhor kar average), `CALCULATE` (filter badal kar hisab), aur `DIVIDE` (mehfooz taqseem).

---

# Appendix B: Interview ke sawal aur jawab

**30 second ka pitch (English mein yaad karein):**
"I analysed CMS Care Compare data for 5,421 US hospitals. I cleaned and joined three official files with Python, answered ten business questions in SQL, and built a two-page Power BI dashboard with 16 DAX measures on star ratings, patient experience and readmissions. I found that only 53% of hospitals have a star rating, for-profit hospitals score lower on average, and higher-rated hospitals have noticeably happier patients."

### Project aur data
1. **Why this project?** Healthcare analytics is a real use case: hospitals and insurers use quality data to compare providers. *(Urdu: asli duniya ka masla hai.)*
2. **Where is the data from?** CMS Provider Data Catalog, three datasets: Hospital General Information, HCAHPS, Unplanned Hospital Visits. *(Honest raho: public copies use hui, ID CMS catalog se match karte hain.)*
3. **What did you clean?** IDs as text to keep leading zeros, "Not Available" to missing, text to numbers, ownership grouped from 12 to 4, survey and readmission files pivoted to one row per hospital.
4. **Why a left join?** To keep every hospital from the General Information file even if survey or readmission data was missing.
5. **How did you handle missing values?** I did not fill them. Many are structurally missing (psychiatric and critical access hospitals are not star-rated). Power BI ignores blanks in averages.
6. **Why pivot?** The raw files have one row per measure; the dashboard needs one row per hospital.
7. **What is HCAHPS?** The standard national patient survey on hospital experience.
8. **What is readmission?** An unplanned return to hospital within 30 days of discharge; lower is better.
9. **How did you check quality?** Asserts in the notebook (unique IDs, ranges), rebuilding the clean table with separate code and comparing every cell, a spot check of a known hospital against CMS, and the dashboard KPIs compared with pandas numbers.

### Nateeje aur soch
10. **Biggest finding?** For-profit hospitals average 2.64 stars vs 3.18 for non-profit; and recommend % rises from 57.9% to 77.4% from 1 to 5 stars.
11. **Is this causal?** No. These are associations; hospital size, case mix and patient health differ.
12. **Why only states with 15 rated hospitals in the ranking?** Averages from very few hospitals are unreliable. The dashboard chart shows all states, so its title warns that small states swing a lot.
13. **What does a correlation of -0.22 mean?** A weak negative link: hospitals with happier patients tend to have slightly lower readmission rates, but it explains very little on its own.
14. **Why is almost half of the data without a star rating?** CMS does not give an overall rating to psychiatric hospitals at all, and most critical access hospitals are unrated too (1,162 of 1,375). Together that is a large share of the 2,552 unrated hospitals.
15. **What are the limitations?** Different time periods across files, survey response bias, many missing ratings, equal weight for every hospital.
16. **Why average of hospital averages, not weighted?** Each hospital counts equally; it is simple and clear, but a weighted version by number of surveys is a possible improvement.
17. **What would you do next?** Add a time trend using older CMS releases, add mortality and safety measures, and weight by hospital size.
18. **What would you tell a hospital leader?** Look at nurse and doctor communication and cleanliness, because they go with higher recommend scores; and compare yourself with hospitals of the same type and ownership.

### SQL
19. **WHERE vs HAVING?** WHERE filters rows before grouping; HAVING filters groups after GROUP BY. I used HAVING to keep only states with 15+ rated hospitals.
20. **What does `SUM(COUNT(*)) OVER ()` do?** It is a window function: it adds up all group counts so each group's share of the total can be calculated (Q2, `pct_of_rated`).
21. **Why `COUNT(overall_star_rating)` instead of `COUNT(*)`?** COUNT of a column ignores blanks, so only rated hospitals are counted.

### Power BI and DAX
22. **Which DAX did you write?** Mostly AVERAGE, COUNTROWS, DIVIDE and CALCULATE. Example: `% 4-5 Star Hospitals` divides the count of 4-5 star hospitals by rated hospitals.
23. **What does CALCULATE do?** It calculates a measure with a changed filter, for example only hospitals with 4 or 5 stars.
24. **Why DIVIDE and not `/`?** DIVIDE returns blank instead of an error when the bottom number is zero.
25. **What is a .pbip file?** A Power BI Project: the report and the data model are stored as text files in folders, so the work can be kept in GitHub and read like code.
26. **Why does the state chart show every state?** It is meant for exploring; small states are noisy, so the title says so, and the proper ranking (15+ hospitals) is in SQL Q4/Q5 and the notebook.

---

# Appendix C: Masle aur hal (troubleshooting)

| Masla | Hal |
|---|---|
| `.pbip` nahi khulti | Power BI Desktop (free) install karein; preview features on karein (START HERE, hissa 5) |
| Visuals khali | **Home > Refresh** dabayein |
| Koi visual error de | Visual par click karke screenshot lein; baqi dashboard par asar nahi hota. Wo visual aap Power BI mein khud bhi dobara bana sakti hain (fields `hospitals` table mein hain, formulas `dax/DAX_Measures.dax` mein) |
| Notebook mein `ModuleNotFoundError` | Terminal mein: `python -m pip install -r requirements.txt` |
| Notebook "file not found" | Notebook `notebooks/` folder mein hi rakhein aur `data/` folder na hilayein |
| Numbers thore alag | Slicer khali karein; `dax/DAX_Measures.dax` ki expected values se milayein |
| `.dax` ya `.sql` double-click par na khule | Right-click, **Open with**, VS Code ya Notepad |

**Aakhri salah:** notebook ko cell by cell chalayein, har step ka output dekhein aur is guide ke hissa 5 se milayein. Dashboard par har chart khud click karke dekhein ke wo kaun si column/measure use karta hai. Yehi cheez interview mein kaam aayegi.
