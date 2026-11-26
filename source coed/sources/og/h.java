package og;

import ah.n1;
import ah.q0;
import ah.r4;
import android.app.Activity;
import android.app.PendingIntent;
import android.content.Context;
import android.content.Intent;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageInfo;
import android.content.pm.PackageInstaller;
import android.content.pm.PackageManager;
import android.content.pm.Signature;
import android.content.pm.SigningInfo;
import android.net.Uri;
import android.os.Build;
import android.os.Handler;
import androidx.core.content.FileProvider;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.lang.ref.WeakReference;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.security.MessageDigest;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;
import java.util.Set;
import java.util.zip.ZipEntry;
import java.util.zip.ZipFile;
import kg.f3;
import kg.m2;
import kg.w1;
import okhttp3.Response;
import okhttp3.ResponseBody;
import org.iq80.snappy.SnappyFramed;
import studio.scillarium.ottnavigator.R;
import vh.m1;

/* JADX INFO: loaded from: classes4.dex */
public final class h {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static n1 f29942d;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static jg.b f29944f;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static List<String> f29947i;
    public static r4 j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final cg.z f29948k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final cg.z f29949l;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Activity f29950a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f29951b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final boolean f29952c;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final w1 f29943e = new w1(27);

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static pc.a<ag.a0> f29945g = new ah.l(11);

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static pc.a<ag.a0> f29946h = new ah.m0(15);

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final ByteBuffer f29953a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final Object f29954b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public String f29955c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public int f29956d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public Object f29957e;

        /* JADX INFO: renamed from: og.h$a$a, reason: collision with other inner class name */
        public static final class C0295a {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public final String f29958a;

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public final String f29959b;

            /* JADX INFO: renamed from: c, reason: collision with root package name */
            public final int f29960c;

            /* JADX INFO: renamed from: d, reason: collision with root package name */
            public final int f29961d;

            public C0295a(String str, String str2, int i10, int i11) {
                this.f29958a = str;
                this.f29959b = str2;
                this.f29960c = i10;
                this.f29961d = i11;
            }

            public final boolean equals(Object obj) {
                if (this == obj) {
                    return true;
                }
                if (!(obj instanceof C0295a)) {
                    return false;
                }
                C0295a c0295a = (C0295a) obj;
                return kotlin.jvm.internal.l.a(this.f29958a, c0295a.f29958a) && kotlin.jvm.internal.l.a(this.f29959b, c0295a.f29959b) && this.f29960c == c0295a.f29960c && this.f29961d == c0295a.f29961d;
            }

            public final int hashCode() {
                String str = this.f29958a;
                int iHashCode = (str == null ? 0 : str.hashCode()) * 31;
                String str2 = this.f29959b;
                return ((((iHashCode + (str2 != null ? str2.hashCode() : 0)) * 31) + this.f29960c) * 31) + this.f29961d;
            }

            public final String toString() {
                StringBuilder sbF = a0.g.f("Attribute(name=", this.f29958a, ", value=", this.f29959b, ", type=");
                sbF.append(this.f29960c);
                sbF.append(", data=");
                sbF.append(this.f29961d);
                sbF.append(")");
                return sbF.toString();
            }
        }

        /* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
        /* JADX WARN: Unknown enum class pattern. Please report as an issue! */
        public static final class b {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public static final /* synthetic */ b[] f29962a;

            /* JADX INFO: Fake field, exist only in values array */
            b EF14;

            static {
                String[] strArr = xa.k.f36809a;
                f29962a = new b[]{new b(ah.a.f(36696200577024L, strArr), 0), new b(ah.a.f(36717675413504L, strArr), 1), new b(ah.a.f(36760625086464L, strArr), 2)};
            }

            public b() {
                throw null;
            }

            public static b valueOf(String str) {
                return (b) Enum.valueOf(b.class, str);
            }

            public static b[] values() {
                return (b[]) f29962a.clone();
            }
        }

