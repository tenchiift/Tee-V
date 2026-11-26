package com.huawei.openalliance.ad.download.app;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.text.TextUtils;
import com.huawei.hms.ads.ex;
import com.huawei.openalliance.ad.ipc.CallResult;
import com.huawei.openalliance.ad.ipc.RemoteCallResultCallback;
import com.huawei.openalliance.ad.utils.SafeIntent;
import com.huawei.openalliance.ad.utils.ax;
import j$.util.concurrent.ConcurrentHashMap;
import java.util.Map;
import java.util.WeakHashMap;

/* JADX INFO: loaded from: classes3.dex */
public class b {
    private static final String B = "reserveappstatus";
    private static final String C = "com.huawei.hms.pps.action.APP_RESERVE_STATUS_CHANGED";
    private static final String Code = "AgReserveDownloadManager";
    private static final String D = "com.huawei.appmarket.RECV_THIRD_COMMON_MSG";
    private static final int F = 2;
    private static final String I = "com.huawei.appgallery.reserveappstatus";
    private static b L = null;
    private static final String S = "callerpackage";
    private static final byte[] V = new byte[0];
    private static final String Z = "reserveapp";

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private a f13385a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private c f13386b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private com.huawei.openalliance.ad.download.f f13387c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private Context f13388d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private Map<String, WeakHashMap<com.huawei.openalliance.ad.download.g, Object>> f13389e = new ConcurrentHashMap();

    public class a extends BroadcastReceiver {
        private a() {
        }

        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            ex.V(b.Code, "reserve broadcast.");
            try {
                SafeIntent safeIntent = new SafeIntent(intent);
                String action = safeIntent.getAction();
                if (b.I.equals(action)) {
                    b.this.Code(safeIntent);
                } else {
                    ex.I(b.Code, "inValid para %s.", action);
                }
            } catch (IllegalStateException e10) {
                ex.I(b.Code, "reserve onReceive IllegalStateException: %s", e10.getClass().getSimpleName());
            } catch (Exception e11) {
                ex.I(b.Code, "reserve onReceive Exception: %s", e11.getClass().getSimpleName());
            }
        }
    }

    /* JADX INFO: renamed from: com.huawei.openalliance.ad.download.app.b$b, reason: collision with other inner class name */
    public static class C0139b implements RemoteCallResultCallback<String> {
        private C0139b() {
        }

        @Override // com.huawei.openalliance.ad.ipc.RemoteCallResultCallback
        public void onRemoteCallResult(String str, CallResult<String> callResult) {
            ex.V(b.Code, "reserve app %s.", Integer.valueOf(callResult.getCode()));
        }
    }

    public class c extends BroadcastReceiver {
        private c() {
        }

        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            ex.V(b.Code, "silent reserve broadcast.");
            b.this.Code(context, intent);
        }
    }

    private b(Context context) {
        String str;
        this.f13388d = context.getApplicationContext();
        try {
            Code();
        } catch (IllegalStateException unused) {
            str = "registerReceiver IllegalStateException";
            ex.I(Code, str);
        } catch (Exception unused2) {
            str = "registerReceiver Exception";
            ex.I(Code, str);
        }
    }

    public static b Code(Context context) {
        b bVar;
        synchronized (V) {
            try {
                if (L == null) {
                    L = new b(context);
                }
                bVar = L;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return bVar;
    }

    private synchronized WeakHashMap<com.huawei.openalliance.ad.download.g, Object> Code(String str) {
        return this.f13389e.get(str);
    }

    private void Code() {
        this.f13385a = new a();
        this.f13388d.registerReceiver(this.f13385a, new IntentFilter(I), "com.huawei.appmarket.RECV_THIRD_COMMON_MSG", null);
        this.f13386b = new c();
        this.f13388d.registerReceiver(this.f13386b, new IntentFilter("com.huawei.hms.pps.action.APP_RESERVE_STATUS_CHANGED"), "com.huawei.permission.app.DOWNLOAD", null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void Code(Context context, Intent intent) {
        try {
            SafeIntent safeIntent = new SafeIntent(intent);
            String action = safeIntent.getAction();
            if ("com.huawei.hms.pps.action.APP_RESERVE_STATUS_CHANGED".equals(action) && context != null) {
                String stringExtra = safeIntent.getStringExtra(S);
                String packageName = context.getPackageName();
                if (!ax.Code(stringExtra, packageName)) {
                    ex.V(Code, "caller does not match, caller %s, currentPackage %s.", stringExtra, packageName);
                    return;
                } else if (safeIntent.getIntExtra(B, -1) == 0) {
                    ex.V(Code, "silent reserve failed no need to notify");
                    return;
                } else {
                    Code(safeIntent);
                    return;
                }
            }
            ex.I(Code, "reserve onReceive inValid para %s.", action);
        } catch (IllegalStateException e10) {
            ex.I(Code, "silent reserve onReceive IllegalStateException: %s", e10.getClass().getSimpleName());
        } catch (Exception e11) {
            ex.I(Code, "silent reserve onReceive Exception: %s", e11.getClass().getSimpleName());
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void Code(Intent intent) {
        String stringExtra = intent.getStringExtra(Z);
        int intExtra = intent.getIntExtra(B, -1);
        ex.V(Code, "reserve status: %s", Integer.valueOf(intExtra));
        if (intExtra == 2) {
            intExtra = 1;
        }
        if (TextUtils.isEmpty(stringExtra)) {
            ex.V(Code, "pkg is null");
        } else {
            Code(stringExtra, intExtra);
        }
    }

    private void Code(String str, int i10) {
        WeakHashMap<com.huawei.openalliance.ad.download.g, Object> weakHashMapCode = Code(str);
        if (weakHashMapCode != null && weakHashMapCode.size() > 0) {
            for (com.huawei.openalliance.ad.download.g gVar : weakHashMapCode.keySet()) {
                if (gVar != null) {
                    gVar.Code(str, i10);
                }
            }
        }
        com.huawei.openalliance.ad.download.f fVar = this.f13387c;
        if (fVar != null) {
            fVar.Code(str, i10);
        }
    }

    public void Code(AppDownloadTask appDownloadTask) {
        com.huawei.openalliance.ad.download.app.c.Z(this.f13388d, appDownloadTask, new C0139b(), String.class);
    }

    public void Code(com.huawei.openalliance.ad.download.f fVar) {
        this.f13387c = fVar;
    }

    public synchronized void Code(String str, com.huawei.openalliance.ad.download.g gVar) {
        try {
            WeakHashMap<com.huawei.openalliance.ad.download.g, Object> weakHashMap = this.f13389e.get(str);
            if (weakHashMap == null) {
                weakHashMap = new WeakHashMap<>();
                this.f13389e.put(str, weakHashMap);
            }
            weakHashMap.put(gVar, null);
        } catch (Throwable th2) {
            throw th2;
        }
    }

    public synchronized void V(String str, com.huawei.openalliance.ad.download.g gVar) {
        WeakHashMap<com.huawei.openalliance.ad.download.g, Object> weakHashMap = this.f13389e.get(str);
        if (weakHashMap != null && weakHashMap.size() > 0) {
            weakHashMap.remove(gVar);
            if (weakHashMap.size() <= 0) {
                this.f13389e.remove(str);
            }
        }
    }
}
