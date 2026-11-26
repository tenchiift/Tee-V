package ha;

import com.huawei.openalliance.ad.ppskit.beans.client.ApiStatisticsReq;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import com.huawei.opendevice.open.OAIDSettingActivity;

/* JADX INFO: loaded from: classes3.dex */
public final class h implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ String f23887a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ String f23888b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ String f23889c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ OAIDSettingActivity f23890d;

    public h(OAIDSettingActivity oAIDSettingActivity, String str, String str2, String str3) {
        this.f23890d = oAIDSettingActivity;
        this.f23887a = str;
        this.f23888b = str2;
        this.f23889c = str3;
    }

    @Override // java.lang.Runnable
    public final void run() {
        ApiStatisticsReq apiStatisticsReq = new ApiStatisticsReq();
        apiStatisticsReq.b(this.f23887a);
        apiStatisticsReq.a(aw.em);
        apiStatisticsReq.a(System.currentTimeMillis());
        apiStatisticsReq.d(this.f23888b);
        apiStatisticsReq.e(this.f23889c);
        OAIDSettingActivity oAIDSettingActivity = this.f23890d;
        oAIDSettingActivity.f20831b0.a(1, apiStatisticsReq);
        oAIDSettingActivity.f20831b0.a();
    }
}
