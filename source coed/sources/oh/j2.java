package oh;

import java.util.Comparator;
import java.util.Locale;

/* JADX INFO: loaded from: classes4.dex */
public final class j2 implements Comparator {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f30387a;

    public /* synthetic */ j2(int i10) {
        this.f30387a = i10;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // java.util.Comparator
    public final int compare(Object obj, Object obj2) {
        switch (this.f30387a) {
            case 0:
                String lowerCase = (String) ((cc.o) obj).f5598a;
                int length = lowerCase.length();
                String[] strArr = xa.k.f36809a;
                if (length != 0) {
                    Locale locale = Locale.getDefault();
                    ah.a.f(133672267153408L, strArr);
                    lowerCase = lowerCase.toLowerCase(locale);
                    ah.a.f(133740986630144L, strArr);
                }
                String lowerCase2 = (String) ((cc.o) obj2).f5598a;
                if (lowerCase2.length() != 0) {
                    Locale locale2 = Locale.getDefault();
                    ah.a.f(133814001074176L, strArr);
                    lowerCase2 = lowerCase2.toLowerCase(locale2);
                    ah.a.f(133882720550912L, strArr);
                }
                return com.google.android.gms.common.api.internal.n.b(lowerCase, lowerCase2);
            default:
                String lowerCase3 = (String) ((cc.j) obj).f5588a;
                if (lowerCase3.length() != 0) {
                    lowerCase3 = lowerCase3.toLowerCase(Locale.getDefault());
                }
                String lowerCase4 = (String) ((cc.j) obj2).f5588a;
                if (lowerCase4.length() != 0) {
                    lowerCase4 = lowerCase4.toLowerCase(Locale.getDefault());
                }
                return com.google.android.gms.common.api.internal.n.b(lowerCase3, lowerCase4);
        }
    }
}
