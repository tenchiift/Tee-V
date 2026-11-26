package b7;

import com.google.android.exoplayer2.Format;
import java.util.Comparator;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class a implements Comparator {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f4549a;

    @Override // java.util.Comparator
    public final int compare(Object obj, Object obj2) {
        switch (this.f4549a) {
            case 0:
                return ((Format) obj2).f9422h - ((Format) obj).f9422h;
            default:
                k6.b bVar = (k6.b) obj;
                k6.b bVar2 = (k6.b) obj2;
                int iCompare = Integer.compare(bVar.f26243c, bVar2.f26243c);
                return iCompare != 0 ? iCompare : bVar.f26242b.compareTo(bVar2.f26242b);
        }
    }
}
