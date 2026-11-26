package lg;

import ag.d;
import ag.x;
import android.util.SparseArray;
import defpackage.nl;

/* JADX INFO: loaded from: classes4.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final x<SparseArray<String>> f27900a = new x(new d(11));

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static volatile boolean f27901b;

    /* JADX WARN: Multi-variable type inference failed */
    public static String a(int i10) {
        nl.f29247a.getClass();
        SparseArray sparseArray = (SparseArray) f27900a.f621b.get();
        String str = (String) sparseArray.get(i10);
        if (!f27901b && str != null) {
            return str;
        }
        String strA = nl.a(i10);
        sparseArray.put(i10, strA);
        return strA;
    }
}
