package th;

import ag.d0;
import ag.g0;
import ag.h0;
import ah.e2;
import ah.i0;
import android.app.Activity;
import android.view.View;
import android.widget.TextView;
import androidx.recyclerview.widget.RecyclerView;
import cc.r;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import dc.s;
import dc.u;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.HashMap;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.List;
import kg.f3;
import oh.c1;
import oh.n2;
import pc.q;
import sh.s1;
import sh.x;
import sh.y3;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.ui.views.ChannelIconView;
import studio.scillarium.ottnavigator.ui.views.LiveProgressView;

/* JADX INFO: loaded from: classes4.dex */
public final class h extends o<RecyclerView.d0, Object> {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final Activity f34500f;

    public static final class a extends RecyclerView.d0 {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final ChannelIconView f34501b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final TextView f34502c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final TextView f34503d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final LiveProgressView f34504e;

        public a(View view) {
            super(view);
            this.f34501b = (ChannelIconView) view.findViewById(R.id.item_icon);
            this.f34502c = (TextView) view.findViewById(R.id.item_title);
            this.f34503d = (TextView) view.findViewById(R.id.channel_title);
            this.f34504e = (LiveProgressView) view.findViewById(R.id.show_progress);
        }
    }

    public static final class b implements Comparator<ng.e> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ HashMap<ng.e, ng.h> f34505a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ LinkedHashSet<ng.e> f34506b;

        public b(HashMap<ng.e, ng.h> map, LinkedHashSet<ng.e> linkedHashSet) {
            this.f34505a = map;
            this.f34506b = linkedHashSet;
        }

        @Override // java.util.Comparator
        public final int compare(ng.e eVar, ng.e eVar2) {
            ng.h hVar;
            ng.e eVar3 = eVar;
            ng.e eVar4 = eVar2;
            HashMap<ng.e, ng.h> map = this.f34505a;
            ng.h hVar2 = map.get(eVar3);
            if (hVar2 == null || (hVar = map.get(eVar4)) == null) {
                return 0;
            }
            long j = hVar2.f29066c;
            long j10 = hVar.f29066c;
            if (j > j10) {
                return -1;
            }
            if (j < j10) {
                return 1;
            }
            if (hVar2.q() > hVar.q()) {
                return -1;
            }
            if (hVar2.q() < hVar.q()) {
                return 1;
            }
            LinkedHashSet<ng.e> linkedHashSet = this.f34506b;
            int iF0 = s.f0(linkedHashSet, eVar3);
            int iF1 = s.f0(linkedHashSet, eVar4);
            if (iF0 < iF1) {
                return -1;
            }
            return iF1 < iF0 ? 1 : 0;
        }
    }

    public static final class c implements Runnable {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ List f34508b;

        public c(List list) {
            this.f34508b = list;
        }

        @Override // java.lang.Runnable
        public final void run() {
            try {
                q<? super String, ? super List<? extends T>, ? super T, r> qVar = h.this.f34530b;
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.streams_just_started);
                List list = this.f34508b;
                qVar.invoke(string, list, s.c0(list));
            } catch (Exception e10) {
                g0.b(e10, null);
            }
        }
    }

    public static final class d extends mh.a<a, Object> {
        public d(s1 s1Var) {
            super(R.layout.d_list_item_ch_w_show, s1Var);
        }

        @Override // mh.a
        public final void e(RecyclerView.d0 d0Var, final Object obj) {
            a aVar = (a) d0Var;
            ng.e eVar = (ng.e) obj;
            ChannelIconView channelIconView = aVar.f34501b;
            if (channelIconView.isInTouchMode()) {
                aVar.itemView.setTag(obj);
            }
            channelIconView.c(eVar);
            if (channelIconView.isInTouchMode()) {
                channelIconView.addOnLayoutChangeListener(new j(aVar, obj));
            }
            e2.f761a.getClass();
            ng.h hVarU = i0.u(e2.f765e, eVar, false, 0L, 6);
            aVar.f34502c.setText(hVarU.r());
            TextView textView = aVar.f34503d;
            ng.c cVar = eVar.f29048f;
            String str = cVar != null ? cVar.f29018b : null;
            textView.setText(str + "\n" + eVar.displayName());
            LiveProgressView liveProgressView = aVar.f34504e;
            int i10 = LiveProgressView.f33741e;
            liveProgressView.b(hVarU, 0L);
            View view = aVar.itemView;
            final h hVar = h.this;
            view.setOnClickListener(new y3(2, hVar, obj));
            aVar.itemView.setOnLongClickListener(new View.OnLongClickListener() { // from class: th.i
                @Override // android.view.View.OnLongClickListener
                public final boolean onLongClick(View view2) {
                    hVar.e(obj);
                    return true;
                }
            });
        }
    }

    public /* synthetic */ h(Activity activity) {
        this(activity, new d0(14));
    }

    public h(Activity activity, pc.a<r> aVar) {
        super(aVar);
        this.f34500f = activity;
    }

    public static void g(String str) {
        if (h0.E(str) == null) {
            return;
        }
        List listH = h();
        if (s.U(listH, str)) {
            return;
        }
        f3.f26637y.e(s.h0(s.m0(listH, str), aw.aI, null, null, null, 62));
    }

    public static List h() {
        String strC = f3.f26637y.c();
        if (strC == null) {
            return u.f21755a;
        }
        List listX = xc.n.X(strC, new String[]{aw.aI}, 0, 6);
        ArrayList arrayList = new ArrayList();
        Iterator it = listX.iterator();
        while (it.hasNext()) {
            String strE = h0.E((String) it.next());
            if (strE != null) {
                arrayList.add(strE);
            }
        }
        return arrayList;
    }

    @Override // th.o
    public final void a() {
        q<? super String, ? super List<? extends T>, ? super T, r> qVar = this.f34530b;
        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
        qVar.invoke(studio.scillarium.ottnavigator.b.a.a().getString(R.string.streams_just_started), u.f21755a, null);
        g0.d(new og.h0(10, this, new x(this.f34500f)));
    }

    @Override // th.o
    public final void d() {
        this.f34533e.invoke();
        this.f34529a.invoke();
    }

    @Override // th.o
    public final void e(Object obj) {
        c1.b((ng.e) obj, this.f34500f, null, null, new n2(3, obj, this), 12);
    }

    @Override // th.o
    public final mh.b<RecyclerView.d0, Object> f() {
        return new d(new s1(3));
    }
}
