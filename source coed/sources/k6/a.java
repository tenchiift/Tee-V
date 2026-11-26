package k6;

import j$.util.DesugarCollections;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f26235a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f26236b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final List<j> f26237c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final List<e> f26238d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final List<e> f26239e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final List<e> f26240f;

    public a(int i10, int i11, ArrayList arrayList, List list, List list2, List list3) {
        this.f26235a = i10;
        this.f26236b = i11;
        this.f26237c = DesugarCollections.unmodifiableList(arrayList);
        this.f26238d = DesugarCollections.unmodifiableList(list);
        this.f26239e = DesugarCollections.unmodifiableList(list2);
        this.f26240f = DesugarCollections.unmodifiableList(list3);
    }
}
