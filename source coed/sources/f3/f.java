package f3;

import android.content.pm.PackageManager;
import android.content.res.Resources;
import android.net.Uri;
import h3.l;
import java.util.List;
import xc.n;

/* JADX INFO: loaded from: classes.dex */
public final class f implements d {
    @Override // f3.d
    public final Object a(Object obj, l lVar) throws PackageManager.NameNotFoundException {
        String authority;
        Uri uri = (Uri) obj;
        if (!kotlin.jvm.internal.l.a(uri.getScheme(), "android.resource") || (authority = uri.getAuthority()) == null || n.J(authority) || uri.getPathSegments().size() != 2) {
            return null;
        }
        String authority2 = uri.getAuthority();
        if (authority2 == null) {
            authority2 = "";
        }
        Resources resourcesForApplication = lVar.f23786a.getPackageManager().getResourcesForApplication(authority2);
        List<String> pathSegments = uri.getPathSegments();
        int identifier = resourcesForApplication.getIdentifier(pathSegments.get(1), pathSegments.get(0), authority2);
        if (identifier == 0) {
            throw new IllegalStateException(("Invalid android.resource URI: " + uri).toString());
        }
        return Uri.parse("android.resource://" + authority2 + '/' + identifier);
    }
}
