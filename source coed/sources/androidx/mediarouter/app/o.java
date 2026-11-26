package androidx.mediarouter.app;

import android.util.Log;
import android.view.View;
import androidx.mediarouter.media.w;
import java.util.Collections;

/* JADX INFO: loaded from: classes.dex */
public final class o implements View.OnClickListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ n.h.c f3341a;

    public o(n.h.c cVar) {
        this.f3341a = cVar;
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        androidx.mediarouter.media.p.b.C0031b c0031b;
        n.h.c cVar = this.f3341a;
        w wVar = n.this.f3270f;
        w.g gVar = cVar.f3321g;
        wVar.getClass();
        w.b();
        w.d dVar = w.f3556d;
        if (!(dVar.f3579r instanceof androidx.mediarouter.media.p.b)) {
            throw new IllegalStateException("There is no currently selected dynamic group route.");
        }
        w.g.a aVarA = dVar.f3578q.a(gVar);
        if (aVarA == null || (c0031b = aVarA.f3630a) == null || !c0031b.f3461e) {
            Log.w("MediaRouter", "Ignoring attempt to transfer to a non-transferable route.");
        } else {
            ((androidx.mediarouter.media.p.b) dVar.f3579r).p(Collections.singletonList(gVar.f3611b));
        }
        cVar.f3317c.setVisibility(4);
        cVar.f3318d.setVisibility(0);
    }
}
