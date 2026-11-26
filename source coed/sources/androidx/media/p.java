package androidx.media;

import android.media.VolumeProvider;
import android.os.Build;

/* JADX INFO: loaded from: classes.dex */
public abstract class p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f3095a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f3096b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final String f3097c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f3098d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public VolumeProvider f3099e;

    public p(int i10, String str, int i11, int i12) {
        this.f3095a = i10;
        this.f3096b = i11;
        this.f3098d = i12;
        this.f3097c = str;
    }

    public final VolumeProvider a() {
        p pVar;
        if (this.f3099e != null) {
            pVar = this;
        } else if (Build.VERSION.SDK_INT >= 30) {
            pVar = this;
            pVar.f3099e = new n(pVar, this.f3095a, this.f3096b, this.f3098d, this.f3097c);
        } else {
            pVar = this;
            pVar.f3099e = new o(this, pVar.f3095a, pVar.f3096b, pVar.f3098d);
        }
        return pVar.f3099e;
    }
}
