package rg;

import a5.j;
import a5.k;
import a5.l;
import android.content.Context;
import android.os.Handler;
import c4.h0;
import c4.r;
import c4.y;
import com.ctc.wstx.cfg.InputConfigFlags;
import e4.p;
import java.io.IOException;
import u4.i;

/* JADX INFO: loaded from: classes4.dex */
public final class f implements rg.a.b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f32178a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f32179b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final String f32180c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public a f32181d;

    public static final class a implements b5.h.a<t4.c> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final Context f32182a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final String f32183b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final rg.a f32184c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final b5.h<t4.c> f32185d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public boolean f32186e;

        public a(Context context, String str, String str2, rg.a aVar) {
            this.f32182a = context;
            this.f32183b = str;
            this.f32184c = aVar;
            this.f32185d = new b5.h<>(str2, new k(str, null), new t4.d());
        }

        @Override // b5.h.a
        public final void a(IOException iOException) {
            if (this.f32186e) {
                return;
            }
            this.f32184c.w(iOException);
        }

        @Override // b5.h.a
        public final void b(t4.c cVar) {
            t4.c cVar2 = cVar;
            if (this.f32186e) {
                return;
            }
            rg.a aVar = this.f32184c;
            Handler handler = aVar.f32144e;
            c4.f fVar = new c4.f(new a5.h());
            j jVar = new j(handler, aVar);
            t4.c.a aVar2 = cVar2.f34143b;
            Context context = this.f32182a;
            String str = this.f32183b;
            l lVar = new l(context, jVar, str);
            t4.a aVar3 = new t4.a(context, true, 1);
            p.a aVar4 = new p.a(jVar);
            b5.h<t4.c> hVar = this.f32185d;
            y yVar = new y(this.f32182a, new e4.h(new t4.b(hVar, aVar3, lVar, aVar4), fVar, 13107200, handler, aVar, 0), true, handler, aVar);
            r rVar = new r(new e4.h(new t4.b(hVar, new t4.a(null, false, 0), new l(context, jVar, str), null), fVar, 3538944, handler, aVar, 1), handler, aVar, d4.a.a(context));
            i iVar = new i(new e4.h(new t4.b(hVar, new t4.a(null, false, 2), new l(context, jVar, str), null), fVar, InputConfigFlags.CFG_CACHE_DTDS_BY_PUBLIC_ID, handler, aVar, 2), aVar, handler.getLooper(), new u4.f[0]);
            h0[] h0VarArr = new h0[4];
            h0VarArr[0] = yVar;
            h0VarArr[1] = rVar;
            h0VarArr[2] = iVar;
            aVar.v(h0VarArr, jVar);
        }
    }

    public f(Context context, String str, String str2) {
        this.f32178a = context;
        this.f32179b = str;
        this.f32180c = xc.l.q(str2, "/manifest", true) ? str2 : str2.concat("/Manifest");
    }

    @Override // rg.a.b
    public final void a(rg.a aVar) {
        a aVar2 = new a(this.f32178a, this.f32179b, this.f32180c, aVar);
        aVar2.f32185d.b(aVar.f32144e.getLooper(), aVar2);
        this.f32181d = aVar2;
    }

    @Override // rg.a.b
    public final void cancel() {
        a aVar = this.f32181d;
        if (aVar != null) {
            aVar.f32186e = true;
        }
        this.f32181d = null;
    }
}
