package c7;

import android.net.Uri;
import java.io.IOException;
import java.net.DatagramPacket;
import java.net.DatagramSocket;
import java.net.InetAddress;
import java.net.InetSocketAddress;
import java.net.MulticastSocket;
import java.net.SocketTimeoutException;

/* JADX INFO: loaded from: classes.dex */
public final class d0 extends e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f5386e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final byte[] f5387f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final DatagramPacket f5388g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Uri f5389h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public DatagramSocket f5390i;
    public MulticastSocket j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public InetAddress f5391k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public InetSocketAddress f5392l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public boolean f5393m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f5394n;

    public static final class a extends j {
    }

    public d0(int i10, int i11) {
        super(true);
        this.f5386e = i11;
        byte[] bArr = new byte[i10];
        this.f5387f = bArr;
        this.f5388g = new DatagramPacket(bArr, 0, i10);
    }

    @Override // c7.i
    public final void close() {
        this.f5389h = null;
        MulticastSocket multicastSocket = this.j;
        if (multicastSocket != null) {
            try {
                multicastSocket.leaveGroup(this.f5391k);
            } catch (IOException unused) {
            }
            this.j = null;
        }
        DatagramSocket datagramSocket = this.f5390i;
        if (datagramSocket != null) {
            datagramSocket.close();
            this.f5390i = null;
        }
        this.f5391k = null;
        this.f5392l = null;
        this.f5394n = 0;
        if (this.f5393m) {
            this.f5393m = false;
            r();
        }
    }

    @Override // c7.i
    public final Uri getUri() {
        return this.f5389h;
    }

    @Override // c7.i
    public final long m(l lVar) throws a {
        Uri uri = lVar.f5414a;
        this.f5389h = uri;
        String host = uri.getHost();
        int port = this.f5389h.getPort();
        s(lVar);
        try {
            this.f5391k = InetAddress.getByName(host);
            this.f5392l = new InetSocketAddress(this.f5391k, port);
            if (this.f5391k.isMulticastAddress()) {
                MulticastSocket multicastSocket = new MulticastSocket(this.f5392l);
                this.j = multicastSocket;
                multicastSocket.joinGroup(this.f5391k);
                this.f5390i = this.j;
            } else {
                this.f5390i = new DatagramSocket(this.f5392l);
            }
            this.f5390i.setSoTimeout(this.f5386e);
            this.f5393m = true;
            t(lVar);
            return -1L;
        } catch (IOException e10) {
            throw new a(e10, 2001);
        } catch (SecurityException e11) {
            throw new a(e11, 2006);
        }
    }

    @Override // c7.g
    public final int read(byte[] bArr, int i10, int i11) throws a {
        if (i11 == 0) {
            return 0;
        }
        int i12 = this.f5394n;
        DatagramPacket datagramPacket = this.f5388g;
        if (i12 == 0) {
            try {
                this.f5390i.receive(datagramPacket);
                int length = datagramPacket.getLength();
                this.f5394n = length;
                q(length);
            } catch (SocketTimeoutException e10) {
                throw new a(e10, 2002);
            } catch (IOException e11) {
                throw new a(e11, 2001);
            }
        }
        int length2 = datagramPacket.getLength();
        int i13 = this.f5394n;
        int iMin = Math.min(i13, i11);
        System.arraycopy(this.f5387f, length2 - i13, bArr, i10, iMin);
        this.f5394n -= iMin;
        return iMin;
    }
}
