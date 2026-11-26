package com.huawei.openalliance.ad.ppskit.uriaction;

import android.app.Activity;
import android.content.ActivityNotFoundException;
import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageManager;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.th;
import com.huawei.openalliance.ad.ppskit.xe;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public class i extends xe {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final String f18096a = "appId";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final String f18097b = "thirdId";

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static final String f18098f = "HwMarketAction";

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private static final String f18099g = "com.huawei.appmarket.appmarket.intent.action.AppDetail.withid";

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private static final String f18100h = "com.huawei.appmarket";

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private String f18101i;
    private String j;

    public i(Context context, ContentRecord contentRecord, Map<String, String> map) {
        super(context, contentRecord);
        if (map != null) {
            this.f18101i = map.get("appId");
            this.j = map.get("thirdId");
        }
    }

    private void e() {
        th.a(this.f20140c, this.f20141d, "intentFail", (Integer) 3, Integer.valueOf(com.huawei.openalliance.ad.ppskit.utils.n.a(this.f20140c, "com.huawei.appmarket") ? 2 : 1));
    }

    @Override // com.huawei.openalliance.ad.ppskit.xe
    public boolean a() {
        lw.b(f18098f, "handle hw app market action");
        Intent intent = new Intent(f18099g);
        intent.setPackage("com.huawei.appmarket");
        intent.putExtra("appId", this.f18101i);
        intent.putExtra("thirdId", this.j);
        if (!(this.f20140c instanceof Activity)) {
            intent.addFlags(268435456);
        }
        try {
            PackageManager packageManager = this.f20140c.getPackageManager();
            if (packageManager != null && !packageManager.queryIntentActivities(intent, 65536).isEmpty()) {
                intent.setClipData(aw.ko);
                this.f20140c.startActivity(intent);
                b("appmarket");
                if (!this.f20142e) {
                    return true;
                }
                th.a(this.f20140c, this.f20141d, "intentSuccess", (Integer) 3, (Integer) null);
                return true;
            }
        } catch (ActivityNotFoundException unused) {
            lw.d(f18098f, "fail to open market detail page");
        }
        if (this.f20142e) {
            e();
        }
        return c();
    }
}
