package c3;

import android.webkit.MimeTypeMap;
import java.io.File;
import vd.z;

/* JADX INFO: loaded from: classes.dex */
public final class i implements h {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final File f4720a;

    public static final class a implements h.a<File> {
        @Override // c3.h.a
        public final h a(Object obj, h3.l lVar) {
            return new i((File) obj);
        }
    }

    public i(File file) {
        this.f4720a = file;
    }

    @Override // c3.h
    public final Object a(gc.d<? super g> dVar) {
        String str = z.f35459b;
        File file = this.f4720a;
        return new m(new z2.l(z.a.a(file), vd.l.f35440a, null, null), MimeTypeMap.getSingleton().getMimeTypeFromExtension(nc.d.x(file)), z2.d.f37282c);
    }
}
