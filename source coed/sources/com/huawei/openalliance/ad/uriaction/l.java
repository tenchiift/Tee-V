package com.huawei.openalliance.ad.uriaction;

import android.content.Context;
import com.huawei.hms.ads.ck;
import com.huawei.hms.ads.cz;
import com.huawei.hms.ads.ex;
import com.huawei.openalliance.ad.inter.data.AdContentData;
import com.huawei.openalliance.ad.utils.ax;
import java.util.Map;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class l extends q {
    private static final String C = "arContentVertify";
    private static final String S = "1";
    private static final String V = "OpenArAction";
    Map<String, String> Code;

    public l(Context context, AdContentData adContentData, Map<String, String> map) {
        super(context, adContentData);
        this.Code = map;
    }

    private boolean Code(AdContentData adContentData) {
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put("content", adContentData.L());
            jSONObject.put("templateId", adContentData.aD());
            jSONObject.put("slotid", adContentData.D());
            jSONObject.put("apiVer", adContentData.aE());
            String str = (String) com.huawei.openalliance.ad.ipc.b.Code(this.I).Code("arContentVertify", jSONObject.toString(), String.class).getData();
            ex.V(V, "result:" + str);
            if (!ax.Code(str) && "1".equalsIgnoreCase(str)) {
                return true;
            }
            cz.Code(this.I, adContentData.L(), adContentData, str);
            return false;
        } catch (JSONException unused) {
            ex.I(V, "isArContentPrepared JSONException");
            return false;
        }
    }

    private boolean V(AdContentData adContentData) {
        if (!ck.Code(this.I, adContentData, this.Code)) {
            return false;
        }
        Code("arDetail");
        return true;
    }

    @Override // com.huawei.openalliance.ad.uriaction.q
    public boolean Code() {
        AdContentData adContentData = this.Z;
        if (adContentData == null) {
            ex.I(V, "contentRecord is null");
            cz.Code(this.I, "", (AdContentData) null, "contentNull");
            return V();
        }
        if (Code(adContentData)) {
            return V(this.Z);
        }
        ex.V(V, "ar content is not prepared");
        return V();
    }
}
