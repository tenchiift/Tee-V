package q0;

import android.net.Uri;

/* JADX INFO: loaded from: classes.dex */
public final class j {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Uri f31117a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f31118b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f31119c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final boolean f31120d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f31121e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final int f31122f;

    @Deprecated
    public j(Uri uri, int i10, int i11, boolean z10, int i12) {
        uri.getClass();
        this.f31117a = uri;
        this.f31118b = i10;
        this.f31119c = i11;
        this.f31120d = z10;
        this.f31121e = null;
        this.f31122f = i12;
    }

    public j(String str, String str2) {
        this.f31117a = new Uri.Builder().scheme("systemfont").authority(str).build();
        this.f31118b = 0;
        this.f31119c = 400;
        this.f31120d = false;
        this.f31121e = str2;
        this.f31122f = 0;
    }
}
