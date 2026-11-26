package ah;

import android.text.TextUtils;
import java.io.IOException;
import java.io.Reader;
import studio.scillarium.ottnavigator.AppStd;
import studio.scillarium.ottnavigator.PlayerActivity;
import studio.scillarium.ottnavigator.ui.views.PlayerLayerOverlayView;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class r4 implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f1006a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f1007b;

    public /* synthetic */ r4(Object obj, int i10) {
        this.f1006a = i10;
        this.f1007b = obj;
    }

    @Override // pc.l
    public final Object invoke(Object obj) throws IOException {
        int i10 = this.f1006a;
        String[] strArr = xa.k.f36809a;
        boolean z10 = true;
        boolean z11 = false;
        Object obj2 = this.f1007b;
        switch (i10) {
            case 0:
                return Boolean.valueOf(((jh.j) obj).f25969e == ((og.a0.a) obj2).f29886a);
            case 1:
                String str = (String) obj;
                int i11 = AppStd.j;
                String[] strArr2 = xa.a.f36799a;
                a.f(7135107630944096444L, strArr2);
                return Boolean.valueOf(kotlin.jvm.internal.l.a(xc.n.i0(xc.n.d0(str, a.f(7135107613764227260L, strArr2)), a.f(7135107596584358076L, strArr2)), (String) obj2) && TextUtils.isDigitsOnly(xc.n.i0(xc.n.g0(str, a.f(7135107587994423484L, strArr2)), a.f(7135107579404488892L, strArr2))));
            case 2:
                studio.scillarium.ottnavigator.c.b0((studio.scillarium.ottnavigator.c) obj2, 2);
                return cc.r.f5602a;
            case 3:
                ((ch.j) obj2).invoke((Reader) obj);
                return cc.r.f5602a;
            case 4:
                jh.e0 e0Var = (jh.e0) obj;
                fg.c cVar = ((jh.j) obj2).f25967c;
                e0Var.getClass();
                if (kotlin.jvm.internal.l.a(cVar.f22868a, e0Var.f25909c) && cVar.j == e0Var.f25910d && cVar.f22877k == e0Var.f25911e && cVar.f22879m == e0Var.f25912f && kotlin.jvm.internal.l.a(cVar.f22878l, e0Var.f25913g)) {
                    z11 = true;
                }
                return Boolean.valueOf(!z11);
            case 5:
                qh.a aVar = (qh.a) obj2;
                String str2 = (String) obj;
                a.f(132959302582272L, strArr);
                if (xc.k.o(str2) != null) {
                    ag.g0.d(new z0(7, str2, aVar));
                    return cc.r.f5602a;
                }
                aVar.a(null);
                return cc.r.f5602a;
            case 6:
                String str3 = (String) obj;
                nh.u uVar = ((PlayerLayerOverlayView) obj2).j;
                if (uVar == null) {
                    uVar = null;
                }
                PlayerActivity playerActivity = uVar.f29189a;
                int i12 = rh.k.f32219a;
                kg.e3 e3VarE = rh.k.e(str3);
                if (e3VarE == null) {
                    z10 = false;
                } else {
                    nh.l lVar = playerActivity.H;
                    if (!(lVar != null ? lVar : null).e(e3VarE, Integer.valueOf(PlayerActivity.t(str3)))) {
                        playerActivity.w(true);
                    }
                }
                return Boolean.valueOf(z10);
            case 7:
                sh.b0 b0Var = (sh.b0) obj2;
                b0Var.f32705d = kg.f3.f26617i0.d();
                b0Var.a();
                return cc.r.f5602a;
            default:
                kotlin.jvm.internal.y yVar = (kotlin.jvm.internal.y) obj2;
                String str4 = (String) obj;
                a.f(67765993996288L, strArr);
                if (yVar.f27029a <= 0 || xc.n.y(str4, a.f(67774583930880L, strArr), false)) {
                    z10 = false;
                } else {
                    yVar.f27029a--;
                }
                return Boolean.valueOf(z10);
        }
    }
}
