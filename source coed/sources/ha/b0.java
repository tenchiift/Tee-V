package ha;

import ag.h0;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.utils.de;
import com.huawei.opendevice.open.BaseWebActivity;

/* JADX INFO: loaded from: classes3.dex */
public final class b0 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ BaseWebActivity f23870a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ boolean f23871b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ BaseWebActivity f23872c;

    public b0(BaseWebActivity baseWebActivity, boolean z10, BaseWebActivity baseWebActivity2) {
        this.f23870a = baseWebActivity;
        this.f23871b = z10;
        this.f23872c = baseWebActivity2;
    }

    @Override // java.lang.Runnable
    public final void run() {
        String str;
        BaseWebActivity baseWebActivity = this.f23870a;
        boolean zC = com.huawei.openalliance.ad.ppskit.s.a(baseWebActivity).c();
        Boolean boolValueOf = Boolean.valueOf(zC);
        boolean z10 = this.f23871b;
        lw.b("PrivacyUrlUtil", "config privacy statement url, isChina: %s, isInHms: %s.", boolValueOf, Boolean.valueOf(z10));
        String strC = h0.c(baseWebActivity, zC);
        z zVarA = h0.a(strC);
        String str2 = "20230720";
        if (zC && !z10) {
            zVarA.f23934a = "privacyThirdCN";
            str = "hiad_privacyThirdPath";
        } else if (zC) {
            str = "hiad_privacyPath";
        } else {
            str = "hiad_privacyOverseaPath";
            str2 = "20221229";
        }
        String str3 = de.a(baseWebActivity, str) + strC;
        if (TextUtils.isEmpty(h0.f595b)) {
            h0.f595b = de.a(baseWebActivity, "hiad_privacyServer_host");
        }
        String strD = a9.a.d(h0.f595b, str3);
        String strB = h0.b(baseWebActivity, strC);
        if (TextUtils.isEmpty(strB)) {
            lw.b("PrivacyUrlUtil", "grs url return null or empty, use local defalut url.");
        } else {
            strD = a9.a.d(strB, str3);
        }
        h0.e(baseWebActivity, zVarA, str2);
        h0.f(h0.d(strD, zVarA), this.f23872c, zVarA);
    }
}
