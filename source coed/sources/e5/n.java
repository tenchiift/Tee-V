package e5;

import android.media.AudioTimestamp;
import android.media.AudioTrack;
import d7.j0;

/* JADX INFO: loaded from: classes.dex */
public final class n {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final a f22221a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f22222b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public long f22223c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public long f22224d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public long f22225e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public long f22226f;

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final AudioTrack f22227a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final AudioTimestamp f22228b = new AudioTimestamp();

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public long f22229c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public long f22230d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public long f22231e;

        public a(AudioTrack audioTrack) {
            this.f22227a = audioTrack;
        }
    }

    public n(AudioTrack audioTrack) {
        if (j0.f21513a >= 19) {
            this.f22221a = new a(audioTrack);
            a();
        } else {
            this.f22221a = null;
            b(3);
        }
    }

    public final void a() {
        if (this.f22221a != null) {
            b(0);
        }
    }

    public final void b(int i10) {
        this.f22222b = i10;
        if (i10 == 0) {
            this.f22225e = 0L;
            this.f22226f = -1L;
            this.f22223c = System.nanoTime() / 1000;
            this.f22224d = 10000L;
            return;
        }
        if (i10 == 1) {
            this.f22224d = 10000L;
            return;
        }
        if (i10 == 2 || i10 == 3) {
            this.f22224d = 10000000L;
        } else {
            if (i10 != 4) {
                throw new IllegalStateException();
            }
            this.f22224d = 500000L;
        }
    }
}
