package androidx.appcompat.widget;

import android.util.Log;
import android.view.View;
import android.view.ViewParent;
import android.view.inputmethod.EditorInfo;
import android.view.inputmethod.InputConnection;
import android.widget.TextView;
import com.google.protobuf.ByteString;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import java.io.IOException;
import java.nio.MappedByteBuffer;
import java.nio.channels.FileChannel;
import java.util.ArrayList;
import java.util.Collections;
import java.util.IdentityHashMap;
import java.util.List;
import java.util.Map;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicReference;

/* JADX INFO: loaded from: classes.dex */
public class i {
    public static final boolean a(tf.d dVar, String str) {
        Long l10 = (Long) ((Map) ((AtomicReference) dVar.f34437b.getValue()).get()).get(str);
        return l10 != null && System.currentTimeMillis() < l10.longValue();
    }

    public static final void b(ec.c cVar, String str, Long l10) {
        Long lValueOf;
        if (l10.longValue() <= 0) {
            lValueOf = null;
        } else {
            lValueOf = Long.valueOf(l10.longValue() + System.currentTimeMillis());
        }
        cVar.put(str, lValueOf);
    }

    public static final void c(Appendable appendable, int i10) throws IOException {
        for (int i11 = 0; i11 < i10; i11++) {
            appendable.append("\t");
        }
    }

    public static final void d(Throwable th2, Appendable appendable, int i10, String str, StackTraceElement[] stackTraceElementArr, int i11, IdentityHashMap identityHashMap) throws IOException {
        int i12 = 1;
        if (identityHashMap.containsKey(th2)) {
            c(appendable, 1);
            appendable.append("[CIRCULAR REFERENCE: ").append(th2.toString()).append("]").append('\n');
            return;
        }
        identityHashMap.put(th2, cc.r.f5602a);
        c(appendable, i10);
        appendable.append(str).append(th2.toString()).append('\n');
        if (!(th2 instanceof StackOverflowError)) {
            i12 = 0;
            break;
        }
        StackTraceElement stackTraceElement = stackTraceElementArr[0];
        int length = stackTraceElementArr.length;
        while (true) {
            if (i12 >= length) {
                i12 = 0;
                break;
            } else if (kotlin.jvm.internal.l.a(stackTraceElement, stackTraceElementArr[i12])) {
                break;
            } else {
                i12++;
            }
        }
        int length2 = i12 > 0 ? i12 : stackTraceElementArr.length - i11;
        for (int i13 = 0; i13 < length2; i13++) {
            e(stackTraceElementArr[i13], appendable, i10 + 1, 4);
        }
        if (i12 > 0) {
            c(appendable, i10 + 1);
            appendable.append("... ").append(String.valueOf(i12)).append(" calls repeat").append('\n');
        } else if (i11 != 0) {
            c(appendable, i10 + 1);
            appendable.append("... ").append(String.valueOf(i11)).append(" more").append('\n');
        }
        for (Throwable th3 : th2.getSuppressed()) {
            StackTraceElement[] stackTrace = th3.getStackTrace();
            d(th3, appendable, i10 + 1, "Suppressed: ", stackTrace, l(stackTraceElementArr, stackTrace), identityHashMap);
        }
        Throwable cause = th2.getCause();
        if (cause != null) {
            StackTraceElement[] stackTrace2 = cause.getStackTrace();
            d(cause, appendable, i10, "Caused by: ", stackTrace2, l(stackTraceElementArr, stackTrace2), identityHashMap);
        }
    }

    public static void e(StackTraceElement stackTraceElement, Appendable appendable, int i10, int i11) throws IOException {
        String fileName;
        if ((i11 & 2) != 0) {
            i10 = 1;
        }
        c(appendable, i10);
        appendable.append("at ");
        if (stackTraceElement.isNativeMethod()) {
            fileName = "Native Method";
        } else {
            fileName = stackTraceElement.getFileName();
            if (fileName == null) {
                fileName = "Unknown Source";
            }
        }
        appendable.append(stackTraceElement.getClassName()).append(".").append(stackTraceElement.getMethodName()).append("(").append(fileName);
        if (stackTraceElement.getLineNumber() >= 0) {
            appendable.append(":").append(String.valueOf(stackTraceElement.getLineNumber()));
        }
        appendable.append(")").append('\n');
    }

