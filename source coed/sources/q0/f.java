package q0;

import android.content.Context;
import java.util.ArrayList;
import java.util.concurrent.Callable;

/* JADX INFO: loaded from: classes.dex */
public final class f implements Callable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ String f31104a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Context f31105b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ ArrayList f31106c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ int f31107d;

    public f(String str, Context context, ArrayList arrayList, int i10) {
        this.f31104a = str;
        this.f31105b = context;
        this.f31106c = arrayList;
        this.f31107d = i10;
    }

    @Override // java.util.concurrent.Callable
    public final Object call() throws Exception {
        try {
            String str = this.f31104a;
            return h.b(this.f31105b, this.f31107d, this.f31106c, str);
        } catch (Throwable unused) {
            return new h.a(-3);
        }
    }
}
