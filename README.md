<div dir="rtl">

# پیش‌بینی کاهش نیاز به خواب در مراحل اولیه عشق رمانتیک (`HCL_1_10_1`)

این مخزن شامل کدها، تحلیل‌ها، مستندات، مقالات مرجع و فایل ارائه تعاملی پروژه تیمی **داده‌کاوی و یادگیری ماشین** روی دیتاست **Romantic Love Survey 2022** است.

هدف اصلی پروژه این است که ببینیم آیا می‌توان بر اساس ویژگی‌های روان‌سنجی و دموگرافیک جوانان در دو سال اول رابطه عاشقانه، تشخیص داد چه کسانی پس از عاشق شدن دچار **«احساس نیاز کمتر به خواب»** می‌شوند یا نه — آن هم با یک پایپ‌لاین کاملاً تمیز، بدون نشت داده (`Data Leakage`) و قابل دفاع از نظر علمی.

این کار با الهام از پژوهش زیر طراحی و پیاده‌سازی شده است:
> Bode, A., Kowal, M., Kuula, L., & Kavanagh, P. S. (2024). *Predictors of Self-reported Need for Less Sleep Among Partnered Young Adults in the First Two Years of Romantic Love*.

---

## اعضای تیم و تقسیم کار

پروژه به‌صورت مرحله‌به‌مرحله بین ۴ عضو تیم تقسیم شده و هر بخش هم نوت‌بوک اجرایی مجزا و هم گزارش PDF خودش را دارد:

| عضو تیم | بخش و نوت‌بوک | اسلایدها | مسئولیت کلیدی |
| :--- | :--- | :---: | :--- |
| **امیرعلی درویشی** | [`Member1_Data_Preprocessing_EDA.ipynb`](Member1_Data_Preprocessing_EDA.ipynb) | ۱ تا ۳ | پالایش زیرنمونه مراحل اولیه عشق (`1,556 → 810` نفر؛ ۲۴.۲٪ کلاس مثبت)، حذف کامل نشت برچسب، انتخاب ۱۳ ویژگی علمی پیش‌تجربی (`EPV = 10.55`) و تولید دیتاست تمیز. |
| **ملیکا یزدان‌پناه** | [`Member2_Task1_Resampling_CV.ipynb`](Member2_Task1_Resampling_CV.ipynb) | ۴ و ۵ | طراحی پایپ‌لاین بدون نشت با ایزوله‌کردن `GridSearchCV` درون مجموعه آموزش، مقایسه تقسیم `Holdout 70/30 Stratified` (در ۲۰ بذر تصادفی) با `Nested Stratified 10-Fold CV`. |
| **حورا بهمنی** | [`Member3_Task2_Overfitting_Task3_Metrics.ipynb`](Member3_Task2_Overfitting_Task3_Metrics.ipynb) | ۶ تا ۸ | تحلیل دقیق بیش‌برازش (Overfitting) درخت تصمیم در عمق‌های `1` تا `20` (شکاف تعمیم ۳۵.۵۶٪ در عمق ۲۰) و بررسی **پارادوکس دقت (Accuracy Paradox)** در آستانه پیش‌فرض `0.50`. |
| **امیرحسین میرزانژاد** | [`Member4_Task4_ROC_Comparison_Summary.ipynb`](Member4_Task4_ROC_Comparison_Summary.ipynb) | ۹ تا ۱۱ | مقایسه نهایی `ExtraTrees` و `Decision Tree` با منحنی ROC/AUC، کالیبراسیون آستانه تصمیم با شاخص **Youden** (`θ = 0.215`)، تحلیل اهمیت ویژگی‌ها و جمع‌بندی نهایی. |

---

## خلاصه روش‌شناسی و نتایج کلیدی

در این پروژه به‌جای انباشتن ویژگی‌های زیاد یا استفاده از مدل‌های سیاه‌جعبه بدون کنترل، تمرکز ما روی **سلامت آماری پایپ‌لاین** بود:

- **داده نهایی:** `810` نفر (۵۶۷ نفر آموزش و ۲۴۳ نفر آزمون در تقسیم ۷۰/۳۰، به‌همراه ارزیابی کامل روی همه ۸۱۰ نفر در `Nested 10-Fold CV`).
- **ویژگی‌ها:** `13` ویژگی روان‌سنجی و دموگرافیک بدون نشت (`EPV = 10.55 ≥ 10`).
- **مدل‌ها:** دو مدل درختی بهینه‌شده با `GridSearchCV` فقط روی داده آموزش:
  - **`Decision Tree`** (`criterion='gini', max_depth=3, min_samples_leaf=20`)
  - **`ExtraTrees`** (`n_estimators=200, max_depth=5, min_samples_leaf=10`)

