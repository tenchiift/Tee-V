package k7;

import android.util.Log;
import java.util.Locale;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public final class h extends d0 {

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final /* synthetic */ d f26352n;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public h(d dVar) {
        super(dVar, false);
        this.f26352n = dVar;
    }

    @Override // k7.d0
    public final void k() throws o7.l {
        o7.n nVar = this.f26352n.f26334c;
        o7.o oVarL = l();
        nVar.getClass();
        JSONObject jSONObject = new JSONObject();
        long jB = nVar.b();
        try {
            jSONObject.put("requestId", jB);
            jSONObject.put("type", "SKIP_AD");
            jSONObject.put("mediaSessionId", nVar.p());
        } catch (JSONException e10) {
            o7.b bVar = nVar.f29723a;
            Locale locale = Locale.ROOT;
            Log.w(bVar.f29671a, bVar.d(androidx.appcompat.widget.y.e("Error creating SkipAd message: ", e10.getMessage()), new Object[0]));
        }
        nVar.c(jB, jSONObject.toString());
        nVar.f29712x.a(jB, oVarL);
    }
}
