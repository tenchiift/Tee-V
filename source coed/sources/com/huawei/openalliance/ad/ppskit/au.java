package com.huawei.openalliance.ad.ppskit;

import a9.b;
import android.content.Context;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.beans.metadata.AdditionalInfo;
import com.huawei.openalliance.ad.ppskit.beans.metadata.LocalChannelInfo;
import com.huawei.openalliance.ad.ppskit.beans.metadata.OaidRecord;
import com.huawei.openalliance.ad.ppskit.handlers.ConfigSpHandler;
import com.huawei.openalliance.ad.ppskit.utils.bq;
import com.huawei.openalliance.ad.ppskit.utils.de;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class au extends ao implements bb {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final String f13955d = "OaidAnalysisReport";

    public au(Context context) {
        super(context);
    }

    private void d(String str) {
        if (com.huawei.openalliance.ad.ppskit.utils.ay.b(this.f13949b)) {
            return;
        }
        try {
            String packageName = this.f13949b.getPackageName();
            am amVarC = c(packageName);
            if (amVarC == null) {
                return;
            }
            lw.b(f13955d, "onConsentConfirm");
            amVarC.a(am.f13875ad);
            amVarC.F(OaidRecord.LIMIT_OAID_OPEN_KEY.equalsIgnoreCase(str) ? "0" : "1");
            Context context = this.f13949b;
            new ti(context, ws.a(context, -1)).a(packageName, amVarC, true, true);
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("onFatConsentConfirm:", f13955d, th2);
        }
    }

    public void a(am amVar) {
        if (ha.q.g(this.f13949b)) {
            return;
        }
        try {
            amVar.G(ha.q.c(this.f13949b));
        } catch (ha.r unused) {
            lw.c(f13955d, "get oaid error");
        }
    }

    public void a(am amVar, String str) {
        if (ha.q.g(this.f13949b)) {
            return;
        }
        amVar.u(str);
    }

    public void a(String str, String str2, LocalChannelInfo localChannelInfo, Integer num) {
        String str3;
        boolean z10;
        String strB;
        if (localChannelInfo != null) {
            try {
                if (!TextUtils.isEmpty(str)) {
                    if (am.f13897l.equals(str)) {
                        str3 = null;
                        z10 = false;
                    } else {
                        str3 = str2;
                        z10 = true;
                    }
                    am amVarB = b(false, str3);
                    if (amVarB == null) {
                        return;
                    }
                    amVarB.a(str);
                    a(amVarB, localChannelInfo.g());
                    JSONObject jSONObjectC = localChannelInfo.c();
                    if (jSONObjectC == null && am.f13908x.equals(str)) {
                        jSONObjectC = new JSONObject();
                    }
                    if (jSONObjectC != null) {
                        amVarB.q(jSONObjectC.optString("slotId"));
                        amVarB.r(jSONObjectC.optString("contentId"));
                        amVarB.a(jSONObjectC.optInt("adType", -1));
                        if (!am.f13908x.equals(str)) {
                            amVarB.b(localChannelInfo.f());
                            amVarB.z(String.valueOf(localChannelInfo.d()));
                        }
                        amVarB.B(localChannelInfo.j());
                        a(amVarB);
                        if (am.f13908x.equals(str) || am.f13896k.equals(str)) {
                            a(jSONObjectC);
                        } else {
                            jSONObjectC.put(LocalChannelInfo.KEY_INSTALL_TIME, localChannelInfo.f());
                        }
                        jSONObjectC.put(LocalChannelInfo.KEY_READ_COUNT, localChannelInfo.d());
                        if (am.f13897l.equals(str)) {
                            jSONObjectC.put(com.huawei.openalliance.ad.ppskit.constant.aw.bQ, str2);
                        }
                        strB = a(jSONObjectC, num);
                    } else {
                        strB = bq.b(new AdditionalInfo(this.f13949b, str2, localChannelInfo.a()));
                    }
                    amVarB.t(de.d(strB));
                    if (am.f13908x.equals(str)) {
                        amVarB.al(com.huawei.openalliance.ad.ppskit.utils.ah.y(this.f13949b));
                    }
                    Context context = this.f13949b;
                    new ti(context, new wn(context)).a(str2, amVarB, true, z10, false);
                    return;
                }
            } catch (Throwable th2) {
                androidx.appcompat.widget.q.e("onAdResDownloadFailed:", f13955d, th2);
                return;
            }
        }
        lw.c(f13955d, "onChannelInfoRequested, param is null");
    }

    public void a(JSONObject jSONObject) {
        if (ha.q.g(this.f13949b)) {
            return;
        }
        try {
            jSONObject.put(com.huawei.openalliance.ad.ppskit.constant.cp.f14555a, com.huawei.openalliance.ad.ppskit.utils.ah.b(this.f13949b));
        } catch (JSONException unused) {
            lw.d(f13955d, "setUdid JSONException");
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.bb
    public void b(String str, String str2) {
        if (OaidRecord.LIMIT_OAID_OPEN_KEY.equalsIgnoreCase(str2) || OaidRecord.LIMIT_OAID_CLOSE_KEY.equalsIgnoreCase(str2)) {
            d(str2);
        }
        try {
            OaidRecord oaidRecordA = com.huawei.openalliance.ad.ppskit.handlers.aa.a(this.f13949b).a(str2);
            if (oaidRecordA == null) {
                oaidRecordA = new OaidRecord();
            }
            oaidRecordA.e();
            if (ConfigSpHandler.a(this.f13949b).a(oaidRecordA.d())) {
                lw.b(f13955d, "report oaid setting event");
                String packageName = this.f13949b.getPackageName();
                am amVarB = b(false, packageName);
                if (amVarB == null) {
                    return;
                }
                a(amVarB);
                amVarB.a(str);
                JSONObject jSONObject = new JSONObject();
                jSONObject.put("count", oaidRecordA.c());
                a(jSONObject);
                amVarB.t(de.d(jSONObject.toString()));
                Context context = this.f13949b;
                new ti(context, ws.a(context, -1)).a(packageName, amVarB, false, true);
                oaidRecordA.a(System.currentTimeMillis());
                oaidRecordA.b(0);
            }
            com.huawei.openalliance.ad.ppskit.handlers.aa.a(this.f13949b).a(str2, oaidRecordA);
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("onOaidSettingReport:", f13955d, th2);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.bb
    public void c(String str, boolean z10) {
        String packageName = this.f13949b.getPackageName();
        am amVarB = b(false, packageName);
        if (amVarB == null) {
            return;
        }
        amVarB.a(str);
        amVarB.b(System.currentTimeMillis());
        if (am.T.equals(str)) {
            long jW = ConfigSpHandler.a(this.f13949b).w() + 1;
            amVarB.z(String.valueOf(jW));
            ConfigSpHandler.a(this.f13949b).b(jW);
        }
        amVarB.A(z10 ? "1" : "0");
        a(amVarB);
        if (!z10) {
            amVarB.B(com.huawei.openalliance.ad.ppskit.utils.ah.b(this.f13949b));
        }
        Context context = this.f13949b;
        new ti(context, ws.a(context, -1)).a(packageName, amVarB, false, true);
    }

    @Override // com.huawei.openalliance.ad.ppskit.bb
    public void d(String str, int i10) {
        if (TextUtils.isEmpty(str)) {
            return;
        }
        try {
            OaidRecord oaidRecordA = com.huawei.openalliance.ad.ppskit.handlers.aa.a(this.f13949b).a(str);
            if (oaidRecordA == null) {
                oaidRecordA = new OaidRecord();
                oaidRecordA.a(System.currentTimeMillis());
            }
            oaidRecordA.e();
            if (ConfigSpHandler.a(this.f13949b).a(oaidRecordA.d())) {
                lw.b(f13955d, "try to report oaid event");
                LocalChannelInfo localChannelInfoB = com.huawei.openalliance.ad.ppskit.handlers.x.a(this.f13949b).b(str);
                if (localChannelInfoB == null) {
                    localChannelInfoB = new LocalChannelInfo();
                }
                localChannelInfoB.a(oaidRecordA.c());
                a(am.f13908x, str, localChannelInfoB, Integer.valueOf(i10));
                oaidRecordA.a(System.currentTimeMillis());
            }
            com.huawei.openalliance.ad.ppskit.handlers.aa.a(this.f13949b).a(str, oaidRecordA);
        } catch (Throwable th2) {
            b.f("onOaidRequest:", f13955d, th2);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.bb
    public void d(String str, boolean z10) {
        try {
            String packageName = this.f13949b.getPackageName();
            am amVarB = b(false, packageName);
            if (amVarB == null) {
                return;
            }
            amVarB.a(str);
            a(amVarB);
            Context context = this.f13949b;
            new ti(context, ws.a(context, -1)).a(packageName, amVarB, false, true);
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("onRecommdationSettingReport:", f13955d, th2);
        }
    }
}
