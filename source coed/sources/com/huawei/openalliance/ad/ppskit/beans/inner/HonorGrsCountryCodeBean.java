package com.huawei.openalliance.ad.ppskit.beans.inner;

import android.content.Context;
import com.hihonor.common.grs.HihonorGrsApp;
import com.huawei.openalliance.ad.ppskit.lw;
import java.security.InvalidParameterException;

/* JADX INFO: loaded from: classes3.dex */
public class HonorGrsCountryCodeBean {
    private static final String TAG = "HonorGrsCountryCodeBean";
    private static final String UNKNOWN = "UNKNOWN";
    private String countryCode = "UNKNOWN";

    public String a(Context context) {
        try {
            String issueCountryCode = HihonorGrsApp.getInstance().getIssueCountryCode(context);
            this.countryCode = issueCountryCode;
            return issueCountryCode;
        } catch (Throwable th2) {
            lw.c(TAG, "getIssueCountryCode via grs sdk: %s", th2.getClass().getSimpleName());
            throw new InvalidParameterException();
        }
    }
}
