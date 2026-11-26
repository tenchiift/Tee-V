package androidx.fragment.app;

import android.util.Log;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import androidx.appcompat.app.l;
import androidx.appcompat.app.r;
import com.applovin.impl.ka;
import dc.p;
import dc.s;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import kotlin.jvm.internal.w;

/* JADX INFO: loaded from: classes.dex */
public abstract class h {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final ViewGroup f2879a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final ArrayList f2880b = new ArrayList();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final ArrayList f2881c = new ArrayList();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public boolean f2882d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f2883e;

    public static class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public boolean f2884a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public boolean f2885b;

        public void a(ViewGroup viewGroup) {
        }

        public void b(ViewGroup viewGroup) {
        }

        public void c(e.b bVar) {
        }

        public void d(ViewGroup viewGroup) {
        }
    }

    public static final class b extends c {

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        public final f f2886l;

        public b(c.b bVar, c.a aVar, f fVar) {
            super(bVar, aVar, fVar.f2851c);
            this.f2886l = fVar;
        }

        @Override // androidx.fragment.app.h.c
        public final void b() {
            super.b();
            this.f2889c.f2815m = false;
            this.f2886l.k();
        }

        @Override // androidx.fragment.app.h.c
        public final void e() {
            if (this.f2894h) {
                return;
            }
            this.f2894h = true;
            c.a aVar = this.f2888b;
            c.a aVar2 = c.a.f2898b;
            f fVar = this.f2886l;
            if (aVar != aVar2) {
                if (aVar == c.a.f2899c) {
                    androidx.fragment.app.c cVar = fVar.f2851c;
                    View viewM = cVar.M();
                    if (FragmentManager.L(2)) {
                        Log.v("FragmentManager", "Clearing focus " + viewM.findFocus() + " on view " + viewM + " for Fragment " + cVar);
                    }
                    viewM.clearFocus();
                    return;
                }
                return;
            }
            androidx.fragment.app.c cVar2 = fVar.f2851c;
            View viewFindFocus = cVar2.G.findFocus();
            if (viewFindFocus != null) {
                cVar2.g().f2840k = viewFindFocus;
                if (FragmentManager.L(2)) {
                    Log.v("FragmentManager", "requestFocus: Saved focused view " + viewFindFocus + " for Fragment " + cVar2);
                }
            }
            View viewM2 = this.f2889c.M();
            if (viewM2.getParent() == null) {
                fVar.b();
                viewM2.setAlpha(0.0f);
            }
            if (viewM2.getAlpha() == 0.0f && viewM2.getVisibility() == 0) {
                viewM2.setVisibility(4);
            }
            androidx.fragment.app.c.d dVar = cVar2.J;
            viewM2.setAlpha(dVar == null ? 1.0f : dVar.j);
        }
    }

    public static class c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public b f2887a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public a f2888b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final androidx.fragment.app.c f2889c;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public boolean f2891e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public boolean f2892f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public boolean f2893g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public boolean f2894h;
        public final ArrayList j;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        public final ArrayList f2896k;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final ArrayList f2890d = new ArrayList();

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public boolean f2895i = true;

        /* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
        /* JADX WARN: Unknown enum class pattern. Please report as an issue! */
        public static final class a {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public static final a f2897a;

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public static final a f2898b;

            /* JADX INFO: renamed from: c, reason: collision with root package name */
            public static final a f2899c;

            /* JADX INFO: renamed from: d, reason: collision with root package name */
            public static final /* synthetic */ a[] f2900d;

            static {
                a aVar = new a("NONE", 0);
                f2897a = aVar;
                a aVar2 = new a("ADDING", 1);
                f2898b = aVar2;
                a aVar3 = new a("REMOVING", 2);
                f2899c = aVar3;
                f2900d = new a[]{aVar, aVar2, aVar3};
            }

            public a() {
                throw null;
            }

            public static a valueOf(String str) {
                return (a) Enum.valueOf(a.class, str);
            }

            public static a[] values() {
                return (a[]) f2900d.clone();
            }
        }

        /* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
        /* JADX WARN: Unknown enum class pattern. Please report as an issue! */
        public static final class b {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public static final b f2901a;

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public static final b f2902b;

            /* JADX INFO: renamed from: c, reason: collision with root package name */
            public static final b f2903c;

            /* JADX INFO: renamed from: d, reason: collision with root package name */
            public static final b f2904d;

            /* JADX INFO: renamed from: e, reason: collision with root package name */
            public static final /* synthetic */ b[] f2905e;

            static {
                b bVar = new b("REMOVED", 0);
                f2901a = bVar;
                b bVar2 = new b("VISIBLE", 1);
                f2902b = bVar2;
                b bVar3 = new b("GONE", 2);
                f2903c = bVar3;
                b bVar4 = new b("INVISIBLE", 3);
                f2904d = bVar4;
                f2905e = new b[]{bVar, bVar2, bVar3, bVar4};
            }

            public b() {
                throw null;
            }

            public static b valueOf(String str) {
                return (b) Enum.valueOf(b.class, str);
            }

            public static b[] values() {
                return (b[]) f2905e.clone();
            }

            public final void a(ViewGroup viewGroup, View view) {
                int iOrdinal = ordinal();
                if (iOrdinal == 0) {
                    ViewParent parent = view.getParent();
                    ViewGroup viewGroup2 = parent instanceof ViewGroup ? (ViewGroup) parent : null;
                    if (viewGroup2 != null) {
                        if (FragmentManager.L(2)) {
                            Log.v("FragmentManager", "SpecialEffectsController: Removing view " + view + " from container " + viewGroup2);
                        }
                        viewGroup2.removeView(view);
                        return;
                    }
                    return;
                }
                if (iOrdinal == 1) {
                    if (FragmentManager.L(2)) {
                        Log.v("FragmentManager", "SpecialEffectsController: Setting view " + view + " to VISIBLE");
                    }
                    ViewParent parent2 = view.getParent();
                    if ((parent2 instanceof ViewGroup ? (ViewGroup) parent2 : null) == null) {
                        if (FragmentManager.L(2)) {
                            Log.v("FragmentManager", "SpecialEffectsController: Adding view " + view + " to Container " + viewGroup);
                        }
                        viewGroup.addView(view);
                    }
                    view.setVisibility(0);
                    return;
                }
                if (iOrdinal == 2) {
                    if (FragmentManager.L(2)) {
                        Log.v("FragmentManager", "SpecialEffectsController: Setting view " + view + " to GONE");
                    }
                    view.setVisibility(8);
                    return;
                }
                if (iOrdinal != 3) {
                    return;
                }
                if (FragmentManager.L(2)) {
                    Log.v("FragmentManager", "SpecialEffectsController: Setting view " + view + " to INVISIBLE");
                }
                view.setVisibility(4);
            }
        }

        public c(b bVar, a aVar, androidx.fragment.app.c cVar) {
            this.f2887a = bVar;
            this.f2888b = aVar;
            this.f2889c = cVar;
            ArrayList arrayList = new ArrayList();
            this.j = arrayList;
            this.f2896k = arrayList;
        }

        public final void a(ViewGroup viewGroup) {
            this.f2894h = false;
            if (this.f2891e) {
                return;
            }
            this.f2891e = true;
            if (this.j.isEmpty()) {
                b();
                return;
            }
            for (a aVar : s.x0(this.f2896k)) {
                if (!aVar.f2885b) {
                    aVar.a(viewGroup);
                }
                aVar.f2885b = true;
            }
        }

        public void b() {
            int i10 = 0;
            this.f2894h = false;
            if (this.f2892f) {
                return;
            }
            if (FragmentManager.L(2)) {
                Log.v("FragmentManager", "SpecialEffectsController: " + this + " has called complete.");
            }
            this.f2892f = true;
            ArrayList arrayList = this.f2890d;
            int size = arrayList.size();
            while (i10 < size) {
                Object obj = arrayList.get(i10);
                i10++;
                ((Runnable) obj).run();
            }
        }

        public final void c(a aVar) {
            ArrayList arrayList = this.j;
            if (arrayList.remove(aVar) && arrayList.isEmpty()) {
                b();
            }
        }

        public final void d(b bVar, a aVar) {
            int iOrdinal = aVar.ordinal();
            androidx.fragment.app.c cVar = this.f2889c;
            b bVar2 = b.f2901a;
            if (iOrdinal == 0) {
                if (this.f2887a != bVar2) {
                    if (FragmentManager.L(2)) {
                        Log.v("FragmentManager", "SpecialEffectsController: For fragment " + cVar + " mFinalState = " + this.f2887a + " -> " + bVar + '.');
                    }
                    this.f2887a = bVar;
                    return;
                }
                return;
            }
            if (iOrdinal == 1) {
                if (this.f2887a == bVar2) {
                    if (FragmentManager.L(2)) {
                        Log.v("FragmentManager", "SpecialEffectsController: For fragment " + cVar + " mFinalState = REMOVED -> VISIBLE. mLifecycleImpact = " + this.f2888b + " to ADDING.");
                    }
                    this.f2887a = b.f2902b;
                    this.f2888b = a.f2898b;
                    this.f2895i = true;
                    return;
                }
                return;
            }
            if (iOrdinal != 2) {
                return;
            }
            if (FragmentManager.L(2)) {
                Log.v("FragmentManager", "SpecialEffectsController: For fragment " + cVar + " mFinalState = " + this.f2887a + " -> REMOVED. mLifecycleImpact  = " + this.f2888b + " to REMOVING.");
            }
            this.f2887a = bVar2;
            this.f2888b = a.f2899c;
            this.f2895i = true;
        }

        public void e() {
            this.f2894h = true;
        }

        public final String toString() {
            StringBuilder sbB = r.b("Operation {", Integer.toHexString(System.identityHashCode(this)), "} {finalState = ");
            sbB.append(this.f2887a);
            sbB.append(" lifecycleImpact = ");
            sbB.append(this.f2888b);
            sbB.append(" fragment = ");
            sbB.append(this.f2889c);
            sbB.append('}');
            return sbB.toString();
        }
    }

    public /* synthetic */ class d {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final /* synthetic */ int[] f2906a;

        static {
            int[] iArr = new int[c.a.values().length];
            try {
                iArr[0] = 1;
            } catch (NoSuchFieldError unused) {
            }
            f2906a = iArr;
        }
    }

    public h(ViewGroup viewGroup) {
        this.f2879a = viewGroup;
    }

    public final void a(c cVar) {
        if (cVar.f2895i) {
            cVar.f2887a.a(this.f2879a, cVar.f2889c.M());
            cVar.f2895i = false;
        }
    }

    public abstract void b(ArrayList arrayList, boolean z10);

    public final void c(List<c> list) {
        ArrayList arrayList = new ArrayList();
        Iterator<T> it = list.iterator();
        while (it.hasNext()) {
            p.P(((c) it.next()).f2896k, arrayList);
        }
        List listX0 = s.x0(s.A0(arrayList));
        int size = listX0.size();
        for (int i10 = 0; i10 < size; i10++) {
            ((a) listX0.get(i10)).b(this.f2879a);
        }
        int size2 = list.size();
        for (int i11 = 0; i11 < size2; i11++) {
            a(list.get(i11));
        }
        List listX1 = s.x0(list);
        int size3 = listX1.size();
        for (int i12 = 0; i12 < size3; i12++) {
            c cVar = (c) listX1.get(i12);
            if (cVar.f2896k.isEmpty()) {
                cVar.b();
            }
        }
    }

    public final void d(c.b bVar, c.a aVar, f fVar) {
        synchronized (this.f2880b) {
            try {
                c cVarF = f(fVar.f2851c);
                if (cVarF == null) {
                    androidx.fragment.app.c cVar = fVar.f2851c;
                    cVarF = cVar.f2815m ? g(cVar) : null;
                }
                if (cVarF != null) {
                    cVarF.d(bVar, aVar);
                    return;
                }
                b bVar2 = new b(bVar, aVar, fVar);
                this.f2880b.add(bVar2);
                bVar2.f2890d.add(new l(5, this, bVar2));
                bVar2.f2890d.add(new ka(6, this, bVar2));
                cc.r rVar = cc.r.f5602a;
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    /* JADX WARN: Code duplicated, block: B:79:0x016d  */
    public final void e() {
        boolean z10;
        boolean z11;
        if (this.f2883e) {
            return;
        }
        int i10 = 0;
        if (!this.f2879a.isAttachedToWindow()) {
            h();
            this.f2882d = false;
            return;
        }
        synchronized (this.f2880b) {
            try {
                if (this.f2880b.isEmpty()) {
                    ArrayList arrayList = new ArrayList(this.f2881c);
                    this.f2881c.clear();
                    int size = arrayList.size();
                    while (i10 < size) {
                        Object obj = arrayList.get(i10);
                        i10++;
                        c cVar = (c) obj;
                        if (FragmentManager.L(2)) {
                            Log.v("FragmentManager", "SpecialEffectsController: Cancelling operation " + cVar + " with no incoming pendingOperations");
                        }
                        ViewGroup viewGroup = this.f2879a;
                        if (!cVar.f2891e) {
                            cVar.a(viewGroup);
                        }
                        if (!cVar.f2892f) {
                            this.f2881c.add(cVar);
                        }
                    }
                } else {
                    ArrayList arrayList2 = new ArrayList(this.f2881c);
                    this.f2881c.clear();
                    int size2 = arrayList2.size();
                    int i11 = 0;
                    while (true) {
                        z10 = true;
                        if (i11 >= size2) {
                            break;
                        }
                        Object obj2 = arrayList2.get(i11);
                        i11++;
                        c cVar2 = (c) obj2;
                        if (FragmentManager.L(2)) {
                            Log.v("FragmentManager", "SpecialEffectsController: Cancelling operation " + cVar2);
                        }
                        ViewGroup viewGroup2 = this.f2879a;
                        boolean z12 = cVar2.f2889c.f2815m;
                        if (!cVar2.f2891e) {
                            if (z12) {
                                cVar2.f2893g = true;
                            }
                            cVar2.a(viewGroup2);
                        }
                        if (!cVar2.f2892f) {
                            this.f2881c.add(cVar2);
                        }
                    }
                    j();
                    ArrayList arrayList3 = new ArrayList(this.f2880b);
                    if (arrayList3.isEmpty()) {
                        return;
                    }
                    this.f2880b.clear();
                    this.f2881c.addAll(arrayList3);
                    if (FragmentManager.L(2)) {
                        Log.v("FragmentManager", "SpecialEffectsController: Executing pending operations");
                    }
                    b(arrayList3, this.f2882d);
                    w wVar = new w();
                    wVar.f27027a = true;
                    int size3 = arrayList3.size();
                    boolean z13 = true;
                    int i12 = 0;
                    while (i12 < size3) {
                        Object obj3 = arrayList3.get(i12);
                        i12++;
                        c cVar3 = (c) obj3;
                        if (cVar3.f2896k.isEmpty()) {
                            z11 = false;
                        } else {
                            ArrayList arrayList4 = cVar3.f2896k;
                            if (!(arrayList4 != null) || !arrayList4.isEmpty()) {
                                int size4 = arrayList4.size();
                                int i13 = 0;
                                while (true) {
                                    if (i13 < size4) {
                                        Object obj4 = arrayList4.get(i13);
                                        i13++;
                                        a aVar = (a) obj4;
                                        aVar.getClass();
                                        if (!(aVar instanceof androidx.fragment.app.b.c)) {
                                            z11 = false;
                                        }
                                    }
                                }
                            }
                            z11 = true;
                        }
                        wVar.f27027a = z11;
                        if (!cVar3.f2889c.f2815m) {
                            z13 = false;
                        }
                    }
                    if (wVar.f27027a) {
                        ArrayList arrayList5 = new ArrayList();
                        int size5 = arrayList3.size();
                        int i14 = 0;
                        while (i14 < size5) {
                            Object obj5 = arrayList3.get(i14);
                            i14++;
                            p.P(((c) obj5).f2896k, arrayList5);
                        }
                        if (arrayList5.isEmpty()) {
                            z10 = false;
                        }
                    } else {
                        z10 = false;
                    }
                    wVar.f27027a = z10;
                    if (!z13) {
                        i(arrayList3);
                        c(arrayList3);
                    } else if (z10) {
                        i(arrayList3);
                        int size6 = arrayList3.size();
                        for (int i15 = 0; i15 < size6; i15++) {
                            a((c) arrayList3.get(i15));
                        }
                    }
                    this.f2882d = false;
                    if (FragmentManager.L(2)) {
                        Log.v("FragmentManager", "SpecialEffectsController: Finished executing pending operations");
                    }
                }
                cc.r rVar = cc.r.f5602a;
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public final c f(androidx.fragment.app.c cVar) {
        Object obj;
        ArrayList arrayList = this.f2880b;
        int size = arrayList.size();
        int i10 = 0;
        while (i10 < size) {
            obj = arrayList.get(i10);
            i10++;
            c cVar2 = (c) obj;
            if (kotlin.jvm.internal.l.a(cVar2.f2889c, cVar) && !cVar2.f2891e) {
                return (c) obj;
            }
        }
        obj = null;
        return (c) obj;
    }

    public final c g(androidx.fragment.app.c cVar) {
        Object obj;
        ArrayList arrayList = this.f2881c;
        int size = arrayList.size();
        int i10 = 0;
        while (i10 < size) {
            obj = arrayList.get(i10);
            i10++;
            c cVar2 = (c) obj;
            if (kotlin.jvm.internal.l.a(cVar2.f2889c, cVar) && !cVar2.f2891e) {
                return (c) obj;
            }
        }
        obj = null;
        return (c) obj;
    }

    public final void h() {
        String str;
        String str2;
        if (FragmentManager.L(2)) {
            Log.v("FragmentManager", "SpecialEffectsController: Forcing all operations to complete");
        }
        boolean zIsAttachedToWindow = this.f2879a.isAttachedToWindow();
        synchronized (this.f2880b) {
            try {
                j();
                i(this.f2880b);
                ArrayList arrayList = new ArrayList(this.f2881c);
                int size = arrayList.size();
                int i10 = 0;
                int i11 = 0;
                while (i11 < size) {
                    Object obj = arrayList.get(i11);
                    i11++;
                    c cVar = (c) obj;
                    if (FragmentManager.L(2)) {
                        if (zIsAttachedToWindow) {
                            str2 = "";
                        } else {
                            str2 = "Container " + this.f2879a + " is not attached to window. ";
                        }
                        Log.v("FragmentManager", "SpecialEffectsController: " + str2 + "Cancelling running operation " + cVar);
                    }
                    cVar.a(this.f2879a);
                }
                ArrayList arrayList2 = new ArrayList(this.f2880b);
                int size2 = arrayList2.size();
                while (i10 < size2) {
                    Object obj2 = arrayList2.get(i10);
                    i10++;
                    c cVar2 = (c) obj2;
                    if (FragmentManager.L(2)) {
                        if (zIsAttachedToWindow) {
                            str = "";
                        } else {
                            str = "Container " + this.f2879a + " is not attached to window. ";
                        }
                        Log.v("FragmentManager", "SpecialEffectsController: " + str + "Cancelling pending operation " + cVar2);
                    }
                    cVar2.a(this.f2879a);
                }
                cc.r rVar = cc.r.f5602a;
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public final void i(List<c> list) {
        int size = list.size();
        for (int i10 = 0; i10 < size; i10++) {
            list.get(i10).e();
        }
        ArrayList arrayList = new ArrayList();
        Iterator<T> it = list.iterator();
        while (it.hasNext()) {
            p.P(((c) it.next()).f2896k, arrayList);
        }
        List listX0 = s.x0(s.A0(arrayList));
        int size2 = listX0.size();
        for (int i11 = 0; i11 < size2; i11++) {
            a aVar = (a) listX0.get(i11);
            if (!aVar.f2884a) {
                aVar.d(this.f2879a);
            }
            aVar.f2884a = true;
        }
    }

    public final void j() {
        c.b bVar;
        ArrayList arrayList = this.f2880b;
        int size = arrayList.size();
        int i10 = 0;
        while (i10 < size) {
            Object obj = arrayList.get(i10);
            i10++;
            c cVar = (c) obj;
            if (cVar.f2888b == c.a.f2898b) {
                int visibility = cVar.f2889c.M().getVisibility();
                if (visibility == 0) {
                    bVar = c.b.f2902b;
                } else if (visibility == 4) {
                    bVar = c.b.f2904d;
                } else {
                    if (visibility != 8) {
                        throw new IllegalArgumentException(androidx.appcompat.view.menu.r.f(visibility, "Unknown visibility "));
                    }
                    bVar = c.b.f2903c;
                }
                cVar.d(bVar, c.a.f2897a);
            }
        }
    }
}
