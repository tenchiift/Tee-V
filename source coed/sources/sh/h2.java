package sh;

import android.app.Activity;
import android.net.Uri;
import android.os.Handler;
import android.os.PowerManager;
import android.view.SurfaceView;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.fragment.app.FragmentActivity;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import studio.scillarium.ottnavigator.MainActivity;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final class h2 extends d {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final ArrayList f32870e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final LinkedHashMap f32871f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public a f32872g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public tg.b f32873h;

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final FragmentActivity f32874a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final ImageView f32875b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final ImageView f32876c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final View f32877d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final View f32878e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final View f32879f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public final TextView f32880g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public final TextView f32881h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public final FrameLayout f32882i;
        public SurfaceView j;

        public a(FragmentActivity fragmentActivity, w4 w4Var) {
            String[] strArr = xa.k.f36809a;
            ah.a.f(142442590371840L, strArr);
            ah.a.f(142459770241024L, strArr);
            this.f32874a = fragmentActivity;
            View viewFindViewById = w4Var.findViewById(R.id.backdrop_image1);
            ah.a.f(142481245077504L, strArr);
            this.f32875b = (ImageView) viewFindViewById;
            View viewFindViewById2 = w4Var.findViewById(R.id.backdrop_image2);
            ah.a.f(142558554488832L, strArr);
            this.f32876c = (ImageView) viewFindViewById2;
            View viewFindViewById3 = w4Var.findViewById(R.id.select_another);
            ah.a.f(142635863900160L, strArr);
            this.f32877d = viewFindViewById3;
            View viewFindViewById4 = w4Var.findViewById(R.id.go_back);
            ah.a.f(142713173311488L, strArr);
            this.f32878e = viewFindViewById4;
            View viewFindViewById5 = w4Var.findViewById(R.id.click_catcher);
            ah.a.f(142790482722816L, strArr);
            this.f32879f = viewFindViewById5;
            View viewFindViewById6 = w4Var.findViewById(R.id.title_playing);
            ah.a.f(142867792134144L, strArr);
            this.f32880g = (TextView) viewFindViewById6;
            View viewFindViewById7 = w4Var.findViewById(R.id.title_epg);
            ah.a.f(142945101545472L, strArr);
            this.f32881h = (TextView) viewFindViewById7;
            View viewFindViewById8 = w4Var.findViewById(R.id.media_holder);
            ah.a.f(143022410956800L, strArr);
            this.f32882i = (FrameLayout) viewFindViewById8;
        }
    }

    public static final class b implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ WeakReference f32883a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ WeakReference f32884b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ h2 f32885c;

        public b(WeakReference weakReference, WeakReference weakReference2, h2 h2Var) {
            this.f32883a = weakReference;
            this.f32884b = weakReference2;
            this.f32885c = h2Var;
        }

        @Override // java.lang.Runnable
        public final void run() {
            Activity activity;
            View view;
            try {
                WeakReference weakReference = this.f32883a;
                if (weakReference == null || ((view = (View) weakReference.get()) != null && view.isAttachedToWindow())) {
                    WeakReference weakReference2 = this.f32884b;
                    if (weakReference2 != null && ((activity = (Activity) weakReference2.get()) == null || activity.isFinishing())) {
                        return;
                    }
                    this.f32885c.p();
                }
            } catch (Exception e10) {
                ag.g0.b(e10, null);
            }
        }
    }

    public static final class c implements Runnable {
        public c() {
        }

        @Override // java.lang.Runnable
        public final void run() {
            try {
                h2.this.o();
            } catch (Exception e10) {
                ag.g0.b(e10, null);
            }
        }
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    /* JADX WARN: Code duplicated, block: B:15:0x0040  */
    public h2(List<ng.e> list) {
        int i10;
        String strF;
        super(25);
        String[] strArr = xa.k.f36809a;
        ah.a.f(139646566662144L, strArr);
        List<ng.e> list2 = list;
        ArrayList arrayList = new ArrayList();
        Iterator<T> it = list2.iterator();
        while (true) {
            i10 = 0;
            if (!it.hasNext()) {
                break;
            }
            Object next = it.next();
            ng.e eVar = (ng.e) next;
            ng.c cVar = eVar.f29048f;
            if (cVar != null) {
                String str = cVar.f29018b;
                og.m mVarA = og.a0.a(eVar);
                if (mVarA != null) {
                    og.a0.a aVar = mVarA.f30064a;
                    og.a0.a aVar2 = aVar != null ? aVar : null;
                    strF = (aVar2 == null || (strF = aVar2.f29889d) == null) ? ah.a.f(139685221367808L, strArr) : strF;
                }
                if (xc.n.y(str, strF, false)) {
                }
            }
            arrayList.add(next);
        }
        this.f32870e = arrayList;
        ArrayList arrayList2 = new ArrayList();
        for (Object obj : list2) {
            if (!this.f32870e.contains((ng.e) obj)) {
                arrayList2.add(obj);
            }
        }
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        int size = arrayList2.size();
        while (i10 < size) {
            Object obj2 = arrayList2.get(i10);
            i10++;
            ng.c cVar2 = ((ng.e) obj2).f29048f;
            String str2 = cVar2 != null ? cVar2.f29018b : null;
            Object arrayList3 = linkedHashMap.get(str2);
            if (arrayList3 == null) {
                arrayList3 = new ArrayList();
                linkedHashMap.put(str2, arrayList3);
            }
            ((List) arrayList3).add(obj2);
        }
        this.f32871f = linkedHashMap;
    }

    @Override // sh.d
    public final int h() {
        return R.layout.radio_player_widget;
    }

    @Override // sh.d
    public final void i() {
        studio.scillarium.ottnavigator.c cVarP;
        tg.b bVar = this.f32873h;
        if (bVar != null) {
            bVar.j();
        }
        tg.b bVar2 = this.f32873h;
        if (bVar2 != null) {
            bVar2.f34447i = null;
        }
        this.f32873h = null;
        a aVar = this.f32872g;
        if (aVar == null) {
            ah.a.f(139771120713728L, xa.k.f36809a);
            aVar = null;
        }
        FragmentActivity fragmentActivity = aVar.f32874a;
        MainActivity mainActivity = fragmentActivity instanceof MainActivity ? (MainActivity) fragmentActivity : null;
        if (mainActivity == null || (cVarP = mainActivity.p()) == null) {
            return;
        }
        studio.scillarium.ottnavigator.c.k0(cVarP, false, true, 5);
    }

    @Override // sh.d
    public final void m(Activity activity) {
        String[] strArr = xa.k.f36809a;
        ah.a.f(139702401236992L, strArr);
        super.m(activity);
        cc.n nVar = ag.g0.f588c;
        Integer num = 50;
        long jLongValue = num.longValue();
        c cVar = new c();
        if (jLongValue <= 0) {
            ((Handler) ag.g0.f588c.getValue()).post(cVar);
        } else {
            ((Handler) ag.g0.f588c.getValue()).postDelayed(cVar, jLongValue);
        }
        w4 w4Var = this.f32751b;
        if (w4Var == null) {
            w4Var = null;
        }
        this.f32872g = new a((FragmentActivity) activity, w4Var);
        if (lh.b0.f27905c) {
            p();
        }
        a aVar = this.f32872g;
        if (aVar == null) {
            ah.a.f(139719581106176L, strArr);
            aVar = null;
        }
        int i10 = 4;
        aVar.f32878e.setOnClickListener(new com.google.android.material.datepicker.o(this, 4));
        a aVar2 = this.f32872g;
        if (aVar2 == null) {
            ah.a.f(139728171040768L, strArr);
            aVar2 = null;
        }
        View view = aVar2.f32878e;
        cc.n nVar2 = vh.p.f35950a;
        view.setVisibility((vh.p.i() || ((Boolean) vh.p.j.getValue()).booleanValue()) ? 0 : 4);
        a aVar3 = this.f32872g;
        if (aVar3 == null) {
            ah.a.f(139736760975360L, strArr);
            aVar3 = null;
        }
        aVar3.f32879f.setOnClickListener(new com.google.android.material.datepicker.p(this, 3));
        a aVar4 = this.f32872g;
        if (aVar4 == null) {
            ah.a.f(139745350909952L, strArr);
            aVar4 = null;
        }
        aVar4.f32877d.setOnClickListener(new com.google.android.material.datepicker.q(this, i10));
        a aVar5 = this.f32872g;
        if (aVar5 == null) {
            ah.a.f(139753940844544L, strArr);
            aVar5 = null;
        }
        FrameLayout frameLayout = aVar5.f32882i;
        SurfaceView surfaceView = new SurfaceView(activity);
        a aVar6 = this.f32872g;
        if (aVar6 == null) {
            ah.a.f(139762530779136L, strArr);
            aVar6 = null;
        }
        aVar6.getClass();
        ah.a.f(143151259975680L, strArr);
        aVar6.j = surfaceView;
        frameLayout.addView(surfaceView, new FrameLayout.LayoutParams(-1, -1, 17));
        if (this.f32753d == null) {
            w4 w4Var2 = this.f32751b;
            if (w4Var2 == null) {
                w4Var2 = null;
            }
            Activity activity2 = w4Var2.f33341a;
            if (activity2.isFinishing()) {
                activity2 = null;
            }
            if (activity2 != null) {
                try {
                    PowerManager.WakeLock wakeLockNewWakeLock = ((PowerManager) activity2.getSystemService("power")).newWakeLock(1, "app::dialog::lock");
                    this.f32753d = wakeLockNewWakeLock;
                    if (wakeLockNewWakeLock != null) {
                        wakeLockNewWakeLock.acquire();
                    }
                } catch (Exception e10) {
                    ag.g0.b(e10, null);
                }
                activity2.getWindow().addFlags(128);
            }
        }
        w4 w4Var3 = this.f32751b;
        (w4Var3 != null ? w4Var3 : null).show();
    }

    @Override // sh.d
    public final int n() {
        return R.layout.radio_player_widget_vertical;
    }

    public final void o() {
        boolean zIsEmpty = this.f32871f.isEmpty();
        a aVar = null;
        String[] strArr = xa.k.f36809a;
        if (zIsEmpty) {
            a aVar2 = this.f32872g;
            if (aVar2 == null) {
                ah.a.f(139779710648320L, strArr);
            } else {
                aVar = aVar2;
            }
            q(aVar.f32874a, this.f32870e);
            return;
        }
        a aVar3 = this.f32872g;
        if (aVar3 == null) {
            ah.a.f(139788300582912L, strArr);
        } else {
            aVar = aVar3;
        }
        r(aVar.f32874a);
    }

    public final void p() {
        Uri uriB = lh.b0.b();
        if (uriB == null) {
            return;
        }
        a aVar = this.f32872g;
        String[] strArr = xa.k.f36809a;
        if (aVar == null) {
            ah.a.f(139796890517504L, strArr);
            aVar = null;
        }
        ImageView imageView = aVar.f32875b;
        a aVar2 = this.f32872g;
        if (aVar2 == null) {
            ah.a.f(139805480452096L, strArr);
            aVar2 = null;
        }
        Integer num = 5;
        double d10 = 1000L;
        vh.e.e(imageView, aVar2.f32876c, uriB, new ag.a0((long) (num.doubleValue() * d10)), null, null, 48);
        cc.n nVar = ag.g0.f588c;
        Integer num2 = 10;
        long jDoubleValue = (long) (num2.doubleValue() * d10);
        a aVar3 = this.f32872g;
        if (aVar3 == null) {
            ah.a.f(139814070386688L, strArr);
            aVar3 = null;
        }
        TextView textView = aVar3.f32880g;
        a aVar4 = this.f32872g;
        if (aVar4 == null) {
            ah.a.f(139822660321280L, strArr);
            aVar4 = null;
        }
        FragmentActivity fragmentActivity = aVar4.f32874a;
        b bVar = new b(textView != null ? new WeakReference(textView) : null, fragmentActivity != null ? new WeakReference(fragmentActivity) : null, this);
        if (jDoubleValue <= 0) {
            ((Handler) ag.g0.f588c.getValue()).post(bVar);
        } else {
            ((Handler) ag.g0.f588c.getValue()).postDelayed(bVar, jDoubleValue);
        }
    }

    public final void q(Activity activity, List<ng.e> list) {
        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
        String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.radio_stations);
        String[] strArr = xa.k.f36809a;
        ah.a.f(139904264699904L, strArr);
        h hVar = new h(string, true, (pc.a) new ah.w4(5, this, activity));
        for (ng.e eVar : list) {
            String str = eVar.f29045c;
            String strDisplayName = eVar.displayName();
            a aVar = this.f32872g;
            if (aVar == null) {
                ah.a.f(139968689209344L, strArr);
                aVar = null;
            }
            h.d(hVar, str, null, null, false, false, null, null, null, null, null, null, kotlin.jvm.internal.l.a(strDisplayName, aVar.f32880g.getText()), null, null, false, new ah.b1(8, this, eVar), 63486);
        }
        hVar.g(activity);
    }

    public final void r(Activity activity) {
        String str;
        h2 h2Var = this;
        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
        String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.radio_stations);
        ah.a.f(139835545223168L, xa.k.f36809a);
        h hVar = new h(string, (pc.a) null, 2);
        ArrayList arrayList = h2Var.f32870e;
        if (arrayList.isEmpty()) {
            str = "]";
        } else {
            str = "]";
            h.d(hVar, androidx.appcompat.widget.q.d(arrayList.size(), "? [", "]"), null, null, false, false, null, null, null, null, null, null, false, null, null, false, new lh.r(9, h2Var, activity), 65534);
        }
        for (Map.Entry entry : h2Var.f32871f.entrySet()) {
            String str2 = (String) entry.getKey();
            List list = (List) entry.getValue();
            h.d(hVar, str2 + " [" + list.size() + str, null, null, false, false, null, null, null, null, null, null, false, null, null, false, new jg.q1(h2Var, activity, list, 4), 65534);
            h2Var = this;
        }
        hVar.g(activity);
    }
}
