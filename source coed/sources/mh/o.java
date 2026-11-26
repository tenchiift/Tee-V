package mh;

import android.view.View;
import androidx.recyclerview.widget.RecyclerView;

/* JADX INFO: loaded from: classes4.dex */
public final class o implements RecyclerView.q {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ p<Object> f28479a;

    public o(p<Object> pVar) {
        this.f28479a = pVar;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.q
    public final void a(View view) {
        view.setAlpha(1.0f);
        view.setScaleX(1.0f);
        view.setScaleY(1.0f);
        view.setTranslationZ(0.0f);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.q
    public final void b(View view) {
        p<Object> pVar = this.f28479a;
        if (pVar.f28497s) {
            pVar.f28489k.getClass();
            RecyclerView.d0 d0VarO = RecyclerView.O(view);
            if ((d0VarO != null ? d0VarO.getAbsoluteAdapterPosition() : -1) != pVar.j.getSelectedPosition()) {
                view.setAlpha(pVar.f28498t);
            }
        }
    }
}
