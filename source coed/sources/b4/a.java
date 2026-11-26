package b4;

import android.util.SparseArray;
import androidx.appcompat.view.menu.r;
import java.util.EnumMap;
import p3.c;

/* JADX INFO: loaded from: classes.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final SparseArray<c> f4442a = new SparseArray<>();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final EnumMap<c, Integer> f4443b;

    static {
        EnumMap<c, Integer> enumMap = new EnumMap<>(c.class);
        f4443b = enumMap;
        enumMap.put(c.f30779a, 0);
        enumMap.put(c.f30780b, 1);
        enumMap.put(c.f30781c, 2);
        for (K k10 : enumMap.keySet()) {
            f4442a.append(f4443b.get(k10).intValue(), k10);
        }
    }

    public static int a(c cVar) {
        Integer num = f4443b.get(cVar);
        if (num != null) {
            return num.intValue();
        }
        throw new IllegalStateException("PriorityMapping is missing known Priority value " + cVar);
    }

    public static c b(int i10) {
        c cVar = f4442a.get(i10);
        if (cVar != null) {
            return cVar;
        }
        throw new IllegalArgumentException(r.f(i10, "Unknown Priority for value "));
    }
}
