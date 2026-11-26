package va;

import android.text.TextUtils;
import j$.util.DesugarCollections;
import oa.l;
import org.json.JSONObject;
import qa.g;

/* JADX INFO: loaded from: classes3.dex */
public final class e extends a {
    @Override // va.b, android.os.AsyncTask
    /* JADX INFO: renamed from: a */
    public final void onPostExecute(String str) {
        qa.c cVar;
        if (!TextUtils.isEmpty(str) && (cVar = qa.c.f31611c) != null) {
            for (l lVar : DesugarCollections.unmodifiableCollection(cVar.f31612a)) {
                if (this.f35366c.contains(lVar.f29794h)) {
                    sa.a aVar = lVar.f29791e;
                    if (this.f35368e >= aVar.f32638e) {
                        aVar.f32637d = sa.a.EnumC0342a.f32640b;
                        g.f31619a.a(aVar.f(), "setNativeViewHierarchy", str, aVar.f32634a);
                    }
                }
            }
        }
        super.onPostExecute(str);
    }

    @Override // android.os.AsyncTask
    public final String doInBackground(Object[] objArr) {
        ua.c cVar = (ua.c) this.f35370b;
        JSONObject jSONObject = cVar.f34743a;
        JSONObject jSONObject2 = this.f35367d;
        if (ta.a.e(jSONObject2, jSONObject)) {
            return null;
        }
        cVar.f34743a = jSONObject2;
        return jSONObject2.toString();
    }
}
