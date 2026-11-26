package com.huawei.openalliance.ad.ppskit.utils;

import android.content.Context;
import com.huawei.openalliance.ad.ppskit.lw;
import java.lang.reflect.Method;

/* JADX INFO: loaded from: classes3.dex */
public class bu {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f18481a = "MIdentifierManager";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static Class<?> f18482b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static Method f18483c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static Method f18484d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static Method f18485e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static Method f18486f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private static Object f18487g;

    static {
        try {
            Class<?> cls = Class.forName("com.android.id.impl.IdProviderImpl");
            f18482b = cls;
            f18487g = cls.newInstance();
            f18485e = f18482b.getMethod("getUDID", Context.class);
            f18484d = f18482b.getMethod("getOAID", Context.class);
            f18486f = f18482b.getMethod("getVAID", Context.class);
            f18483c = f18482b.getMethod("getAAID", Context.class);
        } catch (Exception e10) {
            lw.d(f18481a, "reflect exception, %s", e10.getClass().getSimpleName());
        }
    }

    public static String a(Context context) {
        return a(context, f18485e);
    }

    private static String a(Context context, Method method) {
        Object obj = f18487g;
        if (obj == null || method == null) {
            return null;
        }
        try {
            Object objInvoke = method.invoke(obj, context);
            if (objInvoke != null) {
                return (String) objInvoke;
            }
            return null;
        } catch (Exception e10) {
            lw.d(f18481a, "invoke exception, %s", e10.getClass().getSimpleName());
            return null;
        }
    }

    public static boolean a() {
        return (f18482b == null || f18487g == null) ? false : true;
    }

    public static String b(Context context) {
        return a(context, f18484d);
    }

    public static String c(Context context) {
        return a(context, f18486f);
    }

    public static String d(Context context) {
        return a(context, f18483c);
    }
}
