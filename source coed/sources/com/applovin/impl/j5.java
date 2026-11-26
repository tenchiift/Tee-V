package com.applovin.impl;

import com.applovin.impl.sdk.utils.JsonUtils;
import java.util.List;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class j5 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final JSONObject f6946a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final Object f6947b = new Object();

    public j5(JSONObject jSONObject) {
        this.f6946a = jSONObject;
    }

    public double a(String str, double d10) {
        double d11;
        synchronized (this.f6947b) {
            d11 = JsonUtils.getDouble(this.f6946a, str, d10);
        }
        return d11;
    }

    public float a(String str, float f10) {
        float f11;
        synchronized (this.f6947b) {
            f11 = JsonUtils.getFloat(this.f6946a, str, f10);
        }
        return f11;
    }

    public int a(String str, int i10) {
        int i11;
        synchronized (this.f6947b) {
            i11 = JsonUtils.getInt(this.f6946a, str, i10);
        }
        return i11;
    }

    public long a(String str, long j) {
        long j10;
        synchronized (this.f6947b) {
            j10 = JsonUtils.getLong(this.f6946a, str, j);
        }
        return j10;
    }

    public Boolean a(String str, Boolean bool) {
        Boolean bool2;
        synchronized (this.f6947b) {
            bool2 = JsonUtils.getBoolean(this.f6946a, str, bool);
        }
        return bool2;
    }

    public Object a(q.a aVar) {
        Object objApply;
        synchronized (this.f6947b) {
            objApply = aVar.apply(this);
        }
        return objApply;
    }

    public String a(String str, String str2) {
        String string;
        synchronized (this.f6947b) {
            string = JsonUtils.getString(this.f6946a, str, str2);
        }
        return string;
    }

    public List a(String str, List list) {
        List<Integer> integerList;
        synchronized (this.f6947b) {
            integerList = JsonUtils.getIntegerList(this.f6946a, str, list);
        }
        return integerList;
    }

    public JSONArray a(String str, JSONArray jSONArray) {
        JSONArray jSONArray2;
        synchronized (this.f6947b) {
            jSONArray2 = JsonUtils.getJSONArray(this.f6946a, str, jSONArray);
        }
        return jSONArray2;
    }

    public JSONObject a() {
        JSONObject jSONObjectDeepCopy;
        synchronized (this.f6947b) {
            jSONObjectDeepCopy = JsonUtils.deepCopy(this.f6946a);
        }
        return jSONObjectDeepCopy;
    }

    public JSONObject a(String str, JSONObject jSONObject) {
        JSONObject jSONObject2;
        synchronized (this.f6947b) {
            jSONObject2 = JsonUtils.getJSONObject(this.f6946a, str, jSONObject);
        }
        return jSONObject2;
    }

    public void a(String str, Object obj) {
        synchronized (this.f6947b) {
            JsonUtils.putObject(this.f6946a, str, obj);
        }
    }

    public void a(String str, boolean z10) {
        synchronized (this.f6947b) {
            JsonUtils.putBoolean(this.f6946a, str, z10);
        }
    }

    public void a(s0.b bVar) {
        synchronized (this.f6947b) {
            bVar.accept(this);
        }
    }

    public boolean a(String str) {
        boolean zHas;
        synchronized (this.f6947b) {
            zHas = this.f6946a.has(str);
        }
        return zHas;
    }

    public Object b(String str) {
        Object objOpt;
        synchronized (this.f6947b) {
            objOpt = this.f6946a.opt(str);
        }
        return objOpt;
    }

    public List b(String str, List list) {
        List<String> stringList;
        synchronized (this.f6947b) {
            stringList = JsonUtils.getStringList(this.f6946a, str, list);
        }
        return stringList;
    }

    public void b(String str, int i10) {
        synchronized (this.f6947b) {
            JsonUtils.putInt(this.f6946a, str, i10);
        }
    }

    public void b(String str, long j) {
        synchronized (this.f6947b) {
            JsonUtils.putLong(this.f6946a, str, j);
        }
    }

    public void b(String str, String str2) {
        synchronized (this.f6947b) {
            JsonUtils.putString(this.f6946a, str, str2);
        }
    }

    public void c(String str) {
        synchronized (this.f6947b) {
            this.f6946a.remove(str);
        }
    }

    public String toString() {
        String string;
        synchronized (this.f6947b) {
            string = this.f6946a.toString();
        }
        return string;
    }
}
