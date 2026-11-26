package ah;

import java.util.Comparator;
import java.util.Locale;

/* JADX INFO: loaded from: classes4.dex */
public final class k3 implements Comparator {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f876a;

    public /* synthetic */ k3(int i10) {
        this.f876a = i10;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // java.util.Comparator
    public final int compare(Object obj, Object obj2) {
        switch (this.f876a) {
            case 0:
                String lowerCase = ((dg.a) obj).f21824b;
                if (lowerCase.length() != 0) {
                    lowerCase = lowerCase.toLowerCase(Locale.getDefault());
                }
                String lowerCase2 = ((dg.a) obj2).f21824b;
                if (lowerCase2.length() != 0) {
                    lowerCase2 = lowerCase2.toLowerCase(Locale.getDefault());
                }
                return com.google.android.gms.common.api.internal.n.b(lowerCase, lowerCase2);
            case 1:
                return com.google.android.gms.common.api.internal.n.b(Integer.valueOf(((a4.a) ((cc.j) obj).f5588a).f644a), Integer.valueOf(((a4.a) ((cc.j) obj2).f5588a).f644a));
            case 2:
                return com.google.android.gms.common.api.internal.n.b(Long.valueOf(((fg.c) obj).f22874g), Long.valueOf(((fg.c) obj2).f22874g));
            case 3:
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
                return com.google.android.gms.common.api.internal.n.b(Long.valueOf(((ng.e) obj).f29053l), Long.valueOf(((ng.e) obj2).f29053l));
        }
    }
}
