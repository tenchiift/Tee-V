package oh;

import java.util.Comparator;
import java.util.Locale;

/* JADX INFO: loaded from: classes4.dex */
public final class f0 implements Comparator {
    /* JADX WARN: Multi-variable type inference failed */
    @Override // java.util.Comparator
    public final int compare(T t10, T t11) {
        String strDisplayName = ((ng.e) t10).displayName();
        if (strDisplayName.length() != 0) {
            strDisplayName = strDisplayName.toLowerCase(Locale.getDefault());
        }
        String strDisplayName2 = ((ng.e) t11).displayName();
        if (strDisplayName2.length() != 0) {
            strDisplayName2 = strDisplayName2.toLowerCase(Locale.getDefault());
        }
        return com.google.android.gms.common.api.internal.n.b(strDisplayName, strDisplayName2);
    }
}
