package f3;

import android.net.Uri;
import dc.s;
import h3.l;
import java.io.File;
import m3.j;
import xc.n;

/* JADX INFO: loaded from: classes.dex */
public final class b implements d {
    @Override // f3.d
    public final Object a(Object obj, l lVar) {
        Uri uri = (Uri) obj;
        if (j.d(uri)) {
            return null;
        }
        String scheme = uri.getScheme();
        if (scheme != null && !scheme.equals("file")) {
            return null;
        }
        String path = uri.getPath();
        if (path == null) {
            path = "";
        }
        if (!n.Z(path, '/') || ((String) s.c0(uri.getPathSegments())) == null) {
            return null;
        }
        if (!kotlin.jvm.internal.l.a(uri.getScheme(), "file")) {
            return new File(uri.toString());
        }
        String path2 = uri.getPath();
        if (path2 != null) {
            return new File(path2);
        }
        return null;
    }
}
