package l2;

import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import k2.r;

/* JADX INFO: loaded from: classes.dex */
public final class f extends k7.c {

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final String f27084g = k2.k.e("WorkContinuationImpl");

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final j f27085a;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final List<? extends r> f27087c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final ArrayList f27088d;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public boolean f27090f;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final k2.f f27086b = k2.f.f26163a;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final ArrayList f27089e = new ArrayList();

    public f(j jVar, List<? extends r> list) {
        this.f27085a = jVar;
        this.f27087c = list;
        this.f27088d = new ArrayList(list.size());
        for (int i10 = 0; i10 < list.size(); i10++) {
            String string = list.get(i10).f26195a.toString();
            this.f27088d.add(string);
            this.f27089e.add(string);
        }
    }

    public static HashSet s(f fVar) {
        HashSet hashSet = new HashSet();
        fVar.getClass();
        return hashSet;
    }
}
