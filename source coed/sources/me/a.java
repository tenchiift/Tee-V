package me;

import ee.d;
import java.io.DataInputStream;
import java.io.DataOutputStream;
import java.io.IOException;
import java.net.DatagramPacket;
import java.net.DatagramSocket;
import java.net.InetAddress;
import java.net.InetSocketAddress;
import java.net.Socket;
import java.util.ArrayList;
import java.util.logging.Level;
import java.util.logging.Logger;
import k7.c;

/* JADX INFO: loaded from: classes.dex */
public final class a extends c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final Logger f28281a = Logger.getLogger(a.class.getName());

    public static ce.a t(ce.a aVar, InetAddress inetAddress) throws Throwable {
        Socket socket;
        try {
            socket = new Socket();
            try {
                socket.connect(new InetSocketAddress(inetAddress, 53), 5000);
                socket.setSoTimeout(5000);
                DataOutputStream dataOutputStream = new DataOutputStream(socket.getOutputStream());
                byte[] bArrE = aVar.e();
                DataOutputStream dataOutputStream2 = new DataOutputStream(dataOutputStream);
                dataOutputStream2.writeShort(bArrE.length);
                dataOutputStream2.write(bArrE);
                dataOutputStream.flush();
                DataInputStream dataInputStream = new DataInputStream(socket.getInputStream());
                int unsignedShort = dataInputStream.readUnsignedShort();
                byte[] bArr = new byte[unsignedShort];
                for (int i10 = 0; i10 < unsignedShort; i10 += dataInputStream.read(bArr, i10, unsignedShort - i10)) {
                }
                ce.a aVar2 = new ce.a(bArr);
                if (aVar2.f5795a != aVar.f5795a) {
                    throw new yd.c.b(aVar, aVar2);
                }
                socket.close();
                return aVar2;
            } catch (Throwable th2) {
                th = th2;
                if (socket != null) {
                    socket.close();
                }
                throw th;
            }
        } catch (Throwable th3) {
            th = th3;
            socket = null;
        }
    }

    public static ce.a u(ce.a aVar, InetAddress inetAddress) throws Throwable {
        DatagramSocket datagramSocket;
        byte[] bArrE = aVar.e();
        DatagramPacket datagramPacket = new DatagramPacket(bArrE, bArrE.length, inetAddress, 53);
        byte[] bArr = new byte[1232];
        try {
            datagramSocket = new DatagramSocket();
            try {
                datagramSocket.setSoTimeout(5000);
                datagramSocket.send(datagramPacket);
                DatagramPacket datagramPacket2 = new DatagramPacket(bArr, 1232);
                datagramSocket.receive(datagramPacket2);
                ce.a aVar2 = new ce.a(datagramPacket2.getData());
                if (aVar2.f5795a != aVar.f5795a) {
                    throw new yd.c.b(aVar, aVar2);
                }
                datagramSocket.close();
                return aVar2;
            } catch (Throwable th2) {
                th = th2;
                if (datagramSocket != null) {
                    datagramSocket.close();
                }
                throw th;
            }
        } catch (Throwable th3) {
            th = th3;
            datagramSocket = null;
        }
    }

    public final d s(ce.a aVar, InetAddress inetAddress) throws IOException {
        ce.a aVarT;
        ArrayList arrayList = new ArrayList(2);
        try {
            aVarT = u(aVar, inetAddress);
        } catch (IOException e10) {
            arrayList.add(e10);
            aVarT = null;
        }
        if (aVarT != null && !aVarT.f5800f) {
            return new d(aVarT);
        }
        f28281a.log(Level.FINE, "Fallback to TCP because {0}", new Object[]{aVarT != null ? "response is truncated" : arrayList.get(0)});
        try {
            aVarT = t(aVar, inetAddress);
        } catch (IOException e11) {
            arrayList.add(e11);
            ne.d.a(arrayList);
        }
        return new d(aVarT);
    }
}
