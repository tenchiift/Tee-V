package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.text.TextUtils;
import android.util.Log;
import com.huawei.hms.hquic.HQUICManager;
import com.huawei.hms.network.NetworkKit;
import com.huawei.hms.network.ShareNetworkKit;
import com.huawei.openalliance.ad.ppskit.handlers.ConfigSpHandler;
import com.huawei.openalliance.ad.ppskit.net.http.d;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes3.dex */
public class og {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final int f17206a = 1;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final int f17207b = 2;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String f17208c = "QuicNetworkKit";

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private static og f17209i;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private static final byte[] f17210k = new byte[0];

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private Context f17211d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private volatile boolean f17212e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private volatile boolean f17213f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private volatile boolean f17214g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private final byte[] f17215h = new byte[0];
    private kl j;

    public static class a implements HQUICManager.HQUICInitCallback {
        private a() {
        }

        public void onFail(Exception exc) {
            Log.i(og.f17208c, "HQUICManager.asyncInit failed.");
            lw.b(og.f17208c, "HQUICManager.asyncInit failed.");
        }

        public void onSuccess() {
            Log.i(og.f17208c, "HQUICManager.asyncInit success");
            lw.b(og.f17208c, "HQUICManager.asyncInit success");
        }
    }

    private og(Context context) {
        this.f17211d = context.getApplicationContext();
        this.j = com.huawei.openalliance.ad.ppskit.handlers.af.a(context);
    }

    public static og a(Context context) {
        og ogVar;
        synchronized (f17210k) {
            try {
                if (f17209i == null) {
                    f17209i = new og(context);
                }
                ogVar = f17209i;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return ogVar;
    }

    private String a(Context context, String str) {
        if (com.huawei.openalliance.ad.ppskit.utils.ag.a(context).b()) {
            if (s.a(context).c()) {
                return "CN";
            }
            if (str.equalsIgnoreCase("CN")) {
                lw.b(f17208c, "country code not match device region, reset to UNKNOWN.");
                return "UNKNOWN";
            }
        }
        return str;
    }

    private void a(final String str, final int i10) {
        NetworkKit.init(this.f17211d, new NetworkKit.Callback() { // from class: com.huawei.openalliance.ad.ppskit.og.1
            public void onResult(boolean z10) {
                Log.i(og.f17208c, "network kit init result:" + z10);
                lw.b(og.f17208c, "network kit init result:" + z10);
                og.this.f17212e = z10;
                if (og.this.f17212e && i10 == 2) {
                    og.this.b(str);
                }
            }
        });
    }

    private String b(Context context) {
        String strA = t.a(context).a();
        com.huawei.openalliance.ad.ppskit.utils.cp.a(context).k(strA);
        return strA;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void b(String str) {
        String strB;
        if (!this.f17212e) {
            lw.b(f17208c, "configureQuicHint isNetworkKitEnable:" + this.f17212e);
            return;
        }
        ArrayList arrayList = new ArrayList();
        arrayList.add("adxServer");
        ArrayList arrayList2 = new ArrayList();
        lw.a(f17208c, "callPkg:%s", str);
        if (TextUtils.isEmpty(str) || !com.huawei.openalliance.ad.ppskit.utils.ay.c(this.f17211d, str)) {
            strB = b(this.f17211d);
        } else {
            strB = com.huawei.openalliance.ad.ppskit.handlers.af.a(this.f17211d).aC(str);
            lw.a(f17208c, "test countryCode:%s", strB);
        }
        if (!TextUtils.isEmpty(strB)) {
            String strA = a(this.f17211d, strB);
            int size = arrayList.size();
            int i10 = 0;
            while (i10 < size) {
                Object obj = arrayList.get(i10);
                i10++;
                String strA2 = ConfigSpHandler.a(this.f17211d).a((String) obj, strA);
                if (!TextUtils.isEmpty(strA2)) {
                    arrayList2.add(strA2);
                    lw.a(f17208c, "get quic url: %s", strA2);
                }
            }
        }
        if (arrayList2.size() <= 0 || this.f17214g) {
            lw.b(f17208c, "add quic url, quicUrlList is empty or hasAddQuicHint: %s", Boolean.valueOf(this.f17214g));
        } else {
            NetworkKit.getInstance().addQuicHint(true, (String[]) arrayList2.toArray(new String[arrayList2.size()]));
            this.f17214g = true;
            lw.b(f17208c, "add quic success.");
        }
        c();
    }

    private void c() {
        new com.huawei.openalliance.ad.ppskit.net.http.i(this.f17211d).a(new d.a(this.f17211d).c(2).c(this.f17213f).h());
    }

    public void a(String str) {
        synchronized (this.f17215h) {
            try {
                Log.i(f17208c, "setUp");
                try {
                    int iBy = this.j.by(str);
                    lw.b(f17208c, "networkkit configure:" + iBy);
                    if (com.huawei.openalliance.ad.ppskit.utils.cf.a() && (iBy == 1 || iBy == 2)) {
                        if (this.f17212e) {
                            if (iBy == 2) {
                                b(str);
                            } else {
                                lw.b(f17208c, "if quic open, can not close quic until app restart.");
                            }
                            lw.b(f17208c, "network kit has been init");
                        } else {
                            if (iBy == 2 && com.huawei.openalliance.ad.ppskit.utils.cf.b()) {
                                this.f17213f = true;
                                HQUICManager.asyncInit(this.f17211d.getApplicationContext(), "huawei_module_quic_pro", new a());
                            }
                            lw.b(f17208c, "init network kit");
                            if (!com.huawei.openalliance.ad.ppskit.utils.ay.b(this.f17211d)) {
                                a(str, iBy);
                            } else if (ShareNetworkKit.isInit()) {
                                this.f17212e = true;
                                c();
                            }
                        }
                        return;
                    }
                    this.f17212e = false;
                    lw.b(f17208c, "not support network kit");
                } catch (Throwable th2) {
                    lw.c(f17208c, "setUp network kit err, %s", th2.getClass().getSimpleName());
                }
            } catch (Throwable th3) {
                throw th3;
            }
        }
    }

    public boolean a() {
        return this.f17212e;
    }

    public boolean b() {
        return this.f17213f;
    }
}
