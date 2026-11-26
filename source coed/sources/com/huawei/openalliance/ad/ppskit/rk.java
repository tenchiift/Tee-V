package com.huawei.openalliance.ad.ppskit;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.text.TextUtils;
import com.huawei.hms.framework.common.hianalytics.WiseOpenHianalyticsData;
import com.huawei.openalliance.ad.ppskit.db.bean.MgtCertRecord;
import com.huawei.openalliance.ad.ppskit.utils.dh;
import java.util.List;
import java.util.Locale;

/* JADX INFO: loaded from: classes3.dex */
public class rk {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f17503a = "TvInstallChecker";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static rk f17504b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final byte[] f17505c = new byte[0];

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private Context f17506d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private BroadcastReceiver f17507e;

    public class a extends BroadcastReceiver {
        private a() {
        }

        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            if (intent == null) {
                return;
            }
            try {
                String action = intent.getAction();
                lw.a(rk.f17503a, "onReceive action: %s", action);
                String dataString = intent.getDataString();
                if (TextUtils.isEmpty(dataString)) {
                    lw.c(rk.f17503a, "installReceiver.onReceive, dataString is empty, action:" + action);
                    return;
                }
                if (!TextUtils.isEmpty(intent.getPackage())) {
                    lw.b(rk.f17503a, "duplicate broadcast to " + intent.getPackage());
                    return;
                }
                String strSubstring = dataString.substring(8);
                lw.a(rk.f17503a, "installReceiver.onReceive, package:" + strSubstring);
                if (("android.intent.action.PACKAGE_ADDED".equals(action) || "android.intent.action.PACKAGE_REPLACED".equals(action)) && com.huawei.openalliance.ad.ppskit.handlers.y.a(context).a(strSubstring, com.huawei.openalliance.ad.ppskit.utils.n.d(context, strSubstring))) {
                    com.huawei.openalliance.ad.ppskit.handlers.m.a(context).a(16, "new install mgtApk " + strSubstring);
                }
            } catch (IllegalStateException e10) {
                lw.c(rk.f17503a, "installReceiver.onReceive IllegalStateException:".concat(e10.getClass().getSimpleName()));
            } catch (Throwable th2) {
                androidx.appcompat.widget.q.e("installReceiver.onReceive Exception:", rk.f17503a, th2);
            }
        }
    }

    private rk(Context context) {
        this.f17506d = context.getApplicationContext();
    }

    public static rk a(Context context) {
        rk rkVar;
        synchronized (f17505c) {
            try {
                if (f17504b == null) {
                    f17504b = new rk(context);
                }
                rkVar = f17504b;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return rkVar;
    }

    public void a() {
        lw.b(f17503a, "checkAllInstalledApkInMgt");
        com.huawei.openalliance.ad.ppskit.utils.r.d(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.rk.1
            @Override // java.lang.Runnable
            public void run() {
                if (rk.this.b()) {
                    com.huawei.openalliance.ad.ppskit.handlers.m.a(rk.this.f17506d).a(16, "already installed mgtApk");
                }
            }
        });
    }

    public boolean b() {
        List<MgtCertRecord> listD = com.huawei.openalliance.ad.ppskit.handlers.y.a(this.f17506d).d();
        if (com.huawei.openalliance.ad.ppskit.utils.br.a(listD)) {
            return false;
        }
        for (MgtCertRecord mgtCertRecord : listD) {
            if (mgtCertRecord != null && mgtCertRecord.a() != null) {
                String strD = com.huawei.openalliance.ad.ppskit.utils.n.d(this.f17506d, mgtCertRecord.a());
                if (!TextUtils.isEmpty(strD) && mgtCertRecord.b() != null && (mgtCertRecord.b().contains(strD.toUpperCase(Locale.getDefault())) || mgtCertRecord.b().contains(strD.toLowerCase(Locale.getDefault())))) {
                    if (lw.a()) {
                        lw.b(f17503a, "package: %s installed", mgtCertRecord.a());
                    }
                    return true;
                }
            }
        }
        return false;
    }

    public void c() {
        String str;
        try {
            if (dh.j(this.f17506d) || com.huawei.openalliance.ad.ppskit.utils.ah.z(this.f17506d)) {
                if (this.f17507e == null) {
                    this.f17507e = new a();
                }
                IntentFilter intentFilter = new IntentFilter("android.intent.action.PACKAGE_ADDED");
                intentFilter.addAction("android.intent.action.PACKAGE_REPLACED");
                intentFilter.addDataScheme(WiseOpenHianalyticsData.UNION_PACKAGE);
                lw.b(f17503a, "register install receiver");
                this.f17506d.registerReceiver(this.f17507e, intentFilter);
            }
        } catch (IllegalStateException unused) {
            str = "registerReceiver IllegalStateException";
            lw.c(f17503a, str);
        } catch (Exception unused2) {
            str = "registerReceiver Exception";
            lw.c(f17503a, str);
        }
    }

    public void d() {
        String str;
        try {
            lw.b(f17503a, "unregister install receiver");
            BroadcastReceiver broadcastReceiver = this.f17507e;
            if (broadcastReceiver != null) {
                this.f17506d.unregisterReceiver(broadcastReceiver);
                this.f17507e = null;
            }
        } catch (IllegalStateException unused) {
            str = "unregisterReceiver IllegalStateException";
            lw.c(f17503a, str);
        } catch (Exception unused2) {
            str = "unregisterReceiver exception";
            lw.c(f17503a, str);
        }
    }
}
