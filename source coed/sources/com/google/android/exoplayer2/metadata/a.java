package com.google.android.exoplayer2.metadata;

import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import c5.n1;
import c5.p0;
import com.google.android.exoplayer2.Format;
import d7.j0;
import java.nio.ByteBuffer;
import java.util.ArrayList;
import k7.c;
import y5.b;

/* JADX INFO: loaded from: classes.dex */
public final class a extends com.google.android.exoplayer2.a implements Handler.Callback {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final y5.a.C0394a f9549a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final n1.b f9550b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Handler f9551c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final b f9552d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public c f9553e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public boolean f9554f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public boolean f9555g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public long f9556h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public long f9557i;
    public Metadata j;

    public a(n1.b bVar, Looper looper) {
        Handler handler;
        super(5);
        this.f9550b = bVar;
        if (looper == null) {
            handler = null;
        } else {
            int i10 = j0.f21513a;
            handler = new Handler(looper, this);
        }
        this.f9551c = handler;
        this.f9549a = y5.a.f37079a;
        this.f9552d = new b();
        this.f9557i = -9223372036854775807L;
    }

    /* JADX WARN: Code duplicated, block: B:12:0x0040  */
    public final void a(Metadata metadata, ArrayList arrayList) {
        int i10 = 0;
        while (true) {
            Metadata.Entry[] entryArr = metadata.f9548a;
            if (i10 >= entryArr.length) {
                return;
            }
            Format formatP = entryArr[i10].p();
            if (formatP != null) {
                y5.a.C0394a c0394a = this.f9549a;
                if (c0394a.b(formatP)) {
                    c cVarA = c0394a.a(formatP);
                    byte[] bArrF = entryArr[i10].F();
                    bArrF.getClass();
                    b bVar = this.f9552d;
                    bVar.f();
                    bVar.i(bArrF.length);
                    ByteBuffer byteBuffer = bVar.f22713c;
                    int i11 = j0.f21513a;
                    byteBuffer.put(bArrF);
                    bVar.j();
                    Metadata metadataH = cVarA.h(bVar);
                    if (metadataH != null) {
                        a(metadataH, arrayList);
                    }
                } else {
                    arrayList.add(entryArr[i10]);
                }
            } else {
                arrayList.add(entryArr[i10]);
            }
            i10++;
        }
    }

    @Override // c5.j1, c5.k1
    public final String getName() {
        return "MetadataRenderer";
    }

    @Override // android.os.Handler.Callback
    public final boolean handleMessage(Message message) {
        if (message.what != 0) {
            throw new IllegalStateException();
        }
        this.f9550b.r((Metadata) message.obj);
        return true;
    }

    @Override // com.google.android.exoplayer2.a, c5.j1
    public final boolean isEnded() {
        return this.f9555g;
    }

    @Override // c5.j1
    public final boolean isReady() {
        return true;
    }

    @Override // com.google.android.exoplayer2.a
    public final void onDisabled() {
        this.j = null;
        this.f9557i = -9223372036854775807L;
        this.f9553e = null;
    }

    @Override // com.google.android.exoplayer2.a
    public final void onPositionReset(long j, boolean z10) {
        this.j = null;
        this.f9557i = -9223372036854775807L;
        this.f9554f = false;
        this.f9555g = false;
    }

    @Override // com.google.android.exoplayer2.a
    public final void onStreamChanged(Format[] formatArr, long j, long j10) {
        this.f9553e = this.f9549a.a(formatArr[0]);
    }

    @Override // c5.j1
    public final void render(long j, long j10) {
        boolean z10 = true;
        while (z10) {
            if (!this.f9554f && this.j == null) {
                b bVar = this.f9552d;
                bVar.f();
                p0 formatHolder = getFormatHolder();
                int source = readSource(formatHolder, bVar, 0);
                if (source == -4) {
                    if (bVar.g(4)) {
                        this.f9554f = true;
                    } else {
                        bVar.f37080i = this.f9556h;
                        bVar.j();
                        c cVar = this.f9553e;
                        int i10 = j0.f21513a;
                        Metadata metadataH = cVar.h(bVar);
                        if (metadataH != null) {
                            ArrayList arrayList = new ArrayList(metadataH.f9548a.length);
                            a(metadataH, arrayList);
                            if (!arrayList.isEmpty()) {
                                this.j = new Metadata(arrayList);
                                this.f9557i = bVar.f22715e;
                            }
                        }
                    }
                } else if (source == -5) {
                    Format format = formatHolder.f5201b;
                    format.getClass();
                    this.f9556h = format.f9429p;
                }
            }
            Metadata metadata = this.j;
            if (metadata == null || this.f9557i > j) {
                z10 = false;
            } else {
                Handler handler = this.f9551c;
                if (handler != null) {
                    handler.obtainMessage(0, metadata).sendToTarget();
                } else {
                    this.f9550b.r(metadata);
                }
                this.j = null;
                this.f9557i = -9223372036854775807L;
                z10 = true;
            }
            if (this.f9554f && this.j == null) {
                this.f9555g = true;
            }
        }
    }

    @Override // c5.k1
    public final int supportsFormat(Format format) {
        if (this.f9549a.b(format)) {
            return format.E == null ? 4 : 2;
        }
        return 0;
    }
}
