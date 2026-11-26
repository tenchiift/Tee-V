package e3;

import android.content.res.Configuration;
import android.graphics.Bitmap;
import android.net.Uri;
import h3.l;
import m3.j;

/* JADX INFO: loaded from: classes.dex */
public final class c implements b {
    @Override // e3.b
    public final String a(Object obj, l lVar) {
        Uri uri = (Uri) obj;
        if (!kotlin.jvm.internal.l.a(uri.getScheme(), "android.resource")) {
            return uri.toString();
        }
        StringBuilder sb2 = new StringBuilder();
        sb2.append(uri);
        sb2.append('-');
        Configuration configuration = lVar.f23786a.getResources().getConfiguration();
        Bitmap.Config[] configArr = j.f28036a;
        sb2.append(configuration.uiMode & 48);
        return sb2.toString();
    }
}
