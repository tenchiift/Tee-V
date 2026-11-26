package oh;

import java.util.Comparator;
import java.util.Locale;

/* JADX INFO: loaded from: classes4.dex */
public final class c0 implements Comparator {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ b0 f30160a;

    public c0(b0 b0Var) {
        this.f30160a = b0Var;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // java.util.Comparator
    public final int compare(T t10, T t11) {
        b0 b0Var = this.f30160a;
        String strO = b0.o(b0Var, (ng.c) t10);
        if (strO.length() != 0) {
            strO = strO.toLowerCase(Locale.getDefault());
        }
        String strO2 = b0.o(b0Var, (ng.c) t11);
        if (strO2.length() != 0) {
            strO2 = strO2.toLowerCase(Locale.getDefault());
        }
        return com.google.android.gms.common.api.internal.n.b(strO, strO2);
    }
}
