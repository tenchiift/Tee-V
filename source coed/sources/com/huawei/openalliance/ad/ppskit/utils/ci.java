package com.huawei.openalliance.ad.ppskit.utils;

import android.content.Context;
import com.huawei.openalliance.ad.ppskit.lw;
import java.lang.reflect.Constructor;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;

/* JADX INFO: loaded from: classes3.dex */
public class ci {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final int f18502a = 1;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final int f18503b = 2;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String f18504c = "HwAnimationReflection";

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final String f18505d = "com.huawei.hwanimation.AnimUtil";

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private Object f18506e = null;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private Method f18507f = null;

    public ci(Context context) {
        if (!com.huawei.openalliance.ad.ppskit.s.c(context)) {
            lw.a(f18504c, "not support Huawei Animation");
            return;
        }
        try {
            a(context);
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("init anim error:", f18504c, th2);
        }
    }

    private void a(Context context) {
        Class<?> cls;
        String str;
        try {
            cls = Class.forName(f18505d);
        } catch (ClassNotFoundException unused) {
            lw.d(f18504c, "initAnimUtilObjectAndMethods ClassNotFoundException");
            cls = null;
        }
        if (cls == null) {
            str = "initAnimUtilObjectAndMethods : cann't construct of AniUtil class object";
        } else {
            try {
                this.f18507f = cls.getDeclaredMethod("overrideTransition", Integer.TYPE);
            } catch (NoSuchMethodException unused2) {
                lw.d(f18504c, "initAnimUtilObjectAndMethods NoSuchMethodException");
            }
            if (this.f18507f != null) {
                a(context, cls);
                return;
            }
            str = "initAnimUtilObjectAndMethods : cann't get the method of overrideTransiton defined in AnimUtil";
        }
        lw.d(f18504c, str);
    }

    private void a(Context context, Class<?> cls) {
        Constructor<?> constructor;
        String str;
        try {
            constructor = cls.getConstructor(Context.class);
        } catch (NoSuchMethodException unused) {
            lw.d(f18504c, "initAnimUtilObjectAndMethods NoSuchMethodException");
            constructor = null;
        }
        if (constructor == null) {
            lw.d(f18504c, "initAnimUtilObjectAndMethods : cann't get constructor method of AnimUtil");
            return;
        }
        try {
            this.f18506e = constructor.newInstance(context);
        } catch (IllegalAccessException unused2) {
            str = "initAnimUtilObjectAndMethods IllegalAccessException";
            lw.d(f18504c, str);
        } catch (IllegalArgumentException unused3) {
            str = "initAnimUtilObjectAndMethods IllegalArgumentException";
            lw.d(f18504c, str);
        } catch (InstantiationException unused4) {
            str = "initAnimUtilObjectAndMethods InstantiationException";
            lw.d(f18504c, str);
        } catch (InvocationTargetException unused5) {
            str = "initAnimUtilObjectAndMethods InvocationTargetException";
            lw.d(f18504c, str);
        }
    }

    public void a(int i10) {
        Object obj;
        Method method = this.f18507f;
        if (method == null || (obj = this.f18506e) == null) {
            return;
        }
        try {
            method.invoke(obj, Integer.valueOf(i10));
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("init anim error:", f18504c, th2);
        }
    }
}
