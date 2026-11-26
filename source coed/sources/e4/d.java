package e4;

import com.google.android.exoplayer.MediaFormat;
import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public final class d implements i4.f, i4.m {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final i4.e f22037a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public boolean f22038b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public c f22039c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public boolean f22040d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f22041e;

    public interface a extends i4.m {
        void d(i4.l lVar);

        void f(h4.a aVar);
    }

    public d(i4.e eVar) {
        this.f22037a = eVar;
    }

    /* JADX WARN: Type inference failed for: r0v0, types: [e4.c, e4.d$a] */
    @Override // i4.f
    public final void d(i4.l lVar) {
        this.f22039c.d(lVar);
    }

    @Override // i4.f
    public final void e() {
        a1.h.f(this.f22040d);
    }

    /* JADX WARN: Type inference failed for: r0v0, types: [e4.c, e4.d$a] */
    @Override // i4.f
    public final void f(h4.a aVar) {
        this.f22039c.f(aVar);
    }

    /* JADX WARN: Type inference failed for: r0v0, types: [e4.c, i4.m] */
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
    @Override // i4.m
    public final void g(long j, int i10, int i11, int i12, byte[] bArr) {
        this.f22039c.g(j, i10, i11, i12, bArr);
    }

    /* JADX WARN: Type inference failed for: r0v0, types: [e4.c, i4.m] */
    @Override // i4.m
    public final void h(MediaFormat mediaFormat) {
        this.f22039c.h(mediaFormat);
    }

    /* JADX WARN: Type inference failed for: r0v0, types: [e4.c, i4.m] */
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
    @Override // i4.m
    public final void i(int i10, b5.m mVar) {
        this.f22039c.i(i10, mVar);
    }

    /* JADX WARN: Type inference failed for: r0v0, types: [e4.c, i4.m] */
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
    @Override // i4.m
    public final int j(i4.b bVar, int i10, boolean z10) throws InterruptedException, IOException {
        return this.f22039c.j(bVar, i10, z10);
    }

    @Override // i4.f
    public final i4.m k(int i10) {
        a1.h.f(!this.f22040d || i10 == this.f22041e);
        this.f22040d = true;
        this.f22041e = i10;
        return this;
    }
}
