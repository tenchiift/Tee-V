package wf;

import ag.g0;
import ag.w;
import android.content.Context;
import android.os.Handler;
import android.os.Looper;
import android.view.View;
import android.view.ViewGroup;
import androidx.appcompat.widget.s0;
import androidx.fragment.app.FragmentActivity;
import c4.a0;
import cc.n;
import com.applovin.impl.yb;
import dc.m;
import dc.s;
import dc.u;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Collections;
import java.util.Iterator;
import java.util.LinkedList;
import java.util.List;
import studio.scillarium.ottnavigator.PlayerActivity;

/* JADX INFO: loaded from: classes.dex */
public final class a extends w {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final List<d> f36387a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final List<d> f36388b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public Context f36389c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public boolean f36390d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f36391e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public Object f36392f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public b f36393g;

    /* JADX WARN: Multi-variable type inference failed */
    public a(List<? extends d> list, List<? extends d> list2) {
        String[] strArr = xa.c.f36801a;
        ah.a.f(0L, strArr);
        ah.a.f(17179869184L, strArr);
        this.f36387a = list;
        this.f36388b = list2;
        this.f36392f = u.f21755a;
    }

    @Override // ag.w
    public final void f(Context context) {
        ah.a.f(38654705664L, xa.c.f36801a);
        if (this.f36390d) {
            return;
        }
        this.f36389c = context.getApplicationContext();
        List<d> list = this.f36387a;
        List listY0 = s.y0(this.f36388b);
        Collections.shuffle(listY0);
        ArrayList arrayListL0 = s.l0(listY0, list);
        ArrayList arrayList = new ArrayList(m.O(arrayListL0));
        int size = arrayListL0.size();
        int i10 = 0;
        while (i10 < size) {
            Object obj = arrayListL0.get(i10);
            i10++;
            arrayList.add(((d) obj).a());
        }
        this.f36392f = arrayList;
        this.f36390d = true;
    }

    @Override // ag.w
    public final void j() {
        Handler handler;
        ah.a.f(180388626432L, xa.c.f36801a);
        b bVar = this.f36393g;
        if (bVar != null) {
            n nVar = g0.f588c;
            s0 s0Var = bVar.f36397d;
            if (s0Var != null && (handler = bVar.f36396c) != null) {
                handler.removeCallbacks(s0Var);
            }
            bVar.f36397d = null;
            yb ybVar = bVar.f36400g;
            if (ybVar != null) {
                Handler handler2 = bVar.f36396c;
                if (handler2 != null) {
                    handler2.removeCallbacks(ybVar);
                }
                ybVar.run();
            }
            bVar.f36396c = null;
        }
        this.f36393g = null;
    }

    @Override // ag.w
    public final void k(View view, FragmentActivity fragmentActivity, boolean z10) {
        Context context;
        String[] strArr = xa.c.f36801a;
        ah.a.f(141733920768L, strArr);
        if (view == null) {
            return;
        }
        if (this.f36393g != null) {
            j();
        }
        ViewGroup viewGroup = (ViewGroup) view;
        int i10 = 0;
        int i11 = 0;
        while (true) {
            if (!(i11 < viewGroup.getChildCount())) {
                viewGroup.setVisibility(0);
                if (z10) {
                    if (!this.f36391e && (context = this.f36389c) != null) {
                        n nVar = g0.f588c;
                        ah.a.f(55834574848L, strArr);
                        Iterator it = ((Iterable) this.f36392f).iterator();
                        while (it.hasNext()) {
                            ((c) it.next()).b(context);
                        }
                        this.f36391e = true;
                    }
                    LinkedList linkedList = new LinkedList();
                    linkedList.addAll((Collection) this.f36392f);
                    WeakReference weakReference = new WeakReference(viewGroup);
                    b bVar = new b(weakReference, linkedList);
                    n nVar2 = g0.f588c;
                    bVar.f36399f = false;
                    ViewGroup viewGroup2 = (ViewGroup) weakReference.get();
                    if (viewGroup2 != null) {
                        while (true) {
                            if (i10 >= viewGroup2.getChildCount()) {
                                break;
                            }
                            int i12 = i10 + 1;
                            View childAt = viewGroup2.getChildAt(i10);
                            if (childAt == null) {
                                throw new IndexOutOfBoundsException();
                            }
                            childAt.setVisibility(8);
                            i10 = i12;
                        }
                    }
                    s0 s0Var = new s0(bVar, 4);
                    bVar.f36397d = s0Var;
                    Handler handler = new Handler(Looper.getMainLooper());
                    handler.postDelayed(s0Var, 20L);
                    bVar.f36396c = handler;
                    this.f36393g = bVar;
                    return;
                }
                return;
            }
            int i13 = i11 + 1;
            View childAt2 = viewGroup.getChildAt(i11);
            if (childAt2 == null) {
                throw new IndexOutOfBoundsException();
            }
            childAt2.setVisibility(8);
            i11 = i13;
        }
    }

    @Override // ag.w
    public final View o(ViewGroup viewGroup, FragmentActivity fragmentActivity) {
        String[] strArr = xa.c.f36801a;
        ah.a.f(73014444032L, strArr);
        ah.a.f(103079215104L, strArr);
        if (!this.f36390d) {
            f(fragmentActivity);
        }
        Iterator it = ((Iterable) this.f36392f).iterator();
        while (it.hasNext()) {
            ((c) it.next()).a(viewGroup);
        }
        return viewGroup;
    }

    @Override // ag.w
    public final void r(PlayerActivity playerActivity) {
        ah.a.f(219043332096L, xa.c.f36801a);
        LinkedList linkedList = new LinkedList();
        linkedList.addAll((Collection) this.f36392f);
        a0 a0Var = new a0(new WeakReference(playerActivity), linkedList);
        c cVar = (c) linkedList.poll();
        if (cVar == null) {
            return;
        }
        cVar.f36403b = a0Var;
        cVar.d();
    }
}
