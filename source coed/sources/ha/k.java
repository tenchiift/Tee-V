package ha;

import com.huawei.openalliance.ad.ppskit.beans.client.ApiStatisticsReq;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import com.huawei.openalliance.ad.ppskit.constant.cs;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.td;
import com.huawei.openalliance.ad.ppskit.utils.bq;
import com.huawei.opendevice.open.OaidDataProvider;

/* JADX INFO: loaded from: classes3.dex */
public final class k implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ OaidDataProvider f23895a;

    public k(OaidDataProvider oaidDataProvider) {
        this.f23895a = oaidDataProvider;
    }

    @Override // java.lang.Runnable
    public final void run() {
        OaidDataProvider oaidDataProvider = this.f23895a;
        try {
            ApiStatisticsReq apiStatisticsReq = new ApiStatisticsReq();
            apiStatisticsReq.b(cs.f14563c);
            apiStatisticsReq.a(aw.em);
            apiStatisticsReq.a(System.currentTimeMillis());
            apiStatisticsReq.e(q.c(oaidDataProvider.f20896b));
            td tdVar = new td(oaidDataProvider.f20896b);
            tdVar.a(4, bq.b(apiStatisticsReq));
            tdVar.b();
        } catch (RuntimeException unused) {
            lw.c("OaidDataProvider", "reportClickHmsNext RuntimeException");
        } catch (Exception unused2) {
            lw.d("OaidDataProvider", "reportClickHmsNext meets exception");
        }
    }
}
