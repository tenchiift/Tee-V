package j7;

import android.os.RemoteException;
import com.google.android.gms.cast.ApplicationMetadata;
import java.util.HashSet;
import java.util.Iterator;

/* JADX INFO: loaded from: classes.dex */
public final class e0 extends i7.a.c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ c f25594a;

    public /* synthetic */ e0(c cVar) {
        this.f25594a = cVar;
    }

    @Override // i7.a.c
    public final void a(int i10) {
        Iterator it = new HashSet(this.f25594a.f25584d).iterator();
        while (it.hasNext()) {
            ((i7.a.c) it.next()).a(i10);
        }
    }

    @Override // i7.a.c
    public final void b(int i10) {
        c cVar = this.f25594a;
        c.k(cVar, i10);
        s sVar = cVar.f25596a;
        if (sVar != null) {
            try {
                sVar.J0(i10);
            } catch (RemoteException unused) {
                f.f25595b.b("Unable to call %s on %s.", "notifySessionEnded", s.class.getSimpleName());
            }
        }
        Iterator it = new HashSet(cVar.f25584d).iterator();
        while (it.hasNext()) {
            ((i7.a.c) it.next()).b(i10);
        }
    }

    @Override // i7.a.c
    public final void c(ApplicationMetadata applicationMetadata) {
        Iterator it = new HashSet(this.f25594a.f25584d).iterator();
        while (it.hasNext()) {
            ((i7.a.c) it.next()).c(applicationMetadata);
        }
    }

    @Override // i7.a.c
    public final void d() {
        Iterator it = new HashSet(this.f25594a.f25584d).iterator();
        while (it.hasNext()) {
            ((i7.a.c) it.next()).d();
        }
    }

    @Override // i7.a.c
    public final void e(int i10) {
        Iterator it = new HashSet(this.f25594a.f25584d).iterator();
        while (it.hasNext()) {
            ((i7.a.c) it.next()).e(i10);
        }
    }

    @Override // i7.a.c
    public final void f() {
        Iterator it = new HashSet(this.f25594a.f25584d).iterator();
        while (it.hasNext()) {
            ((i7.a.c) it.next()).f();
        }
    }
}
