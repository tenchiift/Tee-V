package com.applovin.impl;

import com.applovin.impl.sdk.utils.JsonUtils;
import com.huawei.hms.framework.common.hianalytics.WiseOpenHianalyticsData;
import java.util.Map;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public abstract class r6 extends t6 {

    public class a implements r0.e {
        public a() {
        }

        @Override // com.applovin.impl.r0.e
        public void a(String str, int i10, String str2, JSONObject jSONObject) {
            r6.this.a(i10);
        }

        @Override // com.applovin.impl.r0.e
        public void a(String str, JSONObject jSONObject, int i10) {
            r6.this.b(jSONObject);
        }
    }

    public r6(String str, com.applovin.impl.sdk.l lVar) {
        super(str, lVar);
    }

    private JSONObject a(q4 q4Var) {
        JSONObject jSONObjectE = e();
        JsonUtils.putString(jSONObjectE, WiseOpenHianalyticsData.UNION_RESULT, q4Var.b());
        Map mapA = q4Var.a();
        if (mapA != null) {
            JsonUtils.putJSONObject(jSONObjectE, "params", new JSONObject(mapA));
        }
        return jSONObjectE;
    }

    public abstract void b(JSONObject jSONObject);

    @Override // com.applovin.impl.t6
    public int g() {
        return ((Integer) this.f7029a.a(z4.f9066j1)).intValue();
    }

    public abstract q4 h();

    public abstract void i();

    @Override // java.lang.Runnable
    public void run() {
        q4 q4VarH = h();
        if (q4VarH == null) {
            if (com.applovin.impl.sdk.p.a()) {
                this.f7031c.b(this.f7030b, "Pending reward not found");
            }
            i();
            return;
        }
        if (com.applovin.impl.sdk.p.a()) {
            this.f7031c.a(this.f7030b, "Reporting pending reward: " + q4VarH + "...");
        }
        a(a(q4VarH), new a());
    }
}
