package pd;

import com.huawei.openalliance.ad.ppskit.constant.aw;
import java.io.IOException;
import java.net.DatagramPacket;
import java.net.Inet4Address;
import java.net.Inet6Address;
import java.net.InetAddress;
import java.net.InterfaceAddress;
import java.net.MulticastSocket;
import java.net.NetworkInterface;
import java.net.SocketTimeoutException;
import java.util.Iterator;

/* JADX INFO: loaded from: classes3.dex */
public final class q implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final InterfaceAddress f30971a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public MulticastSocket f30972b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public kotlin.jvm.internal.m f30973c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final qd.e f30974d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final qd.d f30975e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final a f30976f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final NetworkInterface f30977g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final int f30978h;

    public q(qd.d dVar, a aVar, NetworkInterface networkInterface, int i10) {
        Object next;
        InterfaceAddress interfaceAddress;
        Object next2;
        this.f30975e = dVar;
        this.f30976f = aVar;
        this.f30977g = networkInterface;
        this.f30978h = i10;
        if (aVar == a.IP_V4) {
            Iterator<T> it = networkInterface.getInterfaceAddresses().iterator();
            do {
                if (!it.hasNext()) {
                    next2 = null;
                    break;
                }
                next2 = it.next();
            } while (!(((InterfaceAddress) next2).getAddress() instanceof Inet4Address));
            interfaceAddress = (InterfaceAddress) next2;
            if (interfaceAddress == null) {
                throw new IllegalArgumentException(networkInterface + " does not have IPv4 address.");
            }
        } else {
            Iterator<T> it2 = networkInterface.getInterfaceAddresses().iterator();
            while (true) {
                if (!it2.hasNext()) {
                    next = null;
                    break;
                }
                next = it2.next();
                InetAddress address = ((InterfaceAddress) next).getAddress();
                if ((address instanceof Inet6Address) && ((Inet6Address) address).isLinkLocalAddress()) {
                    break;
                }
            }
            interfaceAddress = (InterfaceAddress) next;
            if (interfaceAddress == null) {
                throw new IllegalArgumentException(networkInterface + " does not have IPv6 address.");
            }
        }
        this.f30971a = interfaceAddress;
        this.f30974d = new qd.e((ag.l) dVar.f31640d);
    }

    /* JADX WARN: Type inference failed for: r2v2, types: [kotlin.jvm.internal.m, pc.q] */
    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$ArrayArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    public final void a(MulticastSocket multicastSocket) throws IOException {
        byte[] bArr = new byte[1500];
        while (true) {
            qd.e eVar = this.f30974d;
            if (eVar.a()) {
                return;
            }
            try {
                DatagramPacket datagramPacket = new DatagramPacket(bArr, 1500);
                multicastSocket.receive(datagramPacket);
                if (eVar.a()) {
                    return;
                }
                ?? r10 = this.f30973c;
                if (r10 != 0) {
                }
            } catch (SocketTimeoutException unused) {
            }
        }
    }

    @Override // java.lang.Runnable
    public final void run() throws IOException {
        MulticastSocket multicastSocket;
        MulticastSocket multicastSocket2;
        a aVar = this.f30976f;
        StringBuilder sb2 = new StringBuilder();
        int i10 = this.f30978h;
        sb2.append(i10 == 0 ? "-ssdp-notify-" : "-ssdp-search-");
        NetworkInterface networkInterface = this.f30977g;
        sb2.append(networkInterface.getName());
        sb2.append(aw.ky);
        InetAddress address = this.f30971a.getAddress();
        sb2.append(address instanceof Inet6Address ? sd.b.e((Inet6Address) address) : address.getHostAddress());
        String string = sb2.toString();
        Thread threadCurrentThread = Thread.currentThread();
        threadCurrentThread.setName(threadCurrentThread.getName() + string);
        qd.e eVar = this.f30974d;
        if (eVar.a()) {
            return;
        }
        try {
            MulticastSocket multicastSocket3 = new MulticastSocket(i10);
            multicastSocket3.setNetworkInterface(networkInterface);
            multicastSocket3.setTimeToLive(4);
            this.f30972b = multicastSocket3;
            if (i10 != 0) {
                multicastSocket3.joinGroup(aVar.f30935a);
            }
            eVar.b();
            a(multicastSocket3);
            if (i10 != 0 && multicastSocket != null) {
                multicastSocket2.leaveGroup(aVar.f30935a);
            }
        } catch (IOException unused) {
            if (i10 != 0 && multicastSocket != null) {
            }
        } finally {
            if (i10 != 0 && (multicastSocket = this.f30972b) != null) {
                multicastSocket.leaveGroup(aVar.f30935a);
            }
            a4.c.f(this.f30972b);
            this.f30972b = null;
        }
    }
}
