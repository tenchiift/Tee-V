package jg;

import java.util.Comparator;

/* JADX INFO: loaded from: classes4.dex */
public final class z1 implements Comparator {
    /* JADX WARN: Multi-variable type inference failed */
    @Override // java.util.Comparator
    public final int compare(T t10, T t11) {
        fg.c cVar = ((jh.j) t10).f25967c;
        Integer numValueOf = Integer.valueOf((cVar.f22877k * 100) + (cVar.j * 10000) + cVar.f22879m);
        fg.c cVar2 = ((jh.j) t11).f25967c;
        return com.google.android.gms.common.api.internal.n.b(numValueOf, Integer.valueOf((cVar2.f22877k * 100) + (cVar2.j * 10000) + cVar2.f22879m));
    }
}