### مقایسه عملکرد مدل‌ها

| مدل | Holdout AUC (تست ۲۴۳ نفر) | Nested 10-Fold CV AUC | وضعیت در آستانه `0.50` |
| :--- | :---: | :---: | :--- |
| **Decision Tree (GridSearchCV)** | `0.5877` | `0.5913 ± 0.0531` | Accuracy: `75.72%` \| Sensitivity: `0.0%` |
| **ExtraTrees (GridSearchCV)** | **`0.6695`** | **`0.6576 ± 0.0660`** | Accuracy: `75.72%` \| Sensitivity: `0.0%` |

### حل پارادوکس دقت با آستانه یودن (`Youden's J Index`)
از آنجا که کلاس مثبت ۲۴.۲٪ کل داده را تشکیل می‌دهد و احتمال‌های خروجی `ExtraTrees` زیر `0.35` فشرده می‌شوند، آستانه پیش‌فرض `0.50` هیچ‌یک از ۵۹ فردِ دارای کاهش خواب را در مجموعه تست تشخیص نمی‌داد (`Sensitivity = 0%`).

با محاسبه آستانه بهینه یودن منحصراً روی مجموعه آموزش (`θ = 0.215`) و اعمال آن روی مجموعه آزمون:
- **حساسیت (`Sensitivity`):** از `0.0%` به **`88.14%`** رسید (شناسایی **۵۲ نفر از ۵۹ نفر**).
- **امتیاز `F1`:** از `0.0%` به **`42.80%`** افزایش یافت.
- **مهم‌ترین ویژگی:** `HCL_1_10_2` (احساس انرژی و فعالیت بیشتر پس از عاشق شدن) با بالاترین سهم در هر دو معیار Gini و Permutation Importance.

---

## ساختار مخزن

```text
Romantic_Love/
├── Member1_Data_Preprocessing_EDA.ipynb          # نوت‌بوک امیرعلی درویشی (+ فایل PDF)
├── Member2_Task1_Resampling_CV.ipynb             # نوت‌بوک ملیکا یزدان‌پناه (+ فایل PDF)
├── Member3_Task2_Overfitting_Task3_Metrics.ipynb # نوت‌بوک حورا بهمنی (+ فایل PDF)
├── Member4_Task4_ROC_Comparison_Summary.ipynb    # نوت‌بوک امیرحسین میرزانژاد (+ فایل PDF)
├── SleepLove_AI_Presentation.html                # ارائه تعاملی پروژه (همراه شبیه‌ساز زنده ExtraTrees)
├── Final_Submission_Package/                     # پکیج یکپارچه تحویل نهایی
├── Project_Complete_0_to_100_Walkthrough.pdf     # راهنمای صفر تا صد پروژه
├── Project_Comprehensive_Guide_Dataset_and_Pipeline.pdf
├── Team_Speaker_Notes_Complete_Script.pdf        # متن کامل گفتاری ارائه ۱۰ دقیقه‌ای تیم
├── outputs/                                      # خروجی‌های عددی و دیتاست تمیزشده
├── Romantic Love Survey 2022 ...                 # فایل‌های اصلی دیتاست و مستندات پیمایش ۲۰۲۲
├── مقالات_اصلی_انگلیسی/                          # آرشیو ۱۰ مقاله مرجع مرتبط با پروژه
├── ترجمه_فارسی_مقالات/                           # ترجمه فارسی مقالات مرجع
├── تحلیل_و_نقد_مقالات/                           # تحلیل و نقد روش‌شناسی مقالات
└── requirements.txt                              # کتابخانه‌های مورد نیاز پایتون
```

---

## راهنمای اجرا و مشاهده ارائه

### ۱. مشاهده ارائه تعاملی
فایل [`SleepLove_AI_Presentation.html`](SleepLove_AI_Presentation.html) به‌صورت کاملاً مستقل (Offline) ساخته شده و نیازی به نصب ابزار اضافه ندارد. کافی است آن را در مرورگر (Chrome / Firefox / Edge) باز کنید:
- کلید **`N`**: نمایش/مخفی کردن یادداشت‌های ارائه‌دهنده (Speaker Notes)
- کلید **`T`**: نمایش نقشه زمان‌بندی و تقسیم کار اعضای تیم
- کلیدهای جهت‌نما (`←` و `→`): جابه‌جایی بین اسلایدها

### ۲. اجرای نوت‌بوک‌ها
```bash
git clone git@github.com:AM-mirzanejad/Romantic_Love.git
cd Romantic_Love
python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
jupyter notebook
```
سپس نوت‌بوک‌ها را به ترتیب از `Member1` تا `Member4` اجرا کنید.

</div>
