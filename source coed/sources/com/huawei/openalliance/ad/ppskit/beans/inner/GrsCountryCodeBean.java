package com.huawei.openalliance.ad.ppskit.beans.inner;

import android.content.Context;
import com.huawei.hms.framework.network.grs.GrsApp;
import com.huawei.openalliance.ad.ppskit.jc;
import com.huawei.openalliance.ad.ppskit.lw;

/* JADX INFO: loaded from: classes3.dex */
public class GrsCountryCodeBean {
    private static final String TAG = "GrsCountryCodeBean";
    private static final String UNKNOWN = "UNKNOWN";
    private String countryCode = "UNKNOWN";

    public String a(Context context) {
        try {
            String issueCountryCode = GrsApp.getInstance().getIssueCountryCode(context);
            this.countryCode = issueCountryCode;
            return issueCountryCode;
        } catch (Throwable th2) {
            lw.c(TAG, "getIssueCountryCode via grs sdk: %s", th2.getClass().getSimpleName());
            throw new jc();
        }
    }
}
