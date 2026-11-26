package yd;

import a0.g;
import androidx.appcompat.widget.q;
import androidx.mediarouter.media.x;
import cd.q0;
import he.d;
import he.e;
import j$.util.concurrent.ConcurrentHashMap;
import java.io.IOException;
import java.net.Inet4Address;
import java.net.Inet6Address;
import java.net.InetAddress;
import java.net.UnknownHostException;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;
import java.util.Random;
import java.util.Set;
import java.util.concurrent.CopyOnWriteArrayList;
import java.util.concurrent.CopyOnWriteArraySet;
import java.util.logging.Level;
import java.util.logging.Logger;
import java.util.regex.Pattern;

/* JADX INFO: loaded from: classes.dex */
public class b extends a {

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final CopyOnWriteArrayList f37186l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static final CopyOnWriteArraySet f37187m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public static final CopyOnWriteArraySet f37188n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public static final Set<String> f37189o;
    public final Set<InetAddress> j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final boolean f37190k;

    static {
        Logger logger = a.f37177h;
        f37186l = new CopyOnWriteArrayList();
        CopyOnWriteArraySet copyOnWriteArraySet = new CopyOnWriteArraySet();
        f37187m = copyOnWriteArraySet;
        f37188n = new CopyOnWriteArraySet();
        h(he.b.f24000d);
        h(he.c.f24001e);
        h(e.f24003d);
        try {
            Pattern pattern = ne.c.f28997a;
            try {
                InetAddress byName = InetAddress.getByName("8.8.8.8");
                if (!(byName instanceof Inet4Address)) {
                    throw new IllegalArgumentException();
                }
                copyOnWriteArraySet.add((Inet4Address) byName);
                try {
                    Pattern pattern2 = ne.c.f28997a;
                    try {
                        InetAddress byName2 = InetAddress.getByName("[2001:4860:4860::8888]");
                        if (!(byName2 instanceof Inet6Address)) {
                            throw new IllegalArgumentException();
                        }
                        f37188n.add((Inet6Address) byName2);
                        f37189o = Collections.newSetFromMap(new ConcurrentHashMap(4));
                    } catch (UnknownHostException e10) {
                        throw new IllegalArgumentException(e10);
                    }
                } catch (IllegalArgumentException e11) {
                    logger.log(Level.WARNING, "Could not add static IPv6 DNS Server", (Throwable) e11);
                }
            } catch (UnknownHostException e12) {
                throw new IllegalArgumentException(e12);
            }
        } catch (IllegalArgumentException e13) {
            logger.log(Level.WARNING, "Could not add static IPv4 DNS Server", (Throwable) e13);
        }
    }

    public b(k7.c cVar) {
        super(cVar);
        this.j = Collections.newSetFromMap(new ConcurrentHashMap(4));
        this.f37190k = true;
    }

    public static void h(d dVar) {
        if (!dVar.d0()) {
            a.f37177h.fine("Not adding " + dVar.getName() + " as it is not available.");
            return;
        }
        CopyOnWriteArrayList copyOnWriteArrayList = f37186l;
        synchronized (copyOnWriteArrayList) {
            ArrayList arrayList = new ArrayList(copyOnWriteArrayList.size() + 1);
            arrayList.addAll(copyOnWriteArrayList);
            arrayList.add(dVar);
            Collections.sort(arrayList);
            copyOnWriteArrayList.clear();
            copyOnWriteArrayList.addAll(arrayList);
        }
    }

    @Override // yd.a
    public ce.a.C0059a d(ce.a.C0059a c0059a) {
        c0059a.f5821g = true;
        if (c0059a.f5829p == null) {
            c0059a.f5829p = new ie.a.C0250a();
        }
        ie.a.C0250a c0250a = c0059a.f5829p;
        this.f37183e.getClass();
        c0250a.f24562a = 1232;
        c0250a.f24563b = false;
        return c0059a;
    }

