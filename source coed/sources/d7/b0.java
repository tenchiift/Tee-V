package d7;

import android.os.SystemClock;
import com.google.android.exoplayer2.source.dash.DashMediaSource;
import java.io.IOException;
import java.net.DatagramPacket;
import java.net.DatagramSocket;
import java.net.InetAddress;
import java.util.Arrays;
import java.util.ConcurrentModificationException;

/* JADX INFO: loaded from: classes.dex */
public final class b0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final Object f21466a = new Object();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final Object f21467b = new Object();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static boolean f21468c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static long f21469d;

    public static final class a implements c7.x.a<c7.x.d> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final DashMediaSource.a f21470a;

        public a(DashMediaSource.a aVar) {
            this.f21470a = aVar;
        }

        @Override // c7.x.a
        public final c7.x.b d(c7.x.d dVar, long j, long j10, IOException iOException, int i10) {
            DashMediaSource dashMediaSource = DashMediaSource.this;
            p.c("DashMediaSource", "Failed to resolve time offset.", iOException);
            dashMediaSource.y(true);
            return c7.x.f5511e;
        }

        @Override // c7.x.a
        public final void m(c7.x.d dVar, long j, long j10, boolean z10) {
        }

        @Override // c7.x.a
        public final void p(c7.x.d dVar, long j, long j10) {
            boolean z10;
            DashMediaSource.a aVar = this.f21470a;
            synchronized (b0.f21467b) {
                z10 = b0.f21468c;
            }
            if (z10) {
                aVar.a();
                return;
            }
            IOException iOException = new IOException(new ConcurrentModificationException());
            DashMediaSource dashMediaSource = DashMediaSource.this;
            p.c("DashMediaSource", "Failed to resolve time offset.", iOException);
            dashMediaSource.y(true);
        }
    }

    public static final class b implements c7.x.d {
        @Override // c7.x.d
        public final void a() throws IOException {
            synchronized (b0.f21466a) {
                Object obj = b0.f21467b;
                synchronized (obj) {
                    if (b0.f21468c) {
                        return;
                    }
                    long jA = b0.a();
                    synchronized (obj) {
                        b0.f21469d = jA;
                        b0.f21468c = true;
                    }
                }
            }
        }

        @Override // c7.x.d
        public final void b() {
        }
    }

    public static long a() throws Throwable {
        DatagramSocket datagramSocket;
        char c10;
        synchronized (f21467b) {
        }
        InetAddress byName = InetAddress.getByName("time.android.com");
        DatagramSocket datagramSocket2 = new DatagramSocket();
        try {
            datagramSocket2.setSoTimeout(10000);
            byte[] bArr = new byte[48];
            DatagramPacket datagramPacket = new DatagramPacket(bArr, 48, byName, 123);
            bArr[0] = 27;
            long jCurrentTimeMillis = System.currentTimeMillis();
            long jElapsedRealtime = SystemClock.elapsedRealtime();
            if (jCurrentTimeMillis == 0) {
                Arrays.fill(bArr, 40, 48, (byte) 0);
                c10 = 0;
            } else {
                long j = jCurrentTimeMillis / 1000;
                Long.signum(j);
                long j10 = jCurrentTimeMillis - (j * 1000);
                long j11 = j + 2208988800L;
                c10 = 0;
                bArr[40] = (byte) (j11 >> 24);
                bArr[41] = (byte) (j11 >> 16);
                bArr[42] = (byte) (j11 >> 8);
                bArr[43] = (byte) j11;
                long j12 = (j10 * 4294967296L) / 1000;
                bArr[44] = (byte) (j12 >> 24);
                bArr[45] = (byte) (j12 >> 16);
                bArr[46] = (byte) (j12 >> 8);
                bArr[47] = (byte) (Math.random() * 255.0d);
            }
            datagramSocket2.send(datagramPacket);
            datagramSocket2.receive(new DatagramPacket(bArr, 48));
            long jElapsedRealtime2 = SystemClock.elapsedRealtime();
            long j13 = (jElapsedRealtime2 - jElapsedRealtime) + jCurrentTimeMillis;
            byte b10 = bArr[c10];
            byte b11 = (byte) ((b10 >> 6) & 3);
            byte b12 = (byte) (b10 & 7);
            int i10 = bArr[1] & 255;
            long jD = d(24, bArr);
            long jD2 = d(32, bArr);
            datagramSocket = datagramSocket2;
            try {
                long jD3 = d(40, bArr);
                b(b11, b12, i10, jD3);
                long j14 = (j13 + (((jD3 - j13) + (jD2 - jD)) / 2)) - jElapsedRealtime2;
                datagramSocket.close();
                return j14;
            } catch (Throwable th2) {
                th = th2;
                Throwable th3 = th;
                try {
                    datagramSocket.close();
                    throw th3;
                } catch (Throwable th4) {
                    th3.addSuppressed(th4);
                    throw th3;
                }
            }
        } catch (Throwable th5) {
            th = th5;
            datagramSocket = datagramSocket2;
        }
    }

    public static void b(byte b10, byte b11, int i10, long j) throws IOException {
        if (b10 == 3) {
            throw new IOException("SNTP: Unsynchronized server");
        }
        if (b11 != 4 && b11 != 5) {
            throw new IOException(androidx.appcompat.view.menu.r.f(b11, "SNTP: Untrusted mode: "));
        }
        if (i10 == 0 || i10 > 15) {
            throw new IOException(androidx.appcompat.view.menu.r.f(i10, "SNTP: Untrusted stratum: "));
        }
        if (j == 0) {
            throw new IOException("SNTP: Zero transmitTime");
        }
    }

    public static long c(int i10, byte[] bArr) {
        int i11 = bArr[i10];
        int i12 = bArr[i10 + 1];
        int i13 = bArr[i10 + 2];
        int i14 = bArr[i10 + 3];
        if ((i11 & 128) == 128) {
            i11 = (i11 & 127) + 128;
        }
        if ((i12 & 128) == 128) {
            i12 = (i12 & 127) + 128;
        }
        if ((i13 & 128) == 128) {
            i13 = (i13 & 127) + 128;
        }
        if ((i14 & 128) == 128) {
            i14 = (i14 & 127) + 128;
        }
        return (((long) i11) << 24) + (((long) i12) << 16) + (((long) i13) << 8) + ((long) i14);
    }

    public static long d(int i10, byte[] bArr) {
        long jC = c(i10, bArr);
        long jC2 = c(i10 + 4, bArr);
        if (jC == 0 && jC2 == 0) {
            return 0L;
        }
        return ((jC2 * 1000) / 4294967296L) + ((jC - 2208988800L) * 1000);
    }
}
