package rg;

import a5.l;
import android.content.Context;
import android.os.Handler;
import c4.d0;
import c4.h0;
import c4.r;
import c4.y;
import com.ctc.wstx.cfg.InputConfigFlags;
import java.io.IOException;
import q4.i;
import q4.j;
import q4.p;

/* JADX INFO: loaded from: classes4.dex */
public final class e implements rg.a.b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f32169a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f32170b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final String f32171c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public a f32172d;

    public static final class a implements b5.h.a<i> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final Context f32173a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final String f32174b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final rg.a f32175c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final b5.h<i> f32176d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public boolean f32177e;

        public a(Context context, String str, String str2, rg.a aVar) {
            this.f32173a = context;
            this.f32174b = str;
            this.f32175c = aVar;
            this.f32176d = new b5.h<>(str2, new l(context, null, str), new j());
        }

        @Override // b5.h.a
        public final void a(IOException iOException) {
            if (this.f32177e) {
                return;
            }
            this.f32175c.w(iOException);
        }

        /* JADX WARN: Type inference fix 'apply assigned field type' failed
        java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$ArrayArg
        	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
        	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
        	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
        	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
        	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
        	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
        	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
         */
        @Override // b5.h.a
        public final void b(i iVar) {
            boolean z10;
            boolean z11;
            Context context;
            p pVar;
            r rVar;
            char c10;
            h0 eVar;
            i iVar2 = iVar;
            rg.a aVar = this.f32175c;
            Handler handler = aVar.f32144e;
            if (this.f32177e) {
                return;
            }
            c4.f fVar = new c4.f(new a5.h());
            a5.j jVar = new a5.j(null, null);
            bb.a aVar2 = new bb.a(2);
            if (iVar2 instanceof q4.f) {
                q4.f fVar2 = (q4.f) iVar2;
                boolean z12 = !fVar2.f31205e.isEmpty();
                z10 = !fVar2.f31204d.isEmpty();
                z11 = z12;
            } else {
                z10 = false;
                z11 = false;
            }
            Context context2 = this.f32173a;
            String str = this.f32174b;
            q4.d dVar = new q4.d(true, new l(context2, jVar, str), iVar2, new q4.b(context2, 0), jVar, aVar2);
            a5.j jVar2 = jVar;
            bb.a aVar3 = aVar2;
            p pVar2 = new p(dVar, fVar, 16646144, handler, aVar, 0);
            c4.f fVar3 = fVar;
            y yVar = new y(this.f32173a, pVar2, false, handler, aVar);
            r4.a aVar4 = new r4.a(pVar2, new s4.d(), aVar, handler.getLooper());
            if (z10) {
                context = context2;
                q4.d dVar2 = new q4.d(false, new l(context2, jVar2, str), iVar2, new q4.b(null, 1), jVar2, aVar3);
                jVar2 = jVar2;
                aVar3 = aVar3;
                pVar = pVar2;
                p pVar3 = new p(dVar2, fVar3, 3538944, handler, aVar, 1);
                fVar3 = fVar3;
                rVar = new r(new d0[]{pVar, pVar3}, handler, aVar, d4.a.a(context));
            } else {
                context = context2;
                pVar = pVar2;
                rVar = new r(pVar, handler, aVar, d4.a.a(context));
            }
            r rVar2 = rVar;
            if (z11) {
                a5.j jVar3 = jVar2;
                q4.d dVar3 = new q4.d(false, new l(context, jVar2, str), iVar2, new q4.b(null, 2), jVar3, aVar3);
                jVar2 = jVar3;
                c10 = 0;
                eVar = new u4.i(new p(dVar3, fVar3, InputConfigFlags.CFG_CACHE_DTDS_BY_PUBLIC_ID, handler, aVar, 2), aVar, handler.getLooper(), new u4.f[0]);
            } else {
                c10 = 0;
                eVar = new v4.e(pVar, aVar, handler.getLooper());
            }
            h0[] h0VarArr = new h0[4];
            h0VarArr[c10] = yVar;
            h0VarArr[1] = rVar2;
            h0VarArr[3] = aVar4;
            h0VarArr[2] = eVar;
            aVar.v(h0VarArr, jVar2);
        }
    }

    public e(Context context, String str, String str2) {
        this.f32169a = context;
        this.f32170b = str;
        this.f32171c = str2;
    }

    @Override // rg.a.b
    public final void a(rg.a aVar) {
        a aVar2 = new a(this.f32169a, this.f32170b, this.f32171c, aVar);
        aVar2.f32176d.b(aVar.f32144e.getLooper(), aVar2);
        this.f32172d = aVar2;
    }

    @Override // rg.a.b
    public final void cancel() {
        a aVar = this.f32172d;
        if (aVar != null) {
            aVar.f32177e = true;
        }
        this.f32172d = null;
    }
}
