package gb;

import android.view.View;
import androidx.recyclerview.widget.RecyclerView;
import db.d;

/* JADX INFO: loaded from: classes3.dex */
public final class a implements c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public RecyclerView.v f23461a;

    @Override // gb.c
    public final View a(d dVar) {
        RecyclerView.v vVar = this.f23461a;
        if (vVar == null) {
            throw new IllegalArgumentException("Required value was null.");
        }
        View viewD = vVar.d(dVar.f21678e);
        dVar.c();
        return viewD;
    }

    @Override // gb.c
    public final boolean b(d dVar, RecyclerView.z zVar) {
        int i10;
        return this.f23461a != null && (i10 = dVar.f21678e) >= 0 && i10 < zVar.b();
    }
}
