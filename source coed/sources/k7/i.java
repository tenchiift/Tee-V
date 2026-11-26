package k7;

import com.google.android.gms.cast.MediaStatus;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public final class i extends d0 {

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final /* synthetic */ d f26358n;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public i(d dVar) {
        super(dVar, false);
        this.f26358n = dVar;
    }

    @Override // k7.d0
    public final void k() throws o7.l {
        o7.n nVar = this.f26358n.f26334c;
        o7.o oVarL = l();
        nVar.getClass();
        JSONObject jSONObject = new JSONObject();
        long jB = nVar.b();
        try {
            jSONObject.put("requestId", jB);
            jSONObject.put("type", "GET_STATUS");
            MediaStatus mediaStatus = nVar.f29696f;
            if (mediaStatus != null) {
                jSONObject.put("mediaSessionId", mediaStatus.f10464b);
            }
        } catch (JSONException unused) {
        }
        nVar.c(jB, jSONObject.toString());
        nVar.f29706q.a(jB, oVarL);
    }
}
