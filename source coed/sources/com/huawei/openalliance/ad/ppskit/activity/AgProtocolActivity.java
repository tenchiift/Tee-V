package com.huawei.openalliance.ad.ppskit.activity;

import android.app.PendingIntent;
import android.content.Intent;
import android.os.Bundle;
import com.huawei.openalliance.ad.ppskit.an;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.utils.r;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class AgProtocolActivity extends SafeActivity {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final int f13570a = 1001;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final int f13571b = 1002;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final int f13572c = 1003;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final int f13573d = 1004;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final int f13574e = 1005;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final String f13575f = "agd.extra.autofinish";

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final String f13576g = "agd.extra.bundle";

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final String f13577h = "agd.extra.bundle.requestcode";

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final String f13578i = "agd.extra.bundle.binder";
    public static final int j = 1;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private static final int f13579n = 100;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private static final int f13580o = 101;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private static final int f13581p = 102;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    private static final String f13582q = "resolution";

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    private static final List<String> f13583r;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    String f13584k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    int f13585l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    String f13586m;

    static {
        ArrayList arrayList = new ArrayList();
        f13583r = arrayList;
        arrayList.add("com.huawei.intelligent");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void b() {
        an.a(getApplicationContext(), this.f13585l, this.f13584k, this.f13586m, "openAgProtocolActivity");
    }

    @Override // com.huawei.openalliance.ad.ppskit.activity.SafeActivity, android.app.Activity
    public void onActivityResult(int i10, int i11, Intent intent) {
        int i12;
        String str;
        String str2;
        super.onActivityResult(i10, i11, intent);
        lw.b(f13582q, "requestCode=" + i10 + "resultCode=" + i11);
        if (100 != i10) {
            if (101 == i10) {
                str = this.f13584k;
                str2 = this.f13586m;
                i12 = 1003;
            } else if (102 == i10) {
                i12 = 1005;
                if (i11 == -1) {
                    lw.b(f13582q, "install hiapp");
                }
                str = this.f13584k;
                str2 = this.f13586m;
            }
            com.huawei.openalliance.ad.ppskit.download.local.a.a(this, i12, str, str2, (Class) null);
        } else if (1001 == i11) {
            lw.b(f13582q, "AG agree protocol");
            com.huawei.openalliance.ad.ppskit.download.local.a.a(this, 1001, this.f13584k, this.f13586m, (Class) null);
        } else {
            lw.b(f13582q, "AG disagree protocol");
            str = this.f13584k;
            str2 = this.f13586m;
            i12 = 1002;
            com.huawei.openalliance.ad.ppskit.download.local.a.a(this, i12, str, str2, (Class) null);
        }
        finish();
    }

    @Override // com.huawei.openalliance.ad.ppskit.activity.SafeActivity, android.app.Activity
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        r.d(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.activity.AgProtocolActivity.1
            @Override // java.lang.Runnable
            public void run() {
                int i10;
                Intent intent = AgProtocolActivity.this.getIntent();
                try {
                    PendingIntent pendingIntent = (PendingIntent) intent.getParcelableExtra("pendingIntent");
                    AgProtocolActivity.this.f13585l = intent.getIntExtra("pendingIntent.type", 6);
                    AgProtocolActivity.this.f13584k = intent.getStringExtra("task.pkg");
                    AgProtocolActivity.this.f13586m = intent.getStringExtra("ag_action_name");
                    AgProtocolActivity.this.b();
                    int i11 = AgProtocolActivity.this.f13585l;
                    if (i11 == 6) {
                        i10 = 101;
                    } else {
                        i10 = i11 == 8888 ? 102 : 100;
                    }
                    Intent intent2 = new Intent();
                    Bundle bundle2 = new Bundle();
                    bundle2.putInt("agd.extra.bundle.requestcode", i10);
                    intent2.putExtra("agd.extra.bundle", bundle2);
                    if (AgProtocolActivity.f13583r.contains(AgProtocolActivity.this.getPackageName())) {
                        intent2.putExtra("agd.extra.autofinish", 1);
                    }
                    lw.b(AgProtocolActivity.f13582q, "resolution type=" + AgProtocolActivity.this.f13585l);
                    AgProtocolActivity.this.startIntentSenderForResult(pendingIntent.getIntentSender(), i10, intent2, 0, 0, 0);
                } catch (Throwable th2) {
                    lw.b(AgProtocolActivity.f13582q, " startIntentSenderForResult error:e=".concat(th2.getClass().getName()));
                }
            }
        });
    }
}
