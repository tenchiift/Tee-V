package com.huawei.android.hms.ppskit;

import android.app.Service;
import android.content.Context;
import android.content.Intent;
import android.os.IBinder;
import androidx.appcompat.widget.q;
import com.huawei.openalliance.ad.ppskit.bi;
import com.huawei.openalliance.ad.ppskit.bk;
import com.huawei.openalliance.ad.ppskit.br;
import com.huawei.openalliance.ad.ppskit.download.app.g;
import com.huawei.openalliance.ad.ppskit.ef;
import com.huawei.openalliance.ad.ppskit.eg;
import com.huawei.openalliance.ad.ppskit.eh;
import com.huawei.openalliance.ad.ppskit.fa;
import com.huawei.openalliance.ad.ppskit.i;
import com.huawei.openalliance.ad.ppskit.im;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.s;
import com.huawei.openalliance.ad.ppskit.sx;
import com.huawei.openalliance.ad.ppskit.utils.ServerConfig;
import com.huawei.openalliance.ad.ppskit.utils.ay;
import com.huawei.openalliance.ad.ppskit.utils.bt;
import com.huawei.openalliance.ad.ppskit.utils.dh;
import com.huawei.openalliance.ad.ppskit.utils.dp;
import com.huawei.openalliance.ad.ppskit.utils.r;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class PpsCoreService extends Service {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final /* synthetic */ int f12614b = 0;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public a f12615a;

    public static class a extends e.a {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public Context f12616b;

        /* JADX INFO: renamed from: com.huawei.android.hms.ppskit.PpsCoreService$a$a, reason: collision with other inner class name */
        public class RunnableC0095a implements Runnable {
            public RunnableC0095a() {
            }

            @Override // java.lang.Runnable
            public final void run() {
                new sx(a.this.f12616b).b("");
            }
        }

        public static class b implements Runnable {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public final Context f12618a;

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public final String f12619b;

            /* JADX INFO: renamed from: c, reason: collision with root package name */
            public final String f12620c;

            /* JADX INFO: renamed from: d, reason: collision with root package name */
            public final d f12621d;

            /* JADX INFO: renamed from: e, reason: collision with root package name */
            public final String f12622e;

            /* JADX INFO: renamed from: f, reason: collision with root package name */
            public final fa f12623f;

            public b(Context context, fa faVar, String str, String str2, d dVar, String str3) {
                this.f12618a = context;
                this.f12619b = str;
                this.f12620c = str2;
                this.f12621d = dVar;
                this.f12622e = str3;
                this.f12623f = faVar;
            }

            @Override // java.lang.Runnable
            public final void run() {
                int i10 = PpsCoreService.f12614b;
                fa faVar = this.f12623f;
                String str = this.f12619b;
                d dVar = this.f12621d;
                if (faVar == null) {
                    String strB = a0.a.b("api for ", str, " is not found");
                    lw.b("PpsCoreService", "call " + strB);
                    bk.a(dVar, str, -1, strB);
                    return;
                }
                Context context = this.f12618a;
                boolean zC = s.a(context).c();
                int iA = faVar.a();
                lw.b("PpsCoreService", "isCmdAllowAccess rom: %s permitRegion: %d", Boolean.valueOf(zC), Integer.valueOf(iA));
                if (!zC ? iA == 1 : iA == 0 || iA == 1) {
                    lw.c("PpsCoreService", "method %s not allowed to access", str);
                    bk.a(dVar, str, -1, "cmd not allowed to access in region " + faVar.a());
                    return;
                }
                lw.b("PpsCoreService", "call method: " + str);
                StringBuilder sb2 = new StringBuilder("callerPkg: ");
                String str2 = this.f12622e;
                sb2.append(str2);
                lw.b("PpsCoreService", sb2.toString());
                boolean zA = lw.a();
                String str3 = this.f12620c;
                if (zA) {
                    lw.a("PpsCoreService", "param: %s", dp.a(str3));
                }
                try {
                    JSONObject jSONObject = new JSONObject(str3);
                    faVar.a(context, str2, jSONObject.optString("sdk_version"), jSONObject.optString("content"), dVar);
                } catch (Throwable th2) {
                    lw.c("PpsCoreService", "call method %s, ex: %s", str, th2.getClass().getSimpleName());
                    bk.a(dVar, str, -1, th2.getClass().getSimpleName() + ":" + th2.getMessage());
                    lw.a(3, th2);
                }
            }
        }

        @Override // com.huawei.android.hms.ppskit.e
        public final void a() {
            r.d(new RunnableC0095a());
        }

        @Override // com.huawei.android.hms.ppskit.e
        public final void d0(String str, String str2, d dVar) {
            String strF = dh.f(this.f12616b);
            fa faVarA = bi.a().a(str);
            r.a(new b(this.f12616b, faVarA, str, str2, dVar, strF), faVarA != null ? faVarA.b() : 11, false);
        }
    }

    public static class b implements Runnable {
        @Override // java.lang.Runnable
        public final void run() {
            im.a();
        }
    }

    @Override // android.app.Service
    public final IBinder onBind(Intent intent) {
        try {
            if (this.f12615a == null) {
                a aVar = new a();
                aVar.attachInterface(aVar, "com.huawei.android.hms.ppskit.IPPSServiceApi");
                aVar.f12616b = getApplicationContext();
                this.f12615a = aVar;
            }
            return this.f12615a;
        } catch (Throwable th2) {
            q.e("onBind: ", "PpsCoreService", th2);
            return null;
        }
    }

    @Override // android.app.Service
    public final void onCreate() {
        super.onCreate();
        try {
            i.a(this);
            bt.a(this, 3);
            lw.b("PpsCoreService", "service onCreate");
            g.a(this);
            ServerConfig.init(this);
            r.d(new com.huawei.android.hms.ppskit.a(this));
        } catch (Throwable th2) {
            q.e("onCreate: ", "PpsCoreService", th2);
        }
    }

    @Override // android.app.Service
    public final void onDestroy() {
        super.onDestroy();
        try {
            lw.b("PpsCoreService", "service onDestroy");
            lw.b("PpsCoreService", "freeUnnecessaryMemory");
            r.d(new b());
            bi.a().b();
            br.c();
            eh.c();
            eg.c();
            ef.c();
            br.c();
        } catch (Throwable th2) {
            q.e("onDestroy: ", "PpsCoreService", th2);
        }
    }

    @Override // android.app.Service
    public final int onStartCommand(Intent intent, int i10, int i11) {
        if (ay.b(this)) {
            return super.onStartCommand(intent, i10, i11);
        }
        return 2;
    }

    @Override // android.app.Service
    public final boolean onUnbind(Intent intent) {
        try {
            lw.b("PpsCoreService", "service onUnbind");
        } catch (Throwable th2) {
            q.e("onUnbind: ", "PpsCoreService", th2);
        }
        return super.onUnbind(intent);
    }
}
