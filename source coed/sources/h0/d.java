package h0;

import ag.h0;
import android.text.TextUtils;
import android.util.Log;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.utils.de;
import com.huawei.opendevice.open.BaseWebActivity;
import com.huawei.opendevice.open.WhyThisAdStatementActivity;
import ha.z;
import java.lang.reflect.Method;

/* JADX INFO: loaded from: classes.dex */
public final class d implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f23595a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f23596b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f23597c;

    public /* synthetic */ d(int i10, Object obj, Object obj2) {
        this.f23595a = i10;
        this.f23596b = obj;
        this.f23597c = obj2;
    }

    @Override // java.lang.Runnable
    public final void run() {
        int i10 = this.f23595a;
        Object obj = this.f23597c;
        Object obj2 = this.f23596b;
        switch (i10) {
            case 0:
                try {
                    Method method = e.f23601d;
                    if (method != null) {
                        method.invoke(obj2, obj, Boolean.FALSE, "AppCompat recreation");
                    } else {
                        e.f23602e.invoke(obj2, obj, Boolean.FALSE);
                    }
                    return;
                } catch (RuntimeException e10) {
                    if (e10.getClass() == RuntimeException.class && e10.getMessage() != null && e10.getMessage().startsWith("Unable to stop")) {
                        throw e10;
                    }
                    return;
                } catch (Throwable th2) {
                    Log.e("ActivityRecreator", "Exception while invoking performStopActivity", th2);
                    return;
                }
            default:
                WhyThisAdStatementActivity whyThisAdStatementActivity = (WhyThisAdStatementActivity) obj2;
                boolean zC = com.huawei.openalliance.ad.ppskit.s.a(whyThisAdStatementActivity).c();
                lw.b("PrivacyUrlUtil", "config whyThisAdStatement url, isChina: %s", Boolean.valueOf(zC));
                String strC = h0.c(whyThisAdStatementActivity, zC);
                z zVarA = h0.a(strC);
                String strD = a9.a.d(de.a(whyThisAdStatementActivity, "haid_third_ad_info"), zC ? aw.gN : aw.gO);
                String strD2 = a9.a.d(h0.h(whyThisAdStatementActivity, strC), strD);
                String strK = h0.k(whyThisAdStatementActivity, strC);
                if (TextUtils.isEmpty(strK)) {
                    lw.b("PrivacyUrlUtil", "configWhyThisAdStatementUrl grs url return null or empty, use local defalut url.");
                } else {
                    strD2 = a9.a.d(strK, strD);
                }
                h0.e(whyThisAdStatementActivity, zVarA, "20221229");
                h0.f(h0.d(strD2, zVarA), (BaseWebActivity) obj, zVarA);
                return;
        }
    }
}
