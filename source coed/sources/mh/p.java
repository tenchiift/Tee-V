package mh;

import ag.g0;
import android.annotation.SuppressLint;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewTreeObserver;
import androidx.recyclerview.widget.GridLayoutManager;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import com.rubensousa.dpadrecyclerview.DpadRecyclerView;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import kg.f3;
import kg.g3;
import kg.i2;
import kotlin.jvm.internal.d0;
import kotlin.jvm.internal.w;
import kotlin.jvm.internal.y;
import oh.d4;
import vh.m1;

/* JADX INFO: loaded from: classes4.dex */
public final class p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final View.OnKeyListener f28480a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final pc.l<T, cc.r> f28481b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final pc.p<Integer, Integer, cc.r> f28482c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f28483d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final pc.l<T, Boolean> f28484e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final int f28485f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final int f28486g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final List<T> f28487h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final RecyclerView.f<?> f28488i;
    public final DpadRecyclerView j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final RecyclerView f28489k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final cc.n f28490l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final boolean f28491m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final cc.n f28492n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final boolean f28493o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public float f28494p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public long f28495q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public View f28496r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public boolean f28497s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final float f28498t;

    public static final class a extends androidx.recyclerview.widget.k.b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ List<T> f28499a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ List<T> f28500b;

        /* JADX WARN: Multi-variable type inference failed */
        public a(List<? extends T> list, List<? extends T> list2) {
            this.f28499a = list;
            this.f28500b = list2;
        }

        public final boolean a(int i10, int i11) {
            return kotlin.jvm.internal.l.a(this.f28499a.get(i10), this.f28500b.get(i11));
        }
    }

    public p() {
        throw null;
    }

    /* JADX WARN: Code duplicated, block: B:63:0x00c8  */
    /* JADX WARN: Code duplicated, block: B:64:0x00ca  */
    /* JADX WARN: Type inference failed for: r13v10, types: [boolean, int] */
    /* JADX WARN: Type inference failed for: r13v11 */
    /* JADX WARN: Type inference failed for: r13v9 */
    public p(RecyclerView recyclerView, b bVar, s sVar, View.OnKeyListener onKeyListener, pc.l lVar, pc.p pVar, pc.l lVar2, int i10, int i11, int i12) {
        int iM;
        ?? r13;
        b bVar2 = (i12 & 2) != 0 ? null : bVar;
        s sVar2 = (i12 & 4) != 0 ? null : sVar;
        View.OnKeyListener onKeyListener2 = (i12 & 8) != 0 ? null : onKeyListener;
        pc.l lVar3 = (i12 & 16) != 0 ? null : lVar;
        pc.p pVar2 = (i12 & 32) != 0 ? null : pVar;
        if ((i12 & 64) == 0 || !f3.L.a()) {
            iM = 0;
        } else {
            boolean z10 = m1.f35931a;
            iM = m1.m(2);
        }
        final boolean z11 = (i12 & 128) != 0;
        pc.l i2Var = (i12 & 256) != 0 ? new i2(24) : lVar2;
        int i13 = (i12 & 512) != 0 ? 1 : i10;
        int i14 = (i12 & 1024) != 0 ? 0 : i11;
        this.f28480a = onKeyListener2;
        this.f28481b = lVar3;
        this.f28482c = pVar2;
        this.f28483d = iM;
        this.f28484e = i2Var;
        this.f28485f = i13;
        this.f28486g = i14;
        this.f28490l = new cc.n(new pc.a() { // from class: mh.e
            /* JADX WARN: Code duplicated, block: B:7:0x000e  */
            @Override // pc.a
            public final Object invoke() {
                boolean z12;
                if (z11) {
                    z12 = g3.f26728p1.l(true);
                }
                return Boolean.valueOf(z12);
            }
        });
        boolean z12 = i13 != 1;
        this.f28491m = z12;
        this.f28492n = new cc.n(new dh.c(10));
        this.f28494p = 1.0f;
        this.f28498t = 0.5f;
        DpadRecyclerView dpadRecyclerView = recyclerView instanceof DpadRecyclerView ? (DpadRecyclerView) recyclerView : null;
        if (dpadRecyclerView == null) {
            RecyclerView.o layoutManager = recyclerView.getLayoutManager();
            LinearLayoutManager linearLayoutManager = layoutManager instanceof LinearLayoutManager ? (LinearLayoutManager) layoutManager : null;
            if (linearLayoutManager == null || linearLayoutManager.f3673p != 0) {
                r13 = 1;
            } else {
                r13 = 0;
            }
        } else if (dpadRecyclerView.getOrientation() == 1) {
            r13 = 1;
        } else {
            r13 = 0;
        }
        this.f28493o = r13;
        cc.n nVar = vh.p.f35950a;
        if (!vh.p.i() || dpadRecyclerView == null) {
            this.f28489k = recyclerView;
            this.j = dpadRecyclerView;
        } else {
            ViewGroup viewGroup = (ViewGroup) dpadRecyclerView.getParent();
            int iIndexOfChild = viewGroup.indexOfChild(dpadRecyclerView);
            RecyclerView recyclerView2 = new RecyclerView(dpadRecyclerView.getContext(), null);
            recyclerView2.setId(dpadRecyclerView.getId());
            recyclerView2.setLayoutParams(dpadRecyclerView.getLayoutParams());
            recyclerView2.setPadding(dpadRecyclerView.getPaddingLeft(), dpadRecyclerView.getPaddingTop(), dpadRecyclerView.getPaddingRight(), dpadRecyclerView.getPaddingBottom());
            recyclerView2.setBackground(dpadRecyclerView.getBackground());
            recyclerView2.setClipToPadding(dpadRecyclerView.getClipToPadding());
            recyclerView2.setNestedScrollingEnabled(dpadRecyclerView.isNestedScrollingEnabled());
            recyclerView2.setOverScrollMode(dpadRecyclerView.getOverScrollMode());
            recyclerView2.getContext();
            recyclerView2.setLayoutManager(new LinearLayoutManager(r13));
            viewGroup.removeViewAt(iIndexOfChild);
            viewGroup.addView(recyclerView2, iIndexOfChild);
            this.f28489k = recyclerView2;
            this.j = null;
        }
        if (sVar2 != null) {
            this.f28487h = d0.a(sVar2.f28503i);
            this.f28488i = sVar2;
        } else if (bVar2 != null) {
            ArrayList arrayList = new ArrayList();
            this.f28487h = arrayList;
            this.f28488i = new t(bVar2, arrayList);
        } else {
            cc.n nVar2 = g0.f588c;
            new Throwable();
            ArrayList arrayList2 = new ArrayList();
            this.f28487h = arrayList2;
            this.f28488i = new t(new l(), arrayList2);
        }
        this.f28489k.setAdapter(this.f28488i);
        if (iM > 0) {
            this.f28489k.i(new m(this));
        }
        if (z12) {
            Integer numValueOf = i13 <= 0 ? null : Integer.valueOf(i13);
            int iIntValue = numValueOf != null ? numValueOf.intValue() : 1;
            DpadRecyclerView dpadRecyclerView2 = this.j;
            if (dpadRecyclerView2 != null) {
                dpadRecyclerView2.setSpanCount(iIntValue);
                if (i13 == 0 && i14 > 0) {
                    this.j.addOnLayoutChangeListener(new q(this));
                }
            } else {
                RecyclerView recyclerView3 = this.f28489k;
                this.f28489k.getContext();
                recyclerView3.setLayoutManager(new GridLayoutManager(iIntValue, r13));
                if (i13 == 0 && i14 > 0) {
                    this.f28489k.addOnLayoutChangeListener(new r(this));
                }
            }
        } else {
            DpadRecyclerView dpadRecyclerView3 = this.j;
            if (dpadRecyclerView3 != null) {
                dpadRecyclerView3.setSpanCount(1);
            }
        }
        this.f28489k.setItemViewCacheSize(10);
        DpadRecyclerView dpadRecyclerView4 = this.j;
        if (dpadRecyclerView4 != null) {
            dpadRecyclerView4.y0().f21142s.f523i.add(new n(this));
        }
        if (this.j != null) {
            RecyclerView recyclerView4 = this.f28489k;
            o oVar = new o(this);
            if (recyclerView4.D == null) {
                recyclerView4.D = new ArrayList();
            }
            recyclerView4.D.add(oVar);
        }
        this.f28489k.f3738r.add(new g(this));
        if (this.j != null) {
            this.f28489k.setOnFlingListener(null);
            if (z12) {
                final za.g gVar = new za.g();
                final w wVar = new w();
                this.f28489k.getViewTreeObserver().addOnTouchModeChangeListener(new ViewTreeObserver.OnTouchModeChangeListener() { // from class: mh.f
                    @Override // android.view.ViewTreeObserver.OnTouchModeChangeListener
                    public final void onTouchModeChanged(boolean z13) {
                        w wVar2 = wVar;
                        za.g gVar2 = gVar;
                        if (z13 && !wVar2.f27027a) {
                            p pVar3 = this;
                            pVar3.f28489k.setOnFlingListener(null);
                            gVar2.a(pVar3.f28489k);
                            wVar2.f27027a = true;
                            return;
                        }
                        if (z13 || !wVar2.f27027a) {
                            return;
                        }
                        gVar2.a(null);
                        wVar2.f27027a = false;
                    }
                });
            } else {
                new za.g().a(this.f28489k);
            }
            this.f28489k.j(new h(new w(), new y(), this));
        }
        j(1, false);
        DpadRecyclerView dpadRecyclerView5 = this.j;
        if (dpadRecyclerView5 != null) {
            dpadRecyclerView5.setOnKeyInterceptListener(new j(this));
        }
        if (this.j != null || onKeyListener2 == null) {
            return;
        }
        this.f28489k.setOnKeyListener(onKeyListener2);
    }

    public static final boolean a(int i10, p pVar) {
        View viewFocusSearch = pVar.f28489k.focusSearch(i10);
        if (viewFocusSearch == null) {
            return false;
        }
        viewFocusSearch.requestFocus(i10);
        return true;
    }

    public final void b() {
        int selectedPosition;
        int childCount = this.f28489k.getChildCount();
        DpadRecyclerView dpadRecyclerView = this.j;
        if (dpadRecyclerView == null || (selectedPosition = dpadRecyclerView.getSelectedPosition()) == -1) {
            return;
        }
        g(Math.min(this.f28487h.size() - 1, (selectedPosition + childCount) - 2));
    }

    public final void c() {
        int selectedPosition;
        int childCount = this.f28489k.getChildCount();
        DpadRecyclerView dpadRecyclerView = this.j;
        if (dpadRecyclerView == null || (selectedPosition = dpadRecyclerView.getSelectedPosition()) == -1) {
            return;
        }
        g(Math.max(0, (selectedPosition - childCount) + 2));
    }

    /* JADX WARN: Code duplicated, block: B:160:0x0391  */
    /* JADX WARN: Type inference incomplete: some casts might be missing */
    @SuppressLint({"NotifyDataSetChanged"})
    public final void d(List<? extends T> list) {
        a aVar;
        int i10;
        ArrayList arrayList;
        int i11;
        int i12;
        androidx.recyclerview.widget.k.g gVar;
        androidx.recyclerview.widget.k.c cVar;
        int i13;
        androidx.recyclerview.widget.k.g gVar2;
        androidx.recyclerview.widget.k.g gVar3;
        int i14;
        int i15;
        int i16;
        int i17;
        int i18;
        int i19;
        boolean z10;
        int size = list.size();
        List<T> list2 = this.f28487h;
        if (Math.max(size, list2.size()) >= 1000) {
            i(list);
            return;
        }
        List listX0 = dc.s.x0(list2);
        list2.clear();
        list2.addAll(list);
        a aVar2 = new a(listX0, list);
        int size2 = listX0.size();
        int size3 = list.size();
        ArrayList arrayList2 = new ArrayList();
        ArrayList arrayList3 = new ArrayList();
        androidx.recyclerview.widget.k.f fVar = new androidx.recyclerview.widget.k.f();
        fVar.f3990a = 0;
        fVar.f3991b = size2;
        fVar.f3992c = 0;
        fVar.f3993d = size3;
        arrayList3.add(fVar);
        int i20 = size2 + size3;
        int i21 = 1;
        int i22 = 2;
        int i23 = (((i20 + 1) / 2) * 2) + 1;
        int[] iArr = new int[i23];
        int i24 = i23 / 2;
        int[] iArr2 = new int[i23];
        ArrayList arrayList4 = new ArrayList();
        while (!arrayList3.isEmpty()) {
            androidx.recyclerview.widget.k.f fVar2 = (androidx.recyclerview.widget.k.f) arrayList3.remove(arrayList3.size() - i21);
            if (fVar2.b() < i21 || fVar2.a() < i21) {
                i12 = i24;
                gVar = null;
                break;
            }
            int iA = ((fVar2.a() + fVar2.b()) + i21) / i22;
            int i25 = i21 + i24;
            iArr[i25] = fVar2.f3990a;
            iArr2[i25] = fVar2.f3991b;
            int i26 = 0;
            while (true) {
                if (i26 >= iA) {
                    i12 = i24;
                    gVar = null;
                    break;
                }
                boolean z11 = Math.abs(fVar2.b() - fVar2.a()) % i22 == i21;
                int iB = fVar2.b() - fVar2.a();
                int i27 = -i26;
                int i28 = i27;
                while (true) {
                    if (i28 > i26) {
                        i12 = i24;
                        i13 = iA;
                        gVar2 = null;
                        break;
                    }
                    if (i28 == i27 || (i28 != i26 && iArr[i28 + 1 + i24] > iArr[(i28 - 1) + i24])) {
                        i18 = iArr[i28 + 1 + i24];
                        i19 = i18;
                    } else {
                        i18 = iArr[(i28 - 1) + i24];
                        i19 = i18 + 1;
                    }
                    int i29 = i28;
                    int i30 = ((i19 - fVar2.f3990a) + fVar2.f3992c) - i29;
                    if (i26 != 0 && i19 == i18) {
                        i30--;
                    }
                    int i31 = i24;
                    int i32 = i19;
                    int i33 = i30;
                    i12 = i31;
                    i13 = iA;
                    while (i32 < fVar2.f3991b && i33 < fVar2.f3993d && aVar2.a(i32, i33)) {
                        i32++;
                        i33++;
                    }
                    iArr[i29 + i12] = i32;
                    if (z11) {
                        int i34 = iB - i29;
                        z10 = z11;
                        if (i34 >= i27 + 1 && i34 <= i26 - 1 && iArr2[i34 + i12] <= i32) {
                            gVar2 = new androidx.recyclerview.widget.k.g();
                            gVar2.f3994a = i18;
                            gVar2.f3995b = i30;
                            gVar2.f3996c = i32;
                            gVar2.f3997d = i33;
                            gVar2.f3998e = false;
                            break;
                        }
                    } else {
                        z10 = z11;
                    }
                    i28 = i29 + 2;
                    i24 = i12;
                    iA = i13;
                    z11 = z10;
                }
                if (gVar2 != null) {
                    gVar = gVar2;
                    break;
                }
                boolean z12 = (fVar2.b() - fVar2.a()) % 2 == 0;
                int iB2 = fVar2.b() - fVar2.a();
                int i35 = i27;
                while (true) {
                    if (i35 > i26) {
                        gVar3 = null;
                        break;
                    }
                    if (i35 == i27 || (i35 != i26 && iArr2[i35 + 1 + i12] < iArr2[(i35 - 1) + i12])) {
                        i14 = iArr2[i35 + 1 + i12];
                        i15 = i14;
                    } else {
                        i14 = iArr2[(i35 - 1) + i12];
                        i15 = i14 - 1;
                    }
                    boolean z13 = z12;
                    int i36 = fVar2.f3993d - ((fVar2.f3991b - i15) - i35);
                    int i37 = (i26 == 0 || i15 != i14) ? i36 : i36 + 1;
                    int i38 = iB2;
                    while (true) {
                        if (i15 <= fVar2.f3990a || i36 <= fVar2.f3992c) {
                            i16 = i35;
                            break;
                        }
                        i16 = i35;
                        if (!aVar2.a(i15 - 1, i36 - 1)) {
                            break;
                        }
                        i15--;
                        i36--;
                        i35 = i16;
                    }
                    iArr2[i16 + i12] = i15;
                    if (z13 && (i17 = i38 - i16) >= i27 && i17 <= i26 && iArr[i17 + i12] >= i15) {
                        gVar3 = new androidx.recyclerview.widget.k.g();
                        gVar3.f3994a = i15;
                        gVar3.f3995b = i36;
                        gVar3.f3996c = i14;
                        gVar3.f3997d = i37;
                        gVar3.f3998e = true;
                        break;
                    }
                    i35 = i16 + 2;
                    z12 = z13;
                    iB2 = i38;
                }
                if (gVar3 != null) {
                    gVar = gVar3;
                    break;
                }
                i26++;
                i24 = i12;
                iA = i13;
                i21 = 1;
                i22 = 2;
            }
            if (gVar != null) {
                if (gVar.a() > 0) {
                    int i39 = gVar.f3997d;
                    int i40 = gVar.f3995b;
                    int i41 = i39 - i40;
                    int i42 = gVar.f3996c;
                    int i43 = gVar.f3994a;
                    int i44 = i42 - i43;
                    if (i41 == i44) {
                        cVar = new androidx.recyclerview.widget.k.c(i43, i40, i44);
                    } else if (gVar.f3998e) {
                        cVar = new androidx.recyclerview.widget.k.c(i43, i40, gVar.a());
                    } else {
                        cVar = i41 > i44 ? new androidx.recyclerview.widget.k.c(i43, i40 + 1, gVar.a()) : new androidx.recyclerview.widget.k.c(i43 + 1, i40, gVar.a());
                    }
                    arrayList2.add(cVar);
                }
                androidx.recyclerview.widget.k.f fVar3 = arrayList4.isEmpty() ? new androidx.recyclerview.widget.k.f() : (androidx.recyclerview.widget.k.f) arrayList4.remove(arrayList4.size() - 1);
                fVar3.f3990a = fVar2.f3990a;
                fVar3.f3992c = fVar2.f3992c;
                fVar3.f3991b = gVar.f3994a;
                fVar3.f3993d = gVar.f3995b;
                arrayList3.add(fVar3);
                fVar2.f3991b = fVar2.f3991b;
                fVar2.f3993d = fVar2.f3993d;
                fVar2.f3990a = gVar.f3996c;
                fVar2.f3992c = gVar.f3997d;
                arrayList3.add(fVar2);
            } else {
                arrayList4.add(fVar2);
            }
            i24 = i12;
            i21 = 1;
            i22 = 2;
        }
        Collections.sort(arrayList2, androidx.recyclerview.widget.k.f3978a);
        androidx.recyclerview.widget.k.d dVar = new androidx.recyclerview.widget.k.d(aVar2, arrayList2, iArr, iArr2);
        androidx.recyclerview.widget.c cVar2 = new androidx.recyclerview.widget.c(new androidx.recyclerview.widget.b(this.f28488i));
        ArrayDeque arrayDeque = new ArrayDeque();
        int size4 = arrayList2.size() - 1;
        int i45 = dVar.f3984c;
        int i46 = dVar.f3985d;
        int i47 = i45;
        while (size4 >= 0) {
            androidx.recyclerview.widget.k.c cVar3 = (androidx.recyclerview.widget.k.c) arrayList2.get(size4);
            int i48 = cVar3.f3979a;
            int i49 = cVar3.f3980b;
            int i50 = cVar3.f3981c;
            int i51 = i48 + i50;
            int i52 = i49 + i50;
            while (true) {
                aVar = dVar.f3983b;
                if (i47 <= i51) {
                    break;
                }
                i47--;
                int i53 = iArr[i47];
                if ((i53 & 12) != 0) {
                    arrayList = arrayList2;
                    androidx.recyclerview.widget.k.e eVarA = androidx.recyclerview.widget.k.d.a(arrayDeque, i53 >> 4, false);
                    if (eVarA != null) {
                        int i54 = (i45 - eVarA.f3988b) - 1;
                        cVar2.c(i47, i54);
                        if ((i53 & 4) != 0) {
                            aVar.getClass();
                            cVar2.b(i54, 1);
                        }
                    } else {
                        arrayDeque.add(new androidx.recyclerview.widget.k.e(i47, (i45 - i47) - 1, true));
                    }
                } else {
                    arrayList = arrayList2;
                    if (cVar2.f3912b != 2 || (i11 = cVar2.f3913c) < i47 || i11 > i47 + 1) {
                        cVar2.a();
                        cVar2.f3913c = i47;
                        cVar2.f3914d = 1;
                        cVar2.f3912b = 2;
                    } else {
                        cVar2.f3914d++;
                        cVar2.f3913c = i47;
                    }
                    i45--;
                }
                arrayList2 = arrayList;
            }
            ArrayList arrayList5 = arrayList2;
            while (i46 > i52) {
                i46--;
                int i55 = dVar.f3982a[i46];
                if ((i55 & 12) != 0) {
                    androidx.recyclerview.widget.k.e eVarA2 = androidx.recyclerview.widget.k.d.a(arrayDeque, i55 >> 4, true);
                    if (eVarA2 == null) {
                        arrayDeque.add(new androidx.recyclerview.widget.k.e(i46, i45 - i47, false));
                    } else {
                        cVar2.c((i45 - eVarA2.f3988b) - 1, i47);
                        if ((i55 & 4) != 0) {
                            aVar.getClass();
                            cVar2.b(i47, 1);
                        }
                    }
                } else {
                    if (cVar2.f3912b != 1 || i47 < (i10 = cVar2.f3913c)) {
                        cVar2.a();
                        cVar2.f3913c = i47;
                        cVar2.f3914d = 1;
                        cVar2.f3912b = 1;
                    } else {
                        int i56 = cVar2.f3914d;
                        if (i47 <= i10 + i56) {
                            cVar2.f3914d = i56 + 1;
                            cVar2.f3913c = Math.min(i47, i10);
                        } else {
                            cVar2.a();
                            cVar2.f3913c = i47;
                            cVar2.f3914d = 1;
                            cVar2.f3912b = 1;
                        }
                    }
                    i45++;
                }
            }
            int i57 = i48;
            for (int i58 = 0; i58 < i50; i58++) {
                if ((iArr[i57] & 15) == 2) {
                    aVar.getClass();
                    cVar2.b(i57, 1);
                }
                i57++;
            }
            size4--;
            arrayList2 = arrayList5;
            i47 = i48;
            i46 = i49;
        }
        cVar2.a();
    }

    public final void e() {
        this.f28489k.requestFocus();
    }

    public final Object f(Object obj, d4.h hVar) {
        int iIntValue;
        List<T> list = this.f28487h;
        int iIndexOf = obj == null ? -1 : list.indexOf(obj);
        if (iIndexOf != -1) {
            g(iIndexOf);
            return list.get(iIndexOf);
        }
        if (hVar == null || (iIntValue = ((Number) hVar.invoke()).intValue()) < 0 || iIntValue >= list.size()) {
            return null;
        }
        g(iIntValue);
        return list.get(iIntValue);
    }

    public final void g(final int i10) {
        if (i10 < 0 || i10 >= this.f28487h.size()) {
            return;
        }
        final DpadRecyclerView dpadRecyclerView = this.j;
        if (dpadRecyclerView != null) {
            if (dpadRecyclerView.R()) {
                dpadRecyclerView.post(new Runnable() { // from class: mh.c
                    @Override // java.lang.Runnable
                    public final void run() {
                        int size = this.f28487h.size();
                        int i11 = i10;
                        if (i11 < size) {
                            dpadRecyclerView.setSelectedPosition(i11);
                        }
                    }
                });
                return;
            } else {
                dpadRecyclerView.setSelectedPosition(i10);
                return;
            }
        }
        RecyclerView recyclerView = this.f28489k;
        if (recyclerView.R()) {
            recyclerView.post(new Runnable() { // from class: mh.d
                @Override // java.lang.Runnable
                public final void run() {
                    p pVar = this;
                    int size = pVar.f28487h.size();
                    int i11 = i10;
                    if (i11 < size) {
                        pVar.f28489k.k0(i11);
                    }
                }
            });
        } else {
            recyclerView.k0(i10);
        }
    }

    /* JADX WARN: Type inference failed for: r0v1, types: [T, java.lang.Object] */
    public final T h() {
        int selectedPosition;
        DpadRecyclerView dpadRecyclerView = this.j;
        if (dpadRecyclerView == null || (selectedPosition = dpadRecyclerView.getSelectedPosition()) < 0) {
            return null;
        }
        List<T> list = this.f28487h;
        if (selectedPosition < list.size()) {
            return list.get(selectedPosition);
        }
        return null;
    }

    /* JADX WARN: Type inference incomplete: some casts might be missing */
    @SuppressLint({"NotifyDataSetChanged"})
    public final void i(List<? extends T> list) {
        List<T> list2 = this.f28487h;
        list2.clear();
        list2.addAll(list);
        this.f28488i.notifyDataSetChanged();
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final void j(int i10, boolean z10) {
        cc.j jVar;
        int iIntValue = ((Number) this.f28492n.getValue()).intValue();
        float f10 = 1.0f;
        DpadRecyclerView dpadRecyclerView = this.j;
        if (iIntValue == -1) {
            if (dpadRecyclerView != null) {
                dpadRecyclerView.setSmoothScrollSpeedFactor(0.05f);
            }
            if (dpadRecyclerView != null) {
                dpadRecyclerView.setSmoothScrollMaxPendingMoves(2);
            }
            this.f28489k.setItemAnimator(null);
            jVar = new cc.j(Float.valueOf(1.0f), 0L);
        } else if (iIntValue != 0) {
            if (dpadRecyclerView != null) {
                dpadRecyclerView.setSmoothScrollSpeedFactor(0.75f);
            }
            if (dpadRecyclerView != null) {
                dpadRecyclerView.setSmoothScrollMaxPendingMoves(8);
            }
            if (i10 != 0) {
                if (i10 == 1) {
                    f10 = 1.02f;
                } else if (i10 != 2) {
                    f10 = i10 != 3 ? 1.15f : 1.1f;
                } else {
                    f10 = 1.05f;
                }
            }
            jVar = new cc.j(Float.valueOf(f10), 200L);
        } else {
            if (dpadRecyclerView != null) {
                dpadRecyclerView.setSmoothScrollSpeedFactor(0.25f);
            }
            if (dpadRecyclerView != null) {
                dpadRecyclerView.setSmoothScrollMaxPendingMoves(4);
            }
            jVar = new cc.j(Float.valueOf(Math.min(1, i10) != 0 ? 1.02f : 1.0f), 100L);
        }
        float fFloatValue = ((Number) jVar.f5588a).floatValue();
        long jLongValue = ((Number) jVar.f5589b).longValue();
        this.f28494p = fFloatValue;
        this.f28495q = jLongValue;
        this.f28497s = z10;
    }

    public final List<T> k() {
        return dc.s.x0(this.f28487h);
    }
}
