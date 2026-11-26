package androidx.recyclerview.widget;

import android.animation.TimeInterpolator;
import android.animation.ValueAnimator;
import android.annotation.SuppressLint;
import android.view.View;
import android.view.ViewPropertyAnimator;
import java.util.ArrayList;
import java.util.List;
import java.util.WeakHashMap;
import t0.i0;
import t0.p0;

/* JADX INFO: loaded from: classes.dex */
public final class e extends z {

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public static TimeInterpolator f3928s;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final ArrayList<RecyclerView.d0> f3929h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final ArrayList<RecyclerView.d0> f3930i;
    public final ArrayList<C0038e> j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final ArrayList<d> f3931k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final ArrayList<ArrayList<RecyclerView.d0>> f3932l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final ArrayList<ArrayList<C0038e>> f3933m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final ArrayList<ArrayList<d>> f3934n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final ArrayList<RecyclerView.d0> f3935o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final ArrayList<RecyclerView.d0> f3936p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final ArrayList<RecyclerView.d0> f3937q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final ArrayList<RecyclerView.d0> f3938r;

    public class a implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ ArrayList f3939a;

        public a(ArrayList arrayList) {
            this.f3939a = arrayList;
        }

        @Override // java.lang.Runnable
        public final void run() {
            ArrayList arrayList = this.f3939a;
            int size = arrayList.size();
            int i10 = 0;
            while (true) {
                e eVar = e.this;
                if (i10 >= size) {
                    arrayList.clear();
                    eVar.f3933m.remove(arrayList);
                    return;
                }
                Object obj = arrayList.get(i10);
                i10++;
                C0038e c0038e = (C0038e) obj;
                RecyclerView.d0 d0Var = c0038e.f3951a;
                int i11 = c0038e.f3952b;
                int i12 = c0038e.f3953c;
                int i13 = c0038e.f3954d;
                int i14 = c0038e.f3955e;
                eVar.getClass();
                View view = d0Var.itemView;
                int i15 = i13 - i11;
                int i16 = i14 - i12;
                if (i15 != 0) {
                    view.animate().translationX(0.0f);
                }
                if (i16 != 0) {
                    view.animate().translationY(0.0f);
                }
                ViewPropertyAnimator viewPropertyAnimatorAnimate = view.animate();
                eVar.f3936p.add(d0Var);
                viewPropertyAnimatorAnimate.setDuration(eVar.f3773e).setListener(new h(eVar, d0Var, i15, view, i16, viewPropertyAnimatorAnimate)).start();
            }
        }
    }

    public class b implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ ArrayList f3941a;

        public b(ArrayList arrayList) {
            this.f3941a = arrayList;
        }

        @Override // java.lang.Runnable
        public final void run() {
            ArrayList arrayList = this.f3941a;
            int size = arrayList.size();
            int i10 = 0;
            while (true) {
                e eVar = e.this;
                if (i10 >= size) {
                    arrayList.clear();
                    eVar.f3934n.remove(arrayList);
                    return;
                }
                Object obj = arrayList.get(i10);
                i10++;
                d dVar = (d) obj;
                ArrayList<RecyclerView.d0> arrayList2 = eVar.f3938r;
                long j = eVar.f3774f;
                RecyclerView.d0 d0Var = dVar.f3945a;
                View view = d0Var == null ? null : d0Var.itemView;
                RecyclerView.d0 d0Var2 = dVar.f3946b;
                View view2 = d0Var2 != null ? d0Var2.itemView : null;
                if (view != null) {
                    ViewPropertyAnimator duration = view.animate().setDuration(j);
                    arrayList2.add(dVar.f3945a);
                    duration.translationX(dVar.f3949e - dVar.f3947c);
                    duration.translationY(dVar.f3950f - dVar.f3948d);
                    duration.alpha(0.0f).setListener(new i(eVar, dVar, duration, view)).start();
                }
                if (view2 != null) {
                    ViewPropertyAnimator viewPropertyAnimatorAnimate = view2.animate();
                    arrayList2.add(dVar.f3946b);
                    viewPropertyAnimatorAnimate.translationX(0.0f).translationY(0.0f).setDuration(j).alpha(1.0f).setListener(new j(eVar, dVar, viewPropertyAnimatorAnimate, view2)).start();
                }
            }
        }
    }

    public class c implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ ArrayList f3943a;

        public c(ArrayList arrayList) {
            this.f3943a = arrayList;
        }

        @Override // java.lang.Runnable
        public final void run() {
            ArrayList arrayList = this.f3943a;
            int size = arrayList.size();
            int i10 = 0;
            while (true) {
                e eVar = e.this;
                if (i10 >= size) {
                    arrayList.clear();
                    eVar.f3932l.remove(arrayList);
                    return;
                }
                Object obj = arrayList.get(i10);
                i10++;
                RecyclerView.d0 d0Var = (RecyclerView.d0) obj;
                eVar.getClass();
                View view = d0Var.itemView;
                ViewPropertyAnimator viewPropertyAnimatorAnimate = view.animate();
                eVar.f3935o.add(d0Var);
                viewPropertyAnimatorAnimate.alpha(1.0f).setDuration(eVar.f3771c).setListener(new g(view, viewPropertyAnimatorAnimate, eVar, d0Var)).start();
            }
        }
    }

    public static class d {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public RecyclerView.d0 f3945a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public RecyclerView.d0 f3946b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public int f3947c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public int f3948d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public int f3949e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public int f3950f;

        @SuppressLint({"UnknownNullness"})
        public final String toString() {
            StringBuilder sb2 = new StringBuilder("ChangeInfo{oldHolder=");
            sb2.append(this.f3945a);
            sb2.append(", newHolder=");
            sb2.append(this.f3946b);
            sb2.append(", fromX=");
            sb2.append(this.f3947c);
            sb2.append(", fromY=");
            sb2.append(this.f3948d);
            sb2.append(", toX=");
            sb2.append(this.f3949e);
            sb2.append(", toY=");
            return androidx.appcompat.widget.y.f(sb2, this.f3950f, '}');
        }
    }

    /* JADX INFO: renamed from: androidx.recyclerview.widget.e$e, reason: collision with other inner class name */
    public static class C0038e {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public RecyclerView.d0 f3951a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public int f3952b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public int f3953c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public int f3954d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public int f3955e;
    }

    public e() {
        this.f3769a = null;
        this.f3770b = new ArrayList<>();
        this.f3771c = 120L;
        this.f3772d = 120L;
        this.f3773e = 250L;
        this.f3774f = 250L;
        this.f4074g = true;
        this.f3929h = new ArrayList<>();
        this.f3930i = new ArrayList<>();
        this.j = new ArrayList<>();
        this.f3931k = new ArrayList<>();
        this.f3932l = new ArrayList<>();
        this.f3933m = new ArrayList<>();
        this.f3934n = new ArrayList<>();
        this.f3935o = new ArrayList<>();
        this.f3936p = new ArrayList<>();
        this.f3937q = new ArrayList<>();
        this.f3938r = new ArrayList<>();
    }

    public static void l(ArrayList arrayList) {
        for (int size = arrayList.size() - 1; size >= 0; size--) {
            ((RecyclerView.d0) arrayList.get(size)).itemView.animate().cancel();
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView.l
    public final boolean b(RecyclerView.d0 d0Var, List<Object> list) {
        return !list.isEmpty() || super.b(d0Var, list);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.l
    @SuppressLint({"UnknownNullness"})
    public final void d(RecyclerView.d0 d0Var) {
        View view = d0Var.itemView;
        view.animate().cancel();
        ArrayList<C0038e> arrayList = this.j;
        int size = arrayList.size();
        while (true) {
            size--;
            if (size < 0) {
                break;
            }
            if (arrayList.get(size).f3951a == d0Var) {
                view.setTranslationY(0.0f);
                view.setTranslationX(0.0f);
                c(d0Var);
                arrayList.remove(size);
            }
        }
        n(this.f3931k, d0Var);
        if (this.f3929h.remove(d0Var)) {
            view.setAlpha(1.0f);
            c(d0Var);
        }
        if (this.f3930i.remove(d0Var)) {
            view.setAlpha(1.0f);
            c(d0Var);
        }
        ArrayList<ArrayList<d>> arrayList2 = this.f3934n;
        for (int size2 = arrayList2.size() - 1; size2 >= 0; size2--) {
            ArrayList<d> arrayList3 = arrayList2.get(size2);
            n(arrayList3, d0Var);
            if (arrayList3.isEmpty()) {
                arrayList2.remove(size2);
            }
        }
        ArrayList<ArrayList<C0038e>> arrayList4 = this.f3933m;
        for (int size3 = arrayList4.size() - 1; size3 >= 0; size3--) {
            ArrayList<C0038e> arrayList5 = arrayList4.get(size3);
            for (int size4 = arrayList5.size() - 1; size4 >= 0; size4--) {
                if (arrayList5.get(size4).f3951a == d0Var) {
                    view.setTranslationY(0.0f);
                    view.setTranslationX(0.0f);
                    c(d0Var);
                    arrayList5.remove(size4);
                    if (!arrayList5.isEmpty()) {
                        break;
                    }
                    arrayList4.remove(size3);
                    break;
                }
            }
        }
        ArrayList<ArrayList<RecyclerView.d0>> arrayList6 = this.f3932l;
        for (int size5 = arrayList6.size() - 1; size5 >= 0; size5--) {
            ArrayList<RecyclerView.d0> arrayList7 = arrayList6.get(size5);
            if (arrayList7.remove(d0Var)) {
                view.setAlpha(1.0f);
                c(d0Var);
                if (arrayList7.isEmpty()) {
                    arrayList6.remove(size5);
                }
            }
        }
        this.f3937q.remove(d0Var);
        this.f3935o.remove(d0Var);
        this.f3938r.remove(d0Var);
        this.f3936p.remove(d0Var);
        m();
    }

    @Override // androidx.recyclerview.widget.RecyclerView.l
    public final void e() {
        ArrayList<C0038e> arrayList = this.j;
        int size = arrayList.size();
        while (true) {
            size--;
            if (size < 0) {
                break;
            }
            C0038e c0038e = arrayList.get(size);
            View view = c0038e.f3951a.itemView;
            view.setTranslationY(0.0f);
            view.setTranslationX(0.0f);
            c(c0038e.f3951a);
            arrayList.remove(size);
        }
        ArrayList<RecyclerView.d0> arrayList2 = this.f3929h;
        for (int size2 = arrayList2.size() - 1; size2 >= 0; size2--) {
            c(arrayList2.get(size2));
            arrayList2.remove(size2);
        }
        ArrayList<RecyclerView.d0> arrayList3 = this.f3930i;
        int size3 = arrayList3.size();
        while (true) {
            size3--;
            if (size3 < 0) {
                break;
            }
            RecyclerView.d0 d0Var = arrayList3.get(size3);
            d0Var.itemView.setAlpha(1.0f);
            c(d0Var);
            arrayList3.remove(size3);
        }
        ArrayList<d> arrayList4 = this.f3931k;
        for (int size4 = arrayList4.size() - 1; size4 >= 0; size4--) {
            d dVar = arrayList4.get(size4);
            RecyclerView.d0 d0Var2 = dVar.f3945a;
            if (d0Var2 != null) {
                o(dVar, d0Var2);
            }
            RecyclerView.d0 d0Var3 = dVar.f3946b;
            if (d0Var3 != null) {
                o(dVar, d0Var3);
            }
        }
        arrayList4.clear();
        if (f()) {
            ArrayList<ArrayList<C0038e>> arrayList5 = this.f3933m;
            for (int size5 = arrayList5.size() - 1; size5 >= 0; size5--) {
                ArrayList<C0038e> arrayList6 = arrayList5.get(size5);
                for (int size6 = arrayList6.size() - 1; size6 >= 0; size6--) {
                    C0038e c0038e2 = arrayList6.get(size6);
                    View view2 = c0038e2.f3951a.itemView;
                    view2.setTranslationY(0.0f);
                    view2.setTranslationX(0.0f);
                    c(c0038e2.f3951a);
                    arrayList6.remove(size6);
                    if (arrayList6.isEmpty()) {
                        arrayList5.remove(arrayList6);
                    }
                }
            }
            ArrayList<ArrayList<RecyclerView.d0>> arrayList7 = this.f3932l;
            for (int size7 = arrayList7.size() - 1; size7 >= 0; size7--) {
                ArrayList<RecyclerView.d0> arrayList8 = arrayList7.get(size7);
                for (int size8 = arrayList8.size() - 1; size8 >= 0; size8--) {
                    RecyclerView.d0 d0Var4 = arrayList8.get(size8);
                    d0Var4.itemView.setAlpha(1.0f);
                    c(d0Var4);
                    arrayList8.remove(size8);
                    if (arrayList8.isEmpty()) {
                        arrayList7.remove(arrayList8);
                    }
                }
            }
            ArrayList<ArrayList<d>> arrayList9 = this.f3934n;
            for (int size9 = arrayList9.size() - 1; size9 >= 0; size9--) {
                ArrayList<d> arrayList10 = arrayList9.get(size9);
                for (int size10 = arrayList10.size() - 1; size10 >= 0; size10--) {
                    d dVar2 = arrayList10.get(size10);
                    RecyclerView.d0 d0Var5 = dVar2.f3945a;
                    if (d0Var5 != null) {
                        o(dVar2, d0Var5);
                    }
                    RecyclerView.d0 d0Var6 = dVar2.f3946b;
                    if (d0Var6 != null) {
                        o(dVar2, d0Var6);
                    }
                    if (arrayList10.isEmpty()) {
                        arrayList9.remove(arrayList10);
                    }
                }
            }
            l(this.f3937q);
            l(this.f3936p);
            l(this.f3935o);
            l(this.f3938r);
            ArrayList<RecyclerView.l.a> arrayList11 = this.f3770b;
            int size11 = arrayList11.size();
            for (int i10 = 0; i10 < size11; i10++) {
                arrayList11.get(i10).a();
            }
            arrayList11.clear();
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView.l
    public final boolean f() {
        return (this.f3930i.isEmpty() && this.f3931k.isEmpty() && this.j.isEmpty() && this.f3929h.isEmpty() && this.f3936p.isEmpty() && this.f3937q.isEmpty() && this.f3935o.isEmpty() && this.f3938r.isEmpty() && this.f3933m.isEmpty() && this.f3932l.isEmpty() && this.f3934n.isEmpty()) ? false : true;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.l
    public final void g() {
        long j = this.f3772d;
        ArrayList<RecyclerView.d0> arrayList = this.f3929h;
        boolean zIsEmpty = arrayList.isEmpty();
        ArrayList<C0038e> arrayList2 = this.j;
        boolean zIsEmpty2 = arrayList2.isEmpty();
        ArrayList<d> arrayList3 = this.f3931k;
        boolean zIsEmpty3 = arrayList3.isEmpty();
        ArrayList<RecyclerView.d0> arrayList4 = this.f3930i;
        boolean zIsEmpty4 = arrayList4.isEmpty();
        if (zIsEmpty && zIsEmpty2 && zIsEmpty4 && zIsEmpty3) {
            return;
        }
        int size = arrayList.size();
        int i10 = 0;
        while (i10 < size) {
            RecyclerView.d0 d0Var = arrayList.get(i10);
            i10++;
            RecyclerView.d0 d0Var2 = d0Var;
            View view = d0Var2.itemView;
            ViewPropertyAnimator viewPropertyAnimatorAnimate = view.animate();
            this.f3937q.add(d0Var2);
            viewPropertyAnimatorAnimate.setDuration(j).alpha(0.0f).setListener(new f(view, viewPropertyAnimatorAnimate, this, d0Var2)).start();
            arrayList = arrayList;
            zIsEmpty = zIsEmpty;
        }
        boolean z10 = zIsEmpty;
        arrayList.clear();
        if (!zIsEmpty2) {
            ArrayList<C0038e> arrayList5 = new ArrayList<>();
            arrayList5.addAll(arrayList2);
            this.f3933m.add(arrayList5);
            arrayList2.clear();
            a aVar = new a(arrayList5);
            if (z10) {
                aVar.run();
            } else {
                View view2 = arrayList5.get(0).f3951a.itemView;
                WeakHashMap<View, p0> weakHashMap = i0.f33904a;
                view2.postOnAnimationDelayed(aVar, j);
            }
        }
        if (!zIsEmpty3) {
            ArrayList<d> arrayList6 = new ArrayList<>();
            arrayList6.addAll(arrayList3);
            this.f3934n.add(arrayList6);
            arrayList3.clear();
            b bVar = new b(arrayList6);
            if (z10) {
                bVar.run();
            } else {
                View view3 = arrayList6.get(0).f3945a.itemView;
                WeakHashMap<View, p0> weakHashMap2 = i0.f33904a;
                view3.postOnAnimationDelayed(bVar, j);
            }
        }
        if (zIsEmpty4) {
            return;
        }
        ArrayList<RecyclerView.d0> arrayList7 = new ArrayList<>();
        arrayList7.addAll(arrayList4);
        this.f3932l.add(arrayList7);
        arrayList4.clear();
        c cVar = new c(arrayList7);
        if (z10 && zIsEmpty2 && zIsEmpty3) {
            cVar.run();
            return;
        }
        if (z10) {
            j = 0;
        }
        long jMax = Math.max(!zIsEmpty2 ? this.f3773e : 0L, zIsEmpty3 ? 0L : this.f3774f) + j;
        View view4 = arrayList7.get(0).itemView;
        WeakHashMap<View, p0> weakHashMap3 = i0.f33904a;
        view4.postOnAnimationDelayed(cVar, jMax);
    }

    @Override // androidx.recyclerview.widget.z
    @SuppressLint({"UnknownNullness"})
    public final void h(RecyclerView.d0 d0Var) {
        p(d0Var);
        d0Var.itemView.setAlpha(0.0f);
        this.f3930i.add(d0Var);
    }

    @Override // androidx.recyclerview.widget.z
    @SuppressLint({"UnknownNullness"})
    public final boolean i(RecyclerView.d0 d0Var, RecyclerView.d0 d0Var2, int i10, int i11, int i12, int i13) {
        if (d0Var == d0Var2) {
            return j(d0Var, i10, i11, i12, i13);
        }
        float translationX = d0Var.itemView.getTranslationX();
        float translationY = d0Var.itemView.getTranslationY();
        float alpha = d0Var.itemView.getAlpha();
        p(d0Var);
        d0Var.itemView.setTranslationX(translationX);
        d0Var.itemView.setTranslationY(translationY);
        d0Var.itemView.setAlpha(alpha);
        p(d0Var2);
        d0Var2.itemView.setTranslationX(-((int) ((i12 - i10) - translationX)));
        d0Var2.itemView.setTranslationY(-((int) ((i13 - i11) - translationY)));
        d0Var2.itemView.setAlpha(0.0f);
        d dVar = new d();
        dVar.f3945a = d0Var;
        dVar.f3946b = d0Var2;
        dVar.f3947c = i10;
        dVar.f3948d = i11;
        dVar.f3949e = i12;
        dVar.f3950f = i13;
        this.f3931k.add(dVar);
        return true;
    }

    @Override // androidx.recyclerview.widget.z
    @SuppressLint({"UnknownNullness"})
    public final boolean j(RecyclerView.d0 d0Var, int i10, int i11, int i12, int i13) {
        View view = d0Var.itemView;
        int translationX = i10 + ((int) view.getTranslationX());
        int translationY = i11 + ((int) d0Var.itemView.getTranslationY());
        p(d0Var);
        int i14 = i12 - translationX;
        int i15 = i13 - translationY;
        if (i14 == 0 && i15 == 0) {
            c(d0Var);
            return false;
        }
        if (i14 != 0) {
            view.setTranslationX(-i14);
        }
        if (i15 != 0) {
            view.setTranslationY(-i15);
        }
        C0038e c0038e = new C0038e();
        c0038e.f3951a = d0Var;
        c0038e.f3952b = translationX;
        c0038e.f3953c = translationY;
        c0038e.f3954d = i12;
        c0038e.f3955e = i13;
        this.j.add(c0038e);
        return true;
    }

    @Override // androidx.recyclerview.widget.z
    @SuppressLint({"UnknownNullness"})
    public final void k(RecyclerView.d0 d0Var) {
        p(d0Var);
        this.f3929h.add(d0Var);
    }

    public final void m() {
        if (f()) {
            return;
        }
        ArrayList<RecyclerView.l.a> arrayList = this.f3770b;
        int size = arrayList.size();
        for (int i10 = 0; i10 < size; i10++) {
            arrayList.get(i10).a();
        }
        arrayList.clear();
    }

    public final void n(ArrayList arrayList, RecyclerView.d0 d0Var) {
        for (int size = arrayList.size() - 1; size >= 0; size--) {
            d dVar = (d) arrayList.get(size);
            if (o(dVar, d0Var) && dVar.f3945a == null && dVar.f3946b == null) {
                arrayList.remove(dVar);
            }
        }
    }

    public final boolean o(d dVar, RecyclerView.d0 d0Var) {
        if (dVar.f3946b == d0Var) {
            dVar.f3946b = null;
        } else {
            if (dVar.f3945a != d0Var) {
                return false;
            }
            dVar.f3945a = null;
        }
        d0Var.itemView.setAlpha(1.0f);
        d0Var.itemView.setTranslationX(0.0f);
        d0Var.itemView.setTranslationY(0.0f);
        c(d0Var);
        return true;
    }

    public final void p(RecyclerView.d0 d0Var) {
        if (f3928s == null) {
            f3928s = new ValueAnimator().getInterpolator();
        }
        d0Var.itemView.animate().setInterpolator(f3928s);
        d(d0Var);
    }
}
