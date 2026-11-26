package androidx.mediarouter.app;

import android.view.View;
import androidx.mediarouter.media.w;

/* JADX INFO: loaded from: classes.dex */
public final class m implements View.OnClickListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ w.g f3268a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ l.d.c f3269b;

    public m(l.d.c cVar, w.g gVar) {
        this.f3269b = cVar;
        this.f3268a = gVar;
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        l.d.c cVar = this.f3269b;
        l lVar = l.this;
        w.g gVar = this.f3268a;
        lVar.f3246n = gVar;
        gVar.getClass();
        w.b();
        w.f3556d.h(gVar, 3);
        cVar.f3263c.setVisibility(4);
        cVar.f3264d.setVisibility(0);
    }
}
