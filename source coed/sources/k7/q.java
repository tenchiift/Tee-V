package k7;

import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public final class q extends d0 {

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final /* synthetic */ int[] f26382n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final /* synthetic */ d f26383o;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public q(d dVar, int[] iArr) {
        super(dVar, true);
        this.f26383o = dVar;
        this.f26382n = iArr;
    }

    @Override // k7.d0
    public final void k() throws o7.l {
        o7.n nVar = this.f26383o.f26334c;
        o7.o oVarL = l();
        int[] iArr = this.f26382n;
        nVar.getClass();
        JSONObject jSONObject = new JSONObject();
        long jB = nVar.b();
        try {
            jSONObject.put("requestId", jB);
            jSONObject.put("type", "QUEUE_GET_ITEMS");
            jSONObject.put("mediaSessionId", nVar.p());
            JSONArray jSONArray = new JSONArray();
            for (int i10 : iArr) {
                jSONArray.put(i10);
            }
            jSONObject.put("itemIds", jSONArray);
        } catch (JSONException unused) {
        }
        nVar.c(jB, jSONObject.toString());
        nVar.u.a(jB, oVarL);
    }
}
