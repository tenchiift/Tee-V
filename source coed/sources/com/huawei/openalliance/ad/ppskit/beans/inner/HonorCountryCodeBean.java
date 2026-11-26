package com.huawei.openalliance.ad.ppskit.beans.inner;

import android.content.Context;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.s;
import com.huawei.openalliance.ad.ppskit.utils.ah;
import com.huawei.openalliance.ad.ppskit.utils.ar;
import java.util.Locale;

/* JADX INFO: loaded from: classes3.dex */
public class HonorCountryCodeBean extends CountryCodeBean {
    private static final String TAG = "HonorCountryCodeBean";
    private static boolean isHonorGrsAvailable = ar.d();

    public HonorCountryCodeBean(Context context) {
        super(context, false);
    }

    public HonorCountryCodeBean(Context context, boolean z10) {
        super(context, z10);
    }

    @Override // com.huawei.openalliance.ad.ppskit.beans.inner.CountryCodeBean
    public void a(Context context, boolean z10) {
        if (isHonorGrsAvailable && s.b(context) && !ah.l(context)) {
            try {
                this.countryCode = new HonorGrsCountryCodeBean().a(context);
            } catch (Throwable th2) {
                lw.c(TAG, "getIssueCountryCode via grs sdk: %s", th2.getClass().getSimpleName());
                b(context, z10);
            }
        } else {
            b(context, z10);
        }
        this.countryCode = this.countryCode.toUpperCase(Locale.ENGLISH);
    }
}