        public a(byte[] bArr) {
            ah.a.f(36816459661312L, xa.k.f36809a);
            ByteBuffer byteBufferOrder = ByteBuffer.wrap(bArr).order(ByteOrder.LITTLE_ENDIAN);
            this.f29953a = byteBufferOrder;
            dc.u uVar = dc.u.f21755a;
            this.f29954b = uVar;
            b[] bVarArr = b.f29962a;
            this.f29957e = uVar;
            byteBufferOrder.position(8);
            int i10 = byteBufferOrder.getInt();
            byteBufferOrder.position(byteBufferOrder.position() + 4);
            byteBufferOrder.getInt();
            int i11 = byteBufferOrder.getInt();
            int[] iArr = new int[i10];
            for (int i12 = 0; i12 < i10; i12++) {
                iArr[i12] = byteBufferOrder.getInt();
            }
            ArrayList arrayList = new ArrayList(i10);
            for (int i13 = 0; i13 < i10; i13++) {
                int i14 = iArr[i13];
                int iPosition = byteBufferOrder.position();
                byteBufferOrder.position(i14 + i11);
                int i15 = byteBufferOrder.getShort();
                char[] cArr = new char[i15];
                for (int i16 = 0; i16 < i15; i16++) {
                    cArr[i16] = (char) byteBufferOrder.getShort();
                }
                byteBufferOrder.position(iPosition);
                arrayList.add(new String(cArr));
            }
            this.f29954b = arrayList;
        }
    }

    public static final class b implements d {
        @Override // og.h.d
        public final boolean a() {
            return !(Build.VERSION.SDK_INT >= 29);
        }

        @Override // og.h.d
        public final boolean b(Activity activity, File file) throws IOException {
            String[] strArr = xa.k.f36809a;
            ah.a.f(36215164239872L, strArr);
            ah.a.f(36232344109056L, strArr);
            PackageInstaller packageInstaller = activity.getPackageManager().getPackageInstaller();
            ah.a.f(36253818945536L, strArr);
            PackageInstaller.SessionParams sessionParams = new PackageInstaller.SessionParams(1);
            sessionParams.setAppPackageName(activity.getPackageName());
            int iCreateSession = packageInstaller.createSession(sessionParams);
            PackageInstaller.Session sessionOpenSession = packageInstaller.openSession(iCreateSession);
            ah.a.f(36361193127936L, strArr);
            OutputStream outputStreamOpenWrite = sessionOpenSession.openWrite(ah.a.f(36434207571968L, strArr), 0L, -1L);
            ah.a.f(36451387441152L, strArr);
            FileInputStream fileInputStream = new FileInputStream(file);
            try {
                androidx.lifecycle.s.g(fileInputStream, outputStreamOpenWrite);
                fileInputStream.close();
                sessionOpenSession.fsync(outputStreamOpenWrite);
                outputStreamOpenWrite.close();
                sessionOpenSession.commit(PendingIntent.getBroadcast(activity, iCreateSession, new Intent(ah.a.f(36515811950592L, strArr)), Build.VERSION.SDK_INT >= 31 ? 67108864 : 0).getIntentSender());
                return true;
            } catch (Throwable th2) {
                try {
                    throw th2;
                } catch (Throwable th3) {
                    jd.a.c(fileInputStream, th2);
                    throw th3;
                }
            }
        }
    }

    public static final class c implements d {
        @Override // og.h.d
        public final boolean a() {
            return Build.VERSION.SDK_INT >= 24;
        }

        @Override // og.h.d
        public final boolean b(Activity activity, File file) {
            String[] strArr = xa.k.f36809a;
            ah.a.f(35841502085120L, strArr);
            ah.a.f(35858681954304L, strArr);
            if (Build.VERSION.SDK_INT < 24) {
                return false;
            }
            Uri uriA = FileProvider.c(activity.getApplicationContext(), activity.getApplicationContext().getPackageName() + ".provider").a(file);
            Intent intent = new Intent(ah.a.f(35880156790784L, strArr));
            intent.setDataAndType(uriA, ah.a.f(36043365548032L, strArr));
            intent.addFlags(1);
            activity.startActivity(intent);
            return true;
        }
    }

    public interface d {
        boolean a();

        boolean b(Activity activity, File file);
    }

    public static final class e {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final String f29963a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final int f29964b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final int f29965c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final boolean f29966d;

        public e(String str, int i10, int i11, boolean z10) {
            ah.a.f(39277475921920L, xa.k.f36809a);
            this.f29963a = str;
            this.f29964b = i10;
            this.f29965c = i11;
            this.f29966d = z10;
        }
    }

    public static final class f implements Runnable {
        public f() {
        }

        @Override // java.lang.Runnable
        public final void run() {
            try {
                h.this.d();
            } catch (Exception e10) {
                ag.g0.b(e10, null);
            }
        }
    }

    public static final class g implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ WeakReference f29968a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ d f29969b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ h f29970c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final /* synthetic */ File f29971d;

        public g(WeakReference weakReference, d dVar, h hVar, File file) {
            this.f29968a = weakReference;
            this.f29969b = dVar;
            this.f29970c = hVar;
            this.f29971d = file;
        }

        @Override // java.lang.Runnable
        public final void run() {
            Activity activity;
            try {
                WeakReference weakReference = this.f29968a;
                if (weakReference != null && ((activity = (Activity) weakReference.get()) == null || activity.isFinishing())) {
                    return;
                }
                this.f29969b.b(this.f29970c.f29950a, this.f29971d);
            } catch (Exception e10) {
                ag.g0.b(e10, null);
            }
        }
    }

    static {
        String[] strArr = xa.k.f36809a;
        f29947i = Collections.singletonList(ah.a.f(106227426131968L, strArr));
        f29948k = new cg.z(ah.a.f(106257490903040L, strArr), false, null, false, null, false, null, 3574);
        f29949l = new cg.z(ah.a.f(106317620445184L, strArr), false, new q0(13), false, null, false, null, 3570);
    }

    public h(Activity activity, int i10) {
        boolean z10 = (i10 & 4) == 0;
        ah.a.f(105127914504192L, xa.k.f36809a);
        this.f29950a = activity;
        this.f29951b = 1;
        this.f29952c = z10;
        if (f29942d == null || f29944f == null) {
            return;
        }
        d();
    }

    /* JADX WARN: Code duplicated, block: B:17:0x0043  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r1v1, types: [java.util.ArrayList] */
    /* JADX WARN: Type inference failed for: r1v2 */
    /* JADX WARN: Type inference failed for: r1v3, types: [java.util.List] */
    /* JADX WARN: Type inference failed for: r1v9, types: [java.util.ArrayList] */
    /* JADX WARN: Type inference failed for: r5v0, types: [dc.u] */
    /* JADX WARN: Type inference failed for: r5v1, types: [java.util.ArrayList] */
    /* JADX WARN: Type inference failed for: r5v2, types: [java.util.List] */
    /* JADX WARN: Type inference failed for: r5v4, types: [java.util.ArrayList] */
    public static boolean a(h hVar, Context context, File file) {
        Signature[] signatureArr;
        ?? arrayList;
        Signature[] signatureArr2;
        SigningInfo signingInfo;
        Signature[] apkContentsSigners;
        ApplicationInfo applicationInfo;
        ApplicationInfo applicationInfo2;
        SigningInfo signingInfo2;
        Signature[] apkContentsSigners2;
        PackageManager packageManager = context.getPackageManager();
        String packageName = context.getPackageName();
        try {
            int i10 = Build.VERSION.SDK_INT;
            PackageInfo packageInfo = i10 >= 28 ? packageManager.getPackageInfo(packageName, 134217728) : packageManager.getPackageInfo(packageName, 64);
            ?? arrayList2 = dc.u.f21755a;
            int i11 = 0;
            if (i10 >= 28) {
                if (packageInfo == null || (signingInfo2 = packageInfo.signingInfo) == null || (apkContentsSigners2 = signingInfo2.getApkContentsSigners()) == null) {
                    arrayList = arrayList2;
                } else {
                    arrayList = new ArrayList(apkContentsSigners2.length);
                    for (Signature signature : apkContentsSigners2) {
                        arrayList.add(signature.toByteArray());
                    }
                }
            } else if (packageInfo == null || (signatureArr = packageInfo.signatures) == null) {
                arrayList = arrayList2;
            } else {
                arrayList = new ArrayList(signatureArr.length);
                for (Signature signature2 : signatureArr) {
                    arrayList.add(signature2.toByteArray());
                }
            }
            if (!arrayList.isEmpty()) {
                int i12 = Build.VERSION.SDK_INT;
                PackageInfo packageArchiveInfo = i12 >= 28 ? packageManager.getPackageArchiveInfo(file.getAbsolutePath(), 134217728) : packageManager.getPackageArchiveInfo(file.getAbsolutePath(), 64);
                if (packageArchiveInfo != null && (applicationInfo2 = packageArchiveInfo.applicationInfo) != null) {
                    applicationInfo2.sourceDir = file.getAbsolutePath();
                }
                if (packageArchiveInfo != null && (applicationInfo = packageArchiveInfo.applicationInfo) != null) {
                    applicationInfo.publicSourceDir = file.getAbsolutePath();
                }
                if (i12 >= 28) {
                    if (packageArchiveInfo != null && (signingInfo = packageArchiveInfo.signingInfo) != null && (apkContentsSigners = signingInfo.getApkContentsSigners()) != null) {
                        arrayList2 = new ArrayList(apkContentsSigners.length);
                        int length = apkContentsSigners.length;
                        while (i11 < length) {
                            arrayList2.add(apkContentsSigners[i11].toByteArray());
                            i11++;
                        }
                    }
                } else if (packageArchiveInfo != null && (signatureArr2 = packageArchiveInfo.signatures) != null) {
                    arrayList2 = new ArrayList(signatureArr2.length);
                    int length2 = signatureArr2.length;
                    while (i11 < length2) {
                        arrayList2.add(signatureArr2[i11].toByteArray());
                        i11++;
                    }
                }
                if (!arrayList2.isEmpty()) {
                    Iterable iterable = (Iterable) arrayList;
                    ArrayList arrayList3 = new ArrayList(dc.m.O(iterable));
                    Iterator it = iterable.iterator();
                    while (it.hasNext()) {
                        arrayList3.add(b((byte[]) it.next()));
                    }
                    Set setA0 = dc.s.A0(arrayList3);
                    Iterable iterable2 = (Iterable) arrayList2;
                    ArrayList arrayList4 = new ArrayList(dc.m.O(iterable2));
                    Iterator it2 = iterable2.iterator();
                    while (it2.hasNext()) {
                        arrayList4.add(b((byte[]) it2.next()));
                    }
                    Set setA1 = dc.s.A0(arrayList4);
                    Set setZ0 = dc.s.z0(setA0);
                    setZ0.retainAll(setA1);
                    return !setZ0.isEmpty();
                }
            }
        } catch (Exception unused) {
        }
        return true;
    }

    public static final String b(byte[] bArr) {
        String[] strArr = xa.k.f36809a;
        byte[] bArrDigest = MessageDigest.getInstance(ah.a.f(106016972734464L, strArr)).digest(bArr);
        ah.a.f(106051332472832L, strArr);
        return dc.k.z(bArrDigest, ah.a.f(106102872080384L, strArr), new m2(23));
    }

    /* JADX WARN: Code duplicated, block: B:32:0x00e3  */
    /* JADX WARN: Type inference failed for: r11v13, types: [java.lang.Object, java.util.List] */
    /* JADX WARN: Type inference failed for: r11v8, types: [java.lang.Object, java.util.List] */
    /* JADX WARN: Type inference failed for: r4v1, types: [java.lang.Object, java.util.List] */
    /* JADX WARN: Type inference failed for: r4v4, types: [java.lang.Object, java.util.List] */
    public static Integer c(byte[] bArr) {
        Integer numN;
        a aVar = new a(bArr);
        while (true) {
            ByteBuffer byteBuffer = aVar.f29953a;
            if (byteBuffer.remaining() <= 0) {
                a.b[] bVarArr = a.b.f29962a;
                return null;
            }
            int iPosition = byteBuffer.position();
            int i10 = byteBuffer.getInt();
            int i11 = byteBuffer.getInt();
            switch (i10) {
                case 1048833:
                    a.b[] bVarArr2 = a.b.f29962a;
                    return null;
                case 1048834:
                    byteBuffer.position(iPosition + 36);
                    int i12 = byteBuffer.getInt();
                    ?? r10 = aVar.f29954b;
                    aVar.f29955c = (String) dc.s.e0(i12, r10);
                    byteBuffer.position(iPosition + 52);
                    aVar.f29956d = byteBuffer.getShort();
                    byteBuffer.position(iPosition + 56);
                    uc.f fVarW = uc.j.w(0, aVar.f29956d);
                    ArrayList arrayList = new ArrayList(dc.m.O(fVarW));
                    Iterator it = fVarW.iterator();
                    while (((uc.e) it).f34761c) {
                        ((uc.e) it).nextInt();
                        byteBuffer.getInt();
                        int i13 = byteBuffer.getInt();
                        int i14 = byteBuffer.getInt();
                        int i15 = byteBuffer.getInt();
                        arrayList.add(new a.C0295a((String) dc.s.e0(i13, r10), i14 >= 0 ? (String) dc.s.e0(i14, r10) : null, (i15 >> 24) & SnappyFramed.STREAM_IDENTIFIER_FLAG, i15 & 16777215));
                    }
                    aVar.f29957e = arrayList;
                    a.b[] bVarArr3 = a.b.f29962a;
                    String str = aVar.f29955c;
                    String[] strArr = xa.k.f36809a;
                    if (kotlin.jvm.internal.l.a(str, ah.a.f(105368432672768L, strArr))) {
                        int i16 = aVar.f29956d;
                        for (int i17 = 0; i17 < i16; i17++) {
                            a.C0295a c0295a = (a.C0295a) dc.s.e0(i17, aVar.f29957e);
                            if (kotlin.jvm.internal.l.a(c0295a != null ? c0295a.f29958a : null, ah.a.f(105407087378432L, strArr))) {
                                a.C0295a c0295a2 = (a.C0295a) dc.s.e0(i17, aVar.f29957e);
                                if (c0295a2 == null) {
                                    numN = null;
                                } else {
                                    int i18 = c0295a2.f29960c;
                                    if (i18 == 3) {
                                        String str2 = c0295a2.f29959b;
                                        if (str2 != null) {
                                            numN = xc.k.n(10, str2);
                                        } else {
                                            numN = null;
                                        }
                                    } else if (i18 != 16) {
                                        numN = null;
                                    } else {
                                        numN = Integer.valueOf(c0295a2.f29961d);
                                    }
                                }
                                if (numN != null) {
                                    return numN;
                                }
                                a.C0295a c0295a3 = (a.C0295a) dc.s.e0(i17, aVar.f29957e);
                                String str3 = c0295a3 != null ? c0295a3.f29959b : null;
                                if (str3 != null) {
                                    return xc.k.n(10, str3);
                                }
                                return null;
                            }
                        }
                    } else {
                        continue;
                    }
                    break;
                default:
                    byteBuffer.position(iPosition + i11);
                    break;
            }
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final void d() {
        String str;
        cc.j jVar;
        d bVar;
        if (this.f29950a.isFinishing()) {
            return;
        }
        if ((jg.a.f25653b & 8) != 8) {
            cc.n nVar = ag.g0.f588c;
            Integer num = 5;
            long jDoubleValue = (long) (num.doubleValue() * 1000);
            f fVar = new f();
            if (jDoubleValue <= 0) {
                ((Handler) ag.g0.f588c.getValue()).post(fVar);
                return;
            } else {
                ((Handler) ag.g0.f588c.getValue()).postDelayed(fVar, jDoubleValue);
                return;
            }
        }
        cg.z zVar = f3.f26602b;
        String strC = zVar.c();
        String[] strArr = xa.k.f36809a;
        if (kotlin.jvm.internal.l.a(strC, ah.a.f(105166569209856L, strArr))) {
            return;
        }
        if (!this.f29952c && !kotlin.jvm.internal.l.a(zVar.c(), ah.a.f(105183749079040L, strArr))) {
            cc.n nVar2 = ag.g0.f588c;
            studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
            studio.scillarium.ottnavigator.b.a.a().getClass();
            if (1774905323798L + ((ag.a0) f29945g.invoke()).f565a >= System.currentTimeMillis() + ag.g0.f586a || f29948k.d() > ((int) ((System.currentTimeMillis() + ag.g0.f586a) / ((long) 1000)))) {
                return;
            }
        }
        n1 n1Var = f29942d;
        if (n1Var == null || (str = (String) n1Var.invoke()) == null) {
            return;
        }
        final Context applicationContext = this.f29950a.getApplicationContext();
        try {
            PackageInfo packageInfo = applicationContext.getPackageManager().getPackageInfo(applicationContext.getPackageName(), 0);
            jVar = Build.VERSION.SDK_INT >= 28 ? new cc.j(packageInfo.versionName, Integer.valueOf((int) packageInfo.getLongVersionCode())) : new cc.j(packageInfo.versionName, Integer.valueOf(packageInfo.versionCode));
        } catch (PackageManager.NameNotFoundException e10) {
            jVar = null;
            ag.g0.b(e10, null);
        }
        if (jVar == null) {
            return;
        }
        final String str2 = (String) jVar.f5588a;
        final int iIntValue = ((Number) jVar.f5589b).intValue();
        int i10 = this.f29951b;
        if (i10 == 0) {
            bVar = new b();
        } else if (i10 != 1) {
            return;
        } else {
            bVar = new c();
        }
        if (bVar.a()) {
            cg.z zVar2 = f29948k;
            cc.n nVar3 = ag.g0.f588c;
            zVar2.e(Integer.valueOf(((int) ((System.currentTimeMillis() + ag.g0.f586a) / ((long) 1000))) + ((int) (((ag.a0) f29946h.invoke()).f565a / 1000))));
            final d dVar = bVar;
            bg.f.d(str, new pc.l() { // from class: og.f
                @Override // pc.l
                public final Object invoke(Object obj) {
                    String strString;
                    String strE;
                    Response response = (Response) obj;
                    String[] strArr2 = xa.k.f36809a;
                    ah.a.f(105737799860224L, strArr2);
                    if (response.isSuccessful()) {
                        ResponseBody responseBodyBody = response.body();
                        if (responseBodyBody == null || (strString = responseBodyBody.string()) == null || (strE = ag.h0.E(strString)) == null) {
                            return cc.r.f5602a;
                        }
                        final h.e eVar = (h.e) h.f29943e.invoke(strE);
                        if (eVar == null) {
                            return cc.r.f5602a;
                        }
                        cc.n nVar4 = ag.g0.f588c;
                        xa.k.a(105759274696704L);
                        int i11 = eVar.f29964b;
                        int i12 = iIntValue;
                        final h hVar = this;
                        if (i11 > i12) {
                            xa.k.a(105789339467776L);
                            jg.b bVar3 = h.f29944f;
                            final String str3 = bVar3 != null ? (String) bVar3.invoke(eVar) : null;
                            xa.k.a(105819404238848L);
                            if (str3 == null) {
                                return cc.r.f5602a;
                            }
                            if (eVar.f29966d) {
                                f3.f26602b.e(ah.a.f(105849469009920L, strArr2));
                            }
                            final String str4 = str2;
                            final Context context = applicationContext;
                            final h.d dVar2 = dVar;
                            bg.f.d(str3, new pc.l() { // from class: og.g
                                /* JADX WARN: Code duplicated, block: B:37:0x0146  */
                                @Override // pc.l
                                public final Object invoke(Object obj2) throws IOException {
                                    String strF;
                                    int i13;
                                    Integer numC;
                                    InputStream inputStreamByteStream;
                                    h.e eVar2 = eVar;
                                    int i14 = eVar2.f29965c;
                                    h hVar2 = hVar;
                                    Activity activity = hVar2.f29950a;
                                    String str5 = str3;
                                    Response response2 = (Response) obj2;
                                    String[] strArr3 = xa.k.f36809a;
                                    ah.a.f(105467216920576L, strArr3);
                                    if (response2.isSuccessful()) {
                                        if (i14 > 0) {
                                            cc.n nVar5 = ag.g0.f588c;
                                            strF = androidx.appcompat.widget.q.d(Math.abs(((int) ((System.currentTimeMillis() + ag.g0.f586a) / ((long) 1000))) - i14) / ((int) (ag.h0.r(1) / 1000)), " ", " days ago");
                                        } else {
                                            strF = ah.a.f(105501576658944L, strArr3);
                                        }
                                        boolean z10 = m1.f35931a;
                                        studio.scillarium.ottnavigator.b bVar4 = studio.scillarium.ottnavigator.b.f33462g;
                                        String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.has_updates_starting);
                                        ah.a.f(105510166593536L, strArr3);
                                        Integer num2 = 5;
                                        m1.B(activity, string + " v" + str4 + " -> v" + eVar2.f29963a + "(" + eVar2.f29964b + strF + ")", Long.valueOf((long) (num2.doubleValue() * 1000)));
                                        cc.n nVar6 = ag.g0.f588c;
                                        xa.k.a(105574591102976L);
                                        File file = new File(activity.getFilesDir(), ah.a.f(105604655874048L, strArr3));
                                        FileOutputStream fileOutputStream = new FileOutputStream(file);
                                        try {
                                            ResponseBody responseBodyBody2 = response2.body();
                                            int i15 = -1;
                                            if (responseBodyBody2 == null || (inputStreamByteStream = responseBodyBody2.byteStream()) == null) {
                                                i13 = -1;
                                            } else {
                                                try {
                                                    r4 r4Var = h.j;
                                                    boolean z11 = (r4Var == null || ((Boolean) r4Var.invoke(str5)).booleanValue()) ? false : true;
                                                    byte[] bArr = new byte[65536];
                                                    while (true) {
                                                        int i16 = inputStreamByteStream.read(bArr);
                                                        if (i16 == i15) {
                                                            break;
                                                        }
                                                        if (z11) {
                                                            int iT = uc.j.t(sc.d.f32657a, new uc.f(1, 100, 1));
                                                            if (30 <= iT && iT < 61) {
                                                                uc.d dVarU = uc.j.u(uc.j.w(0, i16), 12);
                                                                int i17 = dVarU.f34756a;
                                                                int i18 = dVarU.f34757b;
                                                                int i19 = dVarU.f34758c;
                                                                if ((i19 > 0 && i17 <= i18) || (i19 < 0 && i18 <= i17)) {
                                                                    while (true) {
                                                                        sc.d.f32657a.getClass();
                                                                        bArr[i17] = (byte) sc.d.f32658b.r();
                                                                        if (i17 != i18) {
                                                                            i17 += i19;
                                                                        }
                                                                    }
                                                                }
                                                            }
                                                        }
                                                        fileOutputStream.write(bArr, 0, i16);
                                                        i15 = -1;
                                                        try {
                                                            throw th;
                                                        } catch (Throwable th2) {
                                                            jd.a.c(fileOutputStream, th);
                                                            throw th2;
                                                        }
                                                    }
                                                    i13 = -1;
                                                    cc.r rVar = cc.r.f5602a;
                                                    inputStreamByteStream.close();
                                                } catch (Throwable th3) {
                                                    try {
                                                        throw th3;
                                                    } catch (Throwable th4) {
                                                        jd.a.c(inputStreamByteStream, th3);
                                                        throw th4;
                                                    }
                                                }
                                            }
                                            fileOutputStream.close();
                                            if (file.exists() && file.length() > 0) {
                                                file.deleteOnExit();
                                                try {
                                                    ZipFile zipFile = new ZipFile(file);
                                                    try {
                                                        ZipEntry entry = zipFile.getEntry(ah.a.f(105196633980928L, strArr3));
                                                        if (entry == null) {
                                                            zipFile.close();
                                                            numC = null;
                                                        } else {
                                                            InputStream inputStream = zipFile.getInputStream(entry);
                                                            ah.a.f(105282533326848L, strArr3);
                                                            numC = h.c(androidx.lifecycle.s.n(inputStream));
                                                            zipFile.close();
                                                        }
                                                    } catch (Throwable th5) {
                                                        try {
                                                            throw th5;
                                                        } catch (Throwable th6) {
                                                            jd.a.c(zipFile, th5);
                                                            throw th6;
                                                        }
                                                    }
                                                } catch (Exception e11) {
                                                    ag.g0.b(e11, null);
                                                }
                                                int iIntValue2 = numC != null ? numC.intValue() : Build.VERSION.SDK_INT;
                                                cc.n nVar7 = new cc.n(new ag.i(hVar2, context, file, 2));
                                                if (iIntValue2 > Build.VERSION.SDK_INT) {
                                                    cc.n nVar8 = ag.g0.f588c;
                                                    f3.f26602b.e(ah.a.f(105651900514304L, strArr3));
                                                } else if (((Boolean) nVar7.getValue()).booleanValue()) {
                                                    cc.n nVar9 = ag.g0.f588c;
                                                    long jLongValue = Integer.valueOf(i13).longValue();
                                                    h.g gVar = new h.g(new WeakReference(activity), dVar2, hVar2, file);
                                                    if (jLongValue <= 0) {
                                                        ((Handler) ag.g0.f588c.getValue()).post(gVar);
                                                    } else {
                                                        ((Handler) ag.g0.f588c.getValue()).postDelayed(gVar, jLongValue);
                                                    }
                                                } else {
                                                    cc.n nVar10 = ag.g0.f588c;
                                                    boolean z12 = m1.f35931a;
                                                    studio.scillarium.ottnavigator.b bVar5 = studio.scillarium.ottnavigator.b.f33462g;
                                                    String string2 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.error_occurred);
                                                    ah.a.f(105673375350784L, strArr3);
                                                    m1.B(activity, string2.concat(". You need to reinstall the app manually"), null);
                                                }
                                            }
                                        } catch (Throwable th7) {
                                            throw th7;
                                        }
                                    }
                                    return cc.r.f5602a;
                                }
                            });
                        } else {
                            if (hVar.f29952c) {
                                boolean z10 = m1.f35931a;
                                Activity activity = hVar.f29950a;
                                studio.scillarium.ottnavigator.b bVar4 = studio.scillarium.ottnavigator.b.f33462g;
                                String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.no_updates_avail);
                                ah.a.f(105866648879104L, strArr2);
                                m1.B(activity, string, null);
                            }
                            cg.z zVar3 = f3.f26602b;
                            if (kotlin.jvm.internal.l.a(zVar3.c(), ah.a.f(105931073388544L, strArr2))) {
                                zVar3.e(null);
                            }
                        }
                    }
                    return cc.r.f5602a;
                }
            });
        }
    }
}
