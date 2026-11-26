package a1;

/* JADX INFO: loaded from: classes.dex */
@ic.e(c = "androidx.datastore.core.SimpleActor$offer$2", f = "SimpleActor.kt", l = {122, 122}, m = "invokeSuspend")
public final class p extends ic.i implements pc.p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public u f207a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f208b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ q<Object> f209c;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public p(q<Object> qVar, gc.d<? super p> dVar) {
        super(2, dVar);
        this.f209c = qVar;
    }

    @Override // ic.a
    public final gc.d<cc.r> create(Object obj, gc.d<?> dVar) {
        return new p(this.f209c, dVar);
    }

    @Override // pc.p
    public final Object invoke(Object obj, Object obj2) {
        return ((p) create((zc.c0) obj, (gc.d) obj2)).invokeSuspend(cc.r.f5602a);
    }

    /* JADX WARN: Code duplicated, block: B:100:0x00f7 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:101:0x00ce A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:102:0x00fa A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:103:0x00f5 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:104:0x0106 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:105:0x011c A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:16:0x005b  */
    /* JADX WARN: Code duplicated, block: B:18:0x0072  */
    /* JADX WARN: Code duplicated, block: B:21:0x007e  */
    /* JADX WARN: Code duplicated, block: B:22:0x007f A[PHI: r9
      0x007f: PHI (r9v3 bd.l) = (r9v2 bd.l), (r9v12 bd.l) binds: [B:17:0x0070, B:21:0x007e] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:24:0x008a  */
    /* JADX WARN: Code duplicated, block: B:26:0x008e  */
    /* JADX WARN: Code duplicated, block: B:28:0x0096  */
    /* JADX WARN: Code duplicated, block: B:31:0x009e  */
    /* JADX WARN: Code duplicated, block: B:34:0x00ac A[Catch: all -> 0x00b2, TryCatch #0 {all -> 0x00b2, blocks: (B:32:0x00a6, B:34:0x00ac, B:39:0x00b7, B:41:0x00bf, B:42:0x00c2, B:43:0x00c8, B:45:0x00ce, B:46:0x00db, B:48:0x00ef, B:54:0x00fc, B:56:0x0106, B:57:0x010a, B:59:0x010e, B:61:0x0116, B:63:0x011c, B:65:0x0120, B:66:0x0124, B:67:0x0128, B:68:0x012d, B:69:0x012e), top: B:92:0x00a6 }] */
    /* JADX WARN: Code duplicated, block: B:38:0x00b5  */
    /* JADX WARN: Code duplicated, block: B:39:0x00b7 A[Catch: all -> 0x00b2, TryCatch #0 {all -> 0x00b2, blocks: (B:32:0x00a6, B:34:0x00ac, B:39:0x00b7, B:41:0x00bf, B:42:0x00c2, B:43:0x00c8, B:45:0x00ce, B:46:0x00db, B:48:0x00ef, B:54:0x00fc, B:56:0x0106, B:57:0x010a, B:59:0x010e, B:61:0x0116, B:63:0x011c, B:65:0x0120, B:66:0x0124, B:67:0x0128, B:68:0x012d, B:69:0x012e), top: B:92:0x00a6 }] */
    /* JADX WARN: Code duplicated, block: B:41:0x00bf A[Catch: all -> 0x00b2, TryCatch #0 {all -> 0x00b2, blocks: (B:32:0x00a6, B:34:0x00ac, B:39:0x00b7, B:41:0x00bf, B:42:0x00c2, B:43:0x00c8, B:45:0x00ce, B:46:0x00db, B:48:0x00ef, B:54:0x00fc, B:56:0x0106, B:57:0x010a, B:59:0x010e, B:61:0x0116, B:63:0x011c, B:65:0x0120, B:66:0x0124, B:67:0x0128, B:68:0x012d, B:69:0x012e), top: B:92:0x00a6 }] */
    /* JADX WARN: Code duplicated, block: B:46:0x00db A[Catch: all -> 0x00b2, TryCatch #0 {all -> 0x00b2, blocks: (B:32:0x00a6, B:34:0x00ac, B:39:0x00b7, B:41:0x00bf, B:42:0x00c2, B:43:0x00c8, B:45:0x00ce, B:46:0x00db, B:48:0x00ef, B:54:0x00fc, B:56:0x0106, B:57:0x010a, B:59:0x010e, B:61:0x0116, B:63:0x011c, B:65:0x0120, B:66:0x0124, B:67:0x0128, B:68:0x012d, B:69:0x012e), top: B:92:0x00a6 }] */
    /* JADX WARN: Code duplicated, block: B:48:0x00ef A[Catch: all -> 0x00b2, TryCatch #0 {all -> 0x00b2, blocks: (B:32:0x00a6, B:34:0x00ac, B:39:0x00b7, B:41:0x00bf, B:42:0x00c2, B:43:0x00c8, B:45:0x00ce, B:46:0x00db, B:48:0x00ef, B:54:0x00fc, B:56:0x0106, B:57:0x010a, B:59:0x010e, B:61:0x0116, B:63:0x011c, B:65:0x0120, B:66:0x0124, B:67:0x0128, B:68:0x012d, B:69:0x012e), top: B:92:0x00a6 }] */
    /* JADX WARN: Code duplicated, block: B:57:0x010a A[Catch: all -> 0x00b2, TryCatch #0 {all -> 0x00b2, blocks: (B:32:0x00a6, B:34:0x00ac, B:39:0x00b7, B:41:0x00bf, B:42:0x00c2, B:43:0x00c8, B:45:0x00ce, B:46:0x00db, B:48:0x00ef, B:54:0x00fc, B:56:0x0106, B:57:0x010a, B:59:0x010e, B:61:0x0116, B:63:0x011c, B:65:0x0120, B:66:0x0124, B:67:0x0128, B:68:0x012d, B:69:0x012e), top: B:92:0x00a6 }] */
    /* JADX WARN: Code duplicated, block: B:59:0x010e A[Catch: all -> 0x00b2, TryCatch #0 {all -> 0x00b2, blocks: (B:32:0x00a6, B:34:0x00ac, B:39:0x00b7, B:41:0x00bf, B:42:0x00c2, B:43:0x00c8, B:45:0x00ce, B:46:0x00db, B:48:0x00ef, B:54:0x00fc, B:56:0x0106, B:57:0x010a, B:59:0x010e, B:61:0x0116, B:63:0x011c, B:65:0x0120, B:66:0x0124, B:67:0x0128, B:68:0x012d, B:69:0x012e), top: B:92:0x00a6 }] */
    /* JADX WARN: Code duplicated, block: B:61:0x0116 A[Catch: all -> 0x00b2, TryCatch #0 {all -> 0x00b2, blocks: (B:32:0x00a6, B:34:0x00ac, B:39:0x00b7, B:41:0x00bf, B:42:0x00c2, B:43:0x00c8, B:45:0x00ce, B:46:0x00db, B:48:0x00ef, B:54:0x00fc, B:56:0x0106, B:57:0x010a, B:59:0x010e, B:61:0x0116, B:63:0x011c, B:65:0x0120, B:66:0x0124, B:67:0x0128, B:68:0x012d, B:69:0x012e), top: B:92:0x00a6 }] */
    /* JADX WARN: Code duplicated, block: B:65:0x0120 A[Catch: all -> 0x00b2, TryCatch #0 {all -> 0x00b2, blocks: (B:32:0x00a6, B:34:0x00ac, B:39:0x00b7, B:41:0x00bf, B:42:0x00c2, B:43:0x00c8, B:45:0x00ce, B:46:0x00db, B:48:0x00ef, B:54:0x00fc, B:56:0x0106, B:57:0x010a, B:59:0x010e, B:61:0x0116, B:63:0x011c, B:65:0x0120, B:66:0x0124, B:67:0x0128, B:68:0x012d, B:69:0x012e), top: B:92:0x00a6 }] */
    /* JADX WARN: Code duplicated, block: B:67:0x0128 A[Catch: all -> 0x00b2, TryCatch #0 {all -> 0x00b2, blocks: (B:32:0x00a6, B:34:0x00ac, B:39:0x00b7, B:41:0x00bf, B:42:0x00c2, B:43:0x00c8, B:45:0x00ce, B:46:0x00db, B:48:0x00ef, B:54:0x00fc, B:56:0x0106, B:57:0x010a, B:59:0x010e, B:61:0x0116, B:63:0x011c, B:65:0x0120, B:66:0x0124, B:67:0x0128, B:68:0x012d, B:69:0x012e), top: B:92:0x00a6 }] */
    /* JADX WARN: Code duplicated, block: B:69:0x012e A[Catch: all -> 0x00b2, TRY_LEAVE, TryCatch #0 {all -> 0x00b2, blocks: (B:32:0x00a6, B:34:0x00ac, B:39:0x00b7, B:41:0x00bf, B:42:0x00c2, B:43:0x00c8, B:45:0x00ce, B:46:0x00db, B:48:0x00ef, B:54:0x00fc, B:56:0x0106, B:57:0x010a, B:59:0x010e, B:61:0x0116, B:63:0x011c, B:65:0x0120, B:66:0x0124, B:67:0x0128, B:68:0x012d, B:69:0x012e), top: B:92:0x00a6 }] */
    /* JADX WARN: Code duplicated, block: B:74:0x013d  */
    /* JADX WARN: Code duplicated, block: B:77:0x0144 A[EDGE_INSN: B:77:0x0144->B:10:0x002b BREAK  A[LOOP:0: B:14:0x0055->B:20:0x0078]] */
    /* JADX WARN: Code duplicated, block: B:95:0x0162 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:96:0x009a A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:97:0x0078 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:98:0x0078 A[SYNTHETIC] */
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
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:79:0x0151 -> B:81:0x0154). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions count limit reached at block B:22:0x007f
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    @Override // ic.a
    public final java.lang.Object invokeSuspend(java.lang.Object r19) {
        /*
            Method dump skipped, instruction units count: 375
            To view this dump change 'Code comments level' option to 'DEBUG'
        */
        throw new UnsupportedOperationException("Method not decompiled: a1.p.invokeSuspend(java.lang.Object):java.lang.Object");
    }
}
