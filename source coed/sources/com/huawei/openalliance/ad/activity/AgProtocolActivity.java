package com.huawei.openalliance.ad.activity;

import android.app.PendingIntent;
import android.content.Intent;
import android.os.Bundle;
import androidx.appcompat.widget.z;
import com.huawei.appmarket.service.externalservice.activityresult.IActivityResult;
import com.huawei.hms.ads.cz;
import com.huawei.hms.ads.ex;
import com.huawei.openalliance.ad.utils.bd;
import com.huawei.openalliance.ad.utils.g;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class AgProtocolActivity extends c {
    public static final int B = 1005;
    public static final String C = "agd.extra.autofinish";
    public static final int Code = 1001;
    public static final String D = "agd.extra.bundle.binder";
    public static final String F = "agd.extra.bundle.requestcode";
    public static final int I = 1003;
    public static final int L = 1;
    public static final String S = "agd.extra.bundle";
    public static final int V = 1002;
    public static final int Z = 1004;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final int f13078d = 100;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static final int f13079e = 101;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static final int f13080f = 102;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private static final String f13081g = "resolution";

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private static final List<String> f13082h;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    String f13083a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    int f13084b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    String f13085c;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private final IActivityResult f13086i = new a(this);

    public static class a extends IActivityResult.a {
        private WeakReference<AgProtocolActivity> V;

        public a(AgProtocolActivity agProtocolActivity) {
            this.V = new WeakReference<>(agProtocolActivity);
        }

        @Override // com.huawei.appmarket.service.externalservice.activityresult.IActivityResult
        public void onActivityCancel(final int i10) {
            ex.V(AgProtocolActivity.f13081g, "onActivityCancel requestCode=" + i10);
            bd.Code(new Runnable() { // from class: com.huawei.openalliance.ad.activity.AgProtocolActivity.a.1
                @Override // java.lang.Runnable
                public void run() {
                    AgProtocolActivity agProtocolActivity = a.this.V == null ? null : (AgProtocolActivity) a.this.V.get();
                    if (agProtocolActivity != null) {
                        agProtocolActivity.onActivityResult(i10, 0, null);
                    }
                }
            });
        }
    }

    static {
        ArrayList arrayList = new ArrayList();
        f13082h = arrayList;
        arrayList.add("com.huawei.intelligent");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void V() {
        cz.Code(getApplicationContext(), this.f13084b, this.f13083a, this.f13085c, "openAgProtocolActivity");
    }

    @Override // com.huawei.openalliance.ad.activity.c, android.app.Activity
    public void onActivityResult(int i10, int i11, Intent intent) {
        String str;
        String str2;
        int i12;
        super.onActivityResult(i10, i11, intent);
        StringBuilder sbF = z.f("requestCode=", i10, "resultCode=", i11, " appPackageName=");
        sbF.append(this.f13083a);
        ex.V(f13081g, sbF.toString());
        if (100 != i10) {
            if (101 == i10) {
                ex.V(f13081g, "syncAgResolutionStatus:101");
                str = this.f13083a;
                str2 = this.f13085c;
                i12 = 1003;
            } else if (102 == i10) {
                if (i11 == -1) {
                    ex.V(f13081g, "install hiapp");
                    str = this.f13083a;
                    str2 = this.f13085c;
                    i12 = 1004;
                } else {
                    ex.V(f13081g, "install hiapp, user cancel");
                    str = this.f13083a;
                    str2 = this.f13085c;
                    i12 = 1005;
                }
            }
            com.huawei.openalliance.ad.download.app.c.Code(this, i12, str, str2, (Class) null);
        } else if (1001 == i11) {
            ex.V(f13081g, "AG agree protocol");
            com.huawei.openalliance.ad.download.app.c.Code(this, 1001, this.f13083a, this.f13085c, (Class) null);
        } else {
            ex.V(f13081g, "AG disagree protocol");
            str = this.f13083a;
            str2 = this.f13085c;
            i12 = 1002;
            com.huawei.openalliance.ad.download.app.c.Code(this, i12, str, str2, (Class) null);
        }
        finish();
    }

    @Override // com.huawei.openalliance.ad.activity.c, android.app.Activity
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        g.I(new Runnable() { // from class: com.huawei.openalliance.ad.activity.AgProtocolActivity.1
            @Override // java.lang.Runnable
            public void run() {
                int i10;
                Intent intent = AgProtocolActivity.this.getIntent();
                if (intent != null) {
                    try {
                        PendingIntent pendingIntent = (PendingIntent) intent.getParcelableExtra("pendingIntent");
                        AgProtocolActivity.this.f13084b = intent.getIntExtra("pendingIntent.type", 6);
                        AgProtocolActivity.this.f13083a = intent.getStringExtra("task.pkg");
                        AgProtocolActivity.this.f13085c = intent.getStringExtra("ag_action_name");
                        AgProtocolActivity.this.V();
                        int i11 = AgProtocolActivity.this.f13084b;
                        if (i11 == 6) {
                            i10 = 101;
                        } else {
                            i10 = i11 == 8888 ? 102 : 100;
                        }
                        Intent intent2 = new Intent();
                        Bundle bundle2 = new Bundle();
                        bundle2.putBinder("agd.extra.bundle.binder", AgProtocolActivity.this.f13086i.asBinder());
                        bundle2.putInt("agd.extra.bundle.requestcode", i10);
                        intent2.putExtra("agd.extra.bundle", bundle2);
                        if (AgProtocolActivity.f13082h.contains(AgProtocolActivity.this.getPackageName())) {
                            intent2.putExtra("agd.extra.autofinish", 1);
                        }
                        ex.V(AgProtocolActivity.f13081g, "resolution type=" + AgProtocolActivity.this.f13084b);
                        AgProtocolActivity.this.startIntentSenderForResult(pendingIntent.getIntentSender(), i10, intent2, 0, 0, 0);
                    } catch (Throwable th2) {
                        ex.V(AgProtocolActivity.f13081g, "startIntentSenderForResult error:e=".concat(th2.getClass().getName()));
                        AgProtocolActivity.this.finish();
                    }
                }
            }
        });
    }
}
