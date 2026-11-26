package ha;

import android.util.Pair;
import com.huawei.openalliance.ad.ppskit.beans.client.ApiStatisticsReq;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import com.huawei.openalliance.ad.ppskit.constant.cs;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.xs;
import com.huawei.opendevice.open.OAIDSettingActivity;

/* JADX INFO: loaded from: classes3.dex */
public final class j implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ OAIDSettingActivity f23894a;

    public j(OAIDSettingActivity oAIDSettingActivity) {
        this.f23894a = oAIDSettingActivity;
    }

    @Override // java.lang.Runnable
    public final void run() {
        OAIDSettingActivity oAIDSettingActivity = this.f23894a;
        try {
            ApiStatisticsReq apiStatisticsReq = new ApiStatisticsReq();
            apiStatisticsReq.b(cs.f14561a);
            apiStatisticsReq.a(aw.em);
            apiStatisticsReq.a(System.currentTimeMillis());
            Pair<String, Boolean> pairA = xs.a().a(oAIDSettingActivity, "");
            if (pairA != null) {
                apiStatisticsReq.e((String) pairA.first);
            }
            oAIDSettingActivity.f20831b0.a(5, apiStatisticsReq);
            oAIDSettingActivity.f20831b0.a();
        } catch (Throwable unused) {
            lw.d("OAIDSettingActivity", "reportOpenOaidSettings meets exception");
        }
    }
}
