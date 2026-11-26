package ha;

import android.widget.CompoundButton;
import com.huawei.openalliance.ad.ppskit.am;
import com.huawei.openalliance.ad.ppskit.beans.metadata.OaidRecord;
import com.huawei.openalliance.ad.ppskit.constant.cs;
import com.huawei.openalliance.ad.ppskit.handlers.ConfigSpHandler;
import com.huawei.openalliance.ad.ppskit.handlers.af;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.zu;
import com.huawei.opendevice.open.OAIDSettingActivity;

/* JADX INFO: loaded from: classes3.dex */
public final class f implements CompoundButton.OnCheckedChangeListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ OAIDSettingActivity f23885a;

    public f(OAIDSettingActivity oAIDSettingActivity) {
        this.f23885a = oAIDSettingActivity;
    }

    @Override // android.widget.CompoundButton.OnCheckedChangeListener
    public final void onCheckedChanged(CompoundButton compoundButton, boolean z10) {
        String strC;
        int i10 = OAIDSettingActivity.f20871t0;
        String strC2 = "";
        OAIDSettingActivity oAIDSettingActivity = this.f23885a;
        oAIDSettingActivity.S(z10);
        boolean z11 = oAIDSettingActivity.Z;
        String str = OaidRecord.LIMIT_OAID_CLOSE_KEY;
        String str2 = am.I;
        if (!z11) {
            lw.b("OAIDSettingActivity", "handleAnonymousIdStatusChange, isChecked: %s", Boolean.valueOf(z10));
            af.a(oAIDSettingActivity.getApplicationContext()).d(oAIDSettingActivity.getPackageName(), z10);
            if (z10) {
                str2 = am.R;
            }
            if (z10) {
                str = OaidRecord.LIMIT_OAID_OPEN_KEY;
            }
            oAIDSettingActivity.a(str2, str);
            return;
        }
        boolean zE = q.e(oAIDSettingActivity);
        lw.b("OAIDSettingActivity", "handleAnonymousIDStatusChange isLimitTracking=" + zE + ", isChecked=" + z10);
        if (zE && !z10) {
            int iQ = ConfigSpHandler.a(oAIDSettingActivity.getApplicationContext()).q();
            lw.b("OAIDSettingActivity", "getOaidMode: " + iQ);
            if (1 != iQ) {
                q.a(oAIDSettingActivity, true);
            }
        }
        try {
            strC = q.c(oAIDSettingActivity);
        } catch (r unused) {
            lw.d("OAIDSettingActivity", "getOaid PpsOpenDeviceException");
            strC = "";
        }
        if (!com.huawei.openalliance.ad.ppskit.utils.b.a(oAIDSettingActivity)) {
            q.d(oAIDSettingActivity, z10);
        }
        try {
            strC2 = q.c(oAIDSettingActivity);
        } catch (r unused2) {
            lw.d("OAIDSettingActivity", "getNewOaid PpsOpenDeviceException");
        }
        if (z10) {
            str2 = am.R;
        }
        if (z10) {
            str = OaidRecord.LIMIT_OAID_OPEN_KEY;
        }
        oAIDSettingActivity.a(str2, str);
        com.huawei.openalliance.ad.ppskit.utils.r.f(new h(oAIDSettingActivity, z10 ? cs.f14566f : cs.f14567g, strC, strC2));
        if (oAIDSettingActivity.V() && 1 == ConfigSpHandler.a(oAIDSettingActivity).O()) {
            zu.a().b(oAIDSettingActivity.getApplicationContext(), strC, z10 ? "1" : "0");
        }
    }
}
