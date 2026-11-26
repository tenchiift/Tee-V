package wc;

import com.unity3d.services.core.network.domain.CleanupDirectory$invoke$$inlined$sortedBy$1;
import java.util.ArrayList;
import java.util.Iterator;

/* JADX INFO: loaded from: classes3.dex */
public final class p implements h {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ dc.r f36265a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ CleanupDirectory$invoke$$inlined$sortedBy$1 f36266b;

    public p(dc.r rVar, CleanupDirectory$invoke$$inlined$sortedBy$1 cleanupDirectory$invoke$$inlined$sortedBy$1) {
        this.f36265a = rVar;
        this.f36266b = cleanupDirectory$invoke$$inlined$sortedBy$1;
    }

    @Override // wc.h
    public final Iterator<Object> iterator() {
        ArrayList arrayListG = q.G(this.f36265a);
        dc.p.S(arrayListG, this.f36266b);
        return arrayListG.iterator();
    }
}
