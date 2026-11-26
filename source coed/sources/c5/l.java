package c5;

import android.content.Context;
import android.os.Handler;
import com.google.android.exoplayer2.ext.ffmpeg.FfmpegAudioRenderer;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public class l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f5086a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f5087b = 0;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f5088c;

    public l(Context context) {
        this.f5086a = context;
    }

    public final j1[] a(Handler handler, n1.b bVar, n1.b bVar2, n1.b bVar3, n1.b bVar4) {
        int i10;
        int i11;
        ArrayList arrayList = new ArrayList();
        boolean z10 = this.f5088c;
        pg.h hVar = (pg.h) this;
        Context context = this.f5086a;
        pg.k kVar = new pg.k(context, z10, handler, bVar);
        kVar.f31036j1 = hVar.f31025d;
        arrayList.add(kVar);
        pg.c cVar = hVar.f31026e;
        e5.t tVar = cVar == null ? new e5.t(e5.e.a(context), new e5.t.c(new e5.g[0])) : new e5.t(e5.e.a(context), new e5.t.c(cVar));
        int i12 = this.f5087b;
        arrayList.add(new e5.w(this.f5086a, this.f5088c, handler, bVar2, tVar));
        if (i12 != 0) {
            int size = arrayList.size();
            if (i12 == 2) {
                size--;
            }
            try {
                try {
                    i10 = size + 1;
                    try {
                        arrayList.add(size, (j1) Class.forName("com.google.android.exoplayer2.ext.opus.LibopusAudioRenderer").getConstructor(Handler.class, e5.l.class, e5.m.class).newInstance(handler, bVar2, tVar));
                        d7.p.d("DefaultRenderersFactory", "Loaded LibopusAudioRenderer.");
                    } catch (ClassNotFoundException unused) {
                        size = i10;
                        i10 = size;
                    }
                } catch (ClassNotFoundException unused2) {
                }
                try {
                    try {
                        i11 = i10 + 1;
                        try {
                            arrayList.add(i10, (j1) Class.forName("com.google.android.exoplayer2.ext.flac.LibflacAudioRenderer").getConstructor(Handler.class, e5.l.class, e5.m.class).newInstance(handler, bVar2, tVar));
                            d7.p.d("DefaultRenderersFactory", "Loaded LibflacAudioRenderer.");
                        } catch (ClassNotFoundException unused3) {
                            i10 = i11;
                            i11 = i10;
                        }
                    } catch (Exception e10) {
                        throw new RuntimeException("Error instantiating FLAC extension", e10);
                    }
                } catch (ClassNotFoundException unused4) {
                }
                try {
                    arrayList.add(i11, (j1) FfmpegAudioRenderer.class.getConstructor(Handler.class, e5.l.class, e5.m.class).newInstance(handler, bVar2, tVar));
                    d7.p.d("DefaultRenderersFactory", "Loaded FfmpegAudioRenderer.");
                } catch (ClassNotFoundException unused5) {
                } catch (Exception e11) {
                    throw new RuntimeException("Error instantiating FFmpeg extension", e11);
                }
            } catch (Exception e12) {
                throw new RuntimeException("Error instantiating Opus extension", e12);
            }
        }
        arrayList.add(new r6.k(bVar3, handler.getLooper()));
        arrayList.add(new com.google.android.exoplayer2.metadata.a(bVar4, handler.getLooper()));
        arrayList.add(new f7.b());
        return (j1[]) arrayList.toArray(new j1[0]);
    }
}
