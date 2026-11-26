package com.huawei.openalliance.ad.ppskit.download.app;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.text.TextUtils;
import com.huawei.hms.framework.common.hianalytics.WiseOpenHianalyticsData;
import com.huawei.openalliance.ad.ppskit.ao;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.ve;
import j$.util.concurrent.ConcurrentHashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public class m {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f15384a = "GPDownloadManager";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final int f15385b = 900000;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final byte[] f15386c = new byte[0];

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final byte[] f15387d = new byte[0];

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static m f15388e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private Context f15389f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private Map<String, AppDownloadTask> f15390g = new ConcurrentHashMap();

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private BroadcastReceiver f15391h = new BroadcastReceiver() { // from class: com.huawei.openalliance.ad.ppskit.download.app.m.1
        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            if (intent == null) {
                return;
            }
            String dataString = intent.getDataString();
            if (TextUtils.isEmpty(dataString)) {
                lw.c(m.f15384a, "itRer dataString is empty");
                return;
            }
            String strSubstring = dataString.substring(8);
            try {
                if ("android.intent.action.PACKAGE_ADDED".equals(intent.getAction())) {
                    m.this.a(strSubstring);
                }
            } catch (Throwable th2) {
                lw.c(m.f15384a, "itRer: %s", th2.getClass().getSimpleName());
            }
        }
    };

    private m(Context context) {
        this.f15389f = context.getApplicationContext();
        IntentFilter intentFilter = new IntentFilter("android.intent.action.PACKAGE_ADDED");
        intentFilter.addDataScheme(WiseOpenHianalyticsData.UNION_PACKAGE);
        this.f15389f.registerReceiver(this.f15391h, intentFilter);
    }

    public static m a(Context context) {
        m mVar;
        synchronized (f15386c) {
            try {
                if (f15388e == null) {
                    f15388e = new m(context);
                }
                mVar = f15388e;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return mVar;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(String str) {
        ContentRecord contentRecordA;
        lw.b(f15384a, "dealWithAdd");
        synchronized (f15387d) {
            try {
                if (this.f15390g.containsKey(str)) {
                    AppDownloadTask appDownloadTask = this.f15390g.get(str);
                    this.f15390g.remove(str);
                    lw.b(f15384a, "task size after remove: %s", Integer.valueOf(this.f15390g.size()));
                    ve veVarR = appDownloadTask.R();
                    if (veVarR != null && (contentRecordA = veVarR.a()) != null && contentRecordA.P() != null) {
                        veVarR.a(Integer.valueOf(appDownloadTask.S()), appDownloadTask.V(), appDownloadTask.O(), contentRecordA.P().m(), appDownloadTask.Y());
                        new ao(this.f15389f).a(contentRecordA, contentRecordA.P().m());
                    }
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public void a(String str, AppDownloadTask appDownloadTask) {
        synchronized (f15387d) {
            try {
                lw.a(f15384a, "task size before: %s", Integer.valueOf(this.f15390g.size()));
                for (Map.Entry entry : new ConcurrentHashMap(this.f15390g).entrySet()) {
                    lw.a(f15384a, "entry key: %s time: %s", entry.getKey(), Long.valueOf(((AppDownloadTask) entry.getValue()).ak()));
                    if (System.currentTimeMillis() - ((AppDownloadTask) entry.getValue()).ak() > 900000) {
                        this.f15390g.remove(entry.getKey());
                    }
                }
                this.f15390g.put(str, appDownloadTask);
                lw.b(f15384a, "task size after: %s, packageName: %s time: %s", Integer.valueOf(this.f15390g.size()), str, this.f15390g.get(str) != null ? Long.valueOf(this.f15390g.get(str).ak()) : null);
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }
}
