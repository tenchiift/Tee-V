package com.google.android.exoplayer2.source.rtsp;

import android.os.Handler;
import android.os.HandlerThread;
import androidx.mediarouter.media.t;
import c5.c1;
import c7.x;
import com.applovin.impl.ia;
import j$.util.DesugarCollections;
import j$.util.Objects;
import java.io.ByteArrayOutputStream;
import java.io.Closeable;
import java.io.DataInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.Socket;
import java.nio.charset.Charset;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Map;
import java.util.regex.Matcher;
import q9.r;

/* JADX INFO: loaded from: classes.dex */
public final class g implements Closeable {

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final Charset f9909g = p9.c.f30913c;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final com.google.android.exoplayer2.source.rtsp.d.b f9910a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final x f9911b = new x("ExoPlayer:RtspMessageChannel:ReceiverLoader");

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Map<Integer, a> f9912c = DesugarCollections.synchronizedMap(new HashMap());

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public e f9913d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public Socket f9914e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public volatile boolean f9915f;

    public interface a {
        void g(byte[] bArr);
    }

    public final class b implements x.a<d> {
        @Override // c7.x.a
        public final x.b d(x.d dVar, long j, long j10, IOException iOException, int i10) {
            return x.f5511e;
        }

        @Override // c7.x.a
        public final /* bridge */ /* synthetic */ void m(x.d dVar, long j, long j10, boolean z10) {
        }

        @Override // c7.x.a
        public final /* bridge */ /* synthetic */ void p(x.d dVar, long j, long j10) {
        }
    }

    public static final class c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final ArrayList f9916a = new ArrayList();

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public int f9917b = 1;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public long f9918c;

        public static byte[] b(byte b10, DataInputStream dataInputStream) throws IOException {
            ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
            byte[] bArr = {b10, dataInputStream.readByte()};
            byteArrayOutputStream.write(bArr);
            while (true) {
                if (bArr[0] == 13 && bArr[1] == 10) {
                    return byteArrayOutputStream.toByteArray();
                }
                bArr[0] = bArr[1];
                byte b11 = dataInputStream.readByte();
                bArr[1] = b11;
                byteArrayOutputStream.write(b11);
            }
        }

