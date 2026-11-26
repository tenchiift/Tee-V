package th;

import ag.h0;
import android.app.Activity;
import android.view.KeyEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;
import androidx.recyclerview.widget.RecyclerView;
import cc.r;
import com.applovin.impl.ya;
import com.applovin.impl.za;
import dc.b0;
import dc.s;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import jh.u;
import kg.g3;
import kg.t0;
import pc.q;
import sh.s2;
import studio.scillarium.ottnavigator.PlayerActivity;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.ui.views.ShowDescriptionView;
import vh.k0;
import vh.m1;

/* JADX INFO: loaded from: classes4.dex */
public final class m {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Activity f34517a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final o<RecyclerView.d0, Object> f34518b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final boolean f34519c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final a f34520d;

    public final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final View f34521a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final View f34522b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final View f34523c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final View f34524d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final View f34525e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final TextView f34526f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public final ShowDescriptionView f34527g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public final mh.p<Object> f34528h;

        public a(final m mVar, ViewGroup viewGroup) {
            o<RecyclerView.d0, Object> oVar = mVar.f34518b;
            View viewFindViewById = viewGroup.findViewById(R.id.hide_button);
            this.f34521a = viewFindViewById;
            View viewFindViewById2 = viewGroup.findViewById(R.id.btn_back);
            this.f34522b = viewFindViewById2;
            View viewFindViewById3 = viewGroup.findViewById(R.id.btn_sort);
            this.f34523c = viewFindViewById3;
            View viewFindViewById4 = viewGroup.findViewById(R.id.btn_config);
            this.f34524d = viewFindViewById4;
            View viewFindViewById5 = viewGroup.findViewById(R.id.btn_goto);
            this.f34525e = viewFindViewById5;
            this.f34526f = (TextView) viewGroup.findViewById(R.id.block_title);
            ShowDescriptionView showDescriptionView = (ShowDescriptionView) viewGroup.findViewById(R.id.item_desc_r);
            this.f34527g = showDescriptionView;
            RecyclerView recyclerView = (RecyclerView) viewGroup.findViewById(R.id.list);
            if (showDescriptionView != null) {
                showDescriptionView.setMaxPrevShows(0);
            }
            if (showDescriptionView != null) {
                showDescriptionView.setMaxNextShows(0);
            }
            if (showDescriptionView != null) {
                ShowDescriptionView.h(showDescriptionView, mVar.f34517a instanceof PlayerActivity, 2);
            }
            if (showDescriptionView != null) {
                showDescriptionView.setWithHints(true);
            }
            if (showDescriptionView != null) {
                int i10 = ShowDescriptionView.U;
                showDescriptionView.c(false);
            }
            mh.p<Object> pVar = new mh.p(recyclerView, oVar.f(), oVar.c(), new View.OnKeyListener() { // from class: th.k
                @Override // android.view.View.OnKeyListener
                public final boolean onKey(View view, int i11, KeyEvent keyEvent) {
                    m mVar2 = mVar;
                    o<RecyclerView.d0, Object> oVar2 = mVar2.f34518b;
                    if (keyEvent.getAction() != 0) {
                        return false;
                    }
                    int repeatCount = keyEvent.getRepeatCount();
                    m.a aVar = this.f34514a;
                    if (repeatCount > 0) {
                        if (keyEvent.getRepeatCount() % 3 != 1 || !k0.f35915a.contains(Integer.valueOf(i11))) {
                            return false;
                        }
                        mh.p<Object> pVar2 = aVar.f34528h;
                        Object objH = (pVar2 != null ? pVar2 : null).h();
                        if (objH != null) {
                            oVar2.e(objH);
                            return true;
                        }
                    } else {
                        if (i11 == 21) {
                            if (g3.f26728p1.l(true)) {
                                return false;
                            }
                            oVar2.d();
                            return true;
                        }
                        if (i11 == 22) {
                            if (g3.f26728p1.l(true)) {
                                return false;
                            }
                            mVar2.a();
                            return true;
                        }
                        if (i11 != 82) {
                            return false;
                        }
                        mh.p<Object> pVar3 = aVar.f34528h;
                        Object objH2 = (pVar3 != null ? pVar3 : null).h();
                        if (objH2 != null) {
                            oVar2.e(objH2);
                        }
                    }
                    return true;
                }
            }, new jg.h(1, mVar, this), null, new nh.k(mVar, 3), 0, 0, 1760);
            this.f34528h = pVar;
            pVar.j(2, false);
            oVar.getClass();
            if (mVar.f34519c && viewFindViewById.isInTouchMode()) {
                viewFindViewById.setOnClickListener(new ya(mVar, 6));
            } else {
                viewFindViewById.setVisibility(8);
            }
            oVar.getClass();
            viewFindViewById4.setVisibility(8);
            oVar.getClass();
            viewFindViewById3.setVisibility(8);
            boolean z10 = m1.f35931a;
            m1.a(viewFindViewById5);
            viewFindViewById5.setOnClickListener(new za(mVar, 4));
            m1.a(viewFindViewById2);
            viewFindViewById2.setOnClickListener(new s2(mVar, 1));
            oVar.f34530b = new q() { // from class: th.l
                @Override // pc.q
                public final Object invoke(Object obj, Object obj2, Object obj3) {
                    List list = (List) obj2;
                    m.a aVar = this.f34516a;
                    aVar.f34526f.setText((String) obj);
                    mh.p<Object> pVar2 = aVar.f34528h;
                    if (pVar2 == null) {
                        pVar2 = null;
                    }
                    pVar2.i(list);
                    if (obj3 != null) {
                        mh.p<Object> pVar3 = aVar.f34528h;
                        if (pVar3 == null) {
                            pVar3 = null;
                        }
                        pVar3.f(obj3, null);
                    }
                    mh.p<Object> pVar4 = aVar.f34528h;
                    (pVar4 != null ? pVar4 : null).e();
                    return r.f5602a;
                }
            };
        }
    }

    public m(ViewGroup viewGroup, Activity activity, o<RecyclerView.d0, Object> oVar, boolean z10) {
        this.f34517a = activity;
        this.f34518b = oVar;
        this.f34519c = z10;
        this.f34520d = new a(this, viewGroup);
        oVar.a();
    }

    public final void a() {
        String lowerCase;
        mh.p<Object> pVar = this.f34520d.f34528h;
        if (pVar == null) {
            pVar = null;
        }
        List listK = pVar.k();
        ArrayList arrayList = new ArrayList();
        for (Object obj : listK) {
            if (obj instanceof ng.h) {
                lowerCase = ((ng.h) obj).k();
            } else if (obj instanceof ng.e) {
                lowerCase = ((ng.e) obj).f29045c;
            } else {
                lowerCase = obj instanceof ng.c ? ((ng.c) obj).f29018b : null;
            }
            if (lowerCase == null) {
                lowerCase = null;
            } else if (lowerCase.length() != 0) {
                lowerCase = lowerCase.toLowerCase(Locale.getDefault());
            }
            cc.j jVar = lowerCase == null ? null : new cc.j(lowerCase, obj);
            if (jVar != null) {
                arrayList.add(jVar);
            }
        }
        Map mapN = b0.n(arrayList);
        Map map = mapN.isEmpty() ? null : mapN;
        if (map == null) {
            return;
        }
        b(map, "", s.q0(s.x0(map.keySet())));
    }

    public final void b(Map map, String str, List list) {
        Character ch2;
        boolean z10;
        m mVar = this;
        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
        sh.h hVar = new sh.h(studio.scillarium.ottnavigator.b.a.a().getString(R.string.btn_search), (pc.a) null, 6);
        sh.h.h(hVar, h0.E(str), null, 2);
        if (xc.n.J(str)) {
            ch2 = null;
        } else {
            ch2 = null;
            sh.h.d(hVar, (CharSequence) s.b0(list), null, null, false, false, null, 1842, null, null, null, null, false, null, null, false, new u(mVar, map, list, 3), 65470);
        }
        sh.h hVar2 = hVar;
        List list2 = list;
        ArrayList arrayList = new ArrayList();
        Iterator it = list2.iterator();
        while (true) {
            z10 = false;
            if (!it.hasNext()) {
                break;
            }
            String strN0 = xc.o.n0(str.length(), (String) it.next());
            Character chValueOf = strN0.length() == 0 ? ch2 : Character.valueOf(strN0.charAt(0));
            if (chValueOf != null) {
                arrayList.add(chValueOf);
            }
        }
        Iterator it2 = s.V(arrayList).iterator();
        while (it2.hasNext()) {
            String str2 = str + ((Character) it2.next()).charValue();
            ArrayList arrayList2 = new ArrayList();
            for (Object obj : list2) {
                if (xc.l.w((String) obj, str2, z10)) {
                    arrayList2.add(obj);
                }
            }
            int size = arrayList2.size();
            String str3 = (String) s.c0(arrayList2);
            if (str3 == null) {
                str3 = "";
            }
            String str4 = size + "  " + str3 + "…";
            Integer numValueOf = Integer.valueOf(arrayList2.size() == 1 ? 1842 : 565);
            t0 t0Var = new t0(arrayList2, mVar, map, str2, 2);
            sh.h hVar3 = hVar2;
            sh.h.d(hVar3, str2, str4, null, false, false, null, numValueOf, null, null, null, null, false, null, null, false, t0Var, 65468);
            mVar = this;
            hVar2 = hVar3;
            z10 = false;
        }
        hVar2.g(mVar.f34517a);
    }
}
