package ha;

import com.huawei.openalliance.ad.ppskit.beans.client.ApiStatisticsReq;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import com.huawei.openalliance.ad.ppskit.constant.cs;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.utils.dn;
import com.huawei.opendevice.open.OAIDMoreSettingActivity;

/* JADX INFO: loaded from: classes3.dex */
public final class d implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ OAIDMoreSettingActivity f23877a;

    public class a implements Runnable {
        public a() {
        }

        @Override // java.lang.Runnable
        public final void run() {
            d dVar = d.this;
            try {
                dVar.f23877a.f20863h0.setText(q.c(dVar.f23877a));
            } catch (r unused) {
                lw.d("OAIDMoreSettingActivity", "update oaid PpsOpenDeviceException");
            }
        }
    }

    public d(OAIDMoreSettingActivity oAIDMoreSettingActivity) {
        this.f23877a = oAIDMoreSettingActivity;
    }

    @Override // java.lang.Runnable
    public final void run() {
        OAIDMoreSettingActivity oAIDMoreSettingActivity = this.f23877a;
        try {
            ApiStatisticsReq apiStatisticsReq = new ApiStatisticsReq();
            apiStatisticsReq.b(cs.f14561a);
            apiStatisticsReq.a(aw.em);
            apiStatisticsReq.a(System.currentTimeMillis());
            apiStatisticsReq.e(q.c(oAIDMoreSettingActivity));
            oAIDMoreSettingActivity.f20831b0.a(5, apiStatisticsReq);
            oAIDMoreSettingActivity.f20831b0.a(6, apiStatisticsReq);
            oAIDMoreSettingActivity.f20831b0.a();
            dn.a(new a());
        } catch (Throwable unused) {
            lw.d("OAIDMoreSettingActivity", "reportOpenOaidSettings meets exception");
        }
    }
}
