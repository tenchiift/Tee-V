package com.huawei.openalliance.ad.ppskit;

import java.lang.reflect.Type;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public interface pa<P> {

    public static class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private static Map<Type, pa> f17250a = new HashMap();

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private static oy f17251b = new oy();

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private static oz f17252c = new oz();

        static {
            a();
        }

        public static pa a(Class cls) {
            pa paVar = f17250a.get(cls);
            return paVar == null ? f17252c : paVar;
        }

        private static void a() {
            f17250a.put(String.class, new pb());
            f17250a.put(Integer.TYPE, f17251b);
            f17250a.put(Integer.class, f17251b);
            f17250a.put(Float.TYPE, f17251b);
            f17250a.put(Float.class, f17251b);
            f17250a.put(Long.TYPE, f17251b);
            f17250a.put(Long.class, f17251b);
            f17250a.put(Double.TYPE, f17251b);
            f17250a.put(Double.class, f17251b);
            f17250a.put(Short.TYPE, f17251b);
            f17250a.put(Short.class, f17251b);
            f17250a.put(Byte.TYPE, f17251b);
            f17250a.put(Byte.class, f17251b);
            f17250a.put(Character.TYPE, f17251b);
            f17250a.put(Character.class, f17251b);
            f17250a.put(Boolean.TYPE, f17251b);
            f17250a.put(Boolean.class, f17251b);
        }
    }

    String a();

    String a(P p6, ow owVar);
}
