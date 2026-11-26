package ha;

import ag.h0;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.beans.inner.CountryCodeBean;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.utils.de;
import com.huawei.opendevice.open.BaseWebActivity;
import com.huawei.opendevice.open.OAIDStatisticPrivacyActivity;

/* JADX INFO: loaded from: classes3.dex */
public final class e0 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ OAIDStatisticPrivacyActivity f23883a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ BaseWebActivity f23884b;

    public e0(OAIDStatisticPrivacyActivity oAIDStatisticPrivacyActivity, BaseWebActivity baseWebActivity) {
        this.f23883a = oAIDStatisticPrivacyActivity;
        this.f23884b = baseWebActivity;
    }

    @Override // java.lang.Runnable
    public final void run() {
        String str;
        OAIDStatisticPrivacyActivity oAIDStatisticPrivacyActivity = this.f23883a;
        boolean zC = com.huawei.openalliance.ad.ppskit.s.a(oAIDStatisticPrivacyActivity).c();
        lw.b("PrivacyUrlUtil", "config oaid statistics url, isChina: %s", Boolean.valueOf(zC));
        String strC = h0.c(oAIDStatisticPrivacyActivity, zC);
        z zVarA = h0.a(strC);
        if (zC) {
            lw.c("PrivacyUrlUtil", "should never enter here, oaid statistics not available for china rom.");
            str = "CN";
        } else {
            str = CountryCodeBean.OVERSEA;
        }
        String str2 = de.a(oAIDStatisticPrivacyActivity, "hiad_statisticsPath") + str;
        if (TextUtils.isEmpty(h0.f595b)) {
            h0.f595b = de.a(oAIDStatisticPrivacyActivity, "hiad_privacyServer_host");
        }
        String strD = a9.a.d(h0.f595b, str2);
        String strB = h0.b(oAIDStatisticPrivacyActivity, strC);
        if (TextUtils.isEmpty(strB)) {
            lw.b("PrivacyUrlUtil", "configOAIDStatisticsUrl grs url return null or empty, use local defalut url.");
        } else {
            strD = a9.a.d(strB, str2);
        }
        h0.e(oAIDStatisticPrivacyActivity, zVarA, "20221229");
        h0.f(h0.d(strD, zVarA), this.f23884b, zVarA);
    }
}
