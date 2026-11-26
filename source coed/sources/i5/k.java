package i5;

import com.google.android.exoplayer2.Format;
import com.google.android.exoplayer2.source.TrackGroup;

/* JADX INFO: loaded from: classes.dex */
public final class k implements b7.f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final TrackGroup f24339a;

    public k(TrackGroup trackGroup) {
        this.f24339a = trackGroup;
    }

    @Override // b7.f
    public final Format b(int i10) {
        d7.a.b(i10 == 0);
        return this.f24339a.f9689b[0];
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        return obj != null && k.class == obj.getClass() && this.f24339a == ((k) obj).f24339a;
    }

    public final int hashCode() {
        return System.identityHashCode(this.f24339a);
    }

    @Override // b7.f
    public final TrackGroup i() {
        throw null;
    }

    @Override // b7.f
    public final int length() {
        return 1;
    }

    @Override // b7.f
    public final int m(Format format) {
        return format == this.f24339a.f9689b[0] ? 0 : -1;
    }
}
