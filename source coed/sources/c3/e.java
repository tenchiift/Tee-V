package c3;

import android.graphics.Bitmap;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.VectorDrawable;

/* JADX INFO: loaded from: classes.dex */
public final class e implements h {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Drawable f4715a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final h3.l f4716b;

    public static final class a implements h.a<Drawable> {
        @Override // c3.h.a
        public final h a(Object obj, h3.l lVar) {
            return new e((Drawable) obj, lVar);
        }
    }

    public e(Drawable drawable, h3.l lVar) {
        this.f4715a = drawable;
        this.f4716b = lVar;
    }

    @Override // c3.h
    public final Object a(gc.d<? super g> dVar) {
        Bitmap.Config[] configArr = m3.j.f28036a;
        Drawable bitmapDrawable = this.f4715a;
        boolean z10 = (bitmapDrawable instanceof VectorDrawable) || (bitmapDrawable instanceof e2.i);
        if (z10) {
            h3.l lVar = this.f4716b;
            bitmapDrawable = new BitmapDrawable(lVar.f23786a.getResources(), m3.l.a(bitmapDrawable, lVar.f23787b, lVar.f23789d, lVar.f23790e, lVar.f23791f));
        }
        return new f(bitmapDrawable, z10, z2.d.f37281b);
    }
}
