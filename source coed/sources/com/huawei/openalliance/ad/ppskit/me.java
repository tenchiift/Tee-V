package com.huawei.openalliance.ad.ppskit;

import android.os.Process;
import android.util.Log;
import com.huawei.openalliance.ad.ppskit.utils.dh;
import java.text.SimpleDateFormat;

/* JADX INFO: loaded from: classes3.dex */
public class me {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f16806a = "HA";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private String f16807b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private String f16808c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private int f16809d;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private String f16811f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private int f16812g;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private long f16810e = 0;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private final StringBuilder f16813h = new StringBuilder();

    public me(String str, int i10, String str2) {
        this.f16807b = null;
        this.f16808c = f16806a;
        this.f16809d = 0;
        this.f16807b = str;
        this.f16809d = i10;
        if (str2 != null) {
            this.f16808c = str2;
        }
        d();
    }

    private StringBuilder a(StringBuilder sb2) {
        SimpleDateFormat simpleDateFormatA = com.huawei.openalliance.ad.ppskit.utils.ay.a("yyyy-MM-dd HH:mm:ss.SSS");
        String strD = dh.d();
        sb2.append('[');
        sb2.append(simpleDateFormatA.format(Long.valueOf(this.f16810e)));
        String strA = mb.a(this.f16809d);
        sb2.append(' ');
        sb2.append(strA);
        sb2.append('/');
        sb2.append(this.f16807b);
        sb2.append('/');
        sb2.append(this.f16808c);
        sb2.append(' ');
        sb2.append(this.f16812g);
        sb2.append('-');
        sb2.append(strD);
        sb2.append(':');
        sb2.append(this.f16811f);
        sb2.append(']');
        return sb2;
    }

    private StringBuilder b(StringBuilder sb2) {
        sb2.append(' ');
        sb2.append((CharSequence) this.f16813h);
        return sb2;
    }

    private me d() {
        this.f16810e = System.currentTimeMillis();
        this.f16811f = Thread.currentThread().getName();
        this.f16812g = Process.myPid();
        return this;
    }

    public <T> me a(T t10) {
        this.f16813h.append(t10);
        return this;
    }

    public me a(Throwable th2) {
        if (th2 != null) {
            a('\n').a(Log.getStackTraceString(th2));
        }
        return this;
    }

    public String a() {
        StringBuilder sb2 = new StringBuilder();
        a(sb2);
        return sb2.toString();
    }

    public String b() {
        return this.f16811f;
    }

    public String c() {
        StringBuilder sb2 = new StringBuilder();
        b(sb2);
        return sb2.toString();
    }

    public String toString() {
        StringBuilder sb2 = new StringBuilder();
        a(sb2);
        b(sb2);
        return sb2.toString();
    }
}
