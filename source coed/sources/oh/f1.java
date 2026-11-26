package oh;

import java.util.Comparator;
import java.util.Map;

/* JADX INFO: loaded from: classes4.dex */
public final class f1 implements Comparator {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f30290a;

    public /* synthetic */ f1(int i10) {
        this.f30290a = i10;
    }

    @Override // java.util.Comparator
    public final int compare(Object obj, Object obj2) {
        switch (this.f30290a) {
            case 0:
                return com.google.android.gms.common.api.internal.n.b((String) ((Map.Entry) obj).getKey(), (String) ((Map.Entry) obj2).getKey());
            default:
                return com.google.android.gms.common.api.internal.n.b(((jh.j) obj).f25967c.f22868a, ((jh.j) obj2).f25967c.f22868a);
        }
    }
}
