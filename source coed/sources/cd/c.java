package cd;

import java.util.ArrayList;

/* JADX INFO: loaded from: classes3.dex */
public class c implements d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final gc.f f5628a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f5629b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final bd.a f5630c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final ic.i f5631d;

    /* JADX WARN: Multi-variable type inference failed */
    public c(pc.p<? super bd.u<? super T>, ? super gc.d<? super cc.r>, ? extends Object> pVar, gc.f fVar, int i10, bd.a aVar) {
        this.f5628a = fVar;
        this.f5629b = i10;
        this.f5630c = aVar;
        this.f5631d = (ic.i) pVar;
    }

    /* JADX WARN: Type inference failed for: r0v0, types: [ic.i, pc.p] */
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
    public Object a(bd.u<? super T> uVar, gc.d<? super cc.r> dVar) {
        Object objInvoke = this.f5631d.invoke(uVar, dVar);
        return objInvoke == hc.a.f23978a ? objInvoke : cc.r.f5602a;
    }

    public final String b() {
        ArrayList arrayList = new ArrayList(4);
        gc.g gVar = gc.g.f23466a;
        gc.f fVar = this.f5628a;
        if (fVar != gVar) {
            arrayList.add("context=" + fVar);
        }
        int i10 = this.f5629b;
        if (i10 != -3) {
            arrayList.add("capacity=" + i10);
        }
        bd.a aVar = bd.a.f4601a;
        bd.a aVar2 = this.f5630c;
        if (aVar2 != aVar) {
            arrayList.add("onBufferOverflow=" + aVar2);
        }
        StringBuilder sb2 = new StringBuilder();
        sb2.append(getClass().getSimpleName());
        sb2.append('[');
        return androidx.appcompat.widget.x.e(sb2, dc.s.h0(arrayList, ", ", null, null, null, 62), ']');
    }

    @Override // cd.d
    public Object collect(e<Object> eVar, gc.d<? super cc.r> dVar) {
        Object objD = zc.d0.d(new dd.e(eVar, this, null), dVar);
        return objD == hc.a.f23978a ? objD : cc.r.f5602a;
    }

    public final String toString() {
        return "block[" + this.f5631d + "] -> " + b();
    }
}
