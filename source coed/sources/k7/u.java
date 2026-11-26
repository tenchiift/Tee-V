package k7;

import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public final class u extends d0 {

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final /* synthetic */ d f26390n;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public u(d dVar) {
        super(dVar, false);
        this.f26390n = dVar;
    }

    @Override // k7.d0
    public final void k() throws o7.l {
        o7.n nVar = this.f26390n.f26334c;
        o7.o oVarL = l();
        nVar.getClass();
        JSONObject jSONObject = new JSONObject();
        long jB = nVar.b();
        try {
            jSONObject.put("requestId", jB);
            jSONObject.put("type", "PLAY");
            jSONObject.put("mediaSessionId", nVar.p());
        } catch (JSONException unused) {
        }
        nVar.c(jB, jSONObject.toString());
        nVar.f29701l.a(jB, oVarL);
    }
}
