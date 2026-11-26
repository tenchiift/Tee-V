package ah;

import java.util.Comparator;
import java.util.Locale;

/* JADX INFO: loaded from: classes4.dex */
public final class l0 implements Comparator {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f881a;

    public /* synthetic */ l0(int i10) {
        this.f881a = i10;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // java.util.Comparator
    public final int compare(Object obj, Object obj2) {
        switch (this.f881a) {
            case 0:
                return com.google.android.gms.common.api.internal.n.b(Double.valueOf(((ng.e) obj2).j), Double.valueOf(((ng.e) obj).j));
            case 1:
                String lowerCase = ((jh.j) obj).f25967c.f22868a;
                if (lowerCase.length() != 0) {
                    lowerCase = lowerCase.toLowerCase(Locale.getDefault());
                }
                String lowerCase2 = ((jh.j) obj2).f25967c.f22868a;
                if (lowerCase2.length() != 0) {
                    lowerCase2 = lowerCase2.toLowerCase(Locale.getDefault());
                }
                return com.google.android.gms.common.api.internal.n.b(lowerCase, lowerCase2);
            case 2:
                return com.google.android.gms.common.api.internal.n.b(Double.valueOf(((ng.e) obj).j), Double.valueOf(((ng.e) obj2).j));
            case 3:
                return com.google.android.gms.common.api.internal.n.b((String) ((cc.j) ((cc.j) obj).f5589b).f5589b, (String) ((cc.j) ((cc.j) obj2).f5589b).f5589b);
            default:
                return com.google.android.gms.common.api.internal.n.b(((wd.h) obj).f36298a, ((wd.h) obj2).f36298a);
        }
    }
}
