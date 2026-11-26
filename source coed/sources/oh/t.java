package oh;

import java.util.Comparator;
import java.util.Locale;

/* JADX INFO: loaded from: classes4.dex */
public final class t implements Comparator {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f30625a;

    public /* synthetic */ t(int i10) {
        this.f30625a = i10;
    }

    @Override // java.util.Comparator
    public final int compare(Object obj, Object obj2) {
        switch (this.f30625a) {
            case 0:
                String lowerCase = (String) obj;
                int length = lowerCase.length();
                String[] strArr = xa.k.f36809a;
                if (length != 0) {
                    Locale locale = Locale.getDefault();
                    ah.a.f(136554190209024L, strArr);
                    lowerCase = lowerCase.toLowerCase(locale);
                    ah.a.f(136622909685760L, strArr);
                }
                String lowerCase2 = (String) obj2;
                if (lowerCase2.length() != 0) {
                    Locale locale2 = Locale.getDefault();
                    ah.a.f(136695924129792L, strArr);
                    lowerCase2 = lowerCase2.toLowerCase(locale2);
                    ah.a.f(136764643606528L, strArr);
                }
                return com.google.android.gms.common.api.internal.n.b(lowerCase, lowerCase2);
            case 1:
                return com.google.android.gms.common.api.internal.n.b(Double.valueOf(((hh.v.a) obj2).a()), Double.valueOf(((hh.v.a) obj).a()));
            default:
                return com.google.android.gms.common.api.internal.n.b(Long.valueOf(((wh.t0.a) obj2).f36548b), Long.valueOf(((wh.t0.a) obj).f36548b));
        }
    }
}
