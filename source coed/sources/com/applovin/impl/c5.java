package com.applovin.impl;

import android.content.Context;
import android.content.SharedPreferences;
import android.os.StrictMode;
import j$.util.Objects;
import java.util.Set;

/* JADX INFO: loaded from: classes.dex */
public final class c5 {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static com.applovin.impl.sdk.l f6364b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static SharedPreferences f6365c;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final SharedPreferences f6366a;

    public c5(com.applovin.impl.sdk.l lVar) {
        this.f6366a = com.applovin.impl.sdk.l.p().getSharedPreferences("com.applovin.sdk.preferences." + lVar.k0(), 0);
        f6364b = lVar;
    }

    private static SharedPreferences a(Context context) {
        if (f6365c == null) {
            f6365c = context.getSharedPreferences("com.applovin.sdk.shared", 0);
        }
        return f6365c;
    }

    public static Object a(b5 b5Var, Object obj, Context context) {
        return a(b5Var.a(), obj, b5Var.b(), a(context));
    }

    public static Object a(b5 b5Var, Object obj, SharedPreferences sharedPreferences, boolean z10) {
        return a(b5Var.a(), obj, b5Var.b(), sharedPreferences, z10);
    }

    public static Object a(String str, Object obj, Class cls, SharedPreferences sharedPreferences) {
        return a(str, obj, cls, sharedPreferences, true);
    }

    public static Object a(String str, Object obj, Class cls, SharedPreferences sharedPreferences, boolean z10) {
        Object stringSet;
        StrictMode.ThreadPolicy threadPolicyAllowThreadDiskReads = StrictMode.allowThreadDiskReads();
        try {
            if (!sharedPreferences.contains(str)) {
                StrictMode.setThreadPolicy(threadPolicyAllowThreadDiskReads);
                return obj;
            }
            if (Boolean.class.equals(cls)) {
                stringSet = obj != null ? Boolean.valueOf(sharedPreferences.getBoolean(str, ((Boolean) obj).booleanValue())) : Boolean.valueOf(sharedPreferences.getBoolean(str, false));
            } else if (Float.class.equals(cls)) {
                stringSet = obj != null ? Float.valueOf(sharedPreferences.getFloat(str, ((Float) obj).floatValue())) : Float.valueOf(sharedPreferences.getFloat(str, 0.0f));
            } else if (Integer.class.equals(cls)) {
                if (obj != null) {
                    stringSet = Integer.valueOf(sharedPreferences.getInt(str, obj.getClass().equals(Long.class) ? ((Long) obj).intValue() : ((Integer) obj).intValue()));
                } else {
                    stringSet = Integer.valueOf(sharedPreferences.getInt(str, 0));
                }
            } else if (Long.class.equals(cls)) {
                if (obj != null) {
                    stringSet = Long.valueOf(sharedPreferences.getLong(str, obj.getClass().equals(Integer.class) ? ((Integer) obj).longValue() : ((Long) obj).longValue()));
                } else {
                    stringSet = Long.valueOf(sharedPreferences.getLong(str, 0L));
                }
            } else if (Double.class.equals(cls)) {
                stringSet = obj != null ? Double.valueOf(Double.longBitsToDouble(sharedPreferences.getLong(str, Double.doubleToRawLongBits(((Double) obj).doubleValue())))) : Double.valueOf(Double.longBitsToDouble(sharedPreferences.getLong(str, 0L)));
            } else if (String.class.equals(cls)) {
                stringSet = sharedPreferences.getString(str, (String) obj);
            } else {
                stringSet = Set.class.isAssignableFrom(cls) ? sharedPreferences.getStringSet(str, (Set) obj) : obj;
            }
            if (stringSet == null) {
                StrictMode.setThreadPolicy(threadPolicyAllowThreadDiskReads);
                return obj;
            }
            Object objCast = cls.cast(stringSet);
            StrictMode.setThreadPolicy(threadPolicyAllowThreadDiskReads);
            return objCast;
        } catch (Throwable th2) {
            if (z10) {
                try {
                    com.applovin.impl.sdk.p.c("SharedPreferencesManager", "Error getting value for key: " + str, th2);
                } finally {
                    StrictMode.setThreadPolicy(threadPolicyAllowThreadDiskReads);
                }
            }
            return obj;
        }
    }

