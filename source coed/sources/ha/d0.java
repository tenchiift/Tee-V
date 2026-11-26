package ha;

import ag.h0;
import android.graphics.Typeface;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.utils.de;
import com.huawei.opendevice.open.AboutOaidActivity;
import com.huawei.opendevice.open.BaseWebActivity;

/* JADX INFO: loaded from: classes3.dex */
public final class d0 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f23879a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f23880b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f23881c;

    public /* synthetic */ d0(int i10, Object obj, Object obj2) {
        this.f23879a = i10;
        this.f23880b = obj;
        this.f23881c = obj2;
    }

    @Override // java.lang.Runnable
    public final void run() {
        int i10 = this.f23879a;
        Object obj = this.f23881c;
        Object obj2 = this.f23880b;
        switch (i10) {
            case 0:
                AboutOaidActivity aboutOaidActivity = (AboutOaidActivity) obj2;
                boolean zC = com.huawei.openalliance.ad.ppskit.s.a(aboutOaidActivity).c();
                lw.b("PrivacyUrlUtil", "config aboutOaid url, isChina: %s", Boolean.valueOf(zC));
                String strC = h0.c(aboutOaidActivity, zC);
                z zVarA = h0.a(strC);
                String str = de.a(aboutOaidActivity, "hiad_oaidPath") + "COMMON";
                String strD = a9.a.d(h0.h(aboutOaidActivity, strC), str);
                String strK = h0.k(aboutOaidActivity, strC);
                if (TextUtils.isEmpty(strK)) {
                    lw.b("PrivacyUrlUtil", "configAboutOaidUrl grs url return null or empty, use local defalut url.");
                } else {
                    strD = a9.a.d(strK, str);
                }
                h0.e(aboutOaidActivity, zVarA, "20201031");
                h0.f(h0.i(strD, zVarA), (BaseWebActivity) obj, zVarA);
                break;
            default:
                Typeface typeface = (Typeface) obj;
                k0.h.d dVar = ((l0.f.a) obj2).f27046a;
                if (dVar != null) {
                    dVar.c(typeface);
                }
                break;
        }
    }
}
