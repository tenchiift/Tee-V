package vh;

import java.util.ArrayList;

/* JADX INFO: loaded from: classes4.dex */
public final class n1 implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ ArrayList<String> f35944a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ String f35945b;

    public n1(String str, ArrayList arrayList) {
        this.f35944a = arrayList;
        this.f35945b = str;
    }

    @Override // pc.l
    public final Object invoke(Object obj) {
        ((sh.h.c) obj).a(this.f35944a.contains(this.f35945b));
        return cc.r.f5602a;
    }
}
