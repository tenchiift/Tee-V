package ha;

import com.huawei.openalliance.ad.ppskit.beans.client.ApiStatisticsReq;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import com.huawei.openalliance.ad.ppskit.constant.cs;
import com.huawei.opendevice.open.OAIDSettingActivity;

/* JADX INFO: loaded from: classes3.dex */
public final class i implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ String f23891a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ String f23892b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ OAIDSettingActivity f23893c;

    public i(OAIDSettingActivity oAIDSettingActivity, String str, String str2) {
        this.f23893c = oAIDSettingActivity;
        this.f23891a = str;
        this.f23892b = str2;
    }

    @Override // java.lang.Runnable
    public final void run() {
        ApiStatisticsReq apiStatisticsReq = new ApiStatisticsReq();
        apiStatisticsReq.b(cs.f14562b);
        apiStatisticsReq.a(aw.em);
        apiStatisticsReq.a(System.currentTimeMillis());
        apiStatisticsReq.d(this.f23891a);
        apiStatisticsReq.e(this.f23892b);
        OAIDSettingActivity oAIDSettingActivity = this.f23893c;
        oAIDSettingActivity.f20831b0.a(2, apiStatisticsReq);
        oAIDSettingActivity.f20831b0.a();
    }
}
