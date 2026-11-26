package ah;

import java.util.Comparator;
import java.util.Locale;

/* JADX INFO: loaded from: classes4.dex */
public final class f5 implements Comparator {
    /* JADX WARN: Multi-variable type inference failed */
    @Override // java.util.Comparator
    public final int compare(T t10, T t11) {
        String lowerCase = ((jh.j) t10).f25967c.f22868a;
        if (lowerCase.length() != 0) {
            lowerCase = lowerCase.toLowerCase(Locale.getDefault());
        }
        String lowerCase2 = ((jh.j) t11).f25967c.f22868a;
        if (lowerCase2.length() != 0) {
            lowerCase2 = lowerCase2.toLowerCase(Locale.getDefault());
        }
        return com.google.android.gms.common.api.internal.n.b(lowerCase, lowerCase2);
    }
}
