package d7;

import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import c5.g1;
import java.util.ArrayDeque;
import java.util.Iterator;
import java.util.concurrent.CopyOnWriteArraySet;
import javax.annotation.Nonnull;

/* JADX INFO: loaded from: classes.dex */
public final class o<T> {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final d7.b f21533a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final k f21534b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final b<T> f21535c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final CopyOnWriteArraySet<c<T>> f21536d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final ArrayDeque<Runnable> f21537e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final ArrayDeque<Runnable> f21538f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public boolean f21539g;

    public interface a<T> {
        void invoke(T t10);
    }

    public interface b<T> {
        void a(T t10, i iVar);
    }

    public static final class c<T> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        @Nonnull
        public final T f21540a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public i.a f21541b = new i.a();

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public boolean f21542c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public boolean f21543d;

        public c(@Nonnull T t10) {
            this.f21540a = t10;
        }

        public final boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (obj == null || c.class != obj.getClass()) {
                return false;
            }
            return this.f21540a.equals(((c) obj).f21540a);
        }

        public final int hashCode() {
            return this.f21540a.hashCode();
        }
    }

    public o(Looper looper, d7.b bVar, b<T> bVar2) {
        this(new CopyOnWriteArraySet(), looper, bVar, bVar2);
    }

    public o(CopyOnWriteArraySet<c<T>> copyOnWriteArraySet, Looper looper, d7.b bVar, b<T> bVar2) {
        this.f21533a = bVar;
        this.f21536d = copyOnWriteArraySet;
        this.f21535c = bVar2;
        this.f21537e = new ArrayDeque<>();
        this.f21538f = new ArrayDeque<>();
        this.f21534b = bVar.b(looper, new Handler.Callback() { // from class: d7.n
            /* JADX WARN: Type inference fix 'apply assigned field type' failed
            java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$UnknownArg
            	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
            	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
            	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
            	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
            	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
            	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
            	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
             */
            @Override // android.os.Handler.Callback
            public final boolean handleMessage(Message message) {
                o oVar = this.f21532a;
                Iterator it = oVar.f21536d.iterator();
                while (it.hasNext()) {
                    o.c cVar = (o.c) it.next();
                    o.b<T> bVar3 = oVar.f21535c;
                    if (!cVar.f21543d && cVar.f21542c) {
                        i iVarB = cVar.f21541b.b();
                        cVar.f21541b = new i.a();
                        cVar.f21542c = false;
                        bVar3.a(cVar.f21540a, iVarB);
                    }
                    if (oVar.f21534b.a()) {
                        return true;
                    }
                }
                return true;
            }
        });
    }

    public final void a() {
        ArrayDeque<Runnable> arrayDeque = this.f21538f;
        if (arrayDeque.isEmpty()) {
            return;
        }
        k kVar = this.f21534b;
        if (!kVar.a()) {
            kVar.g(kVar.b(0));
        }
        ArrayDeque<Runnable> arrayDeque2 = this.f21537e;
        boolean zIsEmpty = arrayDeque2.isEmpty();
        arrayDeque2.addAll(arrayDeque);
        arrayDeque.clear();
        if (!zIsEmpty) {
            return;
        }
        while (true) {
            Runnable runnablePeekFirst = arrayDeque2.peekFirst();
            if (runnablePeekFirst == null) {
                return;
            }
            runnablePeekFirst.run();
            arrayDeque2.removeFirstOccurrence(runnablePeekFirst);
        }
    }

    public final void b(final int i10, final a<T> aVar) {
        final CopyOnWriteArraySet copyOnWriteArraySet = new CopyOnWriteArraySet(this.f21536d);
        this.f21538f.add(new Runnable() { // from class: d7.m
            @Override // java.lang.Runnable
            public final void run() {
                for (o.c cVar : copyOnWriteArraySet) {
                    if (!cVar.f21543d) {
                        int i11 = i10;
                        if (i11 != -1) {
                            cVar.f21541b.a(i11);
                        }
                        cVar.f21542c = true;
                        aVar.invoke(cVar.f21540a);
                    }
                }
            }
        });
    }

    public final void c(g1.d dVar) {
        CopyOnWriteArraySet<c<T>> copyOnWriteArraySet = this.f21536d;
        for (c<T> cVar : copyOnWriteArraySet) {
            if (cVar.f21540a.equals(dVar)) {
                cVar.f21543d = true;
                if (cVar.f21542c) {
                    this.f21535c.a(cVar.f21540a, cVar.f21541b.b());
                }
                copyOnWriteArraySet.remove(cVar);
            }
        }
    }
}
