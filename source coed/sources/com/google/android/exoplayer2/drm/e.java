package com.google.android.exoplayer2.drm;

import android.os.Looper;
import androidx.appcompat.app.s;
import com.google.android.exoplayer2.Format;
import h5.n;
import h5.o;

/* JADX INFO: loaded from: classes.dex */
public interface e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final a f9533a = new a();

    public class a implements e {
        @Override // com.google.android.exoplayer2.drm.e
        public final c a(Looper looper, d.a aVar, Format format) {
            if (format.f9428o == null) {
                return null;
            }
            return new g(new c.a(new n(), 6001));
        }

        @Override // com.google.android.exoplayer2.drm.e
        public final /* synthetic */ b b(Looper looper, d.a aVar, Format format) {
            return b.Y8;
        }

        @Override // com.google.android.exoplayer2.drm.e
        public final Class<o> c(Format format) {
            if (format.f9428o != null) {
                return o.class;
            }
            return null;
        }

        @Override // com.google.android.exoplayer2.drm.e
        public final /* synthetic */ void j() {
        }

        @Override // com.google.android.exoplayer2.drm.e
        public final /* synthetic */ void release() {
        }
    }

    public interface b {
        public static final s Y8 = new s(9);

        void release();
    }

    c a(Looper looper, d.a aVar, Format format);

    b b(Looper looper, d.a aVar, Format format);

    Class<? extends h5.i> c(Format format);

    void j();

    void release();
}
