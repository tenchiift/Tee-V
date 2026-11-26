package ba;

import android.content.Context;
import android.content.Intent;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.content.pm.Signature;
import android.os.Build;
import android.os.Bundle;
import android.text.TextUtils;
import ca.c;
import java.io.UnsupportedEncodingException;
import java.security.InvalidKeyException;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.security.NoSuchProviderException;
import java.security.PublicKey;
import java.security.SignatureException;
import java.security.cert.CertificateException;
import java.security.cert.CertificateExpiredException;
import java.security.cert.CertificateNotYetValidException;
import java.security.cert.X509Certificate;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import org.json.JSONArray;
import org.json.JSONException;

/* JADX INFO: loaded from: classes.dex */
public final class a {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public Context f4577f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public Intent f4578g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public EnumC0048a f4579h;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final HashMap f4572a = new HashMap();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final HashMap f4573b = new HashMap();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final HashMap f4574c = new HashMap();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final ArrayList f4575d = new ArrayList();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final ArrayList f4576e = new ArrayList();

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final String f4580i = "verify_match_property";

    /* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
    /* JADX WARN: Unknown enum class pattern. Please report as an issue! */
    /* JADX INFO: renamed from: ba.a$a, reason: collision with other inner class name */
    public static final class EnumC0048a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final EnumC0048a f4581a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public static final EnumC0048a f4582b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public static final /* synthetic */ EnumC0048a[] f4583c;

        static {
            EnumC0048a enumC0048a = new EnumC0048a("ACTIVITY", 0);
            f4581a = enumC0048a;
            EnumC0048a enumC0048a2 = new EnumC0048a("SERVICE", 1);
            EnumC0048a enumC0048a3 = new EnumC0048a("BROADCAST", 2);
            f4582b = enumC0048a3;
            f4583c = new EnumC0048a[]{enumC0048a, enumC0048a2, enumC0048a3};
        }

        public EnumC0048a() {
            throw null;
        }

        public static EnumC0048a valueOf(String str) {
            return (EnumC0048a) Enum.valueOf(EnumC0048a.class, str);
        }

