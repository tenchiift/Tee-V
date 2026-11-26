package pd;

import java.net.InetAddress;
import java.net.InetSocketAddress;
import java.net.UnknownHostException;

/* JADX INFO: loaded from: classes3.dex */
public enum a {
    IP_V4("239.255.255.250", "239.255.255.246"),
    IP_V6("FF02::C", "FF02::130");


    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final InetAddress f30935a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final InetSocketAddress f30936b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final String f30937c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final InetAddress f30938d;

    a(String str, String str2) throws UnknownHostException {
        InetAddress byName = InetAddress.getByName(str);
        this.f30935a = byName;
        InetSocketAddress inetSocketAddress = new InetSocketAddress(byName, 1900);
        this.f30936b = inetSocketAddress;
        this.f30937c = sd.b.d(inetSocketAddress.getAddress(), inetSocketAddress.getPort());
        this.f30938d = InetAddress.getByName(str2);
    }
}
