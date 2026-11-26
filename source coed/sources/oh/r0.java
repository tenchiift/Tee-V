package oh;

import android.app.Activity;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class r0 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f30581a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ ng.e f30582b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Activity f30583c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ pc.a f30584d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ pc.l f30585e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final /* synthetic */ pc.l f30586f;

    public /* synthetic */ r0(int i10, Activity activity, ng.e eVar, pc.a aVar, pc.l lVar, pc.l lVar2) {
        this.f30581a = i10;
        this.f30582b = eVar;
        this.f30583c = activity;
        this.f30584d = aVar;
        this.f30585e = lVar;
        this.f30586f = lVar2;
    }

    @Override // pc.a
    public final Object invoke() {
        boolean zL;
        switch (this.f30581a) {
            case 0:
                ng.e eVar = this.f30582b;
                if (eVar != null) {
                    Boolean bool = ah.p0.f956a;
                    if (bool != null) {
                        zL = bool.booleanValue();
                    } else {
                        zL = kg.g3.f26666e0.l(true);
                        ah.p0.f956a = Boolean.valueOf(zL);
                    }
                    if (!zL) {
                        String str = eVar.f29045c;
                        Activity activity = this.f30583c;
                        pc.a aVar = this.f30584d;
                        sh.h hVar = new sh.h(str, new hh.j(eVar, activity, aVar, this.f30585e, this.f30586f, 2), 4);
                        ah.m1 m1VarQ = eVar.q();
                        Boolean bool2 = m1VarQ.f910s;
                        Boolean bool3 = Boolean.TRUE;
                        if (kotlin.jvm.internal.l.a(bool2, bool3)) {
                            studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                            sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.ch_manage_show), null, null, false, true, null, 1743, null, null, null, null, false, null, null, false, new ah.v2(eVar, 7), 65454);
                        } else {
                            studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                            sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.channel_more_hide_desc), null, null, false, true, null, 1742, null, null, null, null, false, null, null, false, new ah.x2(activity, eVar, aVar), 65454);
                        }
                        cc.n nVar = ah.x3.f1092a;
                        if (ah.x3.b()) {
                            if (kotlin.jvm.internal.l.a(m1VarQ.j, bool3)) {
                                sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.ch_man_allow_access), null, null, false, false, null, 777, null, null, null, null, false, null, null, false, new jg.p0(4, eVar, activity), 65470);
                            } else {
                                sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.ch_man_restrict_access), null, null, false, false, null, 776, null, null, null, null, false, null, null, false, new ah.o1(1, eVar), 65470);
                            }
                        }
                        if (!kg.g3.f26661d0.r()) {
                            sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.ch_manage_child_on), null, new jg.f(eVar, 5), false, true, null, 1677, null, null, null, Boolean.valueOf(kotlin.jvm.internal.l.a(eVar.q().f899g, bool3)), false, null, null, false, new p0(1, eVar), 64426);
                        }
                        hVar.g(activity);
                    }
                }
                break;
            default:
                c1.a(this.f30583c, this.f30582b, this.f30584d, this.f30585e, this.f30586f);
                break;
        }
        return cc.r.f5602a;
    }
}
