package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import com.huawei.android.hms.ppskit.d;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.utils.bq;
import java.util.Map;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class cg extends bk {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f14077b = "CmdHandleUriAction";

    public cg() {
        super(ez.aH);
    }

    private boolean a(Context context, String str, String str2) throws JSONException {
        Map map;
        JSONObject jSONObject = new JSONObject(str2);
        String string = jSONObject.getString("content_id");
        int i10 = jSONObject.getInt("click_action_type");
        ContentRecord contentRecordA = r.a(context, str, string, jSONObject);
        if (contentRecordA == null) {
            if (lw.a()) {
                lw.a(f14077b, "content record is empty");
            }
            return false;
        }
        Map map2 = null;
        try {
            map = (Map) bq.b(jSONObject.getJSONObject("param_content_ext").toString(), Map.class, new Class[0]);
            try {
                String str3 = (String) map.get("custom_data_key");
                String str4 = (String) map.get("user_id_key");
                String str5 = (String) map.get("show_id_ext");
                contentRecordA.J(str3);
                contentRecordA.K(str4);
                contentRecordA.c(str5);
                if (com.huawei.openalliance.ad.ppskit.utils.ay.b(context)) {
                    contentRecordA.e(true);
                }
            } catch (Throwable unused) {
                map2 = map;
                lw.c(f14077b, "param content ext is null, or rewardVerifyConfig is null");
                map = map2;
            }
        } catch (Throwable unused2) {
        }
        xe xeVarA = com.huawei.openalliance.ad.ppskit.uriaction.p.a(context, contentRecordA, (Map<String, String>) map, Integer.valueOf(i10));
        if (xeVarA != null) {
            xeVarA.b(true);
            if (xeVarA.a()) {
                return true;
            }
        }
        return false;
    }

    @Override // com.huawei.openalliance.ad.ppskit.bk, com.huawei.openalliance.ad.ppskit.fa
    public String a(Context context, String str, String str2, String str3) {
        return String.valueOf(a(context, str, str3));
    }

    @Override // com.huawei.openalliance.ad.ppskit.bk, com.huawei.openalliance.ad.ppskit.fa
    public void a(Context context, String str, String str2, String str3, d dVar) {
        if (a(context, str, str3)) {
            b(dVar);
        } else {
            a(dVar);
        }
    }
}
