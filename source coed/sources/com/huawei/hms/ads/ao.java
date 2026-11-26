package com.huawei.hms.ads;

import android.content.Context;
import android.text.TextUtils;
import com.huawei.openalliance.ad.activity.ComplianceActivity;
import com.huawei.openalliance.ad.inter.data.AdContentData;
import com.huawei.openalliance.ad.ipc.RemoteCallResultCallback;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class ao extends ag {
    private static final String B = "anchorViewX";
    private static final String C = "anchorViewY";
    private static final int D = -1;
    private static final String F = "anchorHeight";
    private static final String S = "anchorWidth";
    private static final String Z = "JsbStartComplianceActivity";

    public static class a implements ac {
        private Context Code;
        private RemoteCallResultCallback<String> I;
        private String V;
        private String Z;

        public a(Context context, String str, RemoteCallResultCallback<String> remoteCallResultCallback, String str2) {
            this.Code = context;
            this.V = str;
            this.I = remoteCallResultCallback;
            this.Z = str2;
        }

        @Override // com.huawei.hms.ads.ac
        public void Code(AdContentData adContentData) {
            if (adContentData == null || com.huawei.openalliance.ad.utils.ad.Code(adContentData.aK())) {
                ex.I(ao.Z, "content is null or compliance is null.");
            }
            try {
                JSONObject jSONObject = new JSONObject(this.V);
                int iOptInt = jSONObject.optInt(ao.B, -1);
                int iOptInt2 = jSONObject.optInt(ao.C, -1);
                if (-1 == iOptInt || -1 == iOptInt2) {
                    ex.I(ao.Z, "invalid anchor loc");
                }
                int iOptInt3 = jSONObject.optInt(ao.S, -1);
                int iOptInt4 = jSONObject.optInt(ao.F, -1);
                if (-1 == iOptInt3 || -1 == iOptInt4) {
                    ex.I(ao.Z, "invalid anchor size");
                }
                int[] iArr = {iOptInt, iOptInt2};
                int[] iArr2 = {iOptInt3, iOptInt4};
                if (ex.Code()) {
                    ex.Code(ao.Z, "parse param complete, anchor loc (%s, %s), anchor size (%s, %s)", Integer.valueOf(iOptInt), Integer.valueOf(iOptInt2), Integer.valueOf(iOptInt3), Integer.valueOf(iOptInt4));
                }
                ComplianceActivity.Code(new b(this.I, this.Z));
                ComplianceActivity.Code(this.Code, iArr, iArr2, adContentData, true);
            } catch (Throwable th2) {
                ex.I(ao.Z, "parse param ex: %s", th2.getClass().getSimpleName());
            }
        }
    }

    public static class b implements com.huawei.openalliance.ad.activity.b {
        private String Code;
        private RemoteCallResultCallback<String> V;

        public b(RemoteCallResultCallback<String> remoteCallResultCallback, String str) {
            this.V = remoteCallResultCallback;
            this.Code = str;
        }

        @Override // com.huawei.openalliance.ad.activity.b
        public void Code() {
            ex.V(ao.Z, "onActivityShow");
            ag.Code(this.V, this.Code, 1000, Integer.valueOf(br.j), false);
        }

        @Override // com.huawei.openalliance.ad.activity.b
        public void V() {
            ex.V(ao.Z, "onActivityFinish");
            ag.Code(this.V, this.Code, 1000, Integer.valueOf(br.f12688k), false);
            ComplianceActivity.S();
        }
    }

    public ao() {
        super(aj.f12678z);
    }

    @Override // com.huawei.hms.ads.ag, com.huawei.hms.ads.ad
    public void execute(Context context, String str, RemoteCallResultCallback<String> remoteCallResultCallback) {
        if (context == null || TextUtils.isEmpty(str)) {
            return;
        }
        try {
            Code(context, str, true, (ac) new a(context, str, remoteCallResultCallback, this.Code));
        } catch (Throwable th2) {
            ex.I(Z, "execute ex: %s", th2.getClass().getSimpleName());
        }
    }
}
