package lh;

import ag.g0;
import ah.b1;
import android.app.Activity;
import java.util.AbstractCollection;
import java.util.Collection;
import java.util.LinkedHashSet;
import java.util.List;
import jg.y0;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final class t {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Activity f27962a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final List<T> f27963b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final pc.a<cc.r> f27964c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final pc.l<T, String> f27965d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final LinkedHashSet<T> f27966e = new LinkedHashSet<>();

    public static final class a implements Runnable {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ pc.p f27968b;

        public a(pc.p pVar) {
            this.f27968b = pVar;
        }

        @Override // java.lang.Runnable
        public final void run() {
            try {
                t.this.a(this.f27968b);
            } catch (Exception e10) {
                g0.b(e10, null);
            }
        }
    }

    public t(Activity activity, List list, pc.a aVar, pc.l lVar) {
        this.f27962a = activity;
        this.f27963b = list;
        this.f27964c = aVar;
        this.f27965d = lVar;
    }

    public final void a(pc.p<? super Collection<? extends T>, ? super Collection<? extends T>, cc.r> pVar) {
        sh.h hVar = new sh.h((String) null, this.f27964c, 5);
        AbstractCollection abstractCollection = this.f27966e;
        int size = abstractCollection.size();
        List<T> list = this.f27963b;
        sh.h.h(hVar, size + " / " + list.size(), null, 2);
        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
        AbstractCollection abstractCollection2 = abstractCollection;
        sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_provider_select_apply), null, null, false, false, new gg.a(24), null, null, null, null, null, false, null, null, false, new b1(2, pVar, this), 65502);
        sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.invert_selection), null, null, false, false, new gg.a(79), null, null, null, null, null, false, null, null, false, new r(0, this, pVar), 65502);
        String str = hVar.f32804a;
        if (str != null) {
            hVar.i(str);
        }
        for (Object obj : list) {
            AbstractCollection abstractCollection3 = abstractCollection2;
            int i10 = 2;
            sh.h.d(hVar, (String) this.f27965d.invoke(obj), null, new cg.b(this, obj, hVar, i10), false, false, null, null, null, null, null, Boolean.valueOf(abstractCollection3.contains(obj)), false, null, null, false, new y0(i10, this, obj), 64506);
            abstractCollection2 = abstractCollection3;
        }
        hVar.g(this.f27962a);
    }

    /* JADX WARN: Type inference incomplete: some casts might be missing */
    public final void b(Collection<? extends T> collection, pc.p<? super Collection<? extends T>, ? super Collection<? extends T>, cc.r> pVar) {
        if (!this.f27963b.isEmpty()) {
            if (collection != 0) {
                this.f27966e.addAll(collection);
            }
            a(pVar);
        } else {
            pc.a<cc.r> aVar = this.f27964c;
            if (aVar != null) {
                aVar.invoke();
            }
        }
    }
}
