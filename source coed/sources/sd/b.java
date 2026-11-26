package sd;

import cc.j;
import java.net.Inet4Address;
import java.net.Inet6Address;
import java.net.InetAddress;
import java.net.InterfaceAddress;
import java.net.NetworkInterface;
import java.net.SocketException;
import java.nio.ByteBuffer;
import java.nio.ShortBuffer;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public final class b {
    public static final boolean a(NetworkInterface networkInterface) {
        List<InterfaceAddress> interfaceAddresses = networkInterface.getInterfaceAddresses();
        if ((interfaceAddresses instanceof Collection) && interfaceAddresses.isEmpty()) {
            return false;
        }
        Iterator<T> it = interfaceAddresses.iterator();
        while (it.hasNext()) {
            if (((InterfaceAddress) it.next()).getAddress() instanceof Inet4Address) {
                return true;
            }
        }
        return false;
    }

    public static final boolean b(NetworkInterface networkInterface) {
        List<InterfaceAddress> interfaceAddresses = networkInterface.getInterfaceAddresses();
        if ((interfaceAddresses instanceof Collection) && interfaceAddresses.isEmpty()) {
            return false;
        }
        Iterator<T> it = interfaceAddresses.iterator();
        while (it.hasNext()) {
            InetAddress address = ((InterfaceAddress) it.next()).getAddress();
            if ((address instanceof Inet6Address) && ((Inet6Address) address).isLinkLocalAddress()) {
                return true;
            }
        }
        return false;
    }

    public static final boolean c(NetworkInterface networkInterface) {
        try {
            return !networkInterface.isLoopback() && networkInterface.isUp() && networkInterface.supportsMulticast();
        } catch (SocketException unused) {
        }
    }

    public static final String d(InetAddress inetAddress, int i10) throws IllegalStateException {
        String hostAddress;
        if (inetAddress instanceof Inet6Address) {
            hostAddress = "[" + e((Inet6Address) inetAddress) + ']';
        } else {
            hostAddress = inetAddress.getHostAddress();
        }
        if (i10 == 80 || i10 <= 0) {
            return hostAddress;
        }
        return hostAddress + ':' + i10;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static final String e(Inet6Address inet6Address) {
        ShortBuffer shortBufferAsShortBuffer = ByteBuffer.wrap(inet6Address.getAddress()).asShortBuffer();
        int[] iArr = new int[8];
        for (int i10 = 0; i10 < 8; i10++) {
            iArr[i10] = shortBufferAsShortBuffer.get() & 65535;
        }
        c cVar = new c();
        c cVar2 = new c();
        for (int i11 = 0; i11 < 8; i11++) {
            if (iArr[i11] == 0) {
                if (cVar.f32666a < 0) {
                    cVar.f32666a = i11;
                }
                cVar.f32667b++;
            } else if (cVar.f32666a >= 0) {
                if (cVar.f32667b <= cVar2.f32667b) {
                    cVar = cVar2;
                }
                cVar2 = cVar;
                cVar = new c();
            }
        }
        if (cVar.f32667b <= cVar2.f32667b) {
            cVar = cVar2;
        }
        j jVar = cVar.f32667b < 2 ? new j(-1, -1) : new j(Integer.valueOf(cVar.f32666a), Integer.valueOf(cVar.f32666a + cVar.f32667b));
        int iIntValue = ((Number) jVar.f5588a).intValue();
        int iIntValue2 = ((Number) jVar.f5589b).intValue();
        StringBuilder sb2 = new StringBuilder();
        for (int i12 = 0; i12 < 8; i12++) {
            if (i12 < iIntValue || i12 >= iIntValue2) {
                if (i12 != 0 && i12 != iIntValue2) {
                    sb2.append(':');
                }
                int i13 = iArr[i12];
                a4.c.e(16);
                sb2.append(Integer.toString(i13, 16));
            } else if (i12 == iIntValue) {
                sb2.append("::");
            }
        }
        return sb2.toString();
    }
}
