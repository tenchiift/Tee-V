package r7;

import com.google.android.gms.common.Feature;

/* JADX INFO: loaded from: classes.dex */
public final class j extends UnsupportedOperationException {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Feature f32115a;

    public j(Feature feature) {
        this.f32115a = feature;
    }

    @Override // java.lang.Throwable
    public final String getMessage() {
        return "Missing ".concat(String.valueOf(this.f32115a));
    }
}
