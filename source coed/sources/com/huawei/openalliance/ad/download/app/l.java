package com.huawei.openalliance.ad.download.app;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.text.TextUtils;
import com.huawei.hms.ads.ex;
import com.huawei.hms.ads.jh;
import com.huawei.hms.framework.common.hianalytics.WiseOpenHianalyticsData;
import com.huawei.openalliance.ad.inter.data.AdContentData;
import j$.util.concurrent.ConcurrentHashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public class l {
    private static l B = null;
    private static final String Code = "GPDownloadManager";
    private static final int V = 900000;
    private Context C;
    private static final byte[] I = new byte[0];
    private static final byte[] Z = new byte[0];
    private Map<String, AppDownloadTask> S = new ConcurrentHashMap();
    private BroadcastReceiver F = new BroadcastReceiver() { // from class: com.huawei.openalliance.ad.download.app.l.1
        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            if (intent == null) {
                return;
            }
            String dataString = intent.getDataString();
            if (TextUtils.isEmpty(dataString)) {
                ex.I(l.Code, "itRer dataString is empty");
                return;
            }
            String strSubstring = dataString.substring(8);
            try {
                if ("android.intent.action.PACKAGE_ADDED".equals(intent.getAction())) {
                    l.this.Code(strSubstring);
                }
            } catch (Throwable th2) {
                ex.I(l.Code, "itRer: %s", th2.getClass().getSimpleName());
            }
        }
    };

    private l(Context context) {
        this.C = context.getApplicationContext();
        IntentFilter intentFilter = new IntentFilter("android.intent.action.PACKAGE_ADDED");
        intentFilter.addDataScheme(WiseOpenHianalyticsData.UNION_PACKAGE);
        this.C.registerReceiver(this.F, intentFilter);
    }

    public static l Code(Context context) {
        l lVar;
        synchronized (I) {
            try {
                if (B == null) {
                    B = new l(context);
                }
                lVar = B;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return lVar;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void Code(String str) {
        ex.V(Code, "dealWithAdd");
        synchronized (Z) {
            try {
                if (this.S.containsKey(str)) {
                    AppDownloadTask appDownloadTask = this.S.get(str);
                    this.S.remove(str);
                    ex.V(Code, "task size after remove: %s", Integer.valueOf(this.S.size()));
                    AdContentData adContentDataF = appDownloadTask.f();
                    if (adContentDataF != null && adContentDataF.x() != null) {
                        jh.Code(this.C, adContentDataF, appDownloadTask.b(), adContentDataF.x().k());
                    }
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public void Code(String str, AppDownloadTask appDownloadTask) {
        synchronized (Z) {
            try {
                ex.Code(Code, "task size before: %s", Integer.valueOf(this.S.size()));
                for (Map.Entry entry : new ConcurrentHashMap(this.S).entrySet()) {
                    ex.Code(Code, "entry key: %s time: %s", entry.getKey(), Long.valueOf(((AppDownloadTask) entry.getValue()).o()));
                    if (System.currentTimeMillis() - ((AppDownloadTask) entry.getValue()).o() > 900000) {
                        this.S.remove(entry.getKey());
                    }
                }
                this.S.put(str, appDownloadTask);
                ex.V(Code, "task size after: %s, packageName: %s time: %s", Integer.valueOf(this.S.size()), str, this.S.get(str) != null ? Long.valueOf(this.S.get(str).o()) : null);
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }
}
