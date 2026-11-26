package c3;

import android.graphics.Bitmap;
import android.graphics.drawable.BitmapDrawable;

/* JADX INFO: loaded from: classes.dex */
public final class b implements h {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Bitmap f4709a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final h3.l f4710b;

    public static final class a implements h.a<Bitmap> {
        @Override // c3.h.a
        public final h a(Object obj, h3.l lVar) {
            return new b((Bitmap) obj, lVar);
        }
    }

    public b(Bitmap bitmap, h3.l lVar) {
        this.f4709a = bitmap;
        this.f4710b = lVar;
    }

    @Override // c3.h
    public final Object a(gc.d<? super g> dVar) {
        return new f(new BitmapDrawable(this.f4710b.f23786a.getResources(), this.f4709a), false, z2.d.f37281b);
    }
}
