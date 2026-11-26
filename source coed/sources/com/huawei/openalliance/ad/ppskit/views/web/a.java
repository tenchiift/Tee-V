package com.huawei.openalliance.ad.ppskit.views.web;

import android.net.http.SslCertificate;
import com.huawei.openalliance.ad.ppskit.constant.bj;
import com.huawei.openalliance.ad.ppskit.lw;
import com.unity3d.ads.core.data.datasource.AndroidStaticDeviceInfoDataSource;
import java.io.ByteArrayInputStream;
import java.nio.charset.Charset;
import java.security.InvalidKeyException;
import java.security.NoSuchAlgorithmException;
import java.security.NoSuchProviderException;
import java.security.Principal;
import java.security.SignatureException;
import java.security.cert.CertificateException;
import java.security.cert.CertificateExpiredException;
import java.security.cert.CertificateFactory;
import java.security.cert.CertificateNotYetValidException;
import java.security.cert.X509CRL;
import java.security.cert.X509CRLEntry;
import java.security.cert.X509Certificate;
import java.util.ArrayList;
import java.util.Date;
import java.util.Iterator;
import java.util.Set;

/* JADX INFO: loaded from: classes3.dex */
public class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f19870a = "CertificateChainVerify";

    public static X509Certificate a(SslCertificate sslCertificate) {
        byte[] byteArray = SslCertificate.saveState(sslCertificate).getByteArray("x509-certificate");
        if (byteArray == null) {
            return null;
        }
        try {
            return (X509Certificate) CertificateFactory.getInstance(AndroidStaticDeviceInfoDataSource.CERTIFICATE_TYPE_X509).generateCertificate(new ByteArrayInputStream(byteArray));
        } catch (CertificateException e10) {
            lw.d(f19870a, bj.N, e10);
            return null;
        }
    }

    public static X509Certificate a(String str) {
        try {
            return (X509Certificate) CertificateFactory.getInstance("X509").generateCertificate(new ByteArrayInputStream(str.getBytes(Charset.defaultCharset())));
        } catch (CertificateException e10) {
            lw.d(f19870a, "generateX509FromStr: CertificateException" + e10.getMessage());
            return null;
        }
    }

    public static boolean a(X509Certificate x509Certificate, String str) {
        if (str.equals(x509Certificate.getSubjectDN().getName())) {
            return true;
        }
        lw.d(f19870a, "verify: subject name is error");
        return false;
    }

    public static boolean a(X509Certificate x509Certificate, X509Certificate x509Certificate2) {
        StringBuilder sb2;
        String string;
        if (x509Certificate == null || x509Certificate2 == null) {
            return false;
        }
        try {
            x509Certificate2.verify(x509Certificate.getPublicKey());
            if (!a(new X509Certificate[]{x509Certificate, x509Certificate2})) {
                string = "verify: date not right";
                lw.d(f19870a, string);
                return false;
            }
            Principal subjectDN = x509Certificate.getSubjectDN();
            Principal issuerDN = x509Certificate2.getIssuerDN();
            if (subjectDN.equals(issuerDN)) {
                return true;
            }
            if (lw.a()) {
                lw.d(f19870a, "verify: first principal is : " + subjectDN.getName());
                lw.d(f19870a, "verify: seconde principal is : " + issuerDN.getName());
            }
            return false;
        } catch (InvalidKeyException e10) {
            e = e10;
            sb2 = new StringBuilder("verify: publickey InvalidKeyException");
            sb2.append(e.getMessage());
            string = sb2.toString();
        } catch (NoSuchAlgorithmException e11) {
            e = e11;
            sb2 = new StringBuilder("verify: publickey NoSuchAlgorithmException");
            sb2.append(e.getMessage());
            string = sb2.toString();
        } catch (NoSuchProviderException e12) {
            e = e12;
            sb2 = new StringBuilder("verify: publickey NoSuchProviderException");
            sb2.append(e.getMessage());
            string = sb2.toString();
        } catch (SignatureException e13) {
            e = e13;
            sb2 = new StringBuilder("verify: publickey SignatureException");
            sb2.append(e.getMessage());
            string = sb2.toString();
        } catch (CertificateException e14) {
            e = e14;
            sb2 = new StringBuilder("verify: publickey CertificateException");
            sb2.append(e.getMessage());
            string = sb2.toString();
        }
    }

    public static boolean a(X509Certificate x509Certificate, X509Certificate[] x509CertificateArr) {
        String str;
        Principal principal = null;
        int i10 = 0;
        while (i10 < x509CertificateArr.length) {
            X509Certificate x509Certificate2 = x509CertificateArr[i10];
            Principal issuerDN = x509Certificate2.getIssuerDN();
            Principal subjectDN = x509Certificate2.getSubjectDN();
            if (principal != null) {
                if (issuerDN.equals(principal)) {
                    try {
                        x509CertificateArr[i10].verify(x509CertificateArr[i10 - 1].getPublicKey());
                    } catch (Exception e10) {
                        str = "verify: public key verify error : " + e10.getMessage();
                    }
                } else {
                    str = "verify: principalIssuer not match";
                }
                lw.d(f19870a, str);
                return false;
            }
            i10++;
            principal = subjectDN;
        }
        return a(x509Certificate, x509CertificateArr[0]) && a(x509CertificateArr);
    }

    public static boolean a(X509Certificate x509Certificate, X509Certificate[] x509CertificateArr, X509CRL x509crl, String str) {
        return !a(x509Certificate, x509CertificateArr) && !a(x509CertificateArr, x509crl) && a(x509CertificateArr[x509CertificateArr.length - 1], str) && a(x509CertificateArr);
    }

    public static boolean a(X509Certificate[] x509CertificateArr) {
        Date date = new Date();
        for (X509Certificate x509Certificate : x509CertificateArr) {
            try {
                x509Certificate.checkValidity(date);
            } catch (CertificateExpiredException | CertificateNotYetValidException e10) {
                lw.d(f19870a, "verifyCertificateDate: exception : " + e10.getMessage());
                return false;
            }
        }
        return true;
    }

    public static boolean a(X509Certificate[] x509CertificateArr, X509CRL x509crl) {
        ArrayList arrayList = new ArrayList();
        for (X509Certificate x509Certificate : x509CertificateArr) {
            arrayList.add(x509Certificate.getSerialNumber());
        }
        if (x509crl == null) {
            return true;
        }
        try {
            Set<? extends X509CRLEntry> revokedCertificates = x509crl.getRevokedCertificates();
            if (revokedCertificates == null || revokedCertificates.isEmpty()) {
                return true;
            }
            Iterator<? extends X509CRLEntry> it = revokedCertificates.iterator();
            while (it.hasNext()) {
                if (arrayList.contains(it.next().getSerialNumber())) {
                    lw.d(f19870a, "verify: certificate revoked");
                    return false;
                }
            }
            return true;
        } catch (Exception e10) {
            lw.d(f19870a, "verify: revoked verify exception : " + e10.getMessage());
            return false;
        }
    }
}
