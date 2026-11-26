package f3;

import android.content.Context;
import android.content.res.Resources;
import android.net.Uri;
import h3.l;

/* JADX INFO: loaded from: classes.dex */
public final class e implements d {
    @Override // f3.d
    public final Object a(Object obj, l lVar) {
        int iIntValue = ((Number) obj).intValue();
        Context context = lVar.f23786a;
        try {
            if (context.getResources().getResourceEntryName(iIntValue) == null) {
                return null;
            }
            return Uri.parse("android.resource://" + context.getPackageName() + '/' + iIntValue);
        } catch (Resources.NotFoundException unused) {
            return null;
        }
    }
}