        public final r<String> a(byte[] bArr) throws c1 {
            long j;
            d7.a.b(bArr.length >= 2 && bArr[bArr.length - 2] == 13 && bArr[bArr.length - 1] == 10);
            String str = new String(bArr, 0, bArr.length - 2, g.f9909g);
            ArrayList arrayList = this.f9916a;
            arrayList.add(str);
            int i10 = this.f9917b;
            if (i10 == 1) {
                if (!h.f9926a.matcher(str).matches() && !h.f9927b.matcher(str).matches()) {
                    return null;
                }
                this.f9917b = 2;
                return null;
            }
            if (i10 != 2) {
                throw new IllegalStateException();
            }
            try {
                Matcher matcher = h.f9928c.matcher(str);
                if (matcher.find()) {
                    String strGroup = matcher.group(1);
                    strGroup.getClass();
                    j = Long.parseLong(strGroup);
                } else {
                    j = -1;
                }
                if (j != -1) {
                    this.f9918c = j;
                }
                if (!str.isEmpty()) {
                    return null;
                }
                if (this.f9918c > 0) {
                    this.f9917b = 3;
                    return null;
                }
                r<String> rVarH = r.H(arrayList);
                arrayList.clear();
                this.f9917b = 1;
                this.f9918c = 0L;
                return rVarH;
            } catch (NumberFormatException e10) {
                throw c1.b(e10, str);
            }
        }
    }

    public final class d implements x.d {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final DataInputStream f9919a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final c f9920b = new c();

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public volatile boolean f9921c;

        public d(InputStream inputStream) {
            this.f9919a = new DataInputStream(inputStream);
        }

        /* JADX WARN: Code duplicated, block: B:35:0x009f  */
        @Override // c7.x.d
        public final void a() throws IOException {
            String str;
            while (!this.f9921c) {
                byte b10 = this.f9919a.readByte();
                if (b10 == 36) {
                    int unsignedByte = this.f9919a.readUnsignedByte();
                    int unsignedShort = this.f9919a.readUnsignedShort();
                    byte[] bArr = new byte[unsignedShort];
                    this.f9919a.readFully(bArr, 0, unsignedShort);
                    a aVar = g.this.f9912c.get(Integer.valueOf(unsignedByte));
                    if (aVar != null && !g.this.f9915f) {
                        aVar.g(bArr);
                    }
                } else if (g.this.f9915f) {
                    continue;
                } else {
                    com.google.android.exoplayer2.source.rtsp.d.b bVar = g.this.f9910a;
                    c cVar = this.f9920b;
                    DataInputStream dataInputStream = this.f9919a;
                    cVar.getClass();
                    r<String> rVarA = cVar.a(c.b(b10, dataInputStream));
                    while (rVarA == null) {
                        if (cVar.f9917b == 3) {
                            long j = cVar.f9918c;
                            if (j <= 0) {
                                throw new IllegalStateException("Expects a greater than zero Content-Length.");
                            }
                            int iA = s9.a.a(j);
                            d7.a.d(iA != -1);
                            byte[] bArr2 = new byte[iA];
                            dataInputStream.readFully(bArr2, 0, iA);
                            ArrayList arrayList = cVar.f9916a;
                            d7.a.d(cVar.f9917b == 3);
                            if (iA > 0) {
                                int i10 = iA - 1;
                                if (bArr2[i10] == 10) {
                                    if (iA > 1) {
                                        int i11 = iA - 2;
                                        if (bArr2[i11] == 13) {
                                            str = new String(bArr2, 0, i11, g.f9909g);
                                        } else {
                                            str = new String(bArr2, 0, i10, g.f9909g);
                                        }
                                    } else {
                                        str = new String(bArr2, 0, i10, g.f9909g);
                                    }
                                    arrayList.add(str);
                                    rVarA = r.H(arrayList);
                                    cVar.f9916a.clear();
                                    cVar.f9917b = 1;
                                    cVar.f9918c = 0L;
                                }
                            }
                            throw new IllegalArgumentException("Message body is empty or does not end with a LF.");
                        }
                        rVarA = cVar.a(c.b(dataInputStream.readByte(), dataInputStream));
                    }
                    bVar.f9870a.post(new t(5, bVar, rVarA));
                }
            }
        }

        @Override // c7.x.d
        public final void b() {
            this.f9921c = true;
        }
    }

    public final class e implements Closeable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final OutputStream f9923a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final HandlerThread f9924b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final Handler f9925c;

        public e(g gVar, OutputStream outputStream) {
            this.f9923a = outputStream;
            HandlerThread handlerThread = new HandlerThread("ExoPlayer:RtspMessageChannel:Sender");
            this.f9924b = handlerThread;
            handlerThread.start();
            this.f9925c = new Handler(handlerThread.getLooper());
        }

        @Override // java.io.Closeable, java.lang.AutoCloseable
        public final void close() {
            HandlerThread handlerThread = this.f9924b;
            Objects.requireNonNull(handlerThread);
            this.f9925c.post(new ia(handlerThread, 6));
            try {
                handlerThread.join();
            } catch (InterruptedException unused) {
                handlerThread.interrupt();
            }
        }
    }

    public g(com.google.android.exoplayer2.source.rtsp.d.b bVar) {
        this.f9910a = bVar;
    }

    public final void a(Socket socket) throws IOException {
        this.f9914e = socket;
        this.f9913d = new e(this, socket.getOutputStream());
        this.f9911b.f(new d(socket.getInputStream()), new b(), 0);
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public final void close() throws IOException {
        if (this.f9915f) {
            return;
        }
        try {
            e eVar = this.f9913d;
            if (eVar != null) {
                eVar.close();
            }
            this.f9911b.e(null);
            Socket socket = this.f9914e;
            if (socket != null) {
                socket.close();
            }
        } finally {
            this.f9915f = true;
        }
    }
}
