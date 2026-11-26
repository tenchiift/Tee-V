package ta;

import android.content.res.Resources;
import android.graphics.Point;
import android.util.Log;
import android.view.WindowManager;
import oa.h;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static WindowManager f34412a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final String[] f34413b = {"x", "y", "width", "height"};

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static float f34414c = Resources.getSystem().getDisplayMetrics().density;

    /* JADX INFO: renamed from: ta.a$a, reason: collision with other inner class name */
    public static /* synthetic */ class C0364a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final /* synthetic */ int[] f34415a;

        static {
            int[] iArr = new int[h.values().length];
            f34415a = iArr;
            try {
                iArr[0] = 1;
            } catch (NoSuchFieldError unused) {
            }
        }
    }

    public static JSONObject a(int i10, int i11, int i12, int i13) {
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put("x", i10 / f34414c);
            jSONObject.put("y", i11 / f34414c);
            jSONObject.put("width", i12 / f34414c);
            jSONObject.put("height", i13 / f34414c);
            return jSONObject;
        } catch (JSONException e10) {
            Log.e("OMIDLIB", "Error with creating viewStateObject", e10);
            return jSONObject;
        }
    }

    public static void b(JSONObject jSONObject, String str, Object obj) {
        try {
            jSONObject.put(str, obj);
        } catch (NullPointerException | JSONException e10) {
            Log.e("OMIDLIB", "JSONException during JSONObject.put for name [" + str + "]", e10);
        }
    }

    public static void c(JSONObject jSONObject, JSONObject jSONObject2) {
        try {
            JSONArray jSONArrayOptJSONArray = jSONObject.optJSONArray("childViews");
            if (jSONArrayOptJSONArray == null) {
                jSONArrayOptJSONArray = new JSONArray();
                jSONObject.put("childViews", jSONArrayOptJSONArray);
            }
            jSONArrayOptJSONArray.put(jSONObject2);
        } catch (JSONException e10) {
            e10.printStackTrace();
        }
    }

    public static void d(JSONObject jSONObject) {
        float f10;
        float f11;
        if (f34412a != null) {
            Point point = new Point(0, 0);
            f34412a.getDefaultDisplay().getRealSize(point);
            float f12 = point.x;
            float f13 = f34414c;
            f10 = f12 / f13;
            f11 = point.y / f13;
        } else {
            f10 = 0.0f;
            f11 = 0.0f;
        }
        try {
            jSONObject.put("width", f10);
            jSONObject.put("height", f11);
        } catch (JSONException e10) {
            e10.printStackTrace();
        }
    }

    /* JADX WARN: Code duplicated, block: B:45:0x00b4  */
    /* JADX WARN: Code duplicated, block: B:47:0x00b7 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:49:0x00ba A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:57:0x00d0  */
    /* JADX WARN: Code duplicated, block: B:60:0x00df A[LOOP:1: B:55:0x00ca->B:60:0x00df, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:63:0x00e5 A[ORIG_RETURN, RETURN] */
    /* JADX WARN: Code duplicated, block: B:68:0x00e2 A[EDGE_INSN: B:68:0x00e2->B:61:0x00e2 BREAK  A[LOOP:1: B:55:0x00ca->B:60:0x00df], SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:69:0x00e3 A[SYNTHETIC] */
    public static boolean e(JSONObject jSONObject, JSONObject jSONObject2) {
        JSONArray jSONArrayOptJSONArray;
        JSONArray jSONArrayOptJSONArray2;
        boolean z10;
        int i10;
        if (jSONObject == null && jSONObject2 == null) {
            return true;
        }
        if (jSONObject != null && jSONObject2 != null) {
            int i11 = 0;
            while (true) {
                if (i11 >= 4) {
                    if (!jSONObject.optString("adSessionId", "").equals(jSONObject2.optString("adSessionId", "")) || !Boolean.valueOf(jSONObject.optBoolean("noOutputDevice")).equals(Boolean.valueOf(jSONObject2.optBoolean("noOutputDevice"))) || !Boolean.valueOf(jSONObject.optBoolean("hasWindowFocus")).equals(Boolean.valueOf(jSONObject2.optBoolean("hasWindowFocus")))) {
                        break;
                        break;
                        break;
                    }
                    JSONArray jSONArrayOptJSONArray3 = jSONObject.optJSONArray("isFriendlyObstructionFor");
                    JSONArray jSONArrayOptJSONArray4 = jSONObject2.optJSONArray("isFriendlyObstructionFor");
                    if (jSONArrayOptJSONArray3 != null || jSONArrayOptJSONArray4 != null) {
                        if ((jSONArrayOptJSONArray3 != null || jSONArrayOptJSONArray4 != null) && (jSONArrayOptJSONArray3 == null || jSONArrayOptJSONArray4 == null || jSONArrayOptJSONArray3.length() != jSONArrayOptJSONArray4.length())) {
                            break;
                            break;
                            break;
                        }
                        int i12 = 0;
                        while (true) {
                            if (i12 >= jSONArrayOptJSONArray3.length()) {
                                break;
                            }
                            if (!jSONArrayOptJSONArray3.optString(i12, "").equals(jSONArrayOptJSONArray4.optString(i12, ""))) {
                                break;
                            }
                            i12++;
                        }
                        jSONArrayOptJSONArray = jSONObject.optJSONArray("childViews");
                        jSONArrayOptJSONArray2 = jSONObject2.optJSONArray("childViews");
                        if (jSONArrayOptJSONArray == null || jSONArrayOptJSONArray2 != null) {
                            z10 = false;
                            if ((jSONArrayOptJSONArray != null && jSONArrayOptJSONArray2 == null) || (jSONArrayOptJSONArray != null && jSONArrayOptJSONArray2 != null && jSONArrayOptJSONArray.length() == jSONArrayOptJSONArray2.length())) {
                                i10 = 0;
                                while (true) {
                                    if (i10 >= jSONArrayOptJSONArray.length()) {
                                        break;
                                    }
                                    if (e(jSONArrayOptJSONArray.optJSONObject(i10), jSONArrayOptJSONArray2.optJSONObject(i10))) {
                                        i10++;
                                    }
                                }
                                z10 = true;
                            }
                        } else {
                            z10 = true;
                        }
                        if (z10) {
                            return true;
                        }
                    } else {
                        jSONArrayOptJSONArray = jSONObject.optJSONArray("childViews");
                        jSONArrayOptJSONArray2 = jSONObject2.optJSONArray("childViews");
                        if (jSONArrayOptJSONArray == null) {
                            z10 = false;
                            if (jSONArrayOptJSONArray != null) {
                                i10 = 0;
                                while (true) {
                                    if (i10 >= jSONArrayOptJSONArray.length()) {
                                        break;
                                        break;
                                    }
                                    if (e(jSONArrayOptJSONArray.optJSONObject(i10), jSONArrayOptJSONArray2.optJSONObject(i10))) {
                                        i10++;
                                    }
                                }
                                z10 = true;
                            } else {
                                i10 = 0;
                                while (true) {
                                    if (i10 >= jSONArrayOptJSONArray.length()) {
                                        break;
                                        break;
                                    }
                                    if (e(jSONArrayOptJSONArray.optJSONObject(i10), jSONArrayOptJSONArray2.optJSONObject(i10))) {
                                        i10++;
                                    }
                                }
                                z10 = true;
                            }
                        } else {
                            z10 = false;
                            if (jSONArrayOptJSONArray != null) {
                                i10 = 0;
                                while (true) {
                                    if (i10 >= jSONArrayOptJSONArray.length()) {
                                        break;
                                        break;
                                    }
                                    if (e(jSONArrayOptJSONArray.optJSONObject(i10), jSONArrayOptJSONArray2.optJSONObject(i10))) {
                                        i10++;
                                    }
                                }
                                z10 = true;
                            } else {
                                i10 = 0;
                                while (true) {
                                    if (i10 >= jSONArrayOptJSONArray.length()) {
                                        break;
                                        break;
                                    }
                                    if (e(jSONArrayOptJSONArray.optJSONObject(i10), jSONArrayOptJSONArray2.optJSONObject(i10))) {
                                        i10++;
                                    }
                                }
                                z10 = true;
                            }
                        }
                        if (z10) {
                            return true;
                        }
                    }
                } else {
                    String str = f34413b[i11];
                    if (jSONObject.optDouble(str) != jSONObject2.optDouble(str)) {
                        break;
                    }
                    i11++;
                }
            }
        }
        return false;
    }
}
