package ah;

import java.util.Comparator;
import java.util.Locale;

/* JADX INFO: loaded from: classes4.dex */
public final class g5 implements Comparator {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f808a;

    public /* synthetic */ g5(int i10) {
        this.f808a = i10;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // java.util.Comparator
    public final int compare(Object obj, Object obj2) {
        switch (this.f808a) {
            case 0:
                String lowerCase = ((jh.j) obj).f25967c.f22868a;
                if (lowerCase.length() != 0) {
                    lowerCase = lowerCase.toLowerCase(Locale.getDefault());
                }
                String lowerCase2 = ((jh.j) obj2).f25967c.f22868a;
                if (lowerCase2.length() != 0) {
                    lowerCase2 = lowerCase2.toLowerCase(Locale.getDefault());
                }
                return com.google.android.gms.common.api.internal.n.b(lowerCase, lowerCase2);
            default:
                return com.google.android.gms.common.api.internal.n.b((Integer) ((cc.j) obj).f5588a, (Integer) ((cc.j) obj2).f5588a);
        }
    }
}
