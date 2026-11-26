package com.huawei.openalliance.ad.ppskit;

import android.content.ContentValues;
import android.content.Context;
import java.util.Locale;

/* JADX INFO: loaded from: classes3.dex */
public class q {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f17323a = "AppDataCollectionProvider";

    /* JADX WARN: Enum visitor error
    jadx.core.utils.exceptions.JadxRuntimeException: Init of enum field 'a' uses external variables
    	at jadx.core.dex.visitors.EnumVisitor.createEnumFieldByConstructor(EnumVisitor.java:485)
    	at jadx.core.dex.visitors.EnumVisitor.processEnumFieldByRegister(EnumVisitor.java:422)
    	at jadx.core.dex.visitors.EnumVisitor.extractEnumFieldsFromFilledArray(EnumVisitor.java:351)
    	at jadx.core.dex.visitors.EnumVisitor.extractEnumFieldsFromInsn(EnumVisitor.java:284)
    	at jadx.core.dex.visitors.EnumVisitor.convertToEnum(EnumVisitor.java:153)
    	at jadx.core.dex.visitors.EnumVisitor.visit(EnumVisitor.java:102)
     */
    /* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
    public static abstract class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final a f17327a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public static final a f17328b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public static final a f17329c;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        private static final /* synthetic */ a[] f17330e;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        private int f17331d;

        static {
            int i10 = 0;
            a aVar = new a("INVALID", i10, i10) { // from class: com.huawei.openalliance.ad.ppskit.q.a.1
                @Override // com.huawei.openalliance.ad.ppskit.q.a
                public int a(String str, Context context, ContentValues contentValues) {
                    return 0;
                }
            };
            f17327a = aVar;
            int i11 = 1;
            a aVar2 = new a("REPORT_APP_INSTALL_LIST", i11, i11) { // from class: com.huawei.openalliance.ad.ppskit.q.a.2
                @Override // com.huawei.openalliance.ad.ppskit.q.a
                public int a(String str, Context context, ContentValues contentValues) {
                    p.a(context).a(str);
                    return 1;
                }
            };
            f17328b = aVar2;
            int i12 = 2;
            a aVar3 = new a("REPORT_APP_INSTALL_APPS", i12, i12) { // from class: com.huawei.openalliance.ad.ppskit.q.a.3
                @Override // com.huawei.openalliance.ad.ppskit.q.a
                public int a(String str, Context context, ContentValues contentValues) {
                    p.a(context).b(str);
                    return 1;
                }
            };
            f17329c = aVar3;
            f17330e = new a[]{aVar, aVar2, aVar3};
        }

        private a(String str, int i10, int i11) {
            super(str, i10);
            this.f17331d = i11;
        }

        public static a a(int i10) {
            a[] aVarArrValues = values();
            if (i10 < 0 || i10 >= aVarArrValues.length) {
                return aVarArrValues[0];
            }
            lw.b(q.f17323a, "execute %s", aVarArrValues[i10].toString());
            return aVarArrValues[i10];
        }

        public static a valueOf(String str) {
            return (a) Enum.valueOf(a.class, str);
        }

        public static a[] values() {
            return (a[]) f17330e.clone();
        }

        public int a() {
            return this.f17331d;
        }

        public abstract int a(String str, Context context, ContentValues contentValues);

        @Override // java.lang.Enum
        public String toString() {
            return "AppDataCollectionCmd: " + a() + ", " + super.toString().toLowerCase(Locale.ENGLISH);
        }
    }

    public static int a(String str, Context context, ContentValues contentValues) {
        try {
            return a.a(contentValues.getAsInteger(com.huawei.openalliance.ad.ppskit.constant.di.f14698a).intValue()).a(str, context, contentValues);
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("update ex: ", f17323a, th2);
            return 0;
        }
    }

    private static void a(String str, Context context) {
        ContentValues contentValues = new ContentValues();
        contentValues.put(com.huawei.openalliance.ad.ppskit.constant.di.f14698a, (Integer) 1);
        b(str, context, contentValues);
    }

    public static void a(String str, Context context, String str2) {
        if (com.huawei.openalliance.ad.ppskit.constant.aw.gE.equals(str2)) {
            a(str, context);
        } else if (com.huawei.openalliance.ad.ppskit.constant.aw.gF.equals(str2)) {
            b(str, context);
        }
    }

    private static void b(String str, Context context) {
        ContentValues contentValues = new ContentValues();
        contentValues.put(com.huawei.openalliance.ad.ppskit.constant.di.f14698a, (Integer) 2);
        b(str, context, contentValues);
    }

    private static void b(final String str, final Context context, final ContentValues contentValues) {
        com.huawei.openalliance.ad.ppskit.utils.r.d(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.q.1
            @Override // java.lang.Runnable
            public void run() {
                try {
                    q.a(str, context, contentValues);
                } catch (Throwable th2) {
                    androidx.appcompat.widget.q.e("updateWithCommand ", q.f17323a, th2);
                }
            }
        });
    }
}
