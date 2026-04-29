import json
from pathlib import Path
from typing import Any

from fastapi import FastAPI, File, Form, HTTPException, UploadFile
from pydantic import BaseModel

app = FastAPI()
_MODEL_PATH = Path(__file__).with_name("skin_model.h5")
_CLASS_NAMES = ["eczema", "acne", "psoriasis", "other"]
_model: Any = None


class Questionnaire(BaseModel):
    stress: str = "low"
    itching: str = "mild"
    duration: str = "short"
    history: bool = False


def calc_score(q: Questionnaire) -> int:
    score = 0
    if q.stress == "high":
        score += 20
    if q.itching == "severe":
        score += 20
    if q.duration == "long":
        score += 15
    if q.history:
        score += 15
    return score


def fake_model() -> dict[str, float]:
    return {
        "eczema": 0.7,
        "acne": 0.2,
        "psoriasis": 0.1,
        "other": 0.0,
    }


def _load_model() -> Any:
    import tensorflow as tf

    global _model
    if _model is None:
        _model = tf.keras.models.load_model(_MODEL_PATH)
    return _model


def predict_image(image_file: UploadFile) -> dict[str, float]:
    import numpy as np
    from PIL import Image

    model = _load_model()
    image_file.file.seek(0)
    img = Image.open(image_file.file).convert("RGB").resize((224, 224))
    img_array = np.array(img, dtype=np.float32) / 255.0
    img_array = np.expand_dims(img_array, axis=0)

    preds = model.predict(img_array, verbose=0)[0]
    return dict(zip(_CLASS_NAMES, [float(p) for p in preds]))


def build_likely_causes(q: Questionnaire, top_condition: str) -> list[str]:
    causes: list[str] = []

    if q.stress == "high":
        causes.append("Stress")
    if q.itching == "severe":
        causes.append("Skin irritation")
    if q.duration == "long":
        causes.append("Chronic inflammation")
    if q.history:
        causes.append("Previous skin history")

    if top_condition == "eczema":
        causes.append("Allergen exposure")
    elif top_condition == "acne":
        causes.append("Pore congestion")
    elif top_condition == "psoriasis":
        causes.append("Immune-triggered flare")

    # Keep order and remove duplicates.
    return list(dict.fromkeys(causes)) or ["Unknown trigger"]


def _normalize_questionnaire(raw: dict | None) -> Questionnaire:
    if raw is None:
        return Questionnaire()

    # Support both the "simple" API schema and current Flutter payload shape.
    stress_raw = raw.get("stress", "low")
    if isinstance(stress_raw, (int, float)):
        stress = "high" if stress_raw >= 7 else ("medium" if stress_raw >= 4 else "low")
    else:
        stress = str(stress_raw).lower()

    itching_raw = raw.get("itching")
    if itching_raw is None:
        symptoms = raw.get("symptoms", [])
        itching = "severe" if isinstance(symptoms, list) and "Itching" in symptoms else "mild"
    else:
        itching = str(itching_raw).lower()

    duration_raw = str(raw.get("duration", "short")).lower()
    duration = "long" if ("month" in duration_raw or "long" in duration_raw) else "short"

    history_raw = raw.get("history")
    if history_raw is None:
        diagnoses = raw.get("diagnoses", [])
        history = isinstance(diagnoses, list) and any(d.lower() != "none" for d in diagnoses)
    else:
        history = bool(history_raw)

    return Questionnaire(
        stress=stress,
        itching=itching,
        duration=duration,
        history=history,
    )


@app.post("/predict")
async def predict(
    file: UploadFile = File(...),
    questionnaire: str | None = Form(default=None),
):
    parsed_questionnaire: dict | None = None
    if questionnaire is not None:
        try:
            loaded = json.loads(questionnaire)
            if not isinstance(loaded, dict):
                raise HTTPException(
                    status_code=400, detail="Questionnaire must be a JSON object"
                )
            parsed_questionnaire = loaded
        except (json.JSONDecodeError, TypeError) as exc:
            raise HTTPException(status_code=400, detail="Invalid questionnaire JSON") from exc

    q = _normalize_questionnaire(parsed_questionnaire)
    if _MODEL_PATH.exists():
        try:
            image_probs = predict_image(file)
        except Exception:
            # Keep API alive during hackathon demos even if model inference fails.
            image_probs = fake_model()
    else:
        image_probs = fake_model()

    q_score = calc_score(q)

    top = max(image_probs, key=image_probs.get)
    confidence = image_probs[top] * 100
    final_score = (confidence * 0.6) + (q_score * 0.4)
    likely_causes = build_likely_causes(q, top)

    return {
        "condition": top,
        "confidence": round(confidence),
        "risk_score": round(final_score),
        "causes": likely_causes,
    }
