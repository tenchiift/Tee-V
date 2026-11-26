package x3;

import android.content.Context;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.concurrent.Executor;

/* JADX INFO: loaded from: classes.dex */
public final class j {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f36649a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final t3.e f36650b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final y3.c f36651c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final m f36652d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Executor f36653e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final z3.b f36654f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final a4.a f36655g;

    public j(Context context, t3.e eVar, y3.c cVar, m mVar, Executor executor, z3.b bVar, a4.a aVar) {
        this.f36649a = context;
        this.f36650b = eVar;
        this.f36651c = cVar;
        this.f36652d = mVar;
        this.f36653e = executor;
        this.f36654f = bVar;
        this.f36655g = aVar;
    }

    public final void a(final s3.c cVar, final int i10) {
        t3.b bVarA;
        t3.k kVar = this.f36650b.get(cVar.f32385a);
        w4.b bVar = new w4.b(this, cVar);
        z3.b bVar2 = this.f36654f;
        final Iterable iterable = (Iterable) bVar2.a(bVar);
        if (iterable.iterator().hasNext()) {
            if (kVar == null) {
                h3.k.b("Uploader");
                new StringBuilder("Unknown backend for ").append(cVar);
                bVarA = new t3.b(t3.f.a.f34104c, -1L);
            } else {
                ArrayList arrayList = new ArrayList();
                Iterator it = iterable.iterator();
                while (it.hasNext()) {
                    arrayList.add(((y3.d) it.next()).a());
                }
                bVarA = kVar.a(new t3.a(arrayList, cVar.f32386b));
            }
            final t3.b bVar3 = bVarA;
            bVar2.a(new z3.b.a(this, bVar3, iterable, cVar, i10) { // from class: x3.h

                /* JADX INFO: renamed from: a, reason: collision with root package name */
                public final j f36641a;

                /* JADX INFO: renamed from: b, reason: collision with root package name */
                public final t3.f f36642b;

                /* JADX INFO: renamed from: c, reason: collision with root package name */
                public final Iterable f36643c;

                /* JADX INFO: renamed from: d, reason: collision with root package name */
                public final s3.c f36644d;

                /* JADX INFO: renamed from: e, reason: collision with root package name */
                public final int f36645e;

                {
                    this.f36641a = this;
                    this.f36642b = bVar3;
                    this.f36643c = iterable;
                    this.f36644d = cVar;
                    this.f36645e = i10;
                }

                /* JADX WARN: Type inference fix 'apply assigned field type' failed
                java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$PrimitiveArg
                	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
                	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
                	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
                	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
                	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
                	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
                	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
                 */
                @Override // z3.b.a
                public final Object execute() {
                    j jVar = this.f36641a;
                    m mVar = jVar.f36652d;
                    y3.c cVar2 = jVar.f36651c;
                    t3.f fVar = this.f36642b;
                    t3.f.a aVarB = fVar.b();
                    t3.f.a aVar = t3.f.a.f34103b;
                    Iterable<y3.d> iterable2 = this.f36643c;
                    s3.c cVar3 = this.f36644d;
                    if (aVarB == aVar) {
                        cVar2.y(iterable2);
                        mVar.a(cVar3, this.f36645e + 1);
                        return null;
                    }
                    cVar2.f(iterable2);
                    if (fVar.b() == t3.f.a.f34102a) {
                        cVar2.t(fVar.a() + jVar.f36655g.a(), cVar3);
                    }
                    if (!cVar2.B(cVar3)) {
                        return null;
                    }
                    mVar.a(cVar3, 1);
                    return null;
                }
            });
        }
    }
}
