package m3;

import android.content.Context;
import android.graphics.drawable.Drawable;
import androidx.mediarouter.media.x;
import zc.r0;

/* JADX INFO: loaded from: classes.dex */
public final class h {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final h3.b f28035a;

    static {
        gd.c cVar = r0.f37554a;
        ad.g gVarT = ed.r.f22573a.T();
        gd.b bVar = r0.f37555b;
        f28035a = new h3.b(gVarT, bVar, bVar, bVar, l3.c.a.f27136a, i3.c.f24190a, j.f28037b, true, 1, 1, 1);
    }

    public static final boolean a(h3.g gVar) {
        i3.c cVar = gVar.f23745f;
        j3.b bVar = gVar.f23742c;
        i3.h hVar = gVar.f23758t;
        int iOrdinal = cVar.ordinal();
        if (iOrdinal == 0) {
            return false;
        }
        if (iOrdinal != 1) {
            if (iOrdinal != 2) {
                throw new cc.h();
            }
            if (gVar.f23762y.f23729a != null || !(hVar instanceof i3.b)) {
                if (!(bVar instanceof j3.c) || !(hVar instanceof i3.k)) {
                    return false;
                }
                j3.c cVar2 = (j3.c) bVar;
                if (!x.e(cVar2.f()) || cVar2.f() != ((i3.k) hVar).getView()) {
                    return false;
                }
            }
        }
        return true;
    }

    public static final Drawable b(h3.g gVar, Integer num) {
        if (num == null || num.intValue() == 0) {
            return null;
        }
        Context context = gVar.f23740a;
        int iIntValue = num.intValue();
        Drawable drawableD = cc.f.d(iIntValue, context);
        if (drawableD != null) {
            return drawableD;
        }
        throw new IllegalStateException(androidx.appcompat.view.menu.r.f(iIntValue, "Invalid resource ID: ").toString());
    }
}
