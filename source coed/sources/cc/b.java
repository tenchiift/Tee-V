package cc;

import java.io.Serializable;
import okhttp3.OkHttpClient;

/* JADX INFO: loaded from: classes3.dex */
public final class b implements e, Serializable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final T f5583a;

    /* JADX WARN: Multi-variable type inference failed */
    public b(OkHttpClient okHttpClient) {
        this.f5583a = okHttpClient;
    }

    @Override // cc.e
    public final T getValue() {
        return this.f5583a;
    }

    public final String toString() {
        return String.valueOf(this.f5583a);
    }
}
