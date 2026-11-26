package ah;

import android.app.Activity;
import android.content.Intent;
import android.net.Uri;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.ui.LauncherButtons;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class l4 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f884a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f885b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f886c;

    public /* synthetic */ l4(int i10, Object obj, Object obj2) {
        this.f884a = i10;
        this.f885b = obj;
        this.f886c = obj2;
    }

    @Override // pc.a
    public final Object invoke() throws Throwable {
        int i10 = 0;
        switch (this.f884a) {
            case 0:
                ((d5) this.f885b).H(new r4((og.a0.a) this.f886c, i10));
                return cc.r.f5602a;
            case 1:
                LauncherButtons.t tVar = (LauncherButtons.t) this.f885b;
                kg.i3 i3Var = (kg.i3) this.f886c;
                tVar.f33662b = Boolean.FALSE;
                i3Var.b(tVar);
                i3Var.a();
                return cc.r.f5602a;
            case 2:
                ng.c cVar = (ng.c) this.f885b;
                pc.a aVar = (pc.a) this.f886c;
                r rVarP = cVar.p();
                rVarP.getClass();
                a.f(125546189029376L, xa.k.f36809a);
                rVarP.f993g = null;
                cc.r rVar = cc.r.f5602a;
                e2.f761a.getClass();
                e2.f769i.m();
                if (aVar != null) {
                    aVar.invoke();
                }
                return cc.r.f5602a;
            case 3:
                oh.b0 b0Var = (oh.b0) this.f885b;
                Activity activity = (Activity) this.f886c;
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_channel_manager_categories);
                e2.f761a.getClass();
                List listJ = i0.j(e2.f765e, 5);
                ArrayList arrayList = new ArrayList();
                for (Object obj : listJ) {
                    if (!kotlin.jvm.internal.l.a(((ng.c) obj).p().f989c, Boolean.TRUE)) {
                        arrayList.add(obj);
                    }
                }
                b0Var.p(activity, string, dc.s.r0(arrayList, new oh.e0(b0Var)));
                return cc.r.f5602a;
            case 4:
                ((oh.a3) this.f885b).invoke((String) this.f886c);
                return cc.r.f5602a;
            case 5:
                qh.a aVar2 = (qh.a) this.f885b;
                vh.g.a aVar3 = (vh.g.a) this.f886c;
                Object obj2 = vh.g.f35870a;
                boolean z10 = false;
                ag.g0.d(new vh.f(aVar3.f35872b, z10, aVar2.f31822a, aVar3.f35871a, new eg.a(aVar2, 9)));
                return cc.r.f5602a;
            case 6:
                sh.f2.b(12, (Activity) this.f885b, (pc.a) this.f886c);
                return cc.r.f5602a;
            case 7:
                HashSet hashSet = (HashSet) this.f885b;
                og.a0.a aVar4 = (og.a0.a) this.f886c;
                if (hashSet.contains(Integer.valueOf(aVar4.f29886a))) {
                    hashSet.remove(Integer.valueOf(aVar4.f29886a));
                } else {
                    hashSet.add(Integer.valueOf(aVar4.f29886a));
                }
                return cc.r.f5602a;
            case 8:
                kg.k kVar = (kg.k) this.f885b;
                ag.g0.d(new oh.r((ArrayList) this.f886c, new sh.x(kVar.f26826a), kVar, 4));
                return cc.r.f5602a;
            case 9:
                String str = (String) this.f885b;
                Activity activity2 = (Activity) this.f886c;
                Uri uri = Uri.parse("https://t.me/".concat(str));
                cc.n nVar = vh.p.f35950a;
                if (!vh.p.k()) {
                    try {
                        activity2.getPackageManager().getPackageInfo("org.telegram.messenger", 1);
                        activity2.startActivity(new Intent("android.intent.action.VIEW", uri));
                    } catch (Exception unused) {
                        boolean z11 = vh.m1.f35931a;
                        vh.m1.B(activity2, "Telegram not installed", null);
                    }
                    break;
                } else {
                    new sh.b2(null, uri.toString(), false).m(activity2);
                }
                return cc.r.f5602a;
            case 10:
                wh.a.c(new ag.a(11, (String) this.f885b, (u1) this.f886c));
                return cc.r.f5602a;
            case 11:
                xg.c.a aVar5 = (xg.c.a) this.f885b;
                xg.c cVar2 = (xg.c) this.f886c;
                String str2 = aVar5.f36873g;
                if (str2 != null) {
                    cVar2.f36865c.invoke(str2);
                }
                return cc.r.f5602a;
            default:
                return z2.p.b((z2.p) this.f885b, (kotlin.jvm.internal.w) this.f886c);
        }
    }
}
