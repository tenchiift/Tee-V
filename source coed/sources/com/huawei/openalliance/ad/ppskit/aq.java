package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.content.pm.PackageManager;
import android.os.Build;
import android.text.TextUtils;
import android.util.Pair;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.handlers.ConfigSpHandler;
import com.huawei.openalliance.ad.ppskit.utils.dh;
import com.huawei.openalliance.ad.ppskit.utils.dm;

/* JADX INFO: loaded from: classes3.dex */
public abstract class aq {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    protected static final String f13948a = "AnalysisReport";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    protected Context f13949b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    protected String f13950c = "";

    public aq(Context context) {
        this.f13949b = context.getApplicationContext();
    }

    private static am a(am amVar, ContentRecord contentRecord) {
        if (contentRecord != null && amVar != null) {
            amVar.q(contentRecord.g());
            amVar.r(contentRecord.h());
            amVar.a(contentRecord.a());
            amVar.L(contentRecord.i());
            amVar.a(Integer.valueOf(contentRecord.z()));
            amVar.b(Integer.valueOf(contentRecord.e()));
            amVar.u(contentRecord.ak());
            amVar.d(contentRecord.aq());
        }
        return amVar;
    }

    public static void a(Context context, am amVar) {
        Pair<String, Boolean> pairA;
        if (amVar == null || (pairA = xs.a().a(context, context.getPackageName())) == null) {
            return;
        }
        amVar.F(((Boolean) pairA.second).booleanValue() ? "0" : "1");
        amVar.G((String) pairA.first);
    }

    public static void b(Context context, am amVar) {
        com.huawei.openalliance.ad.ppskit.utils.ap.a aVarA;
        if (amVar == null || !com.huawei.openalliance.ad.ppskit.utils.ap.b(context) || (aVarA = com.huawei.openalliance.ad.ppskit.utils.ap.a(context)) == null) {
            return;
        }
        amVar.am(aVarA.a());
        amVar.an(aVarA.b() ? "0" : "1");
    }

    public am a(String str, boolean z10) {
        Pair pair;
        try {
            boolean zV = ConfigSpHandler.a(this.f13949b).v();
            String strD = s.a(this.f13949b).d();
            lw.b(f13948a, "createAnalysisInfo enable: " + zV);
            if (z10 && !zV) {
                return null;
            }
            PackageManager packageManager = this.f13949b.getPackageManager();
            if (packageManager == null) {
                lw.c(f13948a, "createAnalysisInfo - manager is null");
                return null;
            }
            am amVar = new am();
            amVar.b(dm.f());
            amVar.c(com.huawei.openalliance.ad.ppskit.constant.aq.f14160a);
            if (TextUtils.isEmpty(str)) {
                str = this.f13949b.getPackageName();
            }
            amVar.m(str);
            amVar.H(com.huawei.openalliance.ad.ppskit.utils.f.e(this.f13949b));
            amVar.I(this.f13950c);
            if (com.huawei.openalliance.ad.ppskit.utils.n.a(this.f13949b, str)) {
                amVar.l(packageManager.getPackageInfo(str, 16384).versionName);
                amVar.k(com.huawei.openalliance.ad.ppskit.utils.n.i(this.f13949b, str));
            }
            amVar.d("android");
            amVar.i(com.huawei.openalliance.ad.ppskit.utils.f.a());
            amVar.e(Build.VERSION.RELEASE);
            amVar.j(com.huawei.openalliance.ad.ppskit.utils.ah.h());
            amVar.f(dh.F(this.f13949b));
            if (TextUtils.isEmpty(strD)) {
                strD = s.a(this.f13949b).h();
            }
            amVar.h(strD);
            amVar.ax(dh.G(this.f13949b));
            amVar.g(dh.H(this.f13949b));
            amVar.n(String.valueOf(com.huawei.openalliance.ad.ppskit.utils.cf.d(this.f13949b)));
            Pair<Integer, Pair<String, String>> pairF = com.huawei.openalliance.ad.ppskit.utils.cf.f(this.f13949b);
            if (pairF != null && (pair = (Pair) pairF.second) != null) {
                amVar.o((String) pair.first);
                amVar.p((String) pair.second);
            }
            return amVar;
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("createAnalysisInfo:", f13948a, th2);
            return null;
        }
    }

    public am b(boolean z10, String str) {
        am amVarA = a(str, true);
        if (z10) {
            a(this.f13949b, amVarA);
        }
        b(this.f13949b, amVarA);
        return amVarA;
    }

    public void b(String str) {
        this.f13950c = str;
    }

    public am c(String str) {
        return b(true, str);
    }

    public am c(String str, int i10) {
        am amVarB = b(true, str);
        if (amVarB != null) {
            amVarB.d(i10);
        }
        return amVarB;
    }

    public am d(String str, ContentRecord contentRecord) {
        return a(c(str), contentRecord);
    }

    public am f(ContentRecord contentRecord) {
        return d(contentRecord != null ? contentRecord.ac() : "", contentRecord);
    }
}
