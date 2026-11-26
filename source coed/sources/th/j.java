package th;

import android.view.View;

/* JADX INFO: loaded from: classes4.dex */
public final class j implements View.OnLayoutChangeListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ h.a f34512a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f34513b;

    public j(h.a aVar, Object obj) {
        this.f34512a = aVar;
        this.f34513b = obj;
    }

    @Override // android.view.View.OnLayoutChangeListener
    public final void onLayoutChange(View view, int i10, int i11, int i12, int i13, int i14, int i15, int i16, int i17) {
        view.removeOnLayoutChangeListener(this);
        h.a aVar = this.f34512a;
        Object tag = aVar.itemView.getTag();
        Object obj = this.f34513b;
        if (kotlin.jvm.internal.l.a(tag, obj)) {
            aVar.f34501b.c((ng.e) obj);
        }
    }
}
