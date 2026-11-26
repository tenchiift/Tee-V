package mh;

import androidx.recyclerview.widget.RecyclerView;
import kotlin.jvm.internal.w;
import kotlin.jvm.internal.y;
import vh.m1;

/* JADX INFO: loaded from: classes4.dex */
public final class h extends RecyclerView.t {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ w f28470a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ y f28471b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ p<Object> f28472c;

    public h(w wVar, y yVar, p<Object> pVar) {
        this.f28470a = wVar;
        this.f28471b = yVar;
        this.f28472c = pVar;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.t
    public final void a(int i10) {
        w wVar = this.f28470a;
        if (i10 == 0) {
            wVar.f27027a = false;
        } else if (i10 == 1 && this.f28472c.j.y0().f21140q.f501k) {
            wVar.f27027a = true;
            this.f28471b.f27029a = 0;
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView.t
    public final void b(RecyclerView recyclerView, int i10, int i11) {
        w wVar = this.f28470a;
        if (wVar.f27027a) {
            y yVar = this.f28471b;
            int iAbs = Math.abs(i11) + Math.abs(i10) + yVar.f27029a;
            yVar.f27029a = iAbs;
            boolean z10 = m1.f35931a;
            if (iAbs > m1.m(10)) {
                wVar.f27027a = false;
                this.f28472c.j.setScrollEnabled(false);
            }
        }
    }
}
