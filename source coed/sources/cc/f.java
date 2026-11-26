package cc;

import android.content.Context;
import android.graphics.drawable.Drawable;
import android.os.Handler;
import android.os.Looper;
import android.text.SpannableStringBuilder;
import android.util.Log;
import androidx.appcompat.widget.h0;
import ed.x;
import ed.z;
import java.util.concurrent.atomic.AtomicReferenceFieldUpdater;

/* JADX INFO: loaded from: classes3.dex */
public class f {
    public static void a(SpannableStringBuilder spannableStringBuilder, Object obj, int i10, int i11) {
        for (Object obj2 : spannableStringBuilder.getSpans(i10, i11, obj.getClass())) {
            if (spannableStringBuilder.getSpanStart(obj2) == i10 && spannableStringBuilder.getSpanEnd(obj2) == i11 && spannableStringBuilder.getSpanFlags(obj2) == 33) {
                spannableStringBuilder.removeSpan(obj2);
            }
        }
        spannableStringBuilder.setSpan(obj, i10, i11, 33);
    }

    public static void b(String str, String str2) {
        Log.e("SecurityComp10105308: ".concat(str), str2);
    }

    public static void c(String str, String str2) {
        Log.i("SecurityComp10105308: ".concat(str), str2);
    }

    public static Drawable d(int i10, Context context) {
        return h0.d().f(i10, context);
    }

    public static final zc.i e(gc.d dVar) {
        zc.i iVar;
        zc.i iVar2;
        if (!(dVar instanceof ed.h)) {
            return new zc.i(1, dVar);
        }
        ed.h hVar = (ed.h) dVar;
        AtomicReferenceFieldUpdater atomicReferenceFieldUpdater = ed.h.f22543h;
        loop0: while (true) {
            Object obj = atomicReferenceFieldUpdater.get(hVar);
            iVar = null;
            z zVar = ed.i.f22549b;
            if (obj == null) {
                atomicReferenceFieldUpdater.set(hVar, zVar);
                iVar2 = null;
                break;
            }
            if (obj instanceof zc.i) {
                do {
                    if (atomicReferenceFieldUpdater.compareAndSet(hVar, obj, zVar)) {
                        iVar2 = (zc.i) obj;
                        break loop0;
                    }
                } while (atomicReferenceFieldUpdater.get(hVar) == obj);
            } else if (obj != zVar && !(obj instanceof Throwable)) {
                throw new IllegalStateException(("Inconsistent state " + obj).toString());
            }
        }
        if (iVar2 != null) {
            AtomicReferenceFieldUpdater atomicReferenceFieldUpdater2 = zc.i.f37508g;
            Object obj2 = atomicReferenceFieldUpdater2.get(iVar2);
            if (!(obj2 instanceof zc.r) || ((zc.r) obj2).f37552d == null) {
                zc.i.f37507f.set(iVar2, 536870911);
                atomicReferenceFieldUpdater2.set(iVar2, zc.b.f37466a);
                iVar = iVar2;
            } else {
                iVar2.n();
            }
            if (iVar != null) {
                return iVar;
            }
        }
        return new zc.i(2, dVar);
    }

    public static final x f(Object obj) {
        if (obj != ed.c.f22531a) {
            return (x) obj;
        }
        throw new IllegalStateException("Does not contain segment");
    }

    public static final boolean g(Object obj) {
        return obj == ed.c.f22531a;
    }

    public static e h(g gVar, pc.a aVar) {
        q qVar = q.f5601a;
        int iOrdinal = gVar.ordinal();
        if (iOrdinal == 0) {
            return new n(aVar);
        }
        if (iOrdinal == 1) {
            m mVar = new m();
            mVar.f5593a = aVar;
            mVar.f5594b = qVar;
            return mVar;
        }
        if (iOrdinal != 2) {
            throw new h();
        }
        s sVar = new s();
        sVar.f5603a = aVar;
        sVar.f5604b = qVar;
        return sVar;
    }

    public static n i(pc.a aVar) {
        return new n(aVar);
    }

    public static void j(Runnable runnable) {
        new Handler(Looper.getMainLooper()).postDelayed(runnable, 0L);
    }
}
