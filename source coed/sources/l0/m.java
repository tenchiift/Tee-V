package l0;

import android.content.Context;
import android.content.res.Resources;
import android.graphics.Typeface;
import com.huawei.hms.framework.common.NetworkUtil;
import j$.util.concurrent.ConcurrentHashMap;
import java.io.File;
import java.io.InputStream;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class m {

    public class a implements b<q0.j> {
        @Override // l0.m.b
        public final boolean a(q0.j jVar) {
            return jVar.f31120d;
        }

        @Override // l0.m.b
        public final int b(q0.j jVar) {
            return jVar.f31119c;
        }
    }

    public interface b<T> {
        boolean a(T t10);

        int b(T t10);
    }

    public m() {
        new ConcurrentHashMap();
    }

    public Typeface a(Context context, k0.f.b bVar, Resources resources, int i10) {
        throw null;
    }

    public Typeface b(Context context, q0.j[] jVarArr, int i10) {
        throw null;
    }

    public Typeface c(Context context, List list, int i10) {
        throw new IllegalStateException("createFromFontInfoWithFallback must only be called on API 29+");
    }

    public Typeface d(Context context, InputStream inputStream) {
        File fileD = n.d(context);
        if (fileD == null) {
            return null;
        }
        try {
            if (n.c(fileD, inputStream)) {
                return Typeface.createFromFile(fileD.getPath());
            }
            return null;
        } catch (RuntimeException unused) {
            return null;
        } finally {
            fileD.delete();
        }
    }

    public Typeface e(Context context, Resources resources, int i10, String str, int i11) {
        File fileD = n.d(context);
        if (fileD == null) {
            return null;
        }
        try {
            if (n.b(fileD, resources, i10)) {
                return Typeface.createFromFile(fileD.getPath());
            }
            return null;
        } catch (RuntimeException unused) {
            return null;
        } finally {
            fileD.delete();
        }
    }

    public q0.j f(q0.j[] jVarArr, int i10) {
        a aVar = new a();
        int i11 = (i10 & 1) == 0 ? 400 : 700;
        boolean z10 = (i10 & 2) != 0;
        q0.j jVar = null;
        int i12 = NetworkUtil.UNAVAILABLE;
        for (q0.j jVar2 : jVarArr) {
            int iAbs = (Math.abs(aVar.b(jVar2) - i11) * 2) + (aVar.a(jVar2) == z10 ? 0 : 1);
            if (jVar == null || i12 > iAbs) {
                jVar = jVar2;
                i12 = iAbs;
            }
        }
        return jVar;
    }
}
