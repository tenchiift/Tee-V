package ha;

import android.content.DialogInterface;
import com.huawei.openalliance.ad.ppskit.am;
import com.huawei.openalliance.ad.ppskit.beans.metadata.OaidRecord;
import com.huawei.openalliance.ad.ppskit.handlers.ConfigSpHandler;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.zu;
import com.huawei.opendevice.open.OAIDSettingActivity;

/* JADX INFO: loaded from: classes3.dex */
public final class g implements DialogInterface.OnClickListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ OAIDSettingActivity f23886a;

    public g(OAIDSettingActivity oAIDSettingActivity) {
        this.f23886a = oAIDSettingActivity;
    }

    @Override // android.content.DialogInterface.OnClickListener
    public final void onClick(DialogInterface dialogInterface, int i10) {
        String strC;
        String strC2;
        dialogInterface.dismiss();
        OAIDSettingActivity oAIDSettingActivity = this.f23886a;
        int i11 = OAIDSettingActivity.f20871t0;
        try {
            strC = q.c(oAIDSettingActivity);
        } catch (r unused) {
            lw.d("OAIDSettingActivity", "oldOaid handleAnonymousIDStatusChange PpsOpenDeviceException");
            strC = "";
        }
        q.a(oAIDSettingActivity, q.e(oAIDSettingActivity));
        try {
            strC2 = q.c(oAIDSettingActivity);
        } catch (r unused2) {
            lw.d("OAIDSettingActivity", "newOAID handleAnonymousIDStatusChange PpsOpenDeviceException");
            strC2 = "";
        }
        com.huawei.openalliance.ad.ppskit.utils.r.f(new i(oAIDSettingActivity, strC, strC2));
        oAIDSettingActivity.a(am.J, OaidRecord.RESET_OAID_KEY);
        if (oAIDSettingActivity.V() && 1 == ConfigSpHandler.a(oAIDSettingActivity).O()) {
            zu.a().a(oAIDSettingActivity.getApplicationContext(), strC, "");
        }
    }
}
