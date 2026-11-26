package s3;

import android.content.Context;
import i7.u;
import java.util.concurrent.Executor;
import o7.t;

/* JADX INFO: loaded from: classes.dex */
public final class d extends l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public bc.a<Executor> f32388a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public u3.c f32389b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public bc.a f32390c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public bc.a<y3.g> f32391d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public bc.a<k> f32392e;

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public Context f32393a;

        public final d a() {
            Context context = this.f32393a;
            if (context == null) {
                throw new IllegalStateException(Context.class.getCanonicalName() + " must be set");
            }
            d dVar = new d();
            dVar.f32388a = u3.a.a(g.a.f32396a);
            u3.c cVar = new u3.c(context);
            dVar.f32389b = cVar;
            dVar.f32390c = u3.a.a(new t3.j(cVar, new t(cVar)));
            com.google.android.gms.internal.cast.m mVar = new com.google.android.gms.internal.cast.m(dVar.f32389b);
            a7.b bVar = new a7.b();
            bVar.f412a = mVar;
            bc.a<y3.g> aVarA = u3.a.a(bVar);
            dVar.f32391d = aVarA;
            d7.j jVar = new d7.j();
            u3.c cVar2 = dVar.f32389b;
            u uVar = new u(cVar2, aVarA, jVar);
            bc.a<Executor> aVar = dVar.f32388a;
            bc.a aVar2 = dVar.f32390c;
            dVar.f32392e = u3.a.a(new m(new w3.c(aVar, aVar2, uVar, aVarA, aVarA), new x3.k(cVar2, aVar2, aVarA, uVar, aVar, aVarA), new qd.d(aVar, aVarA, uVar, aVarA)));
            return dVar;
        }
    }
}
