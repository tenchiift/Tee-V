package k7;

import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public final class v extends d0 {

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final /* synthetic */ i7.e f26393n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final /* synthetic */ d f26394o;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public v(d dVar, i7.e eVar) {
        super(dVar, false);
        this.f26394o = dVar;
        this.f26393n = eVar;
    }

    @Override // k7.d0
    public final void k() throws o7.l {
        o7.n nVar = this.f26394o.f26334c;
        o7.o oVarL = l();
        nVar.getClass();
        JSONObject jSONObject = new JSONObject();
        long jB = nVar.b();
        i7.e eVar = this.f26393n;
        long j = eVar.f24445b ? 4294967296000L : eVar.f24444a;
        try {
            jSONObject.put("requestId", jB);
            jSONObject.put("type", "SEEK");
            jSONObject.put("mediaSessionId", nVar.p());
            jSONObject.put("currentTime", j / 1000.0d);
        } catch (JSONException unused) {
        }
        nVar.c(jB, jSONObject.toString());
        nVar.f29697g = Long.valueOf(j);
        nVar.f29703n.a(jB, new o7.j(nVar, oVarL));
    }
}