        public static EnumC0048a[] values() {
            return (EnumC0048a[]) f4583c.clone();
        }
    }

    public final void a(String str, String str2) {
        HashMap map = this.f4572a;
        String[] strArr = (String[]) map.get(str);
        if (strArr != null) {
            int length = strArr.length;
            int i10 = 0;
            while (true) {
                if (i10 >= length) {
                    String[] strArr2 = new String[length + 1];
                    System.arraycopy(strArr, 0, strArr2, 0, length);
                    strArr2[length] = str2;
                    strArr = strArr2;
                    break;
                }
                if (TextUtils.equals(strArr[i10], str2)) {
                    break;
                } else {
                    i10++;
                }
            }
        } else {
            strArr = new String[]{str2};
        }
        map.put(str, strArr);
        this.f4574c.put(str, 0);
    }

    /* JADX WARN: Code duplicated, block: B:12:0x0056  */
    /* JADX WARN: Code duplicated, block: B:137:0x030c A[EDGE_INSN: B:137:0x030c->B:176:0x03ac BREAK  A[LOOP:11: B:142:0x0328->B:146:0x033c]] */
    /* JADX WARN: Code duplicated, block: B:138:0x030f A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:139:0x0311  */
    /* JADX WARN: Code duplicated, block: B:143:0x032a  */
    /* JADX WARN: Code duplicated, block: B:14:0x005a  */
    /* JADX WARN: Code duplicated, block: B:160:0x0369  */
    /* JADX WARN: Code duplicated, block: B:162:0x0371  */
    /* JADX WARN: Code duplicated, block: B:164:0x0375  */
    /* JADX WARN: Code duplicated, block: B:167:0x037f  */
    /* JADX WARN: Code duplicated, block: B:16:0x0062  */
    /* JADX WARN: Code duplicated, block: B:170:0x0389 A[LOOP:12: B:158:0x0363->B:170:0x0389, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:177:0x03ae  */
    /* JADX WARN: Code duplicated, block: B:178:0x03b4  */
    /* JADX WARN: Code duplicated, block: B:17:0x0067  */
    /* JADX WARN: Code duplicated, block: B:180:0x03c6  */
    /* JADX WARN: Code duplicated, block: B:181:0x03cc  */
    /* JADX WARN: Code duplicated, block: B:183:0x03d6  */
    /* JADX WARN: Code duplicated, block: B:203:0x041d  */
    /* JADX WARN: Code duplicated, block: B:205:0x0427  */
    /* JADX WARN: Code duplicated, block: B:206:0x042d  */
    /* JADX WARN: Code duplicated, block: B:209:0x0437  */
    /* JADX WARN: Code duplicated, block: B:211:0x0440  */
    /* JADX WARN: Code duplicated, block: B:214:0x0458  */
    /* JADX WARN: Code duplicated, block: B:256:0x058d  */
    /* JADX WARN: Code duplicated, block: B:30:0x00b0  */
    /* JADX WARN: Code duplicated, block: B:315:0x03dc A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:327:0x0319 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:339:0x0332 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:36:0x00c2  */
    /* JADX WARN: Code duplicated, block: B:371:0x00d1 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:380:0x0479 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:391:0x030c A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:392:0x0362 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:393:0x030c A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:394:0x038c A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:43:0x00ea  */
    /* JADX WARN: Instruction removed from duplicated block: B:214:0x0458, please report this as an issue */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v119, types: [java.util.List] */
    /* JADX WARN: Type inference failed for: r0v120, types: [java.util.ArrayList] */
    /* JADX WARN: Type inference failed for: r0v56, types: [java.util.List] */
    /* JADX WARN: Type inference failed for: r0v57, types: [java.util.List] */
    public final String b() {
        List<ResolveInfo> listQueryBroadcastReceivers;
        char c10;
        da.b bVar;
        String str;
        String str2;
        ArrayList arrayList;
        ApplicationInfo applicationInfo;
        String str3;
        da.b bVar2;
        StringBuilder sb2;
        String str4;
        PackageInfo packageInfo;
        Signature[] signatureArr;
        da.b bVar3;
        StringBuilder sb3;
        String str5;
        int i10;
        boolean z10;
        int i11;
        int i12;
        boolean z11;
        String[] strArr;
        int i13;
        aa.a aVar;
        da.b bVar4;
        String str6;
        boolean z12;
        da.b bVar5;
        String str7;
        boolean z13;
        ?? arrayList2;
        ArrayList arrayList3;
        da.b bVar6;
        String str8;
        ApplicationInfo applicationInfo2;
        da.b bVar7;
        String str9;
        X509Certificate x509CertificateA;
        PublicKey publicKey;
        int size;
        int i14;
        boolean z14;
        X509Certificate x509Certificate;
        int i15;
        boolean z15;
        X509Certificate x509Certificate2;
        X509Certificate x509Certificate3;
        byte[] bytes;
        boolean zVerify;
        Context context = this.f4577f;
        new HashMap();
        new HashMap();
        new HashMap();
        new ArrayList();
        new ArrayList();
        HashMap map = this.f4573b;
        map.put("com.huawei.appgallery.fingerprint_signature", "com.huawei.appgallery.sign_certchain");
        Intent intent = this.f4578g;
        EnumC0048a enumC0048a = this.f4579h;
        PackageManager packageManager = context.getPackageManager();
        EnumC0048a enumC0048a2 = EnumC0048a.f4582b;
        EnumC0048a enumC0048a3 = EnumC0048a.f4581a;
        if (enumC0048a != null) {
            if (enumC0048a == enumC0048a3) {
                listQueryBroadcastReceivers = packageManager.queryIntentActivities(intent, 0);
            } else if (enumC0048a == enumC0048a2) {
                listQueryBroadcastReceivers = packageManager.queryBroadcastReceivers(intent, 0);
            }
            String str10 = "";
            if (listQueryBroadcastReceivers.size() == 0) {
                arrayList = null;
            } else {
                if (TextUtils.isEmpty(null)) {
                    str2 = Build.MANUFACTURER;
                    c10 = 0;
                } else {
                    try {
                        c10 = 0;
                        try {
                            str2 = (String) Class.forName("android.os.SystemProperties").getMethod("get", String.class).invoke(null, null);
                        } catch (ClassNotFoundException unused) {
                            bVar = da.b.f21660b;
                            str = "getSystemProperties ClassNotFoundException";
                            bVar.b("MatchAppFinder", str);
                            str2 = "";
                        } catch (Exception unused2) {
                            bVar = da.b.f21660b;
                            str = "getSystemProperties Exception while getting system property";
                            bVar.b("MatchAppFinder", str);
                            str2 = "";
                        }
                    } catch (ClassNotFoundException unused3) {
                        c10 = 0;
                    } catch (Exception unused4) {
                        c10 = 0;
                    }
                }
                arrayList = new ArrayList();
                int i16 = 0;
                int i17 = 0;
                int i18 = 0;
                for (ResolveInfo resolveInfo : listQueryBroadcastReceivers) {
                    if (enumC0048a != enumC0048a3 || enumC0048a == enumC0048a2) {
                        applicationInfo = resolveInfo.activityInfo.applicationInfo;
                    } else {
                        applicationInfo = resolveInfo.serviceInfo.applicationInfo;
                    }
                    str3 = applicationInfo.packageName;
                    try {
                        packageInfo = packageManager.getPackageInfo(str3, 192);
                        if (packageInfo.applicationInfo == null) {
                            da.b.f21660b.b("MatchAppFinder", "skip package " + str3 + " for ApplicationInfo is null");
                        } else {
                            signatureArr = packageInfo.signatures;
                            Context context2 = context;
                            if (signatureArr != null || signatureArr.length <= 0) {
                                bVar3 = da.b.f21660b;
                                sb3 = new StringBuilder("skip package ");
                                sb3.append(str3);
                                str5 = " for no sign";
                                sb3.append(str5);
                                bVar3.b("MatchAppFinder", sb3.toString());
                            } else {
                                byte[] byteArray = signatureArr[c10].toByteArray();
                                if (byteArray.length == 0) {
                                    da.b.f21660b.b("MatchAppFinder", "skip package " + str3 + " for sign is empty");
                                    context = context2;
                                } else {
                                    try {
                                        byte[] bArrDigest = MessageDigest.getInstance("SHA-256").digest(byteArray);
                                        enumC0048a = enumC0048a;
                                        int length = bArrDigest.length;
                                        char[] cArr = new char[length << 1];
                                        map = map;
                                        int i19 = 0;
                                        int i20 = 0;
                                        while (i19 < length) {
                                            int i21 = i20 + 1;
                                            int i22 = length;
                                            byte b10 = bArrDigest[i19];
                                            char[] cArr2 = ca.b.f5549a;
                                            cArr[i20] = cArr2[(b10 & 240) >>> 4];
                                            i20 += 2;
                                            cArr[i21] = cArr2[b10 & 15];
                                            i19++;
                                            length = i22;
                                        }
                                        String str11 = new String(cArr);
                                        int i23 = resolveInfo.priority;
                                        Bundle bundle = packageInfo.applicationInfo.metaData;
                                        if (bundle == null) {
                                            packageManager = packageManager;
                                            enumC0048a2 = enumC0048a2;
                                            enumC0048a3 = enumC0048a3;
                                            str2 = str2;
                                        } else {
                                            String str12 = this.f4580i;
                                            if (!bundle.containsKey(str12)) {
                                                i10 = 0;
                                            } else if (bundle.getString(str12).equalsIgnoreCase(str2)) {
                                                da.b.f21660b.c("MatchAppFinder", "matchProp is 1, MetaDataKey is " + str2);
                                                i10 = 1;
                                            } else {
                                                i10 = -1;
                                            }
                                            Iterator it = map.entrySet().iterator();
                                            while (true) {
                                                if (!it.hasNext()) {
                                                    packageManager = packageManager;
                                                    enumC0048a2 = enumC0048a2;
                                                    enumC0048a3 = enumC0048a3;
                                                    str2 = str2;
                                                    HashMap map2 = this.f4572a;
                                                    if (!map2.containsKey(str3) || (strArr = (String[]) map2.get(str3)) == null) {
                                                        z10 = false;
                                                        break;
                                                    }
                                                    int length2 = strArr.length;
                                                    int i24 = 0;
                                                    while (true) {
                                                        if (i24 >= length2) {
                                                            z10 = false;
                                                            break;
                                                        }
                                                        if (str11.equals(strArr[i24])) {
                                                            z10 = true;
                                                            break;
                                                        }
                                                        i24++;
                                                    }
                                                    if (!z10) {
                                                        i11 = i16;
                                                        i12 = i17;
                                                        z11 = false;
                                                        break;
                                                    }
                                                    int iIntValue = ((Integer) this.f4574c.get(str3)).intValue();
                                                    da.b.f21660b.c("MatchAppFinder", "Legacy is success, packageName is " + str3);
                                                    i11 = iIntValue;
                                                    i12 = 1;
                                                } else {
                                                    Map.Entry entry = (Map.Entry) it.next();
                                                    if (bundle.containsKey((String) entry.getKey()) || bundle.containsKey((String) entry.getValue())) {
                                                        String str13 = (String) entry.getKey();
                                                        int i25 = i23;
                                                        String str14 = (String) entry.getValue();
                                                        if (bundle.containsKey(str13) && bundle.containsKey(str14)) {
                                                            packageManager = packageManager;
                                                            String strC = a9.b.c(str3, "&", str11);
                                                            String string = bundle.getString(str13);
                                                            String string2 = bundle.getString(str14);
                                                            if (TextUtils.isEmpty(string) || TextUtils.isEmpty(string2)) {
                                                                enumC0048a2 = enumC0048a2;
                                                                enumC0048a3 = enumC0048a3;
                                                                str2 = str2;
                                                                bVar5 = da.b.f21660b;
                                                                str7 = "args is invalid";
                                                            } else {
                                                                enumC0048a2 = enumC0048a2;
                                                                try {
                                                                    JSONArray jSONArray = new JSONArray(string2);
                                                                    enumC0048a3 = enumC0048a3;
                                                                    if (jSONArray.length() <= 1) {
                                                                        try {
                                                                            arrayList2 = Collections.EMPTY_LIST;
                                                                            str2 = str2;
                                                                        } catch (JSONException e10) {
                                                                            e = e10;
                                                                            str2 = str2;
                                                                            da.b.f21660b.b("X509CertUtil", "Failed to getCertChain: " + e.getMessage());
                                                                            arrayList2 = Collections.EMPTY_LIST;
                                                                        }
                                                                    } else {
                                                                        arrayList2 = new ArrayList(jSONArray.length());
                                                                        str2 = str2;
                                                                        for (int i26 = 0; i26 < jSONArray.length(); i26++) {
                                                                            try {
                                                                                arrayList2.add(jSONArray.getString(i26));
                                                                            } catch (JSONException e11) {
                                                                                e = e11;
                                                                                da.b.f21660b.b("X509CertUtil", "Failed to getCertChain: " + e.getMessage());
                                                                                arrayList2 = Collections.EMPTY_LIST;
                                                                            }
                                                                        }
                                                                    }
                                                                } catch (JSONException e12) {
                                                                    e = e12;
                                                                    enumC0048a3 = enumC0048a3;
                                                                }
                                                                if (arrayList2 == 0) {
                                                                    da.b.f21660b.d("base64 CertChain is null.");
                                                                    arrayList3 = new ArrayList();
                                                                } else {
                                                                    arrayList3 = new ArrayList(arrayList2.size());
                                                                    Iterator it2 = arrayList2.iterator();
                                                                    while (it2.hasNext()) {
                                                                        X509Certificate x509CertificateA2 = c.a((String) it2.next());
                                                                        if (x509CertificateA2 == null) {
                                                                            da.b.f21660b.b("X509CertUtil", "Failed to get cert from CertChain");
                                                                        } else {
                                                                            arrayList3.add(x509CertificateA2);
                                                                        }
                                                                    }
                                                                }
                                                                if (arrayList3.size() == 0) {
                                                                    bVar5 = da.b.f21660b;
                                                                    str7 = "certChain is empty";
                                                                } else {
                                                                    try {
                                                                        applicationInfo2 = context2.getPackageManager().getApplicationInfo(context2.getPackageName(), 128);
                                                                    } catch (PackageManager.NameNotFoundException e13) {
                                                                        e = e13;
                                                                        bVar6 = da.b.f21660b;
                                                                        str8 = "PackageInfo with NameNotFoundException:";
                                                                        bVar6.a(e, "X509CertUtil", str8);
                                                                        applicationInfo2 = null;
                                                                    } catch (Exception e14) {
                                                                        e = e14;
                                                                        bVar6 = da.b.f21660b;
                                                                        str8 = "PackageInfo with Exception:";
                                                                        bVar6.a(e, "X509CertUtil", str8);
                                                                        applicationInfo2 = null;
                                                                    }
                                                                    if (applicationInfo2 != null) {
                                                                        Bundle bundle2 = applicationInfo2.metaData;
                                                                        if (bundle2 == null) {
                                                                            bVar7 = da.b.f21660b;
                                                                            str9 = "failed getCBGRootCA metaData is null";
                                                                        } else {
                                                                            String string3 = bundle2.getString("componentverify_ag_cbg_root");
                                                                            if (TextUtils.isEmpty(string3)) {
                                                                                bVar7 = da.b.f21660b;
                                                                                str9 = "failed getCBGRootCA sdkCbgRoot is null";
                                                                            } else {
                                                                                x509CertificateA = c.a(string3);
                                                                            }
                                                                            if (arrayList3.size() != 0) {
                                                                                z14 = false;
                                                                                break;
                                                                            }
                                                                            if (x509CertificateA == null) {
                                                                                da.b.f21660b.b("X509CertUtil", "rootCert is null,verify failed ");
                                                                            } else {
                                                                                try {
                                                                                    x509CertificateA.checkValidity();
                                                                                    publicKey = x509CertificateA.getPublicKey();
                                                                                    size = arrayList3.size() - 1;
                                                                                    while (true) {
                                                                                        if (size < 0) {
                                                                                            i14 = 1;
                                                                                            while (true) {
                                                                                                if (i14 < arrayList3.size()) {
                                                                                                    z14 = true;
                                                                                                    break;
                                                                                                }
                                                                                                x509Certificate = (X509Certificate) arrayList3.get(i14);
                                                                                                if (x509Certificate == null) {
                                                                                                    i15 = i14;
                                                                                                } else {
                                                                                                    i15 = i14;
                                                                                                    if (x509Certificate.getBasicConstraints() == -1) {
                                                                                                        z15 = x509Certificate.getKeyUsage()[5];
                                                                                                    }
                                                                                                    if (!z15) {
                                                                                                        i14 = i15 + 1;
                                                                                                    }
                                                                                                }
                                                                                                z15 = false;
                                                                                                if (!z15) {
                                                                                                    i14 = i15 + 1;
                                                                                                }
                                                                                            }
                                                                                        } else {
                                                                                            x509Certificate2 = (X509Certificate) arrayList3.get(size);
                                                                                            if (x509Certificate2 != null) {
                                                                                                try {
                                                                                                    x509Certificate2.verify(publicKey);
                                                                                                    x509Certificate2.checkValidity();
                                                                                                    publicKey = x509Certificate2.getPublicKey();
                                                                                                    size--;
                                                                                                } catch (InvalidKeyException | NoSuchAlgorithmException | NoSuchProviderException | SignatureException | CertificateException e15) {
                                                                                                    da.b.f21660b.b("X509CertUtil", "verify failed " + e15.getMessage());
                                                                                                }
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                } catch (CertificateExpiredException | CertificateNotYetValidException e16) {
                                                                                    da.b.f21660b.b("X509CertUtil", "verifyCertChain Exception:" + e16.getMessage());
                                                                                }
                                                                            }
                                                                            z14 = false;
                                                                            break;
                                                                            if (z14) {
                                                                                x509Certificate3 = (X509Certificate) arrayList3.get(0);
                                                                                if (!c.b(x509Certificate3, "CN", "AppGallery Verification")) {
                                                                                    bVar5 = da.b.f21660b;
                                                                                    str7 = "CN is invalid";
                                                                                } else if (c.b(x509Certificate3, "OU", "Huawei CBG Cloud Security Signer")) {
                                                                                    try {
                                                                                        bytes = strC.getBytes("UTF-8");
                                                                                    } catch (UnsupportedEncodingException e17) {
                                                                                        da.b.f21660b.a(e17, "MatchAppFinder", "checkCertChain UnsupportedEncodingException:");
                                                                                        bytes = null;
                                                                                    }
                                                                                    byte[] bArrA = ca.a.a(string);
                                                                                    if (x509Certificate3 != null || bytes == null || bArrA.length == 0) {
                                                                                        da.b.f21660b.d("checkSignature parameter is null");
                                                                                    } else {
                                                                                        try {
                                                                                            java.security.Signature signature = java.security.Signature.getInstance(x509Certificate3.getSigAlgName());
                                                                                            signature.initVerify(x509Certificate3.getPublicKey());
                                                                                            signature.update(bytes);
                                                                                            zVerify = signature.verify(bArrA);
                                                                                        } catch (InvalidKeyException | NoSuchAlgorithmException | SignatureException e18) {
                                                                                            da.b.f21660b.a(e18, "X509CertUtil", "failed checkSignature,Exception:");
                                                                                            zVerify = false;
                                                                                        }
                                                                                        if (zVerify) {
                                                                                            z13 = true;
                                                                                        } else {
                                                                                            bVar5 = da.b.f21660b;
                                                                                            str7 = "signature is invalid";
                                                                                        }
                                                                                        if (z13) {
                                                                                            z12 = true;
                                                                                        } else {
                                                                                            bVar4 = da.b.f21660b;
                                                                                            str6 = "checkSinger failed";
                                                                                        }
                                                                                        if (z12) {
                                                                                            i11 = i25;
                                                                                            i12 = 0;
                                                                                        } else {
                                                                                            da.b.f21660b.b("MatchAppFinder", "checkSinger failed, packageName is " + str3);
                                                                                            packageManager = packageManager;
                                                                                            i23 = i25;
                                                                                            enumC0048a2 = enumC0048a2;
                                                                                            enumC0048a3 = enumC0048a3;
                                                                                            str2 = str2;
                                                                                        }
                                                                                    }
                                                                                    zVerify = false;
                                                                                    if (zVerify) {
                                                                                        bVar5 = da.b.f21660b;
                                                                                        str7 = "signature is invalid";
                                                                                    } else {
                                                                                        z13 = true;
                                                                                    }
                                                                                    if (z13) {
                                                                                        bVar4 = da.b.f21660b;
                                                                                        str6 = "checkSinger failed";
                                                                                    } else {
                                                                                        z12 = true;
                                                                                    }
                                                                                    if (z12) {
                                                                                        da.b.f21660b.b("MatchAppFinder", "checkSinger failed, packageName is " + str3);
                                                                                        packageManager = packageManager;
                                                                                        i23 = i25;
                                                                                        enumC0048a2 = enumC0048a2;
                                                                                        enumC0048a3 = enumC0048a3;
                                                                                        str2 = str2;
                                                                                    } else {
                                                                                        i11 = i25;
                                                                                        i12 = 0;
                                                                                    }
                                                                                } else {
                                                                                    bVar5 = da.b.f21660b;
                                                                                    str7 = "OU is invalid";
                                                                                }
                                                                            } else {
                                                                                bVar5 = da.b.f21660b;
                                                                                str7 = "failed to verify cert chain";
                                                                            }
                                                                        }
                                                                    } else {
                                                                        bVar7 = da.b.f21660b;
                                                                        str9 = "failed getCBGRootCA packageInfo is null";
                                                                    }
                                                                    bVar7.b("X509CertUtil", str9);
                                                                    x509CertificateA = null;
                                                                    if (arrayList3.size() != 0) {
                                                                        z14 = false;
                                                                        break;
                                                                    }
                                                                    if (x509CertificateA == null) {
                                                                        da.b.f21660b.b("X509CertUtil", "rootCert is null,verify failed ");
                                                                    } else {
                                                                        x509CertificateA.checkValidity();
                                                                        publicKey = x509CertificateA.getPublicKey();
                                                                        size = arrayList3.size() - 1;
                                                                        while (true) {
                                                                            if (size < 0) {
                                                                                i14 = 1;
                                                                                while (true) {
                                                                                    if (i14 < arrayList3.size()) {
                                                                                        z14 = true;
                                                                                        break;
                                                                                    }
                                                                                    x509Certificate = (X509Certificate) arrayList3.get(i14);
                                                                                    if (x509Certificate == null) {
                                                                                        i15 = i14;
                                                                                    } else {
                                                                                        i15 = i14;
                                                                                        if (x509Certificate.getBasicConstraints() == -1) {
                                                                                            z15 = x509Certificate.getKeyUsage()[5];
                                                                                        }
                                                                                        if (!z15) {
                                                                                            i14 = i15 + 1;
                                                                                        }
                                                                                    }
                                                                                    z15 = false;
                                                                                    if (!z15) {
                                                                                        i14 = i15 + 1;
                                                                                    }
                                                                                }
                                                                            } else {
                                                                                x509Certificate2 = (X509Certificate) arrayList3.get(size);
                                                                                if (x509Certificate2 != null) {
                                                                                    x509Certificate2.verify(publicKey);
                                                                                    x509Certificate2.checkValidity();
                                                                                    publicKey = x509Certificate2.getPublicKey();
                                                                                    size--;
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                    z14 = false;
                                                                    break;
                                                                    if (z14) {
                                                                        bVar5 = da.b.f21660b;
                                                                        str7 = "failed to verify cert chain";
                                                                    } else {
                                                                        x509Certificate3 = (X509Certificate) arrayList3.get(0);
                                                                        if (!c.b(x509Certificate3, "CN", "AppGallery Verification")) {
                                                                            bVar5 = da.b.f21660b;
                                                                            str7 = "CN is invalid";
                                                                        } else if (c.b(x509Certificate3, "OU", "Huawei CBG Cloud Security Signer")) {
                                                                            bVar5 = da.b.f21660b;
                                                                            str7 = "OU is invalid";
                                                                        } else {
                                                                            bytes = strC.getBytes("UTF-8");
                                                                            byte[] bArrA2 = ca.a.a(string);
                                                                            if (x509Certificate3 != null) {
                                                                                da.b.f21660b.d("checkSignature parameter is null");
                                                                                zVerify = false;
                                                                            } else {
                                                                                da.b.f21660b.d("checkSignature parameter is null");
                                                                                zVerify = false;
                                                                            }
                                                                            if (zVerify) {
                                                                                bVar5 = da.b.f21660b;
                                                                                str7 = "signature is invalid";
                                                                            } else {
                                                                                z13 = true;
                                                                            }
                                                                            if (z13) {
                                                                                bVar4 = da.b.f21660b;
                                                                                str6 = "checkSinger failed";
                                                                            } else {
                                                                                z12 = true;
                                                                            }
                                                                            if (z12) {
                                                                                da.b.f21660b.b("MatchAppFinder", "checkSinger failed, packageName is " + str3);
                                                                                packageManager = packageManager;
                                                                                i23 = i25;
                                                                                enumC0048a2 = enumC0048a2;
                                                                                enumC0048a3 = enumC0048a3;
                                                                                str2 = str2;
                                                                            } else {
                                                                                i11 = i25;
                                                                                i12 = 0;
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                            }
                                                            bVar5.b("MatchAppFinder", str7);
                                                            z13 = false;
                                                            if (z13) {
                                                                bVar4 = da.b.f21660b;
                                                                str6 = "checkSinger failed";
                                                            } else {
                                                                z12 = true;
                                                            }
                                                            if (z12) {
                                                                da.b.f21660b.b("MatchAppFinder", "checkSinger failed, packageName is " + str3);
                                                                packageManager = packageManager;
                                                                i23 = i25;
                                                                enumC0048a2 = enumC0048a2;
                                                                enumC0048a3 = enumC0048a3;
                                                                str2 = str2;
                                                            } else {
                                                                i11 = i25;
                                                                i12 = 0;
                                                            }
                                                        } else {
                                                            packageManager = packageManager;
                                                            enumC0048a2 = enumC0048a2;
                                                            enumC0048a3 = enumC0048a3;
                                                            str2 = str2;
                                                            bVar4 = da.b.f21660b;
                                                            str6 = "skip package " + str3 + " for no signer or no certChain";
                                                        }
                                                        bVar4.b("MatchAppFinder", str6);
                                                        z12 = false;
                                                        if (z12) {
                                                            da.b.f21660b.b("MatchAppFinder", "checkSinger failed, packageName is " + str3);
                                                            packageManager = packageManager;
                                                            i23 = i25;
                                                            enumC0048a2 = enumC0048a2;
                                                            enumC0048a3 = enumC0048a3;
                                                            str2 = str2;
                                                        } else {
                                                            i11 = i25;
                                                            i12 = 0;
                                                        }
                                                    }
                                                }
                                                z11 = true;
                                                break;
                                            }
                                            if (z11) {
                                                ArrayList arrayList4 = this.f4575d;
                                                if (!arrayList4.isEmpty()) {
                                                    int size2 = arrayList4.size();
                                                    int i27 = 0;
                                                    i18 = 0;
                                                    while (i27 < size2) {
                                                        Object obj = arrayList4.get(i27);
                                                        i27++;
                                                        if (((String) obj).equals(str3)) {
                                                            i18 = 1;
                                                        }
                                                    }
                                                }
                                                int i28 = i18;
                                                ArrayList arrayList5 = this.f4576e;
                                                if (!arrayList5.isEmpty()) {
                                                    int size3 = arrayList5.size();
                                                    int i29 = 0;
                                                    while (i29 < size3) {
                                                        Object obj2 = arrayList5.get(i29);
                                                        i29++;
                                                        da.b.f21660b.b("MatchAppFinder", "error input preferred package name");
                                                    }
                                                    da.b.f21660b.c("MatchAppFinder", "match conditions success, packageName is " + str3 + " condition type is 0 condition number is 0");
                                                }
                                                if (bundle.containsKey("ag.application.base_priority")) {
                                                    try {
                                                        i13 = bundle.getInt("ag.application.base_priority") + i11;
                                                    } catch (Exception unused5) {
                                                        da.b.f21660b.b("MatchAppFinder", "skip package " + bundle.getString("ag.application.base_priority") + " is not number");
                                                        i13 = i11 + 1000;
                                                    }
                                                } else {
                                                    i13 = i11 + 1000;
                                                }
                                                aVar = new aa.a();
                                                aVar.f476a = str3;
                                                aVar.f477b = i13;
                                                aVar.f478c = i12;
                                                aVar.f479d = i10;
                                                aVar.f480e = i28;
                                                aVar.f481f = 0;
                                                i16 = i11;
                                                i17 = i12;
                                                i18 = i28;
                                            } else {
                                                i16 = i11;
                                                i17 = i12;
                                            }
                                            if (aVar != null) {
                                                arrayList.add(aVar);
                                            }
                                        }
                                        aVar = null;
                                        if (aVar != null) {
                                            arrayList.add(aVar);
                                        }
                                    } catch (NoSuchAlgorithmException unused6) {
                                        bVar3 = da.b.f21660b;
                                        sb3 = new StringBuilder("skip package ");
                                        sb3.append(str3);
                                        str5 = " for AlgorithmException";
                                        sb3.append(str5);
                                        bVar3.b("MatchAppFinder", sb3.toString());
                                    }
                                }
                            }
                            context = context2;
                            enumC0048a = enumC0048a;
                            packageManager = packageManager;
                            map = map;
                            enumC0048a2 = enumC0048a2;
                            enumC0048a3 = enumC0048a3;
                            str2 = str2;
                            c10 = 0;
                        }
                    } catch (PackageManager.NameNotFoundException unused7) {
                        bVar2 = da.b.f21660b;
                        sb2 = new StringBuilder("skip package ");
                        sb2.append(str3);
                        str4 = " for PackageInfo is null with NameNotFoundException";
                        sb2.append(str4);
                        bVar2.b("MatchAppFinder", sb2.toString());
                        context = context;
                        enumC0048a = enumC0048a;
                        enumC0048a3 = enumC0048a3;
                    } catch (Exception unused8) {
                        bVar2 = da.b.f21660b;
                        sb2 = new StringBuilder("skip package ");
                        sb2.append(str3);
                        str4 = " for PackageInfo is null with Exception";
                        sb2.append(str4);
                        bVar2.b("MatchAppFinder", sb2.toString());
                        context = context;
                        enumC0048a = enumC0048a;
                        enumC0048a3 = enumC0048a3;
                    }
                }
            }
            int i30 = 0;
            if (arrayList != null || arrayList.isEmpty()) {
                return null;
            }
            ArrayList arrayList6 = new ArrayList();
            int size4 = arrayList.size();
            int i31 = 0;
            while (i31 < size4) {
                Object obj3 = arrayList.get(i31);
                i31++;
                aa.a aVar2 = (aa.a) obj3;
                if (aVar2.f479d > -1) {
                    arrayList6.add(aVar2);
                }
            }
            if (!arrayList6.isEmpty()) {
                arrayList = arrayList6;
            }
            ArrayList arrayList7 = new ArrayList();
            int size5 = arrayList.size();
            int i32 = 0;
            while (i32 < size5) {
                Object obj4 = arrayList.get(i32);
                i32++;
                aa.a aVar3 = (aa.a) obj4;
                if (aVar3.f480e == 1) {
                    arrayList7.add(aVar3);
                }
            }
            if (!arrayList7.isEmpty()) {
                arrayList = arrayList7;
            }
            ArrayList arrayList8 = new ArrayList();
            int size6 = arrayList.size();
            int i33 = 0;
            while (i33 < size6) {
                Object obj5 = arrayList.get(i33);
                i33++;
                aa.a aVar4 = (aa.a) obj5;
                if (aVar4.f478c == 0) {
                    arrayList8.add(aVar4);
                }
            }
            if (!arrayList8.isEmpty()) {
                arrayList = arrayList8;
            }
            ArrayList arrayList9 = new ArrayList();
            int size7 = arrayList.size();
            int i34 = 0;
            int i35 = 0;
            while (i35 < size7) {
                Object obj6 = arrayList.get(i35);
                i35++;
                aa.a aVar5 = (aa.a) obj6;
                int i36 = aVar5.f481f;
                if (i36 > i34) {
                    arrayList9.clear();
                    i34 = aVar5.f481f;
                } else if (i36 != i34) {
                    da.b.f21660b.c("OptimizationCenter", "condition Low level");
                }
                arrayList9.add(aVar5);
            }
            if (!arrayList9.isEmpty()) {
                arrayList = arrayList9;
            }
            if (arrayList.size() > 0) {
                int size8 = arrayList.size();
                int i37 = 0;
                while (i30 < size8) {
                    Object obj7 = arrayList.get(i30);
                    i30++;
                    aa.a aVar6 = (aa.a) obj7;
                    int i38 = aVar6.f477b;
                    if (i38 >= i37) {
                        str10 = aVar6.f476a;
                        i37 = i38;
                    }
                }
            }
            return str10;
        }
        intent = new Intent((String) null);
        listQueryBroadcastReceivers = packageManager.queryIntentServices(intent, 0);
        String str15 = "";
        if (listQueryBroadcastReceivers.size() == 0) {
            arrayList = null;
        } else {
            if (TextUtils.isEmpty(null)) {
                str2 = Build.MANUFACTURER;
                c10 = 0;
            } else {
                c10 = 0;
                str2 = (String) Class.forName("android.os.SystemProperties").getMethod("get", String.class).invoke(null, null);
            }
            arrayList = new ArrayList();
            int i110 = 0;
            int i111 = 0;
            int i112 = 0;
            while (r17.hasNext()) {
                if (enumC0048a != enumC0048a3) {
                    applicationInfo = resolveInfo.activityInfo.applicationInfo;
                } else {
                    applicationInfo = resolveInfo.activityInfo.applicationInfo;
                }
                str3 = applicationInfo.packageName;
                packageInfo = packageManager.getPackageInfo(str3, 192);
                if (packageInfo.applicationInfo == null) {
                    da.b.f21660b.b("MatchAppFinder", "skip package " + str3 + " for ApplicationInfo is null");
                } else {
                    signatureArr = packageInfo.signatures;
                    Context context3 = context;
                    if (signatureArr != null) {
                    }
                    bVar3 = da.b.f21660b;
                    sb3 = new StringBuilder("skip package ");
                    sb3.append(str3);
                    str5 = " for no sign";
                    sb3.append(str5);
                    bVar3.b("MatchAppFinder", sb3.toString());
                    context = context3;
                    enumC0048a = enumC0048a;
                    packageManager = packageManager;
                    map = map;
                    enumC0048a2 = enumC0048a2;
                    enumC0048a3 = enumC0048a3;
                    str2 = str2;
                    c10 = 0;
                }
            }
        }
        int i39 = 0;
        if (arrayList != null) {
        }
        return null;
    }
}