    /* JADX WARN: Code duplicated, block: B:114:0x0223  */
    /* JADX WARN: Code duplicated, block: B:42:0x00d4  */
    @Override // yd.a
    public final ee.c e(ce.a.C0059a c0059a) throws IOException {
        List<String> listC0;
        Logger logger;
        ArrayList arrayList;
        InetAddress inetAddress;
        InetAddress inetAddress2;
        String str;
        d dVar;
        boolean z10;
        ce.a.C0059a c0059aD = d(c0059a);
        c0059aD.getClass();
        ce.a aVar = new ce.a(c0059aD);
        k7.c cVar = this.f37182d;
        ee.a aVarJ = cVar == null ? null : cVar.j(aVar);
        if (aVarJ != null) {
            return aVarJ;
        }
        Level level = Level.FINE;
        Iterator it = f37186l.iterator();
        loop0: while (true) {
            listC0 = null;
            while (true) {
                boolean zHasNext = it.hasNext();
                logger = a.f37177h;
                if (!zHasNext) {
                    break loop0;
                }
                dVar = (d) it.next();
                try {
                    listC0 = dVar.c0();
                } catch (SecurityException e10) {
                    logger.log(Level.WARNING, "Could not lookup DNS server", (Throwable) e10);
                }
                if (listC0 == null) {
                    logger.log(level, "DnsServerLookupMechanism '" + dVar.getName() + "' did not return any DNS server");
                }
            }
            if (logger.isLoggable(level)) {
                StringBuilder sb2 = new StringBuilder();
                Iterator<String> it2 = listC0.iterator();
                while (it2.hasNext()) {
                    sb2.append(it2.next());
                    if (it2.hasNext()) {
                        sb2.append(", ");
                    }
                }
                logger.log(level, "DnsServerLookupMechanism {0} returned the following DNS servers: {1}", new Object[]{dVar.getName(), sb2.toString()});
            }
            Iterator<String> it3 = listC0.iterator();
            while (it3.hasNext()) {
                String next = it3.next();
                Pattern pattern = ne.c.f28997a;
                if (next == null ? false : ne.c.f28998b.matcher(next).matches()) {
                    z10 = true;
                } else if (next == null ? false : ne.c.f28997a.matcher(next).matches()) {
                    z10 = true;
                } else {
                    z10 = false;
                }
                if (!z10) {
                    logger.warning(x.d("The DNS server lookup mechanism '", dVar.getName(), "' returned an invalid non-IP address result: '", next, "'"));
                    it3.remove();
                } else if (f37189o.contains(next)) {
                    logger.fine(x.d("The DNS server lookup mechanism '", dVar.getName(), "' returned a blacklisted result: '", next, "'"));
                    it3.remove();
                }
            }
            if (!listC0.isEmpty()) {
                break;
            }
            logger.warning("The DNS server lookup mechanism '" + dVar.getName() + "' returned not a single valid IP address after sanitazion");
        }
        if (listC0 == null) {
            arrayList = new ArrayList();
        } else {
            int i10 = a.f37178i;
            boolean zA = q.a(i10);
            boolean zB = q.b(i10);
            ArrayList arrayList2 = zA ? new ArrayList(listC0.size()) : null;
            ArrayList arrayList3 = zB ? new ArrayList(listC0.size()) : null;
            int i11 = 0;
            for (String str2 : listC0) {
                try {
                    InetAddress byName = InetAddress.getByName(str2);
                    if (!(byName instanceof Inet4Address)) {
                        if (!(byName instanceof Inet6Address)) {
                            throw new AssertionError(a0.a.b("The address '", String.valueOf(byName), "' is neither of type Inet(4|6)Address"));
                        }
                        if (zB) {
                            arrayList3.add((Inet6Address) byName);
                            i11++;
                        }
                    } else if (q.a(i10)) {
                        arrayList2.add((Inet4Address) byName);
                        i11++;
                    }
                } catch (UnknownHostException e11) {
                    logger.log(Level.SEVERE, a0.a.b("Could not transform '", str2, "' to InetAddress"), (Throwable) e11);
                }
            }
            arrayList = new ArrayList(i11);
            arrayList.addAll(arrayList2);
            arrayList.addAll(arrayList3);
        }
        ArrayList arrayList4 = arrayList;
        int i12 = 3;
        if (this.f37190k) {
            int i13 = this.f37184f;
            int iA = t1.d.a(i13);
            CopyOnWriteArraySet copyOnWriteArraySet = f37187m;
            Random random = this.f37181c;
            if (iA != 0) {
                CopyOnWriteArraySet copyOnWriteArraySet2 = f37188n;
                if (iA == 1) {
                    inetAddress = (InetAddress) q0.f(copyOnWriteArraySet2, random);
                } else if (iA == 2) {
                    inetAddress = (InetAddress) q0.f(copyOnWriteArraySet, random);
                    inetAddress2 = (InetAddress) q0.f(copyOnWriteArraySet2, random);
                } else {
                    if (iA != 3) {
                        if (i13 == 1) {
                            str = "v4only";
                        } else if (i13 == 2) {
                            str = "v6only";
                        } else if (i13 != 3) {
                            str = i13 != 4 ? "null" : "v6v4";
                        } else {
                            str = "v4v6";
                        }
                        throw new AssertionError("Unknown ipVersionSetting: ".concat(str));
                    }
                    inetAddress = (InetAddress) q0.f(copyOnWriteArraySet2, random);
                    inetAddress2 = (InetAddress) q0.f(copyOnWriteArraySet, random);
                }
                arrayList4.add(inetAddress);
                if (inetAddress2 != null) {
                    arrayList4.add(inetAddress2);
                }
            } else {
                inetAddress = (InetAddress) q0.f(copyOnWriteArraySet, random);
            }
            inetAddress2 = null;
            arrayList4.add(inetAddress);
            if (inetAddress2 != null) {
                arrayList4.add(inetAddress2);
            }
        }
        ArrayList arrayList5 = new ArrayList(arrayList4.size());
        int size = arrayList4.size();
        int i14 = 0;
        while (i14 < size) {
            Object obj = arrayList4.get(i14);
            i14++;
            InetAddress inetAddress3 = (InetAddress) obj;
            Set<InetAddress> set = this.j;
            if (set.contains(inetAddress3)) {
                logger.finer("Skipping " + String.valueOf(inetAddress3) + " because it was marked as \"recursion not available\"");
            } else {
                try {
                    ee.c cVarF = f(aVar, inetAddress3);
                    ce.a aVar2 = cVarF.f22581a;
                    boolean z11 = aVar2.f5802h;
                    ce.a.c cVar2 = aVar2.f5797c;
                    if (z11) {
                        int iOrdinal = cVar2.ordinal();
                        if (iOrdinal == 0 || iOrdinal == i12) {
                            return cVarF;
                        }
                        String strC = a0.a.c(g.f("Response from ", String.valueOf(inetAddress3), " asked for ", String.valueOf(aVar.d()), " with error code: "), String.valueOf(cVar2), ".");
                        if (!logger.isLoggable(Level.FINE)) {
                            strC = a9.b.c(strC, "\n", String.valueOf(aVar2));
                        }
                        logger.warning(strC);
                        arrayList5.add(new c.a(a9.a.e("Received ", String.valueOf(cVar2), " error response\n", String.valueOf(cVarF))));
                        i12 = 3;
                    } else if (set.add(inetAddress3)) {
                        logger.warning("The DNS server " + String.valueOf(inetAddress3) + " returned a response without the \"recursion available\" (RA) flag set. This likely indicates a misconfiguration because the server is not suitable for DNS resolution");
                    }
                } catch (IOException e12) {
                    arrayList5.add(e12);
                }
            }
        }
        ne.d.a(arrayList5);
        throw new c.C0397c("No DNS server could be queried");
    }
}
