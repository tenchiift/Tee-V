package sh;

import com.huawei.openalliance.ad.ppskit.constant.aw;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class h1 implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f32869a;

    public /* synthetic */ h1(int i10) {
        this.f32869a = i10;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:31:0x007a  */
    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    @Override // pc.l
    public final Object invoke(Object obj) {
        boolean z10 = false;
        switch (this.f32869a) {
            case 0:
                ((h.c) obj).a(((int) kg.g3.P3.t(true)) > 0);
                return cc.r.f5602a;
            case 1:
                if (((lh.v) ((nh.u) obj).f29189a.A.getValue()).c()) {
                    studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                    return new cc.o(1371, xc.l.t(studio.scillarium.ottnavigator.b.a.a().getString(R.string.player_menu_pip_title), aw.ky, " - ", false), studio.scillarium.ottnavigator.b.a.a().getString(R.string.player_menu_playback_parameters_title));
                }
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                return new cc.o(1371, xc.l.t(studio.scillarium.ottnavigator.b.a.a().getString(R.string.player_menu_pip_title), aw.ky, " - ", false), null);
            case 2:
                if (!kg.g3.f26685h4.l(true)) {
                    String strC = kg.f3.G.c();
                    if (strC != null) {
                        switch (strC.hashCode()) {
                            case 113668:
                                if (!strC.equals("sbs")) {
                                    z10 = true;
                                }
                                break;
                            case 109237997:
                                if (!strC.equals("sbs_h")) {
                                    z10 = true;
                                }
                                break;
                            case 109238001:
                                if (!strC.equals("sbs_l")) {
                                    z10 = true;
                                }
                                break;
                            case 109238008:
                                if (!strC.equals("sbs_s")) {
                                    z10 = true;
                                }
                                break;
                            default:
                                z10 = true;
                                break;
                        }
                    } else {
                        z10 = true;
                    }
                }
                return Boolean.valueOf(z10);
            case 3:
                q1.c cVar = q1.c.f33172l;
                return Boolean.FALSE;
            case 4:
                return ((ng.h) obj).k();
            case 5:
                return Boolean.valueOf(!((ng.e) obj).u());
            default:
                cc.j jVar = (cc.j) obj;
                return jVar.f5588a + " -> " + jVar.f5589b;
        }
    }
}