    public static void a(SharedPreferences.Editor editor) {
        try {
            if (!q7.i()) {
                editor.commit();
                return;
            }
            com.applovin.impl.sdk.l lVar = f6364b;
            if (lVar == null || lVar.s0() == null) {
                editor.apply();
                return;
            }
            f6 f6VarS0 = f6364b.s0();
            com.applovin.impl.sdk.l lVar2 = f6364b;
            Objects.requireNonNull(editor);
            f6VarS0.a((k5) new u6(lVar2, true, "commitSharedPreferencesChanges", new ah.p5(editor, 3)), f6.b.OTHER);
        } catch (Throwable th2) {
            com.applovin.impl.sdk.p.c("SharedPreferencesManager", "Unable to apply changes", th2);
            try {
                f6364b.E().a("SharedPreferencesManager", "persistChanges", th2);
            } catch (Throwable unused) {
            }
        }
    }

    public static void a(String str, Object obj, SharedPreferences sharedPreferences, SharedPreferences.Editor editor) {
        boolean z10 = editor != null;
        if (!z10) {
            editor = sharedPreferences.edit();
        }
        if (obj == null) {
            editor.remove(str);
        } else if (obj instanceof Boolean) {
            editor.putBoolean(str, ((Boolean) obj).booleanValue());
        } else if (obj instanceof Float) {
            editor.putFloat(str, ((Float) obj).floatValue());
        } else if (obj instanceof Integer) {
            editor.putInt(str, ((Integer) obj).intValue());
        } else if (obj instanceof Long) {
            editor.putLong(str, ((Long) obj).longValue());
        } else if (obj instanceof Double) {
            editor.putLong(str, Double.doubleToRawLongBits(((Double) obj).doubleValue()));
        } else if (obj instanceof String) {
            editor.putString(str, (String) obj);
        } else {
            if (!(obj instanceof Set)) {
                com.applovin.impl.sdk.p.h("SharedPreferencesManager", "Unable to put default value of invalid type: " + obj);
                return;
            }
            editor.putStringSet(str, (Set) obj);
        }
        if (z10) {
            return;
        }
        a(editor);
    }

    public static void b(b5 b5Var, Object obj, Context context) {
        a(b5Var.a(), obj, a(context), (SharedPreferences.Editor) null);
    }

    public Object a(b5 b5Var) {
        Object objA = a(b5Var, null);
        b(b5Var);
        return objA;
    }

    public Object a(b5 b5Var, Object obj) {
        return a(b5Var, obj, this.f6366a);
    }

    public Object a(b5 b5Var, Object obj, SharedPreferences sharedPreferences) {
        return a(b5Var.a(), obj, b5Var.b(), sharedPreferences);
    }

    public void a(SharedPreferences sharedPreferences) {
        a(sharedPreferences.edit().clear());
    }

    public void a(String str, Object obj, SharedPreferences.Editor editor) {
        a(str, obj, (SharedPreferences) null, editor);
    }

    public void a(String str, Object obj, SharedPreferences sharedPreferences) {
        a(str, obj, sharedPreferences, (SharedPreferences.Editor) null);
    }

    public void b(b5 b5Var) {
        a(this.f6366a.edit().remove(b5Var.a()));
    }

    public void b(b5 b5Var, Object obj) {
        b(b5Var, obj, this.f6366a);
    }

    public void b(b5 b5Var, Object obj, SharedPreferences sharedPreferences) {
        a(b5Var.a(), obj, sharedPreferences);
    }
}
