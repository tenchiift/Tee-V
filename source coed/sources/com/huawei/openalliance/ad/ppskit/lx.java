package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import com.huawei.hms.support.log.KitLog;
import com.huawei.openalliance.ad.ppskit.utils.cs;
import java.util.Locale;

/* JADX INFO: loaded from: classes3.dex */
public class lx {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static volatile lx f16775a = null;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final byte[] f16776b = new byte[0];

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static boolean f16777c = false;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final String f16778d = "com.huawei.hms.support.log.KitLog";

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private KitLog f16779e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private boolean f16780f = false;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private int f16781g = 4;

    private lx() {
        a(cs.c(f16778d));
        if (b()) {
            this.f16779e = new KitLog();
        }
    }

    public static lx a() {
        if (f16775a == null) {
            synchronized (f16776b) {
                try {
                    if (f16775a == null) {
                        f16775a = new lx();
                    }
                } catch (Throwable th2) {
                    throw th2;
                }
            }
        }
        return f16775a;
    }

    private static void a(boolean z10) {
        f16777c = z10;
    }

    private static boolean b() {
        return f16777c;
    }

    public void a(Context context, int i10, String str) {
        KitLog kitLog = this.f16779e;
        if (kitLog != null) {
            kitLog.init(context.getApplicationContext(), i10, str);
        }
        this.f16781g = i10;
        this.f16780f = true;
    }

    public void a(String str, String str2) {
        KitLog kitLog = this.f16779e;
        if (kitLog != null) {
            kitLog.i(str, str2);
        }
    }

    public void a(String str, String str2, Object... objArr) {
        if (this.f16779e != null) {
            a(str, String.format(Locale.ENGLISH, str2, objArr));
        }
    }

    public boolean a(int i10) {
        return this.f16780f && i10 >= this.f16781g;
    }

    public void b(String str, String str2) {
        KitLog kitLog = this.f16779e;
        if (kitLog != null) {
            kitLog.d(str, str2);
        }
    }

    public void b(String str, String str2, Object... objArr) {
        if (this.f16779e != null) {
            b(str, String.format(Locale.ENGLISH, str2, objArr));
        }
    }

    public void c(String str, String str2) {
        KitLog kitLog = this.f16779e;
        if (kitLog != null) {
            kitLog.w(str, str2);
        }
    }

    public void c(String str, String str2, Object... objArr) {
        if (this.f16779e != null) {
            c(str, String.format(Locale.ENGLISH, str2, objArr));
        }
    }

    public void d(String str, String str2) {
        KitLog kitLog = this.f16779e;
        if (kitLog != null) {
            kitLog.e(str, str2);
        }
    }

    public void d(String str, String str2, Object... objArr) {
        if (this.f16779e != null) {
            d(str, String.format(Locale.ENGLISH, str2, objArr));
        }
    }
}
