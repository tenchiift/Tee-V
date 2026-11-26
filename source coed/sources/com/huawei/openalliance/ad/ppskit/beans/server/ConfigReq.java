package com.huawei.openalliance.ad.ppskit.beans.server;

import android.os.Build;
import com.huawei.openalliance.ad.ppskit.annotations.d;
import com.huawei.openalliance.ad.ppskit.beans.base.ReqBean;
import com.huawei.openalliance.ad.ppskit.constant.aq;
import com.huawei.openalliance.ad.ppskit.utils.ah;
import java.util.Locale;

/* JADX INFO: loaded from: classes3.dex */
public abstract class ConfigReq extends ReqBean {
    private String androidApiVer;
    private String buildVer;
    private String emuiVer;
    private String magicUIVer;
    private String maker;
    private String model;

    @d(a = "ppsKitVersion")
    private String ppskitVersion = aq.f14160a;

    public ConfigReq() {
        String strG = ah.g();
        this.model = strG;
        if (strG != null) {
            this.model = strG.toUpperCase(Locale.ENGLISH);
        }
        this.emuiVer = ah.c();
        this.magicUIVer = ah.d();
        this.buildVer = ah.h();
        this.androidApiVer = String.valueOf(Build.VERSION.SDK_INT);
        this.maker = Build.MANUFACTURER.toUpperCase(Locale.ENGLISH);
    }
}
