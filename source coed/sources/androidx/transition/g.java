package androidx.transition;

import android.animation.Animator;
import android.animation.AnimatorSet;
import android.animation.TimeInterpolator;
import android.graphics.Path;
import android.util.SparseArray;
import android.util.SparseIntArray;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowId;
import android.widget.ListView;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.WeakHashMap;
import t0.i0;
import t0.p0;

/* JADX INFO: loaded from: classes.dex */
public abstract class g implements Cloneable {

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public ArrayList<o> f4124l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public ArrayList<o> f4125m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public f[] f4126n;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public long f4135x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public long f4136y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public static final Animator[] f4113z = new Animator[0];
    public static final int[] A = {2, 1, 3, 4};
    public static final a B = new a();
    public static final ThreadLocal<v.a<Animator, b>> C = new ThreadLocal<>();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f4114a = getClass().getName();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public long f4115b = -1;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public long f4116c = -1;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public TimeInterpolator f4117d = null;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final ArrayList<Integer> f4118e = new ArrayList<>();

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final ArrayList<View> f4119f = new ArrayList<>();

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public ArrayList<View> f4120g = null;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public p f4121h = new p();

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public p f4122i = new p();
    public m j = null;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final int[] f4123k = A;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final ArrayList<Animator> f4127o = new ArrayList<>();

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public Animator[] f4128p = f4113z;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public int f4129q = 0;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public boolean f4130r = false;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public boolean f4131s = false;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public g f4132t = null;
    public ArrayList<f> u = null;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public ArrayList<Animator> f4133v = new ArrayList<>();

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public k7.c f4134w = B;

    public class a extends k7.c {
        @Override // k7.c
        public final Path k(float f10, float f11, float f12, float f13) {
            Path path = new Path();
            path.moveTo(f10, f11);
            path.lineTo(f12, f13);
            return path;
        }
    }

