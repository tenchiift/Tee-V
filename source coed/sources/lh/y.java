package lh;

import android.graphics.drawable.Drawable;

/* JADX INFO: loaded from: classes4.dex */
public final class y implements l3.c.a {

    public static final class a implements l3.c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final j3.a f27992a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final h3.h f27993b;

        public a(j3.a aVar, h3.h hVar) {
            this.f27992a = aVar;
            this.f27993b = hVar;
        }

        @Override // l3.c
        public final void a() {
            j3.a aVar = this.f27992a;
            Drawable drawableJ = aVar.j();
            h3.h hVar = this.f27993b;
            Drawable drawableA = hVar.a();
            if (drawableJ != null && (hVar instanceof h3.p) && drawableA != null) {
                int i10 = x.f27989c;
                aVar.d(new b3.a(x.a.a(drawableJ), x.a.a(drawableA), i3.f.f24195b, 200, true));
                return;
            }
            int i11 = x.f27989c;
            Drawable drawableA2 = x.a.a(drawableA);
            if (drawableA2 == null) {
                return;
            }
            aVar.d(drawableA2);
        }
    }

    @Override // l3.c.a
    public final l3.c a(j3.a aVar, h3.h hVar) {
        return ((hVar instanceof h3.p) && ((h3.p) hVar).f23808c == z2.d.f37280a) ? new l3.b(aVar, hVar) : new a(aVar, hVar);
    }
}
