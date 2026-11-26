package a7;

import com.applovin.impl.e8;
import com.applovin.impl.f8;
import java.util.Comparator;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class j implements Comparator {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f462a;

    public /* synthetic */ j(int i10) {
        this.f462a = i10;
    }

    @Override // java.util.Comparator
    public final int compare(Object obj, Object obj2) {
        switch (this.f462a) {
            case 0:
                return Long.compare(((e) obj).f434b, ((e) obj2).f434b);
            default:
                return e8.a((f8) obj, (f8) obj2);
        }
    }
}
