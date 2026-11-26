package ob;

import android.content.Context;
import com.google.android.gms.ads.AdRequest;
import d7.j;

/* JADX INFO: loaded from: classes3.dex */
public abstract class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f29796a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Context f29797b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final kb.c f29798c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final com.unity3d.scar.adapter.common.d f29799d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Object f29800e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public Object f29801f;

    public /* synthetic */ a(Context context, kb.c cVar, Object obj, com.unity3d.scar.adapter.common.d dVar, int i10) {
        this.f29796a = i10;
        this.f29797b = context;
        this.f29798c = cVar;
        this.f29800e = obj;
        this.f29799d = dVar;
    }

    public final void a(kb.b bVar) {
        switch (this.f29796a) {
            case 0:
                AdRequest adRequestB = ((nb.a) this.f29800e).b(this.f29798c.f26435d);
                if (bVar != null) {
                    ((j) this.f29801f).getClass();
                }
                b(adRequestB);
                break;
            default:
                AdRequest adRequestB2 = ((rb.a) this.f29800e).b(this.f29798c.f26435d);
                if (bVar != null) {
                    ((ah.a) this.f29801f).getClass();
                }
                b(adRequestB2);
                break;
        }
    }

    public abstract void b(AdRequest adRequest);
}
