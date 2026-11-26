package ge;

import com.unity3d.ads.core.data.datasource.AndroidStaticDeviceInfoDataSource;
import java.security.NoSuchAlgorithmException;
import java.util.HashMap;
import java.util.logging.Level;
import java.util.logging.Logger;
import le.m;

/* JADX INFO: loaded from: classes.dex */
public final class a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final a f23516e = new a();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Logger f23517a = Logger.getLogger(a.class.getName());

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final HashMap f23518b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final HashMap f23519c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final HashMap f23520d;

    public a() {
        HashMap map = new HashMap();
        this.f23518b = map;
        this.f23519c = new HashMap();
        HashMap map2 = new HashMap();
        this.f23520d = map2;
        try {
            map.put(ae.b.a.SHA1, new e(AndroidStaticDeviceInfoDataSource.ALGORITHM_SHA1));
            map2.put(m.a.SHA1, new e(AndroidStaticDeviceInfoDataSource.ALGORITHM_SHA1));
            try {
                map.put(ae.b.a.SHA256, new e("SHA-256"));
                try {
                    map.put(ae.b.a.SHA384, new e("SHA-384"));
                } catch (NoSuchAlgorithmException e10) {
                    this.f23517a.log(Level.FINE, "Platform does not support SHA-384", (Throwable) e10);
                }
                try {
                    this.f23519c.put(ae.b.EnumC0005b.RSAMD5, new g("MD5withRSA"));
                } catch (NoSuchAlgorithmException e11) {
                    this.f23517a.log(Level.FINER, "Platform does not support RSA/MD5", (Throwable) e11);
                }
                try {
                    b bVar = new b("DSA", "SHA1withDSA");
                    this.f23519c.put(ae.b.EnumC0005b.DSA, bVar);
                    this.f23519c.put(ae.b.EnumC0005b.DSA_NSEC3_SHA1, bVar);
                } catch (NoSuchAlgorithmException e12) {
                    this.f23517a.log(Level.FINE, "Platform does not support DSA/SHA-1", (Throwable) e12);
                }
                try {
                    g gVar = new g("SHA1withRSA");
                    this.f23519c.put(ae.b.EnumC0005b.RSASHA1, gVar);
                    this.f23519c.put(ae.b.EnumC0005b.RSASHA1_NSEC3_SHA1, gVar);
                    try {
                        this.f23519c.put(ae.b.EnumC0005b.RSASHA256, new g("SHA256withRSA"));
                    } catch (NoSuchAlgorithmException e13) {
                        this.f23517a.log(Level.INFO, "Platform does not support RSA/SHA-256", (Throwable) e13);
                    }
                    try {
                        this.f23519c.put(ae.b.EnumC0005b.RSASHA512, new g("SHA512withRSA"));
                    } catch (NoSuchAlgorithmException e14) {
                        this.f23517a.log(Level.INFO, "Platform does not support RSA/SHA-512", (Throwable) e14);
                    }
                    try {
                        this.f23519c.put(ae.b.EnumC0005b.ECC_GOST, new d("ECGOST3410", "GOST3411withECGOST3410"));
                    } catch (NoSuchAlgorithmException e15) {
                        this.f23517a.log(Level.FINE, "Platform does not support GOST R 34.10-2001", (Throwable) e15);
                    }
                    try {
                        this.f23519c.put(ae.b.EnumC0005b.ECDSAP256SHA256, new c.a(c.a.f23523e, 32, "SHA256withECDSA"));
                    } catch (NoSuchAlgorithmException e16) {
                        this.f23517a.log(Level.INFO, "Platform does not support ECDSA/SHA-256", (Throwable) e16);
                    }
                    try {
                        this.f23519c.put(ae.b.EnumC0005b.ECDSAP384SHA384, new c.b(c.b.f23524e, 48, "SHA384withECDSA"));
                    } catch (NoSuchAlgorithmException e17) {
                        this.f23517a.log(Level.INFO, "Platform does not support ECDSA/SHA-384", (Throwable) e17);
                    }
                } catch (NoSuchAlgorithmException e18) {
                    throw new fe.f("Platform does not support RSA/SHA-1", e18);
                }
            } catch (NoSuchAlgorithmException e19) {
                throw new fe.f("SHA-256 is mandatory", e19);
            }
        } catch (NoSuchAlgorithmException e20) {
            throw new fe.f("SHA-1 is mandatory", e20);
        }
    }
}
