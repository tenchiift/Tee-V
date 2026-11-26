package com.huawei.hms.ads;

import android.app.Notification;
import android.app.PendingIntent;
import android.content.Context;
import android.content.Intent;
import android.content.pm.ApplicationInfo;
import android.graphics.drawable.Drawable;
import android.text.TextUtils;
import com.huawei.openalliance.ad.activity.PPSNotificationActivity;
import com.huawei.openalliance.ad.inter.data.AdContentData;

/* JADX INFO: loaded from: classes3.dex */
public class gc extends gh {
    private static final int C = 1;
    private static final String I = "AppInstalledNotification";
    private AdContentData B;
    private int S;
    private com.huawei.openalliance.ad.inter.data.AppInfo Z;

    public gc(Context context, AdContentData adContentData, String str) {
        com.huawei.openalliance.ad.inter.data.AppInfo appInfo;
        super(context);
        this.B = adContentData;
        this.Z = adContentData.x();
        if (TextUtils.isEmpty(str) || (appInfo = this.Z) == null) {
            return;
        }
        appInfo.V(str);
    }

    private PendingIntent Code(String str) {
        if (!F()) {
            return null;
        }
        Intent intent = new Intent();
        intent.setAction(str);
        intent.setPackage(this.Code.getPackageName());
        intent.putExtra("type", 1);
        intent.putExtra("appInfo", this.Z);
        intent.putExtra(ge.I, this.S);
        intent.putExtra("contentRecord", this.B);
        return PendingIntent.getBroadcast(this.Code, Code(), intent, 201326592);
    }

    private boolean D() {
        com.huawei.openalliance.ad.inter.data.AppInfo appInfo = this.Z;
        return (appInfo == null || appInfo.n() != 1 || TextUtils.isEmpty(this.Z.o())) ? false : true;
    }

    private boolean F() {
        com.huawei.openalliance.ad.inter.data.AppInfo appInfo = this.Z;
        return (appInfo == null || TextUtils.isEmpty(appInfo.Code())) ? false : true;
    }

    private PendingIntent V(String str) {
        if (!F()) {
            return null;
        }
        Intent intent = new Intent(this.Code, (Class<?>) PPSNotificationActivity.class);
        intent.setAction(str);
        intent.putExtra("type", 1);
        intent.putExtra("appInfo", this.Z);
        intent.putExtra(ge.I, this.S);
        intent.putExtra("contentRecord", this.B);
        return PendingIntent.getActivity(this.Code, Code(), intent, 201326592);
    }

    private void V(Notification.Builder builder) {
        Context context;
        ApplicationInfo applicationInfo;
        Drawable drawableLoadIcon;
        if (!F() || (context = this.Code) == null || (applicationInfo = com.huawei.openalliance.ad.utils.f.V(context, this.Z.Code()).applicationInfo) == null || (drawableLoadIcon = applicationInfo.loadIcon(this.Code.getPackageManager())) == null) {
            return;
        }
        builder.setLargeIcon(com.huawei.openalliance.ad.utils.z.Code(drawableLoadIcon));
    }

    @Override // com.huawei.hms.ads.gh
    public String B() {
        return I;
    }

    @Override // com.huawei.hms.ads.gh
    public String C() {
        com.huawei.openalliance.ad.inter.data.AppInfo appInfo = this.Z;
        return appInfo != null ? com.huawei.openalliance.ad.utils.ax.V(appInfo.o()) : "";
    }

    @Override // com.huawei.hms.ads.gh
    public int Code() {
        if (F()) {
            return this.Z.Code().hashCode();
        }
        return 1;
    }

    public void Code(int i10) {
        this.S = i10;
    }

    @Override // com.huawei.hms.ads.gh
    public void Code(Notification.Builder builder) {
        if (builder == null || !F()) {
            return;
        }
        V(builder);
        builder.setDeleteIntent(Code(gj.V));
    }

    @Override // com.huawei.hms.ads.gh
    public void I() {
        if (D()) {
            gj.Code(this.Code).Code(this.Z.Code());
            super.I();
            if (this.B == null || !com.huawei.openalliance.ad.utils.bb.d(this.Code)) {
                return;
            }
            gg.I(this.Code, this.B);
        }
    }

    @Override // com.huawei.hms.ads.gh
    public PendingIntent S() {
        return V(gj.Code);
    }

    public int V() {
        return this.S;
    }

    @Override // com.huawei.hms.ads.gh
    public String Z() {
        com.huawei.openalliance.ad.inter.data.AppInfo appInfo = this.Z;
        return appInfo != null ? appInfo.L() : "";
    }
}
