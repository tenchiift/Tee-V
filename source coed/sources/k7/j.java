package k7;

import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public final class j extends d0 {

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final /* synthetic */ long[] f26360n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final /* synthetic */ d f26361o;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public j(d dVar, long[] jArr) {
        super(dVar, false);
        this.f26361o = dVar;
        this.f26360n = jArr;
    }

    @Override // k7.d0
    public final void k() throws o7.l {
        o7.n nVar = this.f26361o.f26334c;
        o7.o oVarL = l();
        long[] jArr = this.f26360n;
        nVar.getClass();
        JSONObject jSONObject = new JSONObject();
        long jB = nVar.b();
        try {
            jSONObject.put("requestId", jB);
            jSONObject.put("type", "EDIT_TRACKS_INFO");
            jSONObject.put("mediaSessionId", nVar.p());
            JSONArray jSONArray = new JSONArray();
            for (int i10 = 0; i10 < jArr.length; i10++) {
                jSONArray.put(i10, jArr[i10]);
            }
            jSONObject.put("activeTrackIds", jSONArray);
        } catch (JSONException unused) {
        }
        nVar.c(jB, jSONObject.toString());
        nVar.f29707r.a(jB, oVarL);
    }
}
