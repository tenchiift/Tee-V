package ah;

import java.util.Comparator;
import java.util.Locale;

/* JADX INFO: loaded from: classes4.dex */
public final class h5 implements Comparator {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f820a;

    public /* synthetic */ h5(int i10) {
        this.f820a = i10;
    }

    @Override // java.util.Comparator
    public final int compare(Object obj, Object obj2) {
        switch (this.f820a) {
            case 0:
                return com.google.android.gms.common.api.internal.n.b(Integer.valueOf(((jh.j) obj2).f25967c.f22884r), Integer.valueOf(((jh.j) obj).f25967c.f22884r));
            case 1:
                String lowerCase = ((ng.c) obj).f29018b;
                int length = lowerCase.length();
                String[] strArr = xa.k.f36809a;
                if (length != 0) {
                    Locale locale = Locale.getDefault();
                    a.f(28239409971200L, strArr);
                    lowerCase = lowerCase.toLowerCase(locale);
                    a.f(28308129447936L, strArr);
                }
                String lowerCase2 = ((ng.c) obj2).f29018b;
                if (lowerCase2.length() != 0) {
                    Locale locale2 = Locale.getDefault();
                    a.f(28381143891968L, strArr);
                    lowerCase2 = lowerCase2.toLowerCase(locale2);
                    a.f(28449863368704L, strArr);
                }
                return com.google.android.gms.common.api.internal.n.b(lowerCase, lowerCase2);
            default:
                return com.google.android.gms.common.api.internal.n.b(Integer.valueOf(((jh.j) obj2).f25967c.f22884r), Integer.valueOf(((jh.j) obj).f25967c.f22884r));
        }
    }
}
