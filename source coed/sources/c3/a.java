package c3;

import ah.v2;
import android.content.Context;
import android.net.Uri;
import android.webkit.MimeTypeMap;
import dc.s;
import vd.c0;
import vd.v;
import z2.t;

/* JADX INFO: loaded from: classes.dex */
public final class a implements h {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Uri f4707a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final h3.l f4708b;

    /* JADX INFO: renamed from: c3.a$a, reason: collision with other inner class name */
    public static final class C0050a implements h.a<Uri> {
        @Override // c3.h.a
        public final h a(Object obj, h3.l lVar) {
            Uri uri = (Uri) obj;
            if (m3.j.d(uri)) {
                return new a(uri, lVar);
            }
            return null;
        }
    }

    public a(Uri uri, h3.l lVar) {
        this.f4707a = uri;
        this.f4708b = lVar;
    }

    @Override // c3.h
    public final Object a(gc.d<? super g> dVar) {
        String strH0 = s.h0(s.W(this.f4707a.getPathSegments(), 1), "/", null, null, null, 62);
        h3.l lVar = this.f4708b;
        c0 c0Var = new c0(v.b(lVar.f23786a.getAssets().open(strH0)));
        Context context = lVar.f23786a;
        return new m(new t(c0Var, new v2(context, 17), new z2.a(strH0)), m3.j.b(MimeTypeMap.getSingleton(), strH0), z2.d.f37282c);
    }
}