    public static class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public View f4137a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public String f4138b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public o f4139c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public WindowId f4140d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public g f4141e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public Animator f4142f;
    }

    public static abstract class c {
    }

    public static class d {
        public static long a(Animator animator) {
            return animator.getTotalDuration();
        }

        public static void b(Animator animator, long j) {
            ((AnimatorSet) animator).setCurrentPlayTime(j);
        }
    }

    public class e extends k implements d1.d.i {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public long f4143a;
    }

    public interface f {
        void a();

        void b(g gVar);

        void c(g gVar);

        void d();

        void e(g gVar);

        void f(g gVar);

        void g(g gVar);
    }

    /* JADX INFO: renamed from: androidx.transition.g$g, reason: collision with other inner class name */
    public interface InterfaceC0040g {
        public static final androidx.appcompat.app.s T8;
        public static final a3.c V8;
        public static final androidx.appcompat.app.r S8 = new androidx.appcompat.app.r();
        public static final androidx.appcompat.app.t U8 = new androidx.appcompat.app.t();
        public static final j W8 = new j(0);

        static {
            int i10 = 1;
            T8 = new androidx.appcompat.app.s(i10);
            V8 = new a3.c(i10);
        }

        void c(f fVar, g gVar, boolean z10);
    }

    public static void c(p pVar, View view, o oVar) {
        v.a<View, o> aVar = pVar.f4163a;
        v.a<String, View> aVar2 = pVar.f4166d;
        SparseArray<View> sparseArray = pVar.f4164b;
        v.d<View> dVar = pVar.f4165c;
        aVar.put(view, oVar);
        int id2 = view.getId();
        if (id2 >= 0) {
            if (sparseArray.indexOfKey(id2) >= 0) {
                sparseArray.put(id2, null);
            } else {
                sparseArray.put(id2, view);
            }
        }
        WeakHashMap<View, p0> weakHashMap = i0.f33904a;
        String strG = i0.d.g(view);
        if (strG != null) {
            if (aVar2.containsKey(strG)) {
                aVar2.put(strG, null);
            } else {
                aVar2.put(strG, view);
            }
        }
        if (view.getParent() instanceof ListView) {
            ListView listView = (ListView) view.getParent();
            if (listView.getAdapter().hasStableIds()) {
                long itemIdAtPosition = listView.getItemIdAtPosition(listView.getPositionForView(view));
                if (dVar.f34870a) {
                    int i10 = dVar.f34873d;
                    long[] jArr = dVar.f34871b;
                    Object[] objArr = dVar.f34872c;
                    int i11 = 0;
                    for (int i12 = 0; i12 < i10; i12++) {
                        Object obj = objArr[i12];
                        if (obj != v.e.f34874a) {
                            if (i12 != i11) {
                                jArr[i11] = jArr[i12];
                                objArr[i11] = obj;
                                objArr[i12] = null;
                            }
                            i11++;
                        }
                    }
                    dVar.f34870a = false;
                    dVar.f34873d = i11;
                }
                if (w.a.b(dVar.f34871b, dVar.f34873d, itemIdAtPosition) < 0) {
                    view.setHasTransientState(true);
                    dVar.g(view, itemIdAtPosition);
                    return;
                }
                View view2 = (View) dVar.d(itemIdAtPosition);
                if (view2 != null) {
                    view2.setHasTransientState(false);
                    dVar.g(null, itemIdAtPosition);
                }
            }
        }
    }

    public static v.a<Animator, b> q() {
        ThreadLocal<v.a<Animator, b>> threadLocal = C;
        v.a<Animator, b> aVar = threadLocal.get();
        if (aVar != null) {
            return aVar;
        }
        v.a<Animator, b> aVar2 = new v.a<>();
        threadLocal.set(aVar2);
        return aVar2;
    }

    public void A(View view) {
        if (this.f4130r) {
            if (!this.f4131s) {
                ArrayList<Animator> arrayList = this.f4127o;
                int size = arrayList.size();
                Animator[] animatorArr = (Animator[]) arrayList.toArray(this.f4128p);
                this.f4128p = f4113z;
                for (int i10 = size - 1; i10 >= 0; i10--) {
                    Animator animator = animatorArr[i10];
                    animatorArr[i10] = null;
                    animator.resume();
                }
                this.f4128p = animatorArr;
                w(this, InterfaceC0040g.W8, false);
            }
            this.f4130r = false;
        }
    }

    public void B() {
        J();
        v.a<Animator, b> aVarQ = q();
        ArrayList<Animator> arrayList = this.f4133v;
        int size = arrayList.size();
        int i10 = 0;
        while (i10 < size) {
            Animator animator = arrayList.get(i10);
            i10++;
            Animator animator2 = animator;
            if (aVarQ.containsKey(animator2)) {
                J();
                if (animator2 != null) {
                    animator2.addListener(new h(this, aVarQ));
                    long j = this.f4116c;
                    if (j >= 0) {
                        animator2.setDuration(j);
                    }
                    long j10 = this.f4115b;
                    if (j10 >= 0) {
                        animator2.setStartDelay(animator2.getStartDelay() + j10);
                    }
                    TimeInterpolator timeInterpolator = this.f4117d;
                    if (timeInterpolator != null) {
                        animator2.setInterpolator(timeInterpolator);
                    }
                    animator2.addListener(new i(this));
                    animator2.start();
                }
            }
        }
        this.f4133v.clear();
        m();
    }

    public void C(long j, long j10) {
        long j11 = this.f4135x;
        int i10 = 0;
        boolean z10 = j < j10;
        if ((j10 < 0 && j >= 0) || (j10 > j11 && j <= j11)) {
            this.f4131s = false;
            w(this, InterfaceC0040g.S8, z10);
        }
        ArrayList<Animator> arrayList = this.f4127o;
        int size = arrayList.size();
        Animator[] animatorArr = (Animator[]) arrayList.toArray(this.f4128p);
        this.f4128p = f4113z;
        while (i10 < size) {
            Animator animator = animatorArr[i10];
            animatorArr[i10] = null;
            d.b(animator, Math.min(Math.max(0L, j), d.a(animator)));
            i10++;
            z10 = z10;
        }
        boolean z11 = z10;
        this.f4128p = animatorArr;
        if ((j <= j11 || j10 > j11) && (j >= 0 || j10 < 0)) {
            return;
        }
        if (j > j11) {
            this.f4131s = true;
        }
        w(this, InterfaceC0040g.T8, z11);
    }

    public void D(long j) {
        this.f4116c = j;
    }

    public void E(c cVar) {
    }

    public void F(TimeInterpolator timeInterpolator) {
        this.f4117d = timeInterpolator;
    }

    public void G(k7.c cVar) {
        if (cVar == null) {
            this.f4134w = B;
        } else {
            this.f4134w = cVar;
        }
    }

    public void H() {
    }

    public void I(long j) {
        this.f4115b = j;
    }

    public final void J() {
        if (this.f4129q == 0) {
            w(this, InterfaceC0040g.S8, false);
            this.f4131s = false;
        }
        this.f4129q++;
    }

    public String K(String str) {
        StringBuilder sb2 = new StringBuilder(str);
        sb2.append(getClass().getSimpleName());
        sb2.append("@");
        sb2.append(Integer.toHexString(hashCode()));
        sb2.append(": ");
        if (this.f4116c != -1) {
            sb2.append("dur(");
            sb2.append(this.f4116c);
            sb2.append(") ");
        }
        if (this.f4115b != -1) {
            sb2.append("dly(");
            sb2.append(this.f4115b);
            sb2.append(") ");
        }
        if (this.f4117d != null) {
            sb2.append("interp(");
            sb2.append(this.f4117d);
            sb2.append(") ");
        }
        ArrayList<Integer> arrayList = this.f4118e;
        int size = arrayList.size();
        ArrayList<View> arrayList2 = this.f4119f;
        if (size > 0 || arrayList2.size() > 0) {
            sb2.append("tgts(");
            if (arrayList.size() > 0) {
                for (int i10 = 0; i10 < arrayList.size(); i10++) {
                    if (i10 > 0) {
                        sb2.append(", ");
                    }
                    sb2.append(arrayList.get(i10));
                }
            }
            if (arrayList2.size() > 0) {
                for (int i11 = 0; i11 < arrayList2.size(); i11++) {
                    if (i11 > 0) {
                        sb2.append(", ");
                    }
                    sb2.append(arrayList2.get(i11));
                }
            }
            sb2.append(")");
        }
        return sb2.toString();
    }

    public void a(f fVar) {
        if (this.u == null) {
            this.u = new ArrayList<>();
        }
        this.u.add(fVar);
    }

    public void b(View view) {
        this.f4119f.add(view);
    }

    public void cancel() {
        ArrayList<Animator> arrayList = this.f4127o;
        int size = arrayList.size();
        Animator[] animatorArr = (Animator[]) arrayList.toArray(this.f4128p);
        this.f4128p = f4113z;
        for (int i10 = size - 1; i10 >= 0; i10--) {
            Animator animator = animatorArr[i10];
            animatorArr[i10] = null;
            animator.cancel();
        }
        this.f4128p = animatorArr;
        w(this, InterfaceC0040g.U8, false);
    }

    public abstract void d(o oVar);

    public final void e(View view, boolean z10) {
        if (view == null) {
            return;
        }
        view.getId();
        ArrayList<View> arrayList = this.f4120g;
        if (arrayList == null || !arrayList.contains(view)) {
            if (view.getParent() instanceof ViewGroup) {
                o oVar = new o(view);
                if (z10) {
                    g(oVar);
                } else {
                    d(oVar);
                }
                oVar.f4162c.add(this);
                f(oVar);
                if (z10) {
                    c(this.f4121h, view, oVar);
                } else {
                    c(this.f4122i, view, oVar);
                }
            }
            if (view instanceof ViewGroup) {
                ViewGroup viewGroup = (ViewGroup) view;
                for (int i10 = 0; i10 < viewGroup.getChildCount(); i10++) {
                    e(viewGroup.getChildAt(i10), z10);
                }
            }
        }
    }

    public void f(o oVar) {
    }

    public abstract void g(o oVar);

    public final void h(ViewGroup viewGroup, boolean z10) {
        i(z10);
        ArrayList<Integer> arrayList = this.f4118e;
        int size = arrayList.size();
        ArrayList<View> arrayList2 = this.f4119f;
        if (size <= 0 && arrayList2.size() <= 0) {
            e(viewGroup, z10);
            return;
        }
        for (int i10 = 0; i10 < arrayList.size(); i10++) {
            View viewFindViewById = viewGroup.findViewById(arrayList.get(i10).intValue());
            if (viewFindViewById != null) {
                o oVar = new o(viewFindViewById);
                if (z10) {
                    g(oVar);
                } else {
                    d(oVar);
                }
                oVar.f4162c.add(this);
                f(oVar);
                if (z10) {
                    c(this.f4121h, viewFindViewById, oVar);
                } else {
                    c(this.f4122i, viewFindViewById, oVar);
                }
            }
        }
        for (int i11 = 0; i11 < arrayList2.size(); i11++) {
            View view = arrayList2.get(i11);
            o oVar2 = new o(view);
            if (z10) {
                g(oVar2);
            } else {
                d(oVar2);
            }
            oVar2.f4162c.add(this);
            f(oVar2);
            if (z10) {
                c(this.f4121h, view, oVar2);
            } else {
                c(this.f4122i, view, oVar2);
            }
        }
    }

    public final void i(boolean z10) {
        if (z10) {
            this.f4121h.f4163a.clear();
            this.f4121h.f4164b.clear();
            this.f4121h.f4165c.b();
        } else {
            this.f4122i.f4163a.clear();
            this.f4122i.f4164b.clear();
            this.f4122i.f4165c.b();
        }
    }

    @Override // 
    /* JADX INFO: renamed from: j, reason: merged with bridge method [inline-methods] */
    public g clone() {
        try {
            g gVar = (g) super.clone();
            gVar.f4133v = new ArrayList<>();
            gVar.f4121h = new p();
            gVar.f4122i = new p();
            gVar.f4124l = null;
            gVar.f4125m = null;
            gVar.f4132t = this;
            gVar.u = null;
            return gVar;
        } catch (CloneNotSupportedException e10) {
            throw new RuntimeException(e10);
        }
    }

    public Animator k(ViewGroup viewGroup, o oVar, o oVar2) {
        return null;
    }

    public void l(ViewGroup viewGroup, p pVar, p pVar2, ArrayList<o> arrayList, ArrayList<o> arrayList2) {
        int i10;
        int i11;
        View view;
        o oVar;
        Animator animator;
        o oVar2;
        v.a<Animator, b> aVarQ = q();
        SparseIntArray sparseIntArray = new SparseIntArray();
        int size = arrayList.size();
        p().getClass();
        int i12 = 0;
        while (i12 < size) {
            o oVar3 = arrayList.get(i12);
            o oVar4 = arrayList2.get(i12);
            if (oVar3 != null && !oVar3.f4162c.contains(this)) {
                oVar3 = null;
            }
            if (oVar4 != null && !oVar4.f4162c.contains(this)) {
                oVar4 = null;
            }
            if ((oVar3 != null || oVar4 != null) && (oVar3 == null || oVar4 == null || u(oVar3, oVar4))) {
                Animator animatorK = k(viewGroup, oVar3, oVar4);
                if (animatorK != null) {
                    String str = this.f4114a;
                    if (oVar4 != null) {
                        view = oVar4.f4161b;
                        String[] strArrR = r();
                        if (strArrR != null && strArrR.length > 0) {
                            oVar2 = new o(view);
                            o oVar5 = pVar2.f4163a.get(view);
                            i10 = size;
                            if (oVar5 != null) {
                                int i13 = 0;
                                while (i13 < strArrR.length) {
                                    String str2 = strArrR[i13];
                                    int i14 = i12;
                                    oVar2.f4160a.put(str2, oVar5.f4160a.get(str2));
                                    i13++;
                                    i12 = i14;
                                    oVar5 = oVar5;
                                }
                            }
                            i11 = i12;
                            int i15 = aVarQ.f34883c;
                            int i16 = 0;
                            while (true) {
                                if (i16 >= i15) {
                                    animator = animatorK;
                                    break;
                                }
                                b bVar = aVarQ.get(aVarQ.f(i16));
                                if (bVar.f4139c != null && bVar.f4137a == view && bVar.f4138b.equals(str) && bVar.f4139c.equals(oVar2)) {
                                    animator = null;
                                    break;
                                }
                                i16++;
                            }
                        } else {
                            i10 = size;
                            i11 = i12;
                            animator = animatorK;
                            oVar2 = null;
                        }
                        animatorK = animator;
                        oVar = oVar2;
                    } else {
                        i10 = size;
                        i11 = i12;
                        view = oVar3.f4161b;
                        oVar = null;
                    }
                    if (animatorK != null) {
                        WindowId windowId = viewGroup.getWindowId();
                        b bVar2 = new b();
                        bVar2.f4137a = view;
                        bVar2.f4138b = str;
                        bVar2.f4139c = oVar;
                        bVar2.f4140d = windowId;
                        bVar2.f4141e = this;
                        bVar2.f4142f = animatorK;
                        aVarQ.put(animatorK, bVar2);
                        this.f4133v.add(animatorK);
                    }
                }
                i12 = i11 + 1;
                size = i10;
            }
            i10 = size;
            i11 = i12;
            i12 = i11 + 1;
            size = i10;
        }
        if (sparseIntArray.size() != 0) {
            for (int i17 = 0; i17 < sparseIntArray.size(); i17++) {
                b bVar3 = aVarQ.get(this.f4133v.get(sparseIntArray.keyAt(i17)));
                bVar3.f4142f.setStartDelay(bVar3.f4142f.getStartDelay() + (((long) sparseIntArray.valueAt(i17)) - Long.MAX_VALUE));
            }
        }
    }

    public final void m() {
        int i10 = this.f4129q - 1;
        this.f4129q = i10;
        if (i10 == 0) {
            w(this, InterfaceC0040g.T8, false);
            for (int i11 = 0; i11 < this.f4121h.f4165c.h(); i11++) {
                View view = (View) this.f4121h.f4165c.i(i11);
                if (view != null) {
                    view.setHasTransientState(false);
                }
            }
            for (int i12 = 0; i12 < this.f4122i.f4165c.h(); i12++) {
                View view2 = (View) this.f4122i.f4165c.i(i12);
                if (view2 != null) {
                    view2.setHasTransientState(false);
                }
            }
            this.f4131s = true;
        }
    }

    public g n(View view) {
        ArrayList<View> arrayList = this.f4120g;
        if (view != null) {
            if (arrayList == null) {
                arrayList = new ArrayList<>();
            }
            if (!arrayList.contains(view)) {
                arrayList.add(view);
            }
        }
        this.f4120g = arrayList;
        return this;
    }

    public final o o(View view, boolean z10) {
        m mVar = this.j;
        if (mVar != null) {
            return mVar.o(view, z10);
        }
        ArrayList<o> arrayList = z10 ? this.f4124l : this.f4125m;
        if (arrayList == null) {
            return null;
        }
        int size = arrayList.size();
        int i10 = 0;
        while (true) {
            if (i10 >= size) {
                i10 = -1;
                break;
            }
            o oVar = arrayList.get(i10);
            if (oVar == null) {
                return null;
            }
            if (oVar.f4161b == view) {
                break;
            }
            i10++;
        }
        if (i10 >= 0) {
            return (z10 ? this.f4125m : this.f4124l).get(i10);
        }
        return null;
    }

    public final g p() {
        m mVar = this.j;
        return mVar != null ? mVar.p() : this;
    }

    public String[] r() {
        return null;
    }

    public final o s(View view, boolean z10) {
        m mVar = this.j;
        if (mVar != null) {
            return mVar.s(view, z10);
        }
        return (z10 ? this.f4121h : this.f4122i).f4163a.get(view);
    }

    public boolean t() {
        return !this.f4127o.isEmpty();
    }

    public final String toString() {
        return K("");
    }

    public boolean u(o oVar, o oVar2) {
        if (oVar != null) {
            HashMap map = oVar.f4160a;
            if (oVar2 != null) {
                HashMap map2 = oVar2.f4160a;
                String[] strArrR = r();
                if (strArrR != null) {
                    for (String str : strArrR) {
                        Object obj = map.get(str);
                        Object obj2 = map2.get(str);
                        if ((obj == null && obj2 == null) ? false : (obj == null || obj2 == null) ? true : !obj.equals(obj2)) {
                            return true;
                        }
                    }
                } else {
                    for (String str2 : map.keySet()) {
                        Object obj3 = map.get(str2);
                        Object obj4 = map2.get(str2);
                        if ((obj3 == null && obj4 == null) ? false : (obj3 == null || obj4 == null) ? true : !obj3.equals(obj4)) {
                            return true;
                        }
                    }
                }
            }
        }
        return false;
    }

    public final boolean v(View view) {
        int id2 = view.getId();
        ArrayList<View> arrayList = this.f4120g;
        if (arrayList != null && arrayList.contains(view)) {
            return false;
        }
        ArrayList<Integer> arrayList2 = this.f4118e;
        int size = arrayList2.size();
        ArrayList<View> arrayList3 = this.f4119f;
        return (size == 0 && arrayList3.size() == 0) || arrayList2.contains(Integer.valueOf(id2)) || arrayList3.contains(view);
    }

    public final void w(g gVar, InterfaceC0040g interfaceC0040g, boolean z10) {
        g gVar2 = this.f4132t;
        if (gVar2 != null) {
            gVar2.w(gVar, interfaceC0040g, z10);
        }
        ArrayList<f> arrayList = this.u;
        if (arrayList == null || arrayList.isEmpty()) {
            return;
        }
        int size = this.u.size();
        f[] fVarArr = this.f4126n;
        if (fVarArr == null) {
            fVarArr = new f[size];
        }
        this.f4126n = null;
        f[] fVarArr2 = (f[]) this.u.toArray(fVarArr);
        for (int i10 = 0; i10 < size; i10++) {
            interfaceC0040g.c(fVarArr2[i10], gVar, z10);
            fVarArr2[i10] = null;
        }
        this.f4126n = fVarArr2;
    }

    public void x(View view) {
        if (this.f4131s) {
            return;
        }
        ArrayList<Animator> arrayList = this.f4127o;
        int size = arrayList.size();
        Animator[] animatorArr = (Animator[]) arrayList.toArray(this.f4128p);
        this.f4128p = f4113z;
        for (int i10 = size - 1; i10 >= 0; i10--) {
            Animator animator = animatorArr[i10];
            animatorArr[i10] = null;
            animator.pause();
        }
        this.f4128p = animatorArr;
        w(this, InterfaceC0040g.V8, false);
        this.f4130r = true;
    }

    public void y() {
        v.a<Animator, b> aVarQ = q();
        this.f4135x = 0L;
        for (int i10 = 0; i10 < this.f4133v.size(); i10++) {
            Animator animator = this.f4133v.get(i10);
            b bVar = aVarQ.get(animator);
            if (animator != null && bVar != null) {
                Animator animator2 = bVar.f4142f;
                long j = this.f4116c;
                if (j >= 0) {
                    animator2.setDuration(j);
                }
                long j10 = this.f4115b;
                if (j10 >= 0) {
                    animator2.setStartDelay(animator2.getStartDelay() + j10);
                }
                TimeInterpolator timeInterpolator = this.f4117d;
                if (timeInterpolator != null) {
                    animator2.setInterpolator(timeInterpolator);
                }
                this.f4127o.add(animator);
                this.f4135x = Math.max(this.f4135x, d.a(animator));
            }
        }
        this.f4133v.clear();
    }

    public g z(f fVar) {
        g gVar;
        ArrayList<f> arrayList = this.u;
        if (arrayList != null) {
            if (!arrayList.remove(fVar) && (gVar = this.f4132t) != null) {
                gVar.z(fVar);
            }
            if (this.u.size() == 0) {
                this.u = null;
            }
        }
        return this;
    }
}
