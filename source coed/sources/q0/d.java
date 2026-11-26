package q0;

import android.content.Context;
import j$.util.DesugarCollections;
import j$.util.Objects;
import java.util.ArrayList;
import java.util.concurrent.Callable;

/* JADX INFO: loaded from: classes.dex */
public final class d implements Callable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ String f31099a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Context f31100b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ c f31101c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ int f31102d;

    public d(String str, Context context, c cVar, int i10) {
        this.f31099a = str;
        this.f31100b = context;
        this.f31101c = cVar;
        this.f31102d = i10;
    }

    @Override // java.util.concurrent.Callable
    public final Object call() throws Exception {
        Object[] objArr = {this.f31101c};
        ArrayList arrayList = new ArrayList(1);
        Object obj = objArr[0];
        Objects.requireNonNull(obj);
        arrayList.add(obj);
        return h.b(this.f31100b, this.f31102d, DesugarCollections.unmodifiableList(arrayList), this.f31099a);
    }
}
