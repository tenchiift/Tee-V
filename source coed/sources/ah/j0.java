package ah;

import com.ctc.wstx.api.ReaderConfig;
import java.util.Comparator;

/* JADX INFO: loaded from: classes4.dex */
public final class j0 implements Comparator {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f851a;

    public /* synthetic */ j0(int i10) {
        this.f851a = i10;
    }

    @Override // java.util.Comparator
    public final int compare(Object obj, Object obj2) {
        switch (this.f851a) {
            case 0:
                return String.CASE_INSENSITIVE_ORDER.compare(((ng.c) obj).f29018b, ((ng.c) obj2).f29018b);
            default:
                fg.c cVar = ((jh.j) obj).f25967c;
                Integer numValueOf = Integer.valueOf((cVar.j * ReaderConfig.DEFAULT_MAX_ENTITY_COUNT) + (cVar.f22877k * 100) + cVar.f22879m);
                fg.c cVar2 = ((jh.j) obj2).f25967c;
                return com.google.android.gms.common.api.internal.n.b(numValueOf, Integer.valueOf((cVar2.j * ReaderConfig.DEFAULT_MAX_ENTITY_COUNT) + (cVar2.f22877k * 100) + cVar2.f22879m));
        }
    }
}
