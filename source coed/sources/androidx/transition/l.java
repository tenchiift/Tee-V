package androidx.transition;

import android.animation.Animator;
import android.util.SparseArray;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewTreeObserver;
import android.view.WindowId;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes.dex */
public final class l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final androidx.transition.a f4149a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final ThreadLocal<WeakReference<v.a<ViewGroup, ArrayList<g>>>> f4150b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final ArrayList<ViewGroup> f4151c;

    public static class a implements ViewTreeObserver.OnPreDrawListener, View.OnAttachStateChangeListener {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public g f4152a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public ViewGroup f4153b;

        /* JADX INFO: renamed from: androidx.transition.l$a$a, reason: collision with other inner class name */
        public class C0041a extends k {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public final /* synthetic */ v.a f4154a;

            public C0041a(v.a aVar) {
                this.f4154a = aVar;
            }

            @Override // androidx.transition.k, androidx.transition.g.f
            public final void f(g gVar) {
                ((ArrayList) this.f4154a.get(a.this.f4153b)).remove(gVar);
                gVar.z(this);
            }
        }

        /* JADX WARN: Code duplicated, block: B:100:0x020b  */
        /* JADX WARN: Code duplicated, block: B:102:0x0219  */
        /* JADX WARN: Code duplicated, block: B:103:0x0225  */
        /* JADX WARN: Code duplicated, block: B:107:0x0237  */
        /* JADX WARN: Code duplicated, block: B:134:0x01e3 A[EDGE_INSN: B:134:0x01e3->B:90:0x01e3 BREAK  A[LOOP:1: B:18:0x0080->B:89:0x01da], SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:14:0x004c  */
        /* JADX WARN: Code duplicated, block: B:164:0x0203 A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:16:0x0053 A[LOOP:0: B:15:0x0051->B:16:0x0053, LOOP_END] */
        /* JADX WARN: Code duplicated, block: B:20:0x0085  */
        /* JADX WARN: Code duplicated, block: B:22:0x0089  */
        /* JADX WARN: Code duplicated, block: B:24:0x008c  */
        /* JADX WARN: Code duplicated, block: B:26:0x008f  */
        /* JADX WARN: Code duplicated, block: B:28:0x0092  */
        /* JADX WARN: Code duplicated, block: B:29:0x0097  */
        /* JADX WARN: Code duplicated, block: B:31:0x00a2  */
        /* JADX WARN: Code duplicated, block: B:44:0x00ec  */
        /* JADX WARN: Code duplicated, block: B:47:0x00fb  */
        /* JADX WARN: Code duplicated, block: B:49:0x010c  */
        /* JADX WARN: Code duplicated, block: B:62:0x0151  */
        /* JADX WARN: Code duplicated, block: B:64:0x015d  */
        /* JADX WARN: Code duplicated, block: B:77:0x01a0  */
        /* JADX WARN: Code duplicated, block: B:79:0x01a9  */
        /* JADX WARN: Code duplicated, block: B:93:0x01ea  */
        /* JADX WARN: Code duplicated, block: B:95:0x01f8  */
        @Override // android.view.ViewTreeObserver.OnPreDrawListener
        public final boolean onPreDraw() {
            ArrayList arrayList;
            p pVar;
            p pVar2;
            v.a aVar;
            v.a aVar2;
            int i10;
            int[] iArr;
            int i11;
            int i12;
            v.a<Animator, g.b> aVarQ;
            int i13;
            Animator animatorF;
            g.b bVar;
            o oVar;
            o oVar2;
            int i14;
            p pVar3;
            int i15;
            View view;
            o oVar3;
            v.a<String, View> aVar3;
            int i16;
            int i17;
            View viewI;
            View view2;
            SparseArray<View> sparseArray;
            int size;
            int i18;
            View viewValueAt;
            View view3;
            v.d<View> dVar;
            int iH;
            int i19;
            View view4;
            p pVar4;
            int size2;
            int i20;
            g gVar = this.f4152a;
            ViewGroup viewGroup = this.f4153b;
            viewGroup.getViewTreeObserver().removeOnPreDrawListener(this);
            viewGroup.removeOnAttachStateChangeListener(this);
            int i21 = 1;
            if (!l.f4151c.remove(viewGroup)) {
                return true;
            }
            v.a<ViewGroup, ArrayList<g>> aVarB = l.b();
            ArrayList<g> arrayList2 = aVarB.get(viewGroup);
            if (arrayList2 != null) {
                arrayList = arrayList2.size() > 0 ? new ArrayList(arrayList2) : null;
                arrayList2.add(gVar);
                gVar.a(new C0041a(aVarB));
                gVar.h(viewGroup, false);
                if (arrayList != null) {
                    size2 = arrayList.size();
                    i20 = 0;
                    while (i20 < size2) {
                        Object obj = arrayList.get(i20);
                        i20++;
                        ((g) obj).A(viewGroup);
                    }
                }
                gVar.f4124l = new ArrayList<>();
                gVar.f4125m = new ArrayList<>();
                pVar = gVar.f4121h;
                pVar2 = gVar.f4122i;
                aVar = new v.a(pVar.f4163a);
                aVar2 = new v.a(pVar2.f4163a);
                i10 = 0;
                while (true) {
                    iArr = gVar.f4123k;
                    if (i10 < iArr.length) {
                        break;
                    }
                    i14 = iArr[i10];
                    if (i14 != i21) {
                        pVar3 = pVar2;
                        for (i15 = aVar.f34883c - 1; i15 >= 0; i15--) {
                            view = (View) aVar.f(i15);
                            if (view == null && gVar.v(view) && (oVar3 = (o) aVar2.remove(view)) != null && gVar.v(oVar3.f4161b)) {
                                gVar.f4124l.add((o) aVar.g(i15));
                                gVar.f4125m.add(oVar3);
                            }
                        }
                    } else if (i14 != 2) {
                        pVar3 = pVar2;
                        aVar3 = pVar.f4166d;
                        v.a<String, View> aVar4 = pVar3.f4166d;
                        i16 = aVar3.f34883c;
                        for (i17 = 0; i17 < i16; i17++) {
                            viewI = aVar3.i(i17);
                            if (viewI == null && gVar.v(viewI) && (view2 = aVar4.get(aVar3.f(i17))) != null && gVar.v(view2)) {
                                o oVar4 = (o) aVar.get(viewI);
                                o oVar5 = (o) aVar2.get(view2);
                                if (oVar4 != null && oVar5 != null) {
                                    gVar.f4124l.add(oVar4);
                                    gVar.f4125m.add(oVar5);
                                    aVar.remove(viewI);
                                    aVar2.remove(view2);
                                }
                            }
                        }
                    } else if (i14 != 3) {
                        sparseArray = pVar.f4164b;
                        pVar3 = pVar2;
                        SparseArray<View> sparseArray2 = pVar3.f4164b;
                        size = sparseArray.size();
                        for (i18 = 0; i18 < size; i18++) {
                            viewValueAt = sparseArray.valueAt(i18);
                            if (viewValueAt == null && gVar.v(viewValueAt) && (view3 = sparseArray2.get(sparseArray.keyAt(i18))) != null && gVar.v(view3)) {
                                o oVar6 = (o) aVar.get(viewValueAt);
                                o oVar7 = (o) aVar2.get(view3);
                                if (oVar6 != null && oVar7 != null) {
                                    gVar.f4124l.add(oVar6);
                                    gVar.f4125m.add(oVar7);
                                    aVar.remove(viewValueAt);
                                    aVar2.remove(view3);
                                }
                            }
                        }
                    } else if (i14 != 4) {
                        pVar3 = pVar2;
                    } else {
                        dVar = pVar.f4165c;
                        v.d<View> dVar2 = pVar2.f4165c;
                        iH = dVar.h();
                        i19 = 0;
                        while (i19 < iH) {
                            view4 = (View) dVar.i(i19);
                            if (view4 == null && gVar.v(view4)) {
                                pVar4 = pVar2;
                                View view5 = (View) dVar2.d(dVar.f(i19));
                                if (view5 != null && gVar.v(view5)) {
                                    o oVar8 = (o) aVar.get(view4);
                                    o oVar9 = (o) aVar2.get(view5);
                                    if (oVar8 != null && oVar9 != null) {
                                        gVar.f4124l.add(oVar8);
                                        gVar.f4125m.add(oVar9);
                                        aVar.remove(view4);
                                        aVar2.remove(view5);
                                    }
                                }
                                i19++;
                                pVar2 = pVar4;
                            } else {
                                pVar4 = pVar2;
                            }
                            i19++;
                            pVar2 = pVar4;
                        }
                        pVar3 = pVar2;
                    }
                    i10++;
                    pVar2 = pVar3;
                    i21 = 1;
                }
                for (i11 = 0; i11 < aVar.f34883c; i11++) {
                    oVar2 = (o) aVar.i(i11);
                    if (gVar.v(oVar2.f4161b)) {
                        gVar.f4124l.add(oVar2);
                        gVar.f4125m.add(null);
                    }
                }
                for (i12 = 0; i12 < aVar2.f34883c; i12++) {
                    oVar = (o) aVar2.i(i12);
                    if (gVar.v(oVar.f4161b)) {
                        gVar.f4125m.add(oVar);
                        gVar.f4124l.add(null);
                    }
                }
                aVarQ = g.q();
                int i22 = aVarQ.f34883c;
                WindowId windowId = viewGroup.getWindowId();
                for (i13 = i22 - 1; i13 >= 0; i13--) {
                    animatorF = aVarQ.f(i13);
                    if (animatorF == null && (bVar = aVarQ.get(animatorF)) != null) {
                        g gVar2 = bVar.f4141e;
                        View view6 = bVar.f4137a;
                        if (view6 != null && windowId.equals(bVar.f4140d)) {
                            o oVar10 = bVar.f4139c;
                            o oVarS = gVar.s(view6, true);
                            o oVarO = gVar.o(view6, true);
                            if (oVarS == null && oVarO == null) {
                                oVarO = gVar.f4122i.f4163a.get(view6);
                            }
                            if ((oVarS != null || oVarO != null) && gVar2.u(oVar10, oVarO)) {
                                gVar2.p().getClass();
                                if (animatorF.isRunning() || animatorF.isStarted()) {
                                    animatorF.cancel();
                                } else {
                                    aVarQ.remove(animatorF);
                                }
                            }
                        }
                    }
                }
                gVar.l(viewGroup, gVar.f4121h, gVar.f4122i, gVar.f4124l, gVar.f4125m);
                gVar.B();
                return true;
            }
            arrayList2 = new ArrayList<>();
            aVarB.put(viewGroup, arrayList2);
            arrayList2.add(gVar);
            gVar.a(new C0041a(aVarB));
            gVar.h(viewGroup, false);
            if (arrayList != null) {
                size2 = arrayList.size();
                i20 = 0;
                while (i20 < size2) {
                    Object obj2 = arrayList.get(i20);
                    i20++;
                    ((g) obj2).A(viewGroup);
                }
            }
            gVar.f4124l = new ArrayList<>();
            gVar.f4125m = new ArrayList<>();
            pVar = gVar.f4121h;
            pVar2 = gVar.f4122i;
            aVar = new v.a(pVar.f4163a);
            aVar2 = new v.a(pVar2.f4163a);
            i10 = 0;
            while (true) {
                iArr = gVar.f4123k;
                if (i10 < iArr.length) {
                    break;
                    break;
                }
                i14 = iArr[i10];
                if (i14 != i21) {
                    pVar3 = pVar2;
                    while (i15 >= 0) {
                        view = (View) aVar.f(i15);
                        if (view == null) {
                        }
                    }
                } else if (i14 != 2) {
                    pVar3 = pVar2;
                    aVar3 = pVar.f4166d;
                    v.a<String, View> aVar5 = pVar3.f4166d;
                    i16 = aVar3.f34883c;
                    while (i17 < i16) {
                        viewI = aVar3.i(i17);
                        if (viewI == null) {
                        }
                    }
                } else if (i14 != 3) {
                    sparseArray = pVar.f4164b;
                    pVar3 = pVar2;
                    SparseArray<View> sparseArray3 = pVar3.f4164b;
                    size = sparseArray.size();
                    while (i18 < size) {
                        viewValueAt = sparseArray.valueAt(i18);
                        if (viewValueAt == null) {
                        }
                    }
                } else if (i14 != 4) {
                    pVar3 = pVar2;
                } else {
                    dVar = pVar.f4165c;
                    v.d<View> dVar3 = pVar2.f4165c;
                    iH = dVar.h();
                    i19 = 0;
                    while (i19 < iH) {
                        view4 = (View) dVar.i(i19);
                        if (view4 == null) {
                            pVar4 = pVar2;
                        } else {
                            pVar4 = pVar2;
                        }
                        i19++;
                        pVar2 = pVar4;
                    }
                    pVar3 = pVar2;
                }
                i10++;
                pVar2 = pVar3;
                i21 = 1;
            }
            while (i11 < aVar.f34883c) {
                oVar2 = (o) aVar.i(i11);
                if (gVar.v(oVar2.f4161b)) {
                    gVar.f4124l.add(oVar2);
                    gVar.f4125m.add(null);
                }
            }
            while (i12 < aVar2.f34883c) {
                oVar = (o) aVar2.i(i12);
                if (gVar.v(oVar.f4161b)) {
                    gVar.f4125m.add(oVar);
                    gVar.f4124l.add(null);
                }
            }
            aVarQ = g.q();
            int i23 = aVarQ.f34883c;
            WindowId windowId2 = viewGroup.getWindowId();
            while (i13 >= 0) {
                animatorF = aVarQ.f(i13);
                if (animatorF == null) {
                }
            }
            gVar.l(viewGroup, gVar.f4121h, gVar.f4122i, gVar.f4124l, gVar.f4125m);
            gVar.B();
            return true;
        }

        @Override // android.view.View.OnAttachStateChangeListener
        public final void onViewAttachedToWindow(View view) {
        }

        @Override // android.view.View.OnAttachStateChangeListener
        public final void onViewDetachedFromWindow(View view) {
            ViewGroup viewGroup = this.f4153b;
            viewGroup.getViewTreeObserver().removeOnPreDrawListener(this);
            viewGroup.removeOnAttachStateChangeListener(this);
            l.f4151c.remove(viewGroup);
            ArrayList<g> arrayList = l.b().get(viewGroup);
            if (arrayList != null && arrayList.size() > 0) {
                int size = arrayList.size();
                int i10 = 0;
                while (i10 < size) {
                    g gVar = arrayList.get(i10);
                    i10++;
                    gVar.A(viewGroup);
                }
            }
            this.f4152a.i(true);
        }
    }

    static {
        androidx.transition.a aVar = new androidx.transition.a();
        aVar.M(1);
        aVar.L(new d(2));
        aVar.L(new c());
        aVar.L(new d(1));
        f4149a = aVar;
        f4150b = new ThreadLocal<>();
        f4151c = new ArrayList<>();
    }

    public static void a(ViewGroup viewGroup, g gVar) {
        ArrayList<ViewGroup> arrayList = f4151c;
        if (arrayList.contains(viewGroup) || !viewGroup.isLaidOut()) {
            return;
        }
        arrayList.add(viewGroup);
        if (gVar == null) {
            gVar = f4149a;
        }
        g gVarClone = gVar.clone();
        ArrayList<g> arrayList2 = b().get(viewGroup);
        if (arrayList2 != null && arrayList2.size() > 0) {
            int size = arrayList2.size();
            int i10 = 0;
            while (i10 < size) {
                g gVar2 = arrayList2.get(i10);
                i10++;
                gVar2.x(viewGroup);
            }
        }
        gVarClone.h(viewGroup, true);
        if (((f) viewGroup.getTag(R.id.transition_current_scene)) != null) {
            throw null;
        }
        viewGroup.setTag(R.id.transition_current_scene, null);
        a aVar = new a();
        aVar.f4152a = gVarClone;
        aVar.f4153b = viewGroup;
        viewGroup.addOnAttachStateChangeListener(aVar);
        viewGroup.getViewTreeObserver().addOnPreDrawListener(aVar);
    }

    public static v.a<ViewGroup, ArrayList<g>> b() {
        v.a<ViewGroup, ArrayList<g>> aVar;
        ThreadLocal<WeakReference<v.a<ViewGroup, ArrayList<g>>>> threadLocal = f4150b;
        WeakReference<v.a<ViewGroup, ArrayList<g>>> weakReference = threadLocal.get();
        if (weakReference != null && (aVar = weakReference.get()) != null) {
            return aVar;
        }
        v.a<ViewGroup, ArrayList<g>> aVar2 = new v.a<>();
        threadLocal.set(new WeakReference<>(aVar2));
        return aVar2;
    }
}