    public static final void f(int i10) {
        if (i10 < 1) {
            throw new IllegalArgumentException(androidx.appcompat.view.menu.r.f(i10, "Expected positive parallelism level, but got ").toString());
        }
    }

    public static float g(float f10, float f11, float f12) {
        if (f10 < f11) {
            return f11;
        }
        return f10 > f12 ? f12 : f10;
    }

    public static int h(int i10, int i11, int i12) {
        if (i10 < i11) {
            return i11;
        }
        return i10 > i12 ? i12 : i10;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static gc.d i(gc.d dVar, gc.d dVar2, pc.p pVar) {
        if (pVar instanceof ic.a) {
            return ((ic.a) pVar).create(dVar, dVar2);
        }
        gc.f context = dVar2.getContext();
        return context == gc.g.f23466a ? new hc.b(dVar2, dVar, pVar) : new hc.c(dVar2, context, pVar, dVar);
    }

    public static final long j(long j) {
        long j10 = (j << 1) + 1;
        int i10 = yc.b.f37161d;
        int i11 = yc.c.f37163a;
        return j10;
    }

    public static String k(ByteString byteString) {
        StringBuilder sb2 = new StringBuilder(byteString.size());
        for (int i10 = 0; i10 < byteString.size(); i10++) {
            byte bByteAt = byteString.byteAt(i10);
            if (bByteAt == 34) {
                sb2.append("\\\"");
            } else if (bByteAt == 39) {
                sb2.append("\\'");
            } else if (bByteAt != 92) {
                switch (bByteAt) {
                    case 7:
                        sb2.append("\\a");
                        break;
                    case 8:
                        sb2.append("\\b");
                        break;
                    case 9:
                        sb2.append("\\t");
                        break;
                    case 10:
                        sb2.append("\\n");
                        break;
                    case 11:
                        sb2.append("\\v");
                        break;
                    case 12:
                        sb2.append("\\f");
                        break;
                    case 13:
                        sb2.append("\\r");
                        break;
                    default:
                        if (bByteAt < 32 || bByteAt > 126) {
                            sb2.append('\\');
                            sb2.append((char) (((bByteAt >>> 6) & 3) + 48));
                            sb2.append((char) (((bByteAt >>> 3) & 7) + 48));
                            sb2.append((char) ((bByteAt & 7) + 48));
                        } else {
                            sb2.append((char) bByteAt);
                        }
                        break;
                }
            } else {
                sb2.append("\\\\");
            }
        }
        return sb2.toString();
    }

    public static final int l(StackTraceElement[] stackTraceElementArr, StackTraceElement[] stackTraceElementArr2) {
        int length = stackTraceElementArr.length - 1;
        for (int length2 = stackTraceElementArr2.length - 1; length >= 0 && length2 >= 0 && kotlin.jvm.internal.l.a(stackTraceElementArr[length], stackTraceElementArr2[length2]); length2--) {
            length--;
        }
        return (stackTraceElementArr.length - 1) - length;
    }

    /* JADX WARN: Code duplicated, block: B:49:0x0159  */
    public static void m(wb.m mVar, int i10) {
        MappedByteBuffer mappedByteBufferL;
        ArrayList<wb.q> arrayList = mVar.f36212p;
        if (!arrayList.isEmpty()) {
            Collections.sort(arrayList);
            wb.q qVar = arrayList.get(0);
            int size = arrayList.size();
            int i11 = 0;
            for (int i12 = 1; i12 < size; i12++) {
                wb.q qVar2 = arrayList.get(i12);
                if (qVar2.f36228a == qVar.f36229b) {
                    qVar.f36229b = qVar2.f36229b;
                } else {
                    i11++;
                    if (i11 != i12) {
                        arrayList.set(i11, qVar2);
                    }
                    qVar = qVar2;
                }
            }
            int i13 = i11 + 1;
            if (size > i13) {
                arrayList.subList(i13, size).clear();
            }
        }
        wb.q qVar3 = arrayList.get(0);
        int i14 = qVar3.f36228a;
        int i15 = mVar.f36202e;
        int i16 = i15 - mVar.f36211o;
        int i17 = i16 - 12;
        int i18 = i16 - i14;
        int i19 = i15 - i14;
        boolean z10 = i17 < i19 + i18;
        if (!z10) {
            mVar.f36203f ^= mVar.f36206i.b(i14, i19);
        }
        int size2 = arrayList.size();
        int i20 = size2 - 1;
        int i21 = mVar.f36202e - arrayList.get(i20).f36229b;
        int i22 = i21 > 0 ? size2 : i20;
        int[] iArr = new int[i22];
        int[] iArr2 = new int[i22];
        int i23 = qVar3.f36228a;
        int i24 = qVar3.f36229b;
        int i25 = 1;
        while (i25 < size2) {
            ArrayList<wb.q> arrayList2 = arrayList;
            wb.q qVar4 = arrayList.get(i25);
            int i26 = i25;
            int i27 = qVar4.f36228a - i24;
            int i28 = size2;
            byte[] bArr = mVar.f36206i.f36195b;
            System.arraycopy(bArr, i24, bArr, i23, i27);
            int i29 = i26 - 1;
            iArr[i29] = i24;
            iArr2[i29] = i24 - i23;
            i23 += i27;
            i24 = qVar4.f36229b;
            i25 = i26 + 1;
            arrayList = arrayList2;
            size2 = i28;
        }
        ArrayList<wb.q> arrayList3 = arrayList;
        if (i21 > 0) {
            byte[] bArr2 = mVar.f36206i.f36195b;
            System.arraycopy(bArr2, i24, bArr2, i23, i21);
            iArr[i20] = i24;
            iArr2[i20] = i24 - i23;
        }
        mVar.f36211o = 0;
        arrayList3.clear();
        if (z10) {
            mVar.f36203f = mVar.f36206i.b(12, i17);
        } else {
            mVar.f36203f ^= mVar.f36206i.b(i14, i18);
        }
        mVar.f36202e = i16;
        if (mVar.f36201d != null) {
            i17 |= 1073741824;
        }
        if (mVar.f36219x == 0) {
            mVar.u.putInt(0, -1);
            mVar.u.putLong(4, mVar.f36203f);
            mVar.u.position(i14);
            mVar.u.put(mVar.f36206i.f36195b, i14, i18);
            mVar.u.putInt(0, i17);
            mVar.f36217v.putInt(0, i17);
            mVar.f36217v.putLong(4, mVar.f36203f);
            mVar.f36217v.position(i14);
            mVar.f36217v.put(mVar.f36206i.f36195b, i14, i18);
        } else {
            mVar.f36206i.m(0, i17);
            mVar.f36206i.n(4, mVar.f36203f);
        }
        int i30 = mVar.f36202e + i10;
        if (mVar.f36206i.f36195b.length - i30 > 32768) {
            int i31 = wb.m.B;
            int iE = wb.o.e(i31, i30 + i31);
            byte[] bArr3 = mVar.f36206i.f36195b;
            if (iE < bArr3.length) {
                byte[] bArr4 = new byte[iE];
                System.arraycopy(bArr3, 0, bArr4, 0, mVar.f36202e);
                mVar.f36206i.f36195b = bArr4;
                if (mVar.f36219x == 0) {
                    FileChannel fileChannel = mVar.f36215s;
                    long j = iE;
                    MappedByteBuffer mappedByteBufferL2 = null;
                    try {
                        fileChannel.truncate(j);
                        mappedByteBufferL = wb.o.l(fileChannel, iE);
                    } catch (IOException unused) {
                        mappedByteBufferL = null;
                    }
                    FileChannel fileChannel2 = mVar.f36216t;
                    try {
                        fileChannel2.truncate(j);
                        mappedByteBufferL2 = wb.o.l(fileChannel2, iE);
                    } catch (IOException unused2) {
                    }
                    if (mappedByteBufferL == null || mappedByteBufferL2 == null) {
                        Log.e("FastKV", mVar.f36199b, new Exception("map failed"));
                        wb.o.q(mVar);
                    } else {
                        mVar.u = mappedByteBufferL;
                        mVar.f36217v = mappedByteBufferL2;
                    }
                }
                d7.j.i(mVar, "truncate finish");
            }
        }
        for (wb.b bVar : mVar.f36204g.values()) {
            int i32 = bVar.f36183a;
            if (i32 > i14) {
                int i33 = i22 - 1;
                int i34 = 0;
                while (i34 <= i33) {
                    int i35 = (i34 + i33) >>> 1;
                    int i36 = iArr[i35];
                    if (i36 >= i32) {
                        if (i36 <= i32) {
                            i33 = i35;
                            break;
                        }
                        i33 = i35 - 1;
                    } else {
                        i34 = i35 + 1;
                    }
                }
                int i37 = iArr2[i33];
                bVar.f36183a -= i37;
                if (bVar.a() >= 6) {
                    ((wb.j) bVar).f36191c -= i37;
                }
            }
        }
        d7.j.i(mVar, "gc finish");
    }

    public static gc.d n(gc.d dVar) {
        gc.d<Object> dVarIntercepted;
        ic.c cVar = dVar instanceof ic.c ? (ic.c) dVar : null;
        return (cVar == null || (dVarIntercepted = cVar.intercepted()) == null) ? dVar : dVarIntercepted;
    }

    public static String o(String str, String str2) {
        int length = str.length() - str2.length();
        if (length < 0 || length > 1) {
            throw new IllegalArgumentException("Invalid input received");
        }
        StringBuilder sb2 = new StringBuilder(str2.length() + str.length());
        for (int i10 = 0; i10 < str.length(); i10++) {
            sb2.append(str.charAt(i10));
            if (str2.length() > i10) {
                sb2.append(str2.charAt(i10));
            }
        }
        return sb2.toString();
    }

    public static void p(EditorInfo editorInfo, InputConnection inputConnection, TextView textView) {
        if (inputConnection == null || editorInfo.hintText != null) {
            return;
        }
        for (ViewParent parent = textView.getParent(); parent instanceof View; parent = parent.getParent()) {
            if (parent instanceof d1) {
                editorInfo.hintText = ((d1) parent).a();
                return;
            }
        }
    }

    public static void q(oe.i iVar, List list, StringBuilder sb2) throws IOException {
        List list2 = list;
        if (list2 == null || list2.isEmpty()) {
            iVar.q();
            return;
        }
        sb2.setLength(0);
        dc.s.g0(list, sb2, aw.aI, "", "", null);
        iVar.u(sb2.toString());
    }

    public static void r(oe.i iVar, String str) throws IOException {
        if (str == null || str.length() == 0) {
            iVar.q();
        } else {
            iVar.u(str);
        }
    }

    public static final long s(long j, yc.d dVar) {
        yc.d dVar2 = yc.d.NANOSECONDS;
        TimeUnit timeUnit = dVar.f37171a;
        TimeUnit timeUnit2 = dVar.f37171a;
        long jConvert = timeUnit.convert(4611686018426999999L, dVar2.f37171a);
        if ((-jConvert) > j || j > jConvert) {
            return j(uc.j.r(yc.d.MILLISECONDS.f37171a.convert(j, timeUnit2), -4611686018427387903L, 4611686018427387903L));
        }
        long jConvert2 = dVar2.f37171a.convert(j, timeUnit2) << 1;
        int i10 = yc.b.f37161d;
        int i11 = yc.c.f37163a;
        return jConvert2;
    }

    public static List t(oe.m mVar) throws IOException {
        if (mVar.d() != oe.b.f29812f) {
            return xc.n.X(mVar.G(), new String[]{aw.aI}, 0, 6);
        }
        mVar.D();
        return null;
    }

    public static String u(oe.m mVar) throws IOException {
        if (mVar.d() != oe.b.f29812f) {
            return mVar.G();
        }
        mVar.D();
        return null;
    }

    public static Object v(pc.p pVar, Object obj, gc.d dVar) {
        gc.f context = dVar.getContext();
        ic.d dVar2 = context == gc.g.f23466a ? new hc.d(dVar) : new hc.e(dVar, context);
        kotlin.jvm.internal.d0.b(2, pVar);
        return pVar.invoke(obj, dVar2);
    }
}
