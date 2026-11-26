package ed;

import zc.b2;

/* JADX INFO: loaded from: classes3.dex */
public final class b0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final z f22524a = new z("NO_THREAD_ELEMENTS", 0);

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final a f22525b = a.f22528a;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final b f22526c = b.f22529a;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final c f22527d = c.f22530a;

    public static final class a extends kotlin.jvm.internal.m implements pc.p<Object, gc.f.b, Object> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final a f22528a = new a(2);

        @Override // pc.p
        public final Object invoke(Object obj, Object obj2) {
            gc.f.b bVar = (gc.f.b) obj2;
            if (!(bVar instanceof b2)) {
                return obj;
            }
            Integer num = obj instanceof Integer ? (Integer) obj : null;
            int iIntValue = num != null ? num.intValue() : 1;
            return iIntValue == 0 ? bVar : Integer.valueOf(iIntValue + 1);
        }
    }

    public static final class b extends kotlin.jvm.internal.m implements pc.p<b2<?>, gc.f.b, b2<?>> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final b f22529a = new b(2);

        @Override // pc.p
        public final Object invoke(Object obj, Object obj2) {
            b2 b2Var = (b2) obj;
            gc.f.b bVar = (gc.f.b) obj2;
            if (b2Var != null) {
                return b2Var;
            }
            if (bVar instanceof b2) {
                return (b2) bVar;
            }
            return null;
        }
    }

    public static final class c extends kotlin.jvm.internal.m implements pc.p<e0, gc.f.b, e0> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final c f22530a = new c(2);

        @Override // pc.p
        public final Object invoke(Object obj, Object obj2) {
            e0 e0Var = (e0) obj;
            gc.f.b bVar = (gc.f.b) obj2;
            if (bVar instanceof b2) {
                b2<Object> b2Var = (b2) bVar;
                String strG = b2Var.G(e0Var.f22537a);
                Object[] objArr = e0Var.f22538b;
                int i10 = e0Var.f22540d;
                objArr[i10] = strG;
                b2<Object>[] b2VarArr = e0Var.f22539c;
                e0Var.f22540d = i10 + 1;
                b2VarArr[i10] = b2Var;
            }
            return e0Var;
        }
    }

    public static final void a(gc.f fVar, Object obj) {
        if (obj == f22524a) {
            return;
        }
        if (!(obj instanceof e0)) {
            ((b2) fVar.fold(null, f22526c)).m(obj);
            return;
        }
        e0 e0Var = (e0) obj;
        b2<Object>[] b2VarArr = e0Var.f22539c;
        int length = b2VarArr.length - 1;
        if (length < 0) {
            return;
        }
        while (true) {
            int i10 = length - 1;
            b2VarArr[length].m(e0Var.f22538b[length]);
            if (i10 < 0) {
                return;
            } else {
                length = i10;
            }
        }
    }

    public static final Object b(gc.f fVar, Object obj) {
        if (obj == null) {
            obj = fVar.fold(0, f22525b);
        }
        if (obj == 0) {
            return f22524a;
        }
        return obj instanceof Integer ? fVar.fold(new e0(((Number) obj).intValue(), fVar), f22527d) : ((b2) obj).G(fVar);
    }
}
