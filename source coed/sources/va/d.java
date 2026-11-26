package va;

import j$.util.DesugarCollections;
import oa.l;
import qa.g;

/* JADX INFO: loaded from: classes3.dex */
public final class d extends a {
    @Override // va.b, android.os.AsyncTask
    /* JADX INFO: renamed from: a */
    public final void onPostExecute(String str) {
        qa.c cVar = qa.c.f31611c;
        if (cVar != null) {
            for (l lVar : DesugarCollections.unmodifiableCollection(cVar.f31612a)) {
                if (this.f35366c.contains(lVar.f29794h)) {
                    sa.a aVar = lVar.f29791e;
                    if (this.f35368e >= aVar.f32638e) {
                        sa.a.EnumC0342a enumC0342a = aVar.f32637d;
                        sa.a.EnumC0342a enumC0342a2 = sa.a.EnumC0342a.f32641c;
                        if (enumC0342a != enumC0342a2) {
                            aVar.f32637d = enumC0342a2;
                            g.f31619a.a(aVar.f(), "setNativeViewHierarchy", str, aVar.f32634a);
                        }
                    }
                }
            }
        }
        super.onPostExecute(str);
    }

    @Override // android.os.AsyncTask
    public final String doInBackground(Object[] objArr) {
        return this.f35367d.toString();
    }
}
