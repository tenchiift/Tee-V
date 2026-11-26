package gh;

import java.util.Comparator;
import java.util.Locale;

/* JADX INFO: loaded from: classes4.dex */
public final class m implements Comparator {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f23580a;

    /* JADX WARN: Multi-variable type inference failed */
    @Override // java.util.Comparator
    public final int compare(Object obj, Object obj2) {
        switch (this.f23580a) {
            case 0:
                return com.google.android.gms.common.api.internal.n.b(Integer.valueOf(((ng.e) obj).f29056o), Integer.valueOf(((ng.e) obj2).f29056o));
            case 1:
                String strDisplayName = ((ng.e) obj).displayName();
                if (strDisplayName.length() != 0) {
                    strDisplayName = strDisplayName.toLowerCase(Locale.getDefault());
                }
                String strDisplayName2 = ((ng.e) obj2).displayName();
                if (strDisplayName2.length() != 0) {
                    strDisplayName2 = strDisplayName2.toLowerCase(Locale.getDefault());
                }
                return com.google.android.gms.common.api.internal.n.b(strDisplayName, strDisplayName2);
            default:
                String lowerCase = (String) ((cc.j) obj).f5588a;
                if (lowerCase.length() != 0) {
                    lowerCase = lowerCase.toLowerCase(Locale.getDefault());
                }
                String lowerCase2 = (String) ((cc.j) obj2).f5588a;
                if (lowerCase2.length() != 0) {
                    lowerCase2 = lowerCase2.toLowerCase(Locale.getDefault());
                }
                return com.google.android.gms.common.api.internal.n.b(lowerCase, lowerCase2);
        }
    }
}
