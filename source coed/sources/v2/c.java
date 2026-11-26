package v2;

/* JADX INFO: loaded from: classes.dex */
public final class c extends a {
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
    public final boolean i(V v3) {
        Object obj = v3;
        if (v3 == 0) {
            obj = a.f34964g;
        }
        if (!a.f34963f.b(this, null, obj)) {
            return false;
        }
        a.c(this);
        return true;
    }

    public final boolean j(Throwable th2) {
        if (!a.f34963f.b(this, null, new a.c(th2))) {
            return false;
        }
        a.c(this);
        return true;
    }

    /* JADX WARN: Code duplicated, block: B:23:0x0048  */
    public final boolean k(t9.a<? extends V> aVar) {
        a.c cVar;
        aVar.getClass();
        Object obj = this.f34965a;
        if (obj != null) {
            if (obj instanceof a.b) {
                aVar.cancel(((a.b) obj).f34970a);
            }
        } else if (aVar.isDone()) {
            if (a.f34963f.b(this, null, a.f(aVar))) {
                a.c(this);
                return true;
            }
        } else {
            Runnable fVar = new a.f(this, aVar);
            if (a.f34963f.b(this, null, fVar)) {
                try {
                    aVar.a(fVar, b.f34988a);
                    return true;
                } catch (Throwable th2) {
                    try {
                        cVar = new a.c(th2);
                    } catch (Throwable unused) {
                        cVar = a.c.f34972b;
                    }
                    a.f34963f.b(this, fVar, cVar);
                    return true;
                }
            }
            obj = this.f34965a;
            if (obj instanceof a.b) {
                aVar.cancel(((a.b) obj).f34970a);
            }
        }
        return false;
    }
}
