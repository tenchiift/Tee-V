package a1;

import android.graphics.Color;
import android.net.Uri;
import android.os.Bundle;
import android.os.IBinder;
import android.os.Parcel;
import android.os.Parcelable;
import android.view.MotionEvent;
import java.net.NetworkInterface;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import zc.f1;
import zc.j1;
import zc.n1;
import zc.o1;
import zc.p1;
import zc.s0;

/* JADX INFO: loaded from: classes.dex */
public final class h {
    public static int A(Parcel parcel, int i10) {
        parcel.writeInt(i10 | (-65536));
        parcel.writeInt(0);
        return parcel.dataPosition();
    }

    public static void B(Parcel parcel, int i10) {
        int iDataPosition = parcel.dataPosition();
        parcel.setDataPosition(i10 - 4);
        parcel.writeInt(iDataPosition - i10);
        parcel.setDataPosition(iDataPosition);
    }

    public static void C(Parcel parcel, int i10, int i11) {
        parcel.writeInt(i10 | (i11 << 16));
    }

    /* JADX WARN: Code duplicated, block: B:27:0x006d  */
    /* JADX WARN: Code duplicated, block: B:37:0x0093  */
    /* JADX WARN: Code duplicated, block: B:39:0x0096  */
    /* JADX WARN: Code duplicated, block: B:43:0x0095 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:45:? A[LOOP:0: B:25:0x0067->B:45:?, LOOP_END, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r8v3, types: [T, java.lang.Throwable] */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:33:0x0084 -> B:25:0x0067). Please report as a decompilation issue!!! */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:34:0x0087 -> B:25:0x0067). Please report as a decompilation issue!!! */
    public static final Object a(List list, l lVar, ic.c cVar) throws Throwable {
        f fVar;
        List list2;
        kotlin.jvm.internal.a0 a0Var;
        Iterator it;
        Throwable th2;
        pc.l lVar2;
        if (cVar instanceof f) {
            fVar = (f) cVar;
            int i10 = fVar.f170d;
            if ((i10 & Integer.MIN_VALUE) != 0) {
                fVar.f170d = i10 - Integer.MIN_VALUE;
            } else {
                fVar = new f(cVar);
            }
        } else {
            fVar = new f(cVar);
        }
        Object obj = fVar.f169c;
        int i11 = fVar.f170d;
        Object obj2 = hc.a.f23978a;
        if (i11 != 0) {
            if (i11 == 1) {
                list2 = (List) fVar.f167a;
                cc.l.a(obj);
            } else {
                if (i11 != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                it = fVar.f168b;
                a0Var = (kotlin.jvm.internal.a0) fVar.f167a;
                try {
                    cc.l.a(obj);
                } catch (Throwable th3) {
                    T t10 = a0Var.f27018a;
                    if (t10 == 0) {
                        a0Var.f27018a = th3;
                    } else {
                        b((Throwable) t10, th3);
                    }
                }
            }
            while (it.hasNext()) {
                lVar2 = (pc.l) it.next();
                fVar.f167a = a0Var;
                fVar.f168b = it;
                fVar.f170d = 2;
                if (lVar2.invoke(fVar) == obj2) {
                    return obj2;
                }
            }
            th2 = (Throwable) a0Var.f27018a;
            if (th2 == null) {
                return cc.r.f5602a;
            }
            throw th2;
        }
        cc.l.a(obj);
        ArrayList arrayList = new ArrayList();
        g gVar = new g(list, arrayList, null);
        fVar.f167a = arrayList;
        fVar.f170d = 1;
        if (lVar.a(gVar, fVar) == obj2) {
            return obj2;
        }
        list2 = arrayList;
        a0Var = new kotlin.jvm.internal.a0();
        it = list2.iterator();
        while (it.hasNext()) {
            lVar2 = (pc.l) it.next();
            fVar.f167a = a0Var;
            fVar.f168b = it;
            fVar.f170d = 2;
            if (lVar2.invoke(fVar) == obj2) {
                return obj2;
            }
        }
        th2 = (Throwable) a0Var.f27018a;
        if (th2 == null) {
            return cc.r.f5602a;
        }
        throw th2;
    }

    public static void b(Throwable th2, Throwable th3) {
        if (th2 != th3) {
            kc.b.f26443a.a(th2, th3);
        }
    }

    public static void c(String str, boolean z10) {
        if (!z10) {
            throw new IllegalArgumentException(str);
        }
    }

    public static void d(boolean z10) {
        if (!z10) {
            throw new IllegalArgumentException();
        }
    }

    public static void e(Object... objArr) {
        int length = objArr.length;
        for (int i10 = 0; i10 < length; i10++) {
            if (objArr[i10] == null) {
                throw new NullPointerException(androidx.appcompat.view.menu.r.f(i10, "at index "));
            }
        }
    }

    public static void f(boolean z10) {
        if (!z10) {
            throw new IllegalStateException();
        }
    }

    public static Object[] g(Object[] objArr, Object[]... objArr2) {
        int length = objArr.length;
        for (Object[] objArr3 : objArr2) {
            length += objArr3.length;
        }
        Object[] objArrCopyOf = Arrays.copyOf(objArr, length);
        int length2 = objArr.length;
        for (Object[] objArr4 : objArr2) {
            System.arraycopy(objArr4, 0, objArrCopyOf, length2, objArr4.length);
            length2 += objArr4.length;
        }
        return objArrCopyOf;
    }

    public static final ArrayList h(Iterable iterable, pc.l lVar, pc.l lVar2) {
        Object objInvoke;
        Object objInvoke2;
        ArrayList arrayList = new ArrayList();
        Iterator it = iterable.iterator();
        while (it.hasNext()) {
            NetworkInterface networkInterface = (NetworkInterface) it.next();
            if (sd.b.c(networkInterface) && sd.b.a(networkInterface) && (objInvoke2 = lVar.invoke(networkInterface)) != null) {
                arrayList.add(objInvoke2);
            }
            if (sd.b.c(networkInterface) && sd.b.b(networkInterface) && (objInvoke = lVar2.invoke(networkInterface)) != null) {
                arrayList.add(objInvoke);
            }
        }
        return arrayList;
    }

    public static final void i(gc.f fVar) {
        j1 j1Var = (j1) fVar.get(j1.a.f37523a);
        if (j1Var != null && !j1Var.isActive()) {
            throw j1Var.q();
        }
    }

    public static final j1 j(gc.f fVar) {
        j1 j1Var = (j1) fVar.get(j1.a.f37523a);
        if (j1Var != null) {
            return j1Var;
        }
        throw new IllegalStateException(("Current context doesn't contain Job in it: " + fVar).toString());
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:28:0x0062  */
    /* JADX WARN: Code duplicated, block: B:7:0x0012  */
    public static int k(String str) {
        String str2 = str;
        if (str2 == null) {
            return -1;
        }
        ArrayList<d7.s.a> arrayList = d7.s.f21548a;
        switch (str2) {
            case "audio/x-flac":
                str2 = "audio/flac";
                break;
            case "audio/x-wav":
                str2 = "audio/wav";
                break;
            case "audio/mp3":
                str2 = "audio/mpeg";
                break;
        }
        switch (str2) {
            case "audio/eac3-joc":
            case "audio/ac3":
            case "audio/eac3":
                return 0;
            case "video/mp2p":
                return 10;
            case "video/mp2t":
                return 11;
            case "video/webm":
            case "audio/x-matroska":
            case "application/webm":
            case "audio/webm":
            case "video/x-matroska":
                return 6;
            case "audio/amr-wb":
            case "audio/amr":
            case "audio/3gpp":
                return 3;
            case "image/jpeg":
                return 14;
            case "application/mp4":
            case "audio/mp4":
            case "video/mp4":
                return 8;
            case "text/vtt":
                return 13;
            case "video/x-flv":
                return 5;
            case "audio/ac4":
                return 1;
            case "audio/ogg":
                return 9;
            case "audio/wav":
                return 12;
            case "audio/flac":
                return 4;
            case "audio/mpeg":
                return 7;
            default:
                return -1;
        }
    }

    public static int l(Uri uri) {
        String lastPathSegment = uri.getLastPathSegment();
        if (lastPathSegment == null) {
            return -1;
        }
        if (lastPathSegment.endsWith(".ac3") || lastPathSegment.endsWith(".ec3")) {
            return 0;
        }
        if (lastPathSegment.endsWith(".ac4")) {
            return 1;
        }
        if (lastPathSegment.endsWith(".adts") || lastPathSegment.endsWith(".aac")) {
            return 2;
        }
        if (lastPathSegment.endsWith(".amr")) {
            return 3;
        }
        if (lastPathSegment.endsWith(".flac")) {
            return 4;
        }
        if (lastPathSegment.endsWith(".flv")) {
            return 5;
        }
        if (lastPathSegment.startsWith(".mk", lastPathSegment.length() - 4) || lastPathSegment.endsWith(".webm")) {
            return 6;
        }
        if (lastPathSegment.endsWith(".mp3")) {
            return 7;
        }
        if (lastPathSegment.endsWith(".mp4") || lastPathSegment.startsWith(".m4", lastPathSegment.length() - 4) || lastPathSegment.startsWith(".mp4", lastPathSegment.length() - 5) || lastPathSegment.startsWith(".cmf", lastPathSegment.length() - 5)) {
            return 8;
        }
        if (lastPathSegment.startsWith(".og", lastPathSegment.length() - 4) || lastPathSegment.endsWith(".opus")) {
            return 9;
        }
        if (lastPathSegment.endsWith(".ps") || lastPathSegment.endsWith(".mpeg") || lastPathSegment.endsWith(".mpg") || lastPathSegment.endsWith(".m2p")) {
            return 10;
        }
        if (lastPathSegment.endsWith(".ts") || lastPathSegment.startsWith(".ts", lastPathSegment.length() - 4)) {
            return 11;
        }
        if (lastPathSegment.endsWith(".wav") || lastPathSegment.endsWith(".wave")) {
            return 12;
        }
        if (lastPathSegment.endsWith(".vtt") || lastPathSegment.endsWith(".webvtt")) {
            return 13;
        }
        return (lastPathSegment.endsWith(".jpg") || lastPathSegment.endsWith(".jpeg")) ? 14 : -1;
    }

    public static final long m(long j) {
        int i10 = yc.b.f37161d;
        return j < 0 ? yc.b.f37160c : yc.b.f37159b;
    }

    public static s0 n(j1 j1Var, boolean z10, o1 o1Var, int i10) {
        if ((i10 & 1) != 0) {
            z10 = false;
        }
        boolean z11 = (i10 & 2) != 0;
        return j1Var instanceof p1 ? ((p1) j1Var).V(z10, z11, o1Var) : j1Var.K(z10, z11, new n1(1, o1Var, f1.class, "invoke", "invoke(Ljava/lang/Throwable;)V", 0));
    }

    public static boolean o(MotionEvent motionEvent, int i10) {
        return (motionEvent.getSource() & i10) == i10;
    }

    public static final long p(long j, long j10, yc.d dVar) {
        long j11 = j - j10;
        if (((j11 ^ j) & (~(j11 ^ j10))) >= 0) {
            return androidx.appcompat.widget.i.s(j11, dVar);
        }
        yc.d dVar2 = yc.d.MILLISECONDS;
        if (dVar.compareTo(dVar2) >= 0) {
            return yc.b.h(m(j11));
        }
        long jConvert = dVar.f37171a.convert(1L, dVar2.f37171a);
        long j12 = (j / jConvert) - (j10 / jConvert);
        long j13 = (j % jConvert) - (j10 % jConvert);
        int i10 = yc.b.f37161d;
        return yc.b.e(androidx.appcompat.widget.i.s(j12, dVar2), androidx.appcompat.widget.i.s(j13, dVar));
    }

    public static String q(int i10) {
        Object[] objArr = {Integer.valueOf(Color.red(i10)), Integer.valueOf(Color.green(i10)), Integer.valueOf(Color.blue(i10)), Double.valueOf(((double) Color.alpha(i10)) / 255.0d)};
        int i11 = d7.j0.f21513a;
        return String.format(Locale.US, "rgba(%d,%d,%d,%.3f)", objArr);
    }

    public static void r(Parcel parcel, int i10, Bundle bundle) {
        if (bundle == null) {
            return;
        }
        int iA = A(parcel, i10);
        parcel.writeBundle(bundle);
        B(parcel, iA);
    }

    public static void s(Parcel parcel, int i10, IBinder iBinder) {
        if (iBinder == null) {
            return;
        }
        int iA = A(parcel, i10);
        parcel.writeStrongBinder(iBinder);
        B(parcel, iA);
    }

    public static void t(Parcel parcel, int i10, int[] iArr) {
        if (iArr == null) {
            return;
        }
        int iA = A(parcel, i10);
        parcel.writeIntArray(iArr);
        B(parcel, iA);
    }

    public static void u(Parcel parcel, int i10, long[] jArr) {
        if (jArr == null) {
            return;
        }
        int iA = A(parcel, i10);
        parcel.writeLongArray(jArr);
        B(parcel, iA);
    }

    public static void v(Parcel parcel, int i10, Parcelable parcelable, int i11) {
        if (parcelable == null) {
            return;
        }
        int iA = A(parcel, i10);
        parcelable.writeToParcel(parcel, i11);
        B(parcel, iA);
    }

    public static void w(Parcel parcel, int i10, String str) {
        if (str == null) {
            return;
        }
        int iA = A(parcel, i10);
        parcel.writeString(str);
        B(parcel, iA);
    }

    public static void x(Parcel parcel, int i10, List list) {
        if (list == null) {
            return;
        }
        int iA = A(parcel, i10);
        parcel.writeStringList(list);
        B(parcel, iA);
    }

    public static void y(Parcel parcel, int i10, Parcelable[] parcelableArr, int i11) {
        if (parcelableArr == null) {
            return;
        }
        int iA = A(parcel, i10);
        parcel.writeInt(parcelableArr.length);
        for (Parcelable parcelable : parcelableArr) {
            if (parcelable == null) {
                parcel.writeInt(0);
            } else {
                int iDataPosition = parcel.dataPosition();
                parcel.writeInt(1);
                int iDataPosition2 = parcel.dataPosition();
                parcelable.writeToParcel(parcel, i11);
                int iDataPosition3 = parcel.dataPosition();
                parcel.setDataPosition(iDataPosition);
                parcel.writeInt(iDataPosition3 - iDataPosition2);
                parcel.setDataPosition(iDataPosition3);
            }
        }
        B(parcel, iA);
    }

    public static void z(Parcel parcel, int i10, List list) {
        if (list == null) {
            return;
        }
        int iA = A(parcel, i10);
        int size = list.size();
        parcel.writeInt(size);
        for (int i11 = 0; i11 < size; i11++) {
            Parcelable parcelable = (Parcelable) list.get(i11);
            if (parcelable == null) {
                parcel.writeInt(0);
            } else {
                int iDataPosition = parcel.dataPosition();
                parcel.writeInt(1);
                int iDataPosition2 = parcel.dataPosition();
                parcelable.writeToParcel(parcel, 0);
                int iDataPosition3 = parcel.dataPosition();
                parcel.setDataPosition(iDataPosition);
                parcel.writeInt(iDataPosition3 - iDataPosition2);
                parcel.setDataPosition(iDataPosition3);
            }
        }
        B(parcel, iA);
    }
}
