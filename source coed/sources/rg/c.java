package rg;

import a5.j;
import a5.l;
import a5.p;
import a5.s;
import ag.g0;
import android.content.Context;
import android.os.Handler;
import b5.r;
import c4.b0;
import c4.h0;
import c4.y;
import cc.n;
import com.ctc.wstx.cfg.InputConfigFlags;
import g4.k;
import java.io.IOException;
import java.text.ParseException;
import u4.i;

/* JADX INFO: loaded from: classes4.dex */
public final class c implements rg.a.b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f32154a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f32155b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final String f32156c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public a f32157d;

    public static final class a implements b5.h.a<g4.d> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final Context f32158a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final String f32159b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final rg.a f32160c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final b5.h<g4.d> f32161d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final l f32162e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public boolean f32163f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public g4.d f32164g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public long f32165h;

        public a(Context context, String str, String str2, rg.a aVar) {
            this.f32158a = context;
            this.f32159b = str;
            this.f32160c = aVar;
            g4.e eVar = new g4.e();
            l lVar = new l(context, null, str);
            this.f32162e = lVar;
            this.f32161d = new b5.h<>(str2, lVar, eVar);
        }

        @Override // b5.h.a
        public final void a(IOException iOException) {
            if (this.f32163f) {
                return;
            }
            this.f32160c.w(iOException);
        }

        @Override // b5.h.a
        public final void b(g4.d dVar) {
            k kVar;
            g4.d dVar2 = dVar;
            if (this.f32163f) {
                return;
            }
            this.f32164g = dVar2;
            if (!dVar2.f23121c || (kVar = dVar2.f23124f) == null) {
                c();
                return;
            }
            l lVar = this.f32162e;
            long j = this.f32161d.f4482n;
            g4.l lVar2 = new g4.l(lVar, kVar, j, this);
            String str = (String) kVar.f23161b;
            if (r.a(str, "urn:mpeg:dash:utc:direct:2012")) {
                try {
                    e(r.l((String) kVar.f23162c) - j);
                    return;
                } catch (ParseException e10) {
                    new b0(e10);
                    d();
                    return;
                }
            }
            if (r.a(str, "urn:mpeg:dash:utc:http-iso:2014")) {
                g4.l.a aVar = new g4.l.a();
                lVar2.f23164b = new p("utctiming");
                s<Long> sVar = new s<>((String) kVar.f23162c, lVar, aVar);
                lVar2.f23165c = sVar;
                lVar2.f23164b.c(sVar, lVar2);
                return;
            }
            if (!r.a(str, "urn:mpeg:dash:utc:http-xsdate:2012") && !r.a(str, "urn:mpeg:dash:utc:http-xsdate:2014")) {
                new IOException("Unsupported utc timing scheme");
                d();
                return;
            }
            g4.l.b bVar = new g4.l.b();
            lVar2.f23164b = new p("utctiming");
            s<Long> sVar2 = new s<>((String) kVar.f23162c, lVar, bVar);
            lVar2.f23165c = sVar2;
            lVar2.f23164b.c(sVar2, lVar2);
        }

        public final void c() {
            g4.f fVarB = this.f32164g.b(0);
            rg.a aVar = this.f32160c;
            Handler handler = aVar.f32144e;
            c4.f fVar = new c4.f(new a5.h());
            j jVar = new j(handler, aVar);
            int size = fVarB.f23130b.size();
            for (int i10 = 0; i10 < size; i10++) {
                g4.a aVar2 = fVarB.f23130b.get(i10);
                if (aVar2.f23111a != -1) {
                    aVar2.f23113c.isEmpty();
                }
            }
            Context context = this.f32158a;
            String str = this.f32159b;
            l lVar = new l(context, jVar, str);
            y yVar = new y(this.f32158a, new e4.h(new f4.b(this.f32161d, new f4.d(context, true, 0), lVar, new e4.p.a(jVar), this.f32165h, handler, aVar, 0), fVar, 13107200, handler, aVar, 0), true, handler, aVar);
            l lVar2 = new l(context, jVar, str);
            c4.r rVar = new c4.r(new e4.h(new f4.b(this.f32161d, new f4.d(null, false, 1), lVar2, null, this.f32165h, handler, aVar, 1), fVar, 3538944, handler, aVar, 1), handler, aVar, d4.a.a(context));
            l lVar3 = new l(context, jVar, str);
            i iVar = new i(new e4.h(new f4.b(this.f32161d, new f4.d(null, false, 2), lVar3, null, this.f32165h, handler, aVar, 2), fVar, InputConfigFlags.CFG_CACHE_DTDS_BY_PUBLIC_ID, handler, aVar, 2), aVar, handler.getLooper(), new u4.f[0]);
            h0[] h0VarArr = new h0[4];
            h0VarArr[0] = yVar;
            h0VarArr[1] = rVar;
            h0VarArr[2] = iVar;
            aVar.v(h0VarArr, jVar);
        }

        public final void d() {
            if (this.f32163f) {
                return;
            }
            n nVar = g0.f588c;
            c();
        }

        public final void e(long j) {
            if (this.f32163f) {
                return;
            }
            this.f32165h = j;
            c();
        }
    }

    public c(Context context, String str, String str2) {
        this.f32154a = context;
        this.f32155b = str;
        this.f32156c = str2;
    }

    @Override // rg.a.b
    public final void a(rg.a aVar) {
        a aVar2 = new a(this.f32154a, this.f32155b, this.f32156c, aVar);
        aVar2.f32161d.b(aVar.f32144e.getLooper(), aVar2);
        this.f32157d = aVar2;
    }

    @Override // rg.a.b
    public final void cancel() {
        a aVar = this.f32157d;
        if (aVar != null) {
            aVar.f32163f = true;
        }
        this.f32157d = null;
    }
}
