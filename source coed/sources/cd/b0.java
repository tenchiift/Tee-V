package cd;

import android.app.AlertDialog;
import com.google.android.gms.common.api.internal.a1;

/* JADX INFO: loaded from: classes3.dex */
public final class b0 implements d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ Object f5619a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f5620b;

    public static final class a<T> implements e {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ e f5621a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ Object f5622b;

        /* JADX INFO: renamed from: cd.b0$a$a, reason: collision with other inner class name */
        @ic.e(c = "kotlinx.coroutines.flow.FlowKt__TransformKt$onEach$$inlined$unsafeTransform$1$2", f = "Transform.kt", l = {219, 220}, m = "emit")
        public static final class C0057a extends ic.c {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public /* synthetic */ Object f5623a;

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public int f5624b;

            /* JADX INFO: renamed from: d, reason: collision with root package name */
            public Object f5626d;

            /* JADX INFO: renamed from: e, reason: collision with root package name */
            public e f5627e;

            public C0057a(gc.d dVar) {
                super(dVar);
            }

            @Override // ic.a
            public final Object invokeSuspend(Object obj) {
                this.f5623a = obj;
                this.f5624b |= Integer.MIN_VALUE;
                return a.this.emit(null, this);
            }
        }

        public a(e eVar, pc.p pVar) {
            this.f5621a = eVar;
            this.f5622b = pVar;
        }

        /* JADX WARN: Code duplicated, block: B:7:0x0013  */
        /* JADX WARN: Code restructure failed: missing block: B:21:0x005b, code lost:
        
            if (r6.emit(r1, r0) == r4) goto L22;
         */
        /* JADX WARN: Multi-variable type inference failed */
        /* JADX WARN: Type inference failed for: r1v1, types: [java.lang.Object, pc.p] */
        @Override // cd.e
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct code enable 'Show inconsistent code' option in preferences
        */
        public final java.lang.Object emit(T r6, gc.d<? super cc.r> r7) {
            /*
                r5 = this;
                boolean r0 = r7 instanceof cd.b0.a.C0057a
                if (r0 == 0) goto L13
                r0 = r7
                cd.b0$a$a r0 = (cd.b0.a.C0057a) r0
                int r1 = r0.f5624b
                r2 = -2147483648(0xffffffff80000000, float:-0.0)
                r3 = r1 & r2
                if (r3 == 0) goto L13
                int r1 = r1 - r2
                r0.f5624b = r1
                goto L18
            L13:
                cd.b0$a$a r0 = new cd.b0$a$a
                r0.<init>(r7)
            L18:
                java.lang.Object r7 = r0.f5623a
                int r1 = r0.f5624b
                r2 = 2
                r3 = 1
                hc.a r4 = hc.a.f23978a
                if (r1 == 0) goto L3a
                if (r1 == r3) goto L32
                if (r1 != r2) goto L2a
                cc.l.a(r7)
                goto L5e
            L2a:
                java.lang.IllegalStateException r6 = new java.lang.IllegalStateException
                java.lang.String r7 = "call to 'resume' before 'invoke' with coroutine"
                r6.<init>(r7)
                throw r6
            L32:
                cd.e r6 = r0.f5627e
                java.lang.Object r1 = r0.f5626d
                cc.l.a(r7)
                goto L50
            L3a:
                cc.l.a(r7)
                r0.f5626d = r6
                cd.e r7 = r5.f5621a
                r0.f5627e = r7
                r0.f5624b = r3
                java.lang.Object r1 = r5.f5622b
                java.lang.Object r1 = r1.invoke(r6, r0)
                if (r1 != r4) goto L4e
                goto L5d
            L4e:
                r1 = r6
                r6 = r7
            L50:
                r7 = 0
                r0.f5626d = r7
                r0.f5627e = r7
                r0.f5624b = r2
                java.lang.Object r6 = r6.emit(r1, r0)
                if (r6 != r4) goto L5e
            L5d:
                return r4
            L5e:
                cc.r r6 = cc.r.f5602a
                return r6
            */
            throw new UnsupportedOperationException("Method not decompiled: cd.b0.a.emit(java.lang.Object, gc.d):java.lang.Object");
        }
    }

    public b0(d dVar, pc.p pVar) {
        this.f5619a = dVar;
        this.f5620b = pVar;
    }

    public b0(a1 a1Var, AlertDialog alertDialog) {
        this.f5620b = a1Var;
        this.f5619a = alertDialog;
    }

    /* JADX WARN: Type inference failed for: r2v0, types: [java.lang.Object, pc.p] */
    @Override // cd.d
    public Object collect(e eVar, gc.d dVar) {
        Object objCollect = ((d) this.f5619a).collect(new a(eVar, this.f5620b), dVar);
        return objCollect == hc.a.f23978a ? objCollect : cc.r.f5602a;
    }
}
