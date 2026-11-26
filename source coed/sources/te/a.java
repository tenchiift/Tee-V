package te;

import androidx.appcompat.view.menu.r;

/* JADX INFO: loaded from: classes.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f34430a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final byte[] f34431b;

    public a(int i10) {
        if (i10 < 1 || i10 > 256) {
            throw new IllegalArgumentException(r.f(i10, "Invalid distance: "));
        }
        this.f34430a = i10;
        this.f34431b = new byte[i10];
    }
}
