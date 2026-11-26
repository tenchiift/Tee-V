package com.applovin.impl.sdk;

import ah.p5;
import com.applovin.impl.j7;
import com.applovin.impl.u1;
import com.applovin.impl.z4;
import java.lang.ref.WeakReference;

/* JADX INFO: loaded from: classes.dex */
public class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final l f8252a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final WeakReference f8253b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final WeakReference f8254c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private j7 f8255d;

    private b(u1 u1Var, a.InterfaceC0075a interfaceC0075a, l lVar) {
        this.f8253b = new WeakReference(u1Var);
        this.f8254c = new WeakReference(interfaceC0075a);
        this.f8252a = lVar;
    }

    public static b a(u1 u1Var, a.InterfaceC0075a interfaceC0075a, l lVar) {
        b bVar = new b(u1Var, interfaceC0075a, lVar);
        bVar.a(u1Var.getTimeToLiveMillis());
        return bVar;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void c() {
        d();
        this.f8252a.f().a(this);
    }

    public void a() {
        j7 j7Var = this.f8255d;
        if (j7Var != null) {
            j7Var.a();
            this.f8255d = null;
        }
    }

    public void a(long j) {
        a();
        if (((Boolean) this.f8252a.a(z4.f9031f1)).booleanValue() || !this.f8252a.o0().isApplicationPaused()) {
            this.f8255d = j7.a(j, this.f8252a, new p5(this, 6));
        }
    }

    public u1 b() {
        return (u1) this.f8253b.get();
    }

    public void d() {
        a();
        u1 u1VarB = b();
        if (u1VarB == null) {
            return;
        }
        u1VarB.setExpired();
        a.InterfaceC0075a interfaceC0075a = (a.InterfaceC0075a) this.f8254c.get();
        if (interfaceC0075a == null) {
            return;
        }
        interfaceC0075a.onAdExpired(u1VarB);
    }
}
