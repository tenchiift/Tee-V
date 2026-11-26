package h3;

import zc.j1;

/* JADX INFO: loaded from: classes.dex */
public final class a implements n {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final androidx.lifecycle.k f23717a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final j1 f23718b;

    public a(androidx.lifecycle.k kVar, j1 j1Var) {
        this.f23717a = kVar;
        this.f23718b = j1Var;
    }

    @Override // h3.n
    public final void a() {
        this.f23717a.c(this);
    }

    @Override // androidx.lifecycle.d
    public final /* synthetic */ void b() {
    }

    @Override // androidx.lifecycle.d
    public final void c() {
        this.f23718b.a(null);
    }

    @Override // h3.n
    public final /* synthetic */ void g() {
    }

    @Override // androidx.lifecycle.d
    public final /* synthetic */ void i() {
    }

    @Override // androidx.lifecycle.d
    public final /* synthetic */ void onStart() {
    }

    @Override // h3.n
    public final void start() {
        this.f23717a.a(this);
    }
}
