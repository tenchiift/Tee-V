package yd;

import ee.d;
import java.io.IOException;
import java.net.InetAddress;
import java.security.NoSuchAlgorithmException;
import java.security.SecureRandom;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashSet;
import java.util.Iterator;
import java.util.Random;
import java.util.Set;
import java.util.logging.Level;
import java.util.logging.Logger;
import le.h;
import le.u;

/* JADX INFO: loaded from: classes.dex */
public abstract class a {

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final zd.b f37176g = new zd.b();

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final Logger f37177h = Logger.getLogger(a.class.getName());

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final int f37178i = 3;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final C0396a f37179a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final SecureRandom f37180b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Random f37181c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final k7.c f37182d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final me.a f37183e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final int f37184f;

    /* JADX INFO: renamed from: yd.a$a, reason: collision with other inner class name */
    public class C0396a {
        public C0396a() {
        }
    }

    public a() {
        this(f37176g);
    }

    public a(k7.c cVar) {
        SecureRandom secureRandom;
        this.f37179a = new C0396a();
        this.f37181c = new Random();
        this.f37183e = new me.a();
        this.f37184f = f37178i;
        try {
            secureRandom = SecureRandom.getInstance("SHA1PRNG");
        } catch (NoSuchAlgorithmException unused) {
            secureRandom = new SecureRandom();
        }
        this.f37180b = secureRandom;
        this.f37182d = cVar;
    }

    public final <D extends h> Set<D> a(de.a aVar, u.b bVar) {
        Set<D> setB;
        Set<D> setB2 = b(aVar, u.b.NS);
        if (setB2.isEmpty()) {
            return Collections.EMPTY_SET;
        }
        HashSet hashSet = new HashSet(setB2.size() * 3);
        for (D d10 : setB2) {
            int iOrdinal = bVar.ordinal();
            if (iOrdinal == 1) {
                setB = b(d10.f27845c, u.b.A);
            } else {
                if (iOrdinal != 28) {
                    throw new AssertionError();
                }
                setB = b(d10.f27845c, u.b.AAAA);
            }
            hashSet.addAll(setB);
        }
        return hashSet;
    }

    public final <D extends h> Set<D> b(de.a aVar, u.b bVar) {
        k7.c cVar = this.f37182d;
        if (cVar == null) {
            return Collections.EMPTY_SET;
        }
        ce.b bVar2 = new ce.b(aVar, bVar);
        Logger logger = ce.a.f5794w;
        ce.a.C0059a c0059a = new ce.a.C0059a();
        c0059a.f5816b = ce.a.b.QUERY;
        c0059a.f5817c = ce.a.c.NO_ERROR;
        c0059a.f5824k = -1L;
        ArrayList arrayList = new ArrayList(1);
        c0059a.f5825l = arrayList;
        arrayList.add(bVar2);
        c0059a.f5815a = this.f37180b.nextInt() & 65535;
        ce.a.C0059a c0059aD = d(c0059a);
        c0059aD.getClass();
        ee.a aVarJ = cVar.j(new ce.a(c0059aD));
        return aVarJ == null ? Collections.EMPTY_SET : aVarJ.f22581a.c(bVar2);
    }

    public boolean c(ce.b bVar, d dVar) {
        Iterator<u<? extends h>> it = dVar.f22581a.f5805l.iterator();
        while (it.hasNext()) {
            if (it.next().d(bVar)) {
                return true;
            }
        }
        return false;
    }

    public abstract ce.a.C0059a d(ce.a.C0059a c0059a);

    public abstract ee.c e(ce.a.C0059a c0059a) throws IOException;

    public final ee.c f(ce.a aVar, InetAddress inetAddress) throws IOException {
        k7.c cVar = this.f37182d;
        ee.a aVarJ = cVar == null ? null : cVar.j(aVar);
        if (aVarJ != null) {
            return aVarJ;
        }
        ce.b bVarD = aVar.d();
        Level level = Level.FINE;
        Logger logger = f37177h;
        logger.log(level, "Asking {0} on {1} for {2} with:\n{3}", new Object[]{inetAddress, 53, bVarD, aVar});
        try {
            d dVarS = this.f37183e.s(aVar, inetAddress);
            logger.log(level, "Response from {0} on {1} for {2}:\n{3}", new Object[]{inetAddress, 53, bVarD, dVarS});
            C0396a c0396a = this.f37179a;
            c0396a.getClass();
            ce.b bVarD2 = aVar.d();
            a aVar2 = a.this;
            if (aVar2.f37182d == null || !aVar2.c(bVarD2, dVarS)) {
                return dVarS;
            }
            k7.c cVar2 = a.this.f37182d;
            if (aVar.u == null) {
                aVar.u = new ce.a(aVar);
            }
            ce.a aVar3 = aVar.u;
            cVar2.getClass();
            if (aVar3.u == null) {
                aVar3.u = new ce.a(aVar3);
            }
            ce.a aVar4 = aVar3.u;
            zd.b bVar = (zd.b) cVar2;
            synchronized (bVar) {
                ce.a aVar5 = dVarS.f22581a;
                if (aVar5.f5810q <= 0) {
                    return dVarS;
                }
                bVar.f37588d.put(aVar4, new ee.b(aVar5));
                return dVarS;
            }
        } catch (IOException e10) {
            f37177h.log(level, "IOException {0} on {1} while resolving {2}: {3}", new Object[]{inetAddress, 53, bVarD, e10});
            throw e10;
        }
    }

    public ee.c g(ce.b bVar) throws IOException {
        Logger logger = ce.a.f5794w;
        ce.a.C0059a c0059a = new ce.a.C0059a();
        c0059a.f5816b = ce.a.b.QUERY;
        c0059a.f5817c = ce.a.c.NO_ERROR;
        c0059a.f5824k = -1L;
        ArrayList arrayList = new ArrayList(1);
        c0059a.f5825l = arrayList;
        arrayList.add(bVar);
        c0059a.f5815a = this.f37180b.nextInt() & 65535;
        return e(d(c0059a));
    }
}
