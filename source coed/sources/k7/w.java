package k7;

import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public final class w extends d0 {

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final /* synthetic */ double f26402n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final /* synthetic */ d f26403o;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public w(d dVar, double d10) {
        super(dVar, false);
        this.f26403o = dVar;
        this.f26402n = d10;
    }

    @Override // k7.d0
    public final void k() throws o7.l {
        o7.n nVar = this.f26403o.f26334c;
        o7.o oVarL = l();
        double d10 = this.f26402n;
        if (nVar.f29696f == null) {
            throw new o7.l();
        }
        JSONObject jSONObject = new JSONObject();
        long jB = nVar.b();
        try {
            jSONObject.put("requestId", jB);
            jSONObject.put("type", "SET_PLAYBACK_RATE");
            jSONObject.put("playbackRate", d10);
            t7.g.g(nVar.f29696f, "mediaStatus should not be null");
            jSONObject.put("mediaSessionId", nVar.f29696f.f10464b);
        } catch (JSONException unused) {
        }
        nVar.c(jB, jSONObject.toString());
        nVar.f29711w.a(jB, oVarL);
    }
}
