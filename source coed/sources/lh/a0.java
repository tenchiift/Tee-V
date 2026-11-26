package lh;

import android.graphics.Bitmap;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.os.Build;

/* JADX INFO: loaded from: classes4.dex */
public final class a0 implements d3.i {
    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    @Override // d3.i
    public final Object a(d3.k kVar, gc.d dVar) {
        z zVar;
        Bitmap bitmap;
        if (dVar instanceof z) {
            zVar = (z) dVar;
            int i10 = zVar.f27996c;
            if ((i10 & Integer.MIN_VALUE) != 0) {
                zVar.f27996c = i10 - Integer.MIN_VALUE;
            } else {
                zVar = new z(this, (ic.c) dVar);
            }
        } else {
            zVar = new z(this, (ic.c) dVar);
        }
        Object objC = zVar.f27994a;
        int i11 = zVar.f27996c;
        if (i11 == 0) {
            cc.l.a(objC);
            h3.g gVar = kVar.f21380d;
            zVar.f27996c = 1;
            objC = kVar.c(gVar, zVar);
            Object obj = hc.a.f23978a;
            if (objC == obj) {
                return obj;
            }
        } else {
            if (i11 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            cc.l.a(objC);
        }
        h3.h hVar = (h3.h) objC;
        if (hVar instanceof h3.p) {
            h3.p pVar = (h3.p) hVar;
            Drawable drawable = pVar.f23806a;
            if ((drawable instanceof BitmapDrawable) && (bitmap = ((BitmapDrawable) drawable).getBitmap()) != null && Build.VERSION.SDK_INT >= 26 && bitmap.getConfig() == Bitmap.Config.HARDWARE) {
                return new h3.p(new x(bitmap), pVar.f23807b, pVar.f23808c, pVar.f23809d, pVar.f23810e, pVar.f23811f, pVar.f23812g);
            }
        }
        return hVar;
    }
}
