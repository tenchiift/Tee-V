package com.google.android.gms.common.api.internal;

import com.google.android.gms.common.ConnectionResult;
import com.google.android.gms.common.api.Scope;
import java.util.Set;

/* JADX INFO: loaded from: classes.dex */
public final class d0 implements t7.a.c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final r7.a.e f10702a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final a<?> f10703b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public com.google.android.gms.common.internal.b f10704c = null;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public Set<Scope> f10705d = null;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f10706e = false;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final /* synthetic */ e f10707f;

    public d0(e eVar, r7.a.e eVar2, a<?> aVar) {
        this.f10707f = eVar;
        this.f10702a = eVar2;
        this.f10703b = aVar;
    }

    @Override // t7.a.c
    public final void a(ConnectionResult connectionResult) {
        this.f10707f.f10724m.post(new c0(this, connectionResult));
    }

    public final void b(ConnectionResult connectionResult) {
        a0 a0Var = (a0) this.f10707f.j.get(this.f10703b);
        if (a0Var != null) {
            t7.g.a(a0Var.f10691m.f10724m);
            r7.a.e eVar = a0Var.f10681b;
            String name = eVar.getClass().getName();
            String strValueOf = String.valueOf(connectionResult);
            eVar.a(androidx.transition.j.g(new StringBuilder(name.length() + 25 + strValueOf.length()), "onSignInFailed for ", name, " with ", strValueOf));
            a0Var.n(connectionResult, null);
        }
    }
}
