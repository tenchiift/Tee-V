package m7;

import android.view.View;
import androidx.annotation.RecentlyNonNull;
import androidx.annotation.RecentlyNullable;
import com.google.android.gms.cast.framework.media.widget.ExpandedControllerActivity;
import com.google.android.gms.internal.cast.c2;
import com.google.android.gms.internal.cast.c3;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class b implements k7.d.b, j7.h {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final o7.b f28251h = new o7.b("UIMediaController");

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final ExpandedControllerActivity f28252a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final j7.g f28253b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final HashMap f28254c = new HashMap();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final HashSet f28255d = new HashSet();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final bg.g f28256e = new bg.g();

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public k7.d.b f28257f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public k7.d f28258g;

    public b(@RecentlyNonNull ExpandedControllerActivity expandedControllerActivity) {
        this.f28252a = expandedControllerActivity;
        j7.b bVarD = j7.b.d(expandedControllerActivity);
        c3.a(c2.UI_MEDIA_CONTROLLER);
        j7.g gVarB = bVarD != null ? bVarD.b() : null;
        this.f28253b = gVarB;
        if (gVarB != null) {
            gVarB.a(this);
            r(gVarB.c());
        }
    }

    @Override // k7.d.b
    public final void a() {
        t();
        k7.d.b bVar = this.f28257f;
        if (bVar != null) {
            bVar.a();
        }
    }

    @Override // k7.d.b
    public final void b() {
        t();
        k7.d.b bVar = this.f28257f;
        if (bVar != null) {
            bVar.b();
        }
    }

    @Override // j7.h
    public final /* bridge */ /* synthetic */ void c(@RecentlyNonNull j7.f fVar) {
    }

    @Override // k7.d.b
    public final void d() {
        t();
        k7.d.b bVar = this.f28257f;
        if (bVar != null) {
            bVar.d();
        }
    }

    @Override // k7.d.b
    public final void e() {
        Iterator it = this.f28254c.values().iterator();
        while (it.hasNext()) {
            Iterator it2 = ((List) it.next()).iterator();
            while (it2.hasNext()) {
                ((a) it2.next()).c();
            }
        }
        k7.d.b bVar = this.f28257f;
        if (bVar != null) {
            bVar.e();
        }
    }

    @Override // j7.h
    public final /* bridge */ /* synthetic */ void f(@RecentlyNonNull j7.f fVar, int i10) {
    }

    @Override // j7.h
    public final void g(@RecentlyNonNull j7.f fVar, int i10) {
        q();
    }

    @Override // j7.h
    public final void h(@RecentlyNonNull j7.f fVar, @RecentlyNonNull String str) {
        r((j7.c) fVar);
    }

    @Override // j7.h
    public final void i(@RecentlyNonNull j7.f fVar, int i10) {
        q();
    }

    @Override // j7.h
    public final void j(@RecentlyNonNull j7.f fVar, boolean z10) {
        r((j7.c) fVar);
    }

    @Override // j7.h
    public final /* bridge */ /* synthetic */ void k(@RecentlyNonNull j7.f fVar) {
    }

    @Override // k7.d.b
    public final void l() {
        t();
        k7.d.b bVar = this.f28257f;
        if (bVar != null) {
            bVar.l();
        }
    }

    @Override // j7.h
    public final void m(@RecentlyNonNull j7.f fVar, int i10) {
        q();
    }

    @Override // k7.d.b
    public final void n() {
        t();
        k7.d.b bVar = this.f28257f;
        if (bVar != null) {
            bVar.n();
        }
    }

    @Override // j7.h
    public final /* bridge */ /* synthetic */ void o(@RecentlyNonNull j7.f fVar, @RecentlyNonNull String str) {
    }

    @RecentlyNullable
    public final k7.d p() {
        t7.g.b("Must be called from the main thread.");
        return this.f28258g;
    }

    public final void q() {
        t7.g.b("Must be called from the main thread.");
        if (this.f28258g != null) {
            this.f28256e.f4694a = null;
            Iterator it = this.f28254c.values().iterator();
            while (it.hasNext()) {
                Iterator it2 = ((List) it.next()).iterator();
                while (it2.hasNext()) {
                    ((a) it2.next()).e();
                }
            }
            t7.g.f(this.f28258g);
            k7.d dVar = this.f28258g;
            dVar.getClass();
            t7.g.b("Must be called from the main thread.");
            dVar.f26338g.remove(this);
            this.f28258g = null;
        }
    }

    public final void r(j7.f fVar) {
        t7.g.b("Must be called from the main thread.");
        if (this.f28258g == null && fVar != null && fVar.c()) {
            j7.c cVar = (j7.c) fVar;
            k7.d dVarI = cVar.i();
            this.f28258g = dVarI;
            if (dVarI != null) {
                t7.g.b("Must be called from the main thread.");
                dVarI.f26338g.add(this);
                bg.g gVar = this.f28256e;
                t7.g.f(gVar);
                gVar.f4694a = cVar.i();
                Iterator it = this.f28254c.values().iterator();
                while (it.hasNext()) {
                    Iterator it2 = ((List) it.next()).iterator();
                    while (it2.hasNext()) {
                        ((a) it2.next()).d(cVar);
                    }
                }
                t();
            }
        }
    }

    public final void s(View view, a aVar) {
        j7.g gVar = this.f28253b;
        if (gVar == null) {
            return;
        }
        HashMap map = this.f28254c;
        List arrayList = (List) map.get(view);
        if (arrayList == null) {
            arrayList = new ArrayList();
            map.put(view, arrayList);
        }
        arrayList.add(aVar);
        t7.g.b("Must be called from the main thread.");
        if (this.f28258g != null) {
            j7.c cVarC = gVar.c();
            t7.g.f(cVarC);
            aVar.d(cVarC);
            t();
        }
    }

    public final void t() {
        Iterator it = this.f28254c.values().iterator();
        while (it.hasNext()) {
            Iterator it2 = ((List) it.next()).iterator();
            while (it2.hasNext()) {
                ((a) it2.next()).b();
            }
        }
    }
}
