package mh;

import ag.g0;
import android.view.View;
import androidx.recyclerview.widget.RecyclerView;

/* JADX INFO: loaded from: classes4.dex */
public abstract class a implements b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f28454a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final pc.l<View, VH> f28455b;

    /* JADX WARN: Multi-variable type inference failed */
    public a(int i10, pc.l<? super View, ? extends VH> lVar) {
        this.f28454a = i10;
        this.f28455b = lVar;
    }

    /* JADX WARN: Incorrect types in method signature: (TVH;TT;)V */
    @Override // mh.b
    public final void a(RecyclerView.d0 d0Var, Object obj) {
        cc.n nVar = g0.f588c;
        System.currentTimeMillis();
        e(d0Var, obj);
    }

    @Override // mh.b
    public final int b() {
        return this.f28454a;
    }

    /* JADX WARN: Incorrect return type in method signature: (Landroid/view/View;)TVH; */
    @Override // mh.b
    public final RecyclerView.d0 c(View view) {
        return (RecyclerView.d0) this.f28455b.invoke(view);
    }

    /* JADX WARN: Incorrect types in method signature: (TVH;)V */
    @Override // mh.b
    public final void d(RecyclerView.d0 d0Var) {
        f(d0Var);
    }

    /* JADX WARN: Incorrect types in method signature: (TVH;TT;)V */
    public abstract void e(RecyclerView.d0 d0Var, Object obj);

    /* JADX WARN: Incorrect types in method signature: (TVH;)V */
    public void f(RecyclerView.d0 d0Var) {
    }
}
