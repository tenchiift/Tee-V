package cd;

import android.app.AppOpsManager;
import android.content.Context;
import android.media.MediaFormat;
import android.os.Binder;
import android.os.Build;
import android.os.Process;
import androidx.fragment.app.FragmentActivity;
import j$.util.Objects;
import java.net.NetworkInterface;
import java.nio.ByteBuffer;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Enumeration;
import java.util.Iterator;
import java.util.List;
import java.util.Random;
import java.util.Set;
import kg.f3;
import oh.e2;
import sh.e3;

/* JADX INFO: loaded from: classes3.dex */
public class q0 {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static long f5726b;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f5727a = 0;

    /* JADX WARN: Code duplicated, block: B:43:0x008a A[RETURN] */
    public static int a(Context context, String str) {
        int iCheckOpNoThrow;
        int iMyPid = Process.myPid();
        int iMyUid = Process.myUid();
        String packageName = context.getPackageName();
        if (context.checkPermission(str, iMyPid, iMyUid) != -1) {
            int i10 = Build.VERSION.SDK_INT;
            String strC = i10 >= 23 ? h0.g.c(str) : null;
            if (strC != null) {
                if (packageName == null) {
                    String[] packagesForUid = context.getPackageManager().getPackagesForUid(iMyUid);
                    if (packagesForUid != null && packagesForUid.length > 0) {
                        packageName = packagesForUid[0];
                    }
                }
                int iMyUid2 = Process.myUid();
                String packageName2 = context.getPackageName();
                int iB = 1;
                if (iMyUid2 == iMyUid && Objects.equals(packageName2, packageName)) {
                    if (i10 >= 29) {
                        AppOpsManager appOpsManagerB = h0.h.b(context);
                        iCheckOpNoThrow = appOpsManagerB == null ? 1 : appOpsManagerB.checkOpNoThrow(strC, Binder.getCallingUid(), packageName);
                        if (iCheckOpNoThrow == 0) {
                            String strA = h0.h.a(context);
                            if (appOpsManagerB != null) {
                                iB = appOpsManagerB.checkOpNoThrow(strC, iMyUid, strA);
                            }
                        }
                        if (iCheckOpNoThrow == 0) {
                            return -2;
                        }
                    } else if (i10 >= 23) {
                        iB = h0.g.b((AppOpsManager) h0.g.a(context), strC, packageName);
                    }
                } else if (i10 >= 23) {
                    iB = h0.g.b((AppOpsManager) h0.g.a(context), strC, packageName);
                }
                iCheckOpNoThrow = iB;
                if (iCheckOpNoThrow == 0) {
                    return -2;
                }
            }
            return 0;
        }
        return -1;
    }

    public static ld.m b() {
        Enumeration<NetworkInterface> networkInterfaces;
        try {
            networkInterfaces = NetworkInterface.getNetworkInterfaces();
        } catch (Throwable unused) {
            networkInterfaces = null;
        }
        Iterable list = networkInterfaces != null ? Collections.list(networkInterfaces) : null;
        if (list == null) {
            list = dc.u.f21755a;
        }
        ArrayList arrayList = new ArrayList();
        for (Object obj : list) {
            NetworkInterface networkInterface = (NetworkInterface) obj;
            if (sd.b.c(networkInterface) && (sd.b.a(networkInterface) || sd.b.b(networkInterface))) {
                arrayList.add(obj);
            }
        }
        return new ld.m(arrayList, new ff.e(null));
    }

    public static int c(int i10, byte[] bArr) {
        return (bArr[i10 + 3] & 255) | (bArr[i10] << 24) | ((bArr[i10 + 1] & 255) << 16) | ((bArr[i10 + 2] & 255) << 8);
    }

    public static int d(int i10, byte[] bArr) {
        return (bArr[i10 + 3] << 24) | (bArr[i10] & 255) | ((bArr[i10 + 1] & 255) << 8) | ((bArr[i10 + 2] & 255) << 16);
    }

    public static int e(byte[] bArr, int i10, int i11, int i12, int i13) {
        int i14 = i13 + i10;
        int i15 = i12 + i10;
        while (i15 < i14 && bArr[i15] == bArr[i15 - i11]) {
            i15++;
        }
        return i15 - i10;
    }

    public static Object f(Set set, Random random) {
        int iNextInt = random.nextInt(set.size());
        Iterator it = set.iterator();
        for (int i10 = 0; i10 < iNextInt && it.hasNext(); i10++) {
            it.next();
        }
        return it.next();
    }

    public static void g(MediaFormat mediaFormat, String str, int i10) {
        if (i10 != -1) {
            mediaFormat.setInteger(str, i10);
        }
    }

    public static void h(MediaFormat mediaFormat, List list) {
        for (int i10 = 0; i10 < list.size(); i10++) {
            mediaFormat.setByteBuffer(androidx.appcompat.view.menu.r.f(i10, "csd-"), ByteBuffer.wrap((byte[]) list.get(i10)));
        }
    }

    public static void i(int i10, byte[] bArr, int i11) {
        bArr[i10] = (byte) (i11 >>> 24);
        bArr[i10 + 1] = (byte) (i11 >>> 16);
        bArr[i10 + 2] = (byte) (i11 >>> 8);
        bArr[i10 + 3] = (byte) i11;
    }

    public static void j(int i10, byte[] bArr, int i11) {
        bArr[i10] = (byte) i11;
        bArr[i10 + 1] = (byte) (i11 >>> 8);
        bArr[i10 + 2] = (byte) (i11 >>> 16);
        bArr[i10 + 3] = (byte) (i11 >>> 24);
    }

    public static void k(FragmentActivity fragmentActivity, int i10, e2 e2Var, pc.a aVar) {
        cc.n nVar = ag.g0.f588c;
        if (ag.h0.t(1) + f5726b >= System.currentTimeMillis() + ag.g0.f586a || !kg.a.f26500g || f3.O.a()) {
            return;
        }
        String strC = f3.N.c();
        if (strC != null ? xc.n.X(strC, new String[]{","}, 0, 6).contains(String.valueOf(i10)) : false) {
            return;
        }
        if (e2Var == null || ((Boolean) e2Var.invoke()).booleanValue()) {
            f5726b = System.currentTimeMillis() + ag.g0.f586a;
            new e3(i10, (String) aVar.invoke()).m(fragmentActivity);
        }
    }

    public String toString() {
        switch (this.f5727a) {
            case 0:
                return "SharingStarted.Eagerly";
            default:
                return super.toString();
        }
    }
}
