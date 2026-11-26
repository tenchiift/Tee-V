package r6;

import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import androidx.appcompat.widget.y;
import c5.n1;
import c5.p0;
import com.google.android.exoplayer2.Format;
import d7.j0;
import d7.p;
import d7.s;
import java.util.Collections;
import java.util.List;
import org.videolan.libvlc.media.MediaPlayer;

/* JADX INFO: loaded from: classes.dex */
public final class k extends com.google.android.exoplayer2.a implements Handler.Callback {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Handler f32085a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final n1.b f32086b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final g.a f32087c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final p0 f32088d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f32089e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public boolean f32090f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public boolean f32091g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f32092h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Format f32093i;
    public e j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public h f32094k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public i f32095l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public i f32096m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f32097n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public long f32098o;

    public k(n1.b bVar, Looper looper) {
        Handler handler;
        super(3);
        this.f32086b = bVar;
        if (looper == null) {
            handler = null;
        } else {
            int i10 = j0.f21513a;
            handler = new Handler(looper, this);
        }
        this.f32085a = handler;
        this.f32087c = g.f32081a;
        this.f32088d = new p0();
        this.f32098o = -9223372036854775807L;
    }

    public final long a() {
        if (this.f32097n == -1) {
            return Long.MAX_VALUE;
        }
        this.f32095l.getClass();
        if (this.f32097n >= this.f32095l.e()) {
            return Long.MAX_VALUE;
        }
        return this.f32095l.d(this.f32097n);
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:6:0x001d  */
    public final void b() {
        e aVar;
        byte b10 = 1;
        this.f32091g = true;
        Format format = this.f32093i;
        format.getClass();
        this.f32087c.getClass();
        String str = format.f9425l;
        int i10 = format.D;
        List<byte[]> list = format.f9427n;
        if (str != null) {
            switch (str.hashCode()) {
                case -1351681404:
                    if (!str.equals("application/dvbsubs")) {
                        b10 = -1;
                    } else {
                        b10 = 0;
                    }
                    break;
                case -1248334819:
                    if (!str.equals("application/pgs")) {
                        b10 = -1;
                    }
                    break;
                case -1026075066:
                    if (!str.equals("application/x-mp4-vtt")) {
                        b10 = -1;
                    } else {
                        b10 = 2;
                    }
                    break;
                case -1004728940:
                    if (!str.equals("text/vtt")) {
                        b10 = -1;
                    } else {
                        b10 = 3;
                    }
                    break;
                case 691401887:
                    if (!str.equals("application/x-quicktime-tx3g")) {
                        b10 = -1;
                    } else {
                        b10 = 4;
                    }
                    break;
                case 822864842:
                    if (!str.equals("text/x-ssa")) {
                        b10 = -1;
                    } else {
                        b10 = 5;
                    }
                    break;
                case 930165504:
                    if (!str.equals("application/x-mp4-cea-608")) {
                        b10 = -1;
                    } else {
                        b10 = 6;
                    }
                    break;
                case 1566015601:
                    if (!str.equals("application/cea-608")) {
                        b10 = -1;
                    } else {
                        b10 = 7;
                    }
                    break;
                case 1566016562:
                    if (!str.equals("application/cea-708")) {
                        b10 = -1;
                    } else {
                        b10 = 8;
                    }
                    break;
                case 1668750253:
                    if (!str.equals(MediaPlayer.MEDIA_MIMETYPE_TEXT_SUBRIP)) {
                        b10 = -1;
                    } else {
                        b10 = 9;
                    }
                    break;
                case 1693976202:
                    if (!str.equals("application/ttml+xml")) {
                        b10 = -1;
                    } else {
                        b10 = 10;
                    }
                    break;
                default:
                    b10 = -1;
                    break;
            }
            switch (b10) {
                case 0:
                    aVar = new t6.a(list);
                    break;
                case 1:
                    aVar = new u6.a();
                    break;
                case 2:
                    aVar = new a7.a();
                    break;
                case 3:
                    aVar = new a7.h();
                    break;
                case 4:
                    aVar = new z6.a(list);
                    break;
                case 5:
                    aVar = new w6.a(list);
                    break;
                case 6:
                case 7:
                    aVar = new s6.a(str, i10);
                    break;
                case 8:
                    aVar = new s6.c(i10, list);
                    break;
                case 9:
                    aVar = new x6.a();
                    break;
                case 10:
                    aVar = new y6.c();
                    break;
            }
            this.j = aVar;
            return;
        }
        throw new IllegalArgumentException(y.e("Attempted to create decoder for unsupported MIME type: ", str));
    }

    public final void c() {
        this.f32094k = null;
        this.f32097n = -1;
        i iVar = this.f32095l;
        if (iVar != null) {
            iVar.h();
            this.f32095l = null;
        }
        i iVar2 = this.f32096m;
        if (iVar2 != null) {
            iVar2.h();
            this.f32096m = null;
        }
    }

    @Override // c5.j1, c5.k1
    public final String getName() {
        return "TextRenderer";
    }

    @Override // android.os.Handler.Callback
    public final boolean handleMessage(Message message) {
        if (message.what != 0) {
            throw new IllegalStateException();
        }
        this.f32086b.e((List) message.obj);
        return true;
    }

    @Override // com.google.android.exoplayer2.a, c5.j1
    public final boolean isEnded() {
        return this.f32090f;
    }

    @Override // c5.j1
    public final boolean isReady() {
        return true;
    }

    @Override // com.google.android.exoplayer2.a
    public final void onDisabled() {
        this.f32093i = null;
        this.f32098o = -9223372036854775807L;
        List<a> list = Collections.EMPTY_LIST;
        Handler handler = this.f32085a;
        if (handler != null) {
            handler.obtainMessage(0, list).sendToTarget();
        } else {
            this.f32086b.e(list);
        }
        c();
        e eVar = this.j;
        eVar.getClass();
        eVar.release();
        this.j = null;
        this.f32092h = 0;
    }

    @Override // com.google.android.exoplayer2.a
    public final void onPositionReset(long j, boolean z10) {
        List<a> list = Collections.EMPTY_LIST;
        Handler handler = this.f32085a;
        if (handler != null) {
            handler.obtainMessage(0, list).sendToTarget();
        } else {
            this.f32086b.e(list);
        }
        this.f32089e = false;
        this.f32090f = false;
        this.f32098o = -9223372036854775807L;
        if (this.f32092h == 0) {
            c();
            e eVar = this.j;
            eVar.getClass();
            eVar.flush();
            return;
        }
        c();
        e eVar2 = this.j;
        eVar2.getClass();
        eVar2.release();
        this.j = null;
        this.f32092h = 0;
        b();
    }

    @Override // com.google.android.exoplayer2.a
    public final void onStreamChanged(Format[] formatArr, long j, long j10) {
        this.f32093i = formatArr[0];
        if (this.j != null) {
            this.f32092h = 1;
        } else {
            b();
        }
    }

    @Override // c5.j1
    public final void render(long j, long j10) throws f5.f {
        boolean z10;
        p0 p0Var = this.f32088d;
        if (isCurrentStreamFinal()) {
            long j11 = this.f32098o;
            if (j11 != -9223372036854775807L && j >= j11) {
                c();
                this.f32090f = true;
            }
        }
        if (this.f32090f) {
            return;
        }
        i iVar = this.f32096m;
        n1.b bVar = this.f32086b;
        Handler handler = this.f32085a;
        if (iVar == null) {
            e eVar = this.j;
            eVar.getClass();
            eVar.a(j);
            try {
                e eVar2 = this.j;
                eVar2.getClass();
                this.f32096m = (i) eVar2.dequeueOutputBuffer();
            } catch (f e10) {
                p.c("TextRenderer", "Subtitle decoding failed. streamFormat=" + this.f32093i, e10);
                List<a> list = Collections.EMPTY_LIST;
                if (handler != null) {
                    handler.obtainMessage(0, list).sendToTarget();
                } else {
                    bVar.e(list);
                }
                c();
                e eVar3 = this.j;
                eVar3.getClass();
                eVar3.release();
                this.j = null;
                this.f32092h = 0;
                b();
                return;
            }
        }
        if (getState() != 2) {
            return;
        }
        if (this.f32095l != null) {
            long jA = a();
            z10 = false;
            while (jA <= j) {
                this.f32097n++;
                jA = a();
                z10 = true;
            }
        } else {
            z10 = false;
        }
        i iVar2 = this.f32096m;
        if (iVar2 != null) {
            if (iVar2.g(4)) {
                if (!z10 && a() == Long.MAX_VALUE) {
                    if (this.f32092h == 2) {
                        c();
                        e eVar4 = this.j;
                        eVar4.getClass();
                        eVar4.release();
                        this.j = null;
                        this.f32092h = 0;
                        b();
                    } else {
                        c();
                        this.f32090f = true;
                    }
                }
            } else if (iVar2.f22724b <= j) {
                i iVar3 = this.f32095l;
                if (iVar3 != null) {
                    iVar3.h();
                }
                this.f32097n = iVar2.a(j);
                this.f32095l = iVar2;
                this.f32096m = null;
                z10 = true;
            }
        }
        if (z10) {
            this.f32095l.getClass();
            List<a> listB = this.f32095l.b(j);
            if (handler != null) {
                handler.obtainMessage(0, listB).sendToTarget();
            } else {
                bVar.e(listB);
            }
        }
        if (this.f32092h == 2) {
            return;
        }
        while (!this.f32089e) {
            try {
                h hVar = this.f32094k;
                if (hVar == null) {
                    e eVar5 = this.j;
                    eVar5.getClass();
                    hVar = (h) eVar5.dequeueInputBuffer();
                    if (hVar == null) {
                        return;
                    } else {
                        this.f32094k = hVar;
                    }
                }
                if (this.f32092h == 1) {
                    hVar.f22699a = 4;
                    e eVar6 = this.j;
                    eVar6.getClass();
                    eVar6.queueInputBuffer(hVar);
                    this.f32094k = null;
                    this.f32092h = 2;
                    return;
                }
                int source = readSource(p0Var, hVar, 0);
                if (source == -4) {
                    if (hVar.g(4)) {
                        this.f32089e = true;
                        this.f32091g = false;
                    } else {
                        Format format = p0Var.f5201b;
                        if (format == null) {
                            return;
                        }
                        hVar.f32082i = format.f9429p;
                        hVar.j();
                        this.f32091g &= !hVar.g(1);
                    }
                    if (!this.f32091g) {
                        e eVar7 = this.j;
                        eVar7.getClass();
                        eVar7.queueInputBuffer(hVar);
                        this.f32094k = null;
                    }
                } else if (source == -3) {
                    return;
                }
            } catch (f e11) {
                p.c("TextRenderer", "Subtitle decoding failed. streamFormat=" + this.f32093i, e11);
                List<a> list2 = Collections.EMPTY_LIST;
                if (handler != null) {
                    handler.obtainMessage(0, list2).sendToTarget();
                } else {
                    bVar.e(list2);
                }
                c();
                e eVar8 = this.j;
                eVar8.getClass();
                eVar8.release();
                this.j = null;
                this.f32092h = 0;
                b();
                return;
            }
        }
    }

    @Override // c5.k1
    public final int supportsFormat(Format format) {
        this.f32087c.getClass();
        String str = format.f9425l;
        if ("text/vtt".equals(str) || "text/x-ssa".equals(str) || "application/ttml+xml".equals(str) || "application/x-mp4-vtt".equals(str) || MediaPlayer.MEDIA_MIMETYPE_TEXT_SUBRIP.equals(str) || "application/x-quicktime-tx3g".equals(str) || "application/cea-608".equals(str) || "application/x-mp4-cea-608".equals(str) || "application/cea-708".equals(str) || "application/dvbsubs".equals(str) || "application/pgs".equals(str)) {
            return format.E == null ? 4 : 2;
        }
        return s.k(format.f9425l) ? 1 : 0;
    }
}
