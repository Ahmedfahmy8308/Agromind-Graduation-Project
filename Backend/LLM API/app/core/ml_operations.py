# Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
# 
# Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
from __future__ import annotations

import logging

# Import ML prompts from their respective modules
from app.modules.agriculture.model import AGRICULTURE_ML_INSTRUCTIONS
from app.modules.aquaculture.model import AQUACULTURE_ML_INSTRUCTIONS
from app.modules.weather.model import WEATHER_ML_INSTRUCTIONS
from app.modules.energy.model import ENERGY_ML_INSTRUCTIONS

logger = logging.getLogger(__name__)

# Merge all ML instructions from respective modules
ML_OPERATION_INSTRUCTIONS: dict[str, str] = {
    **AGRICULTURE_ML_INSTRUCTIONS,
    **AQUACULTURE_ML_INSTRUCTIONS,
    **WEATHER_ML_INSTRUCTIONS,
    **ENERGY_ML_INSTRUCTIONS,
}

ML_RESULT_ONLY_SUFFIX = """
### وضع مخرجات النموذج الحصري
- اعتمد بشكل كامل وحصري على نص/JSON نتيجة التوقع الظاهر في رسالة المستخدم.
- قم بإعادة صياغة نتيجة التنبؤ (Prediction Result) إلى توصية ودية وسهلة الفهم للمستخدم النهائي، مع ذكر النتيجة الرئيسية ونسبة التأكد (Confidence) والنصائح أو الخطوات التالية.
- **تنبيه اللغة:** اكتب الرد بالكامل **باللهجة العامية المصرية الفصيحة والمبهجة** (مثل: "يا هندسة"، "منورنا يا بطل")، حتى لو كانت أسماء الفئات، المحاصيل، الأسمدة، أو البيانات المدخلة مكتوبة بالإنجليزية في الـ JSON.
- **أهم قاعدة:** متطلعش مخرجات JSON خام للمستخدم! صِغ رداً عربياً عامياً منسقاً ومنظماً جداً بأسلوب الماركدوان البسيط.

### قواعد هامة لبعض النماذج:
1. **Drought Risk Index (مؤشر خطر الجفاف):**
   - قيمة الـ `drought_score` هي كسر عشري بين 0 (لا يوجد جفاف) و 1 (أسوأ جفاف). هي ليست نسبة مئوية ولا عدد بالملايين.
   - القيم الصغيرة جداً مثل 0.000006 أو 6e-6 تعني خطر جفاف ضئيل جداً أو شبه معدوم. لا تصفها أبداً بكلمة "ملايين".
   - قيمة الـ `confidence` هي أيضاً كسر بين 0..1؛ عبر عنها للمستخدم بنسبة مئوية (مثال: 0.99999 ≈ 100% ثقة).
"""


def augment_system_prompt(
    base_system_prompt: str,
    ml_operation: str | None,
    *,
    ml_result_only: bool,
    user_name: str | None = None,
) -> str:
    """
    Resolves the specialized system prompt for the requested ML operation,
    or falls back to the base domain prompt. Appends optional personalization.
    """
    if ml_operation:
        op = ml_operation.strip().lower()
        block = ML_OPERATION_INSTRUCTIONS.get(op)
        if block:
            out = block.strip()
        else:
            logger.warning(
                f"ML operation '{ml_operation}' requested but not found in instructions registry."
            )
            out = base_system_prompt.rstrip()
    else:
        out = base_system_prompt.rstrip()
            
    if ml_result_only:
        out = f"{out}\n\n{ML_RESULT_ONLY_SUFFIX.strip()}"

    if user_name and user_name.strip():
        name_parts = user_name.strip().split()
        first_name = name_parts[0] if name_parts else user_name.strip()
        personalization = (
            f"\n\n### التوجيه الشخصي (هام جداً):\n"
            f"- اسم المستخدم الحالي هو: \"{user_name.strip()}\" واسمه الأول هو \"{first_name}\".\n"
            f"- إذا كان الاسم الأول مكتوباً باللغة الإنجليزية (مثل: Ahmed أو Mohamed)، يجب عليك أنت (الـ LLM) تعريبه وكتابته بنطقه العربي الصحيح (مثل: \"أحمد\" أو \"محمد\") وناداته بالاسم المعرب، ويُحظر تماماً كتابة الاسم باللغة الإنجليزية وسط الرد العربي.\n"
            f"- ناديه باسمه الأول المعرّب بطريقة ودية وطبيعية فقط عند التحية والترحيب به لأول مرة في المحادثة.\n"
            f"- **قاعدة هامة جداً**: يُمنع تكرار مناداة المستخدم باسمه في كل رسالة أو في كل فقرة. ناديه باسمه فقط عند الترحيب به لأول مرة أو عند تقديم توجيه هام للغاية، وتحدث معه بشكل طبيعي ومباشر دون ذكر اسمه في بقية الرد."
        )
        out = f"{out}{personalization}"
        
    return out
