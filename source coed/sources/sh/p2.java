package sh;

import ah.d5;
import android.app.Activity;
import android.app.Dialog;
import android.view.View;
import java.io.IOException;
import studio.scillarium.ottnavigator.MainActivity;
import studio.scillarium.ottnavigator.PlayerActivity;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.VodPlayActivity;
import studio.scillarium.ottnavigator.ui.Bread;
import studio.scillarium.ottnavigator.ui.views.IconWithText;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class p2 implements View.OnClickListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f33082a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f33083b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f33084c;

    public /* synthetic */ p2(int i10, Object obj, Object obj2) {
        this.f33082a = i10;
        this.f33083b = obj;
        this.f33084c = obj2;
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) throws IOException {
        String string;
        long j;
        String str = null;
        switch (this.f33082a) {
            case 0:
                r2 r2Var = (r2) this.f33083b;
                Dialog dialog = r2Var.f33221g;
                Object obj = this.f33084c;
                Activity activity = r2Var.f33215a;
                pc.a<cc.r> aVar = r2Var.f33219e;
                if (!r2Var.f33216b) {
                    dialog.dismiss();
                }
                pc.l<Object, Boolean> lVar = r2Var.f33220f;
                if (lVar == null || !((Boolean) lVar.invoke(obj)).booleanValue()) {
                    int i10 = 2;
                    if (obj instanceof ng.e) {
                        if (aVar != null) {
                            aVar.invoke();
                        }
                        og.b0.a("search_lead_to_play", "type", "live");
                        Activity activity2 = r2Var.f33215a;
                        PlayerActivity playerActivity = activity2 instanceof PlayerActivity ? (PlayerActivity) activity2 : null;
                        if (playerActivity != null) {
                            int i11 = PlayerActivity.O;
                            playerActivity.w(true);
                            ng.e eVar = (ng.e) obj;
                            ng.c cVar = eVar.f29048f;
                            if (cVar != null || cVar != null) {
                                str = cVar.f29019c;
                            }
                            PlayerActivity.B(playerActivity, 0, null, eVar, new Bread(str, eVar.f29043a), 0, 0L, false, 112);
                        } else {
                            ng.e eVar2 = (ng.e) obj;
                            ng.c cVar2 = eVar2.f29048f;
                            if (cVar2 != null || cVar2 != null) {
                                str = cVar2.f29019c;
                            }
                            nh.u.a.a(activity2, 0, eVar2, null, new Bread(str, eVar2.f29043a), 0L, null, false, false, 0, 992);
                        }
                        break;
                    } else if (obj instanceof ng.h) {
                        ng.h hVar = (ng.h) obj;
                        long jU = hVar.u();
                        cc.n nVar = ag.g0.f588c;
                        if (jU > System.currentTimeMillis() + ag.g0.f586a) {
                            new r(hVar, activity).a();
                            break;
                        } else {
                            if (aVar != null) {
                                aVar.invoke();
                            }
                            og.b0.a("search_lead_to_play", "type", "archive");
                            ah.e2.f761a.getClass();
                            ng.e eVarH = ah.i0.h(ah.e2.f765e, hVar.f29064a);
                            if (eVarH != null) {
                                Activity activity3 = r2Var.f33215a;
                                PlayerActivity playerActivity2 = activity3 instanceof PlayerActivity ? (PlayerActivity) activity3 : null;
                                if (playerActivity2 != null) {
                                    int i12 = PlayerActivity.O;
                                    playerActivity2.w(true);
                                    ng.c cVar3 = eVarH.f29048f;
                                    if (cVar3 != null || cVar3 != null) {
                                        str = cVar3.f29019c;
                                    }
                                    PlayerActivity.B(playerActivity2, 1, hVar, eVarH, new Bread(str, eVarH.f29043a), 0, 0L, false, 112);
                                } else {
                                    ng.c cVar4 = eVarH.f29048f;
                                    if (cVar4 != null || cVar4 != null) {
                                        str = cVar4.f29019c;
                                    }
                                    nh.u.a.a(activity3, 1, eVarH, hVar, new Bread(str, eVarH.f29043a), 0L, null, false, false, 0, 992);
                                }
                                break;
                            }
                        }
                    } else {
                        if (obj instanceof jh.j) {
                            if (aVar != null) {
                                aVar.invoke();
                            }
                            og.b0.a("search_lead_to_play", "type", "vod");
                            if (!(activity instanceof VodPlayActivity)) {
                                jh.j jVar = (jh.j) obj;
                                if (jVar.f25966b != ng.j.f29082g) {
                                    dialog.dismiss();
                                    ch.j jVar2 = new ch.j(obj, 6);
                                    if (!(activity instanceof MainActivity)) {
                                        cc.j<Long, ? extends pc.p<? super Activity, ? super studio.scillarium.ottnavigator.c, cc.r>> jVar3 = studio.scillarium.ottnavigator.c.o0;
                                        cc.n nVar2 = ag.g0.f588c;
                                        studio.scillarium.ottnavigator.c.o0 = new cc.j(Long.valueOf(System.currentTimeMillis() + ag.g0.f586a), new ch.k(jVar2, i10));
                                        activity.finish();
                                    } else {
                                        jVar2.invoke(((MainActivity) activity).p());
                                    }
                                } else {
                                    ah.e2.f761a.getClass();
                                    d5.A(ah.e2.f768h, activity, jVar, 28);
                                }
                            } else {
                                studio.scillarium.ottnavigator.f fVar = ((VodPlayActivity) activity).f33447m;
                                if (fVar != null) {
                                    fVar.k((jh.j) obj, false, true);
                                }
                            }
                        }
                        break;
                    }
                } else {
                    if (aVar != null) {
                        aVar.invoke();
                    }
                    break;
                }
                break;
            default:
                i4 i4Var = (i4) this.f33083b;
                IconWithText iconWithText = (IconWithText) this.f33084c;
                String[] strArr = xa.k.f36809a;
                ah.e2.f761a.getClass();
                d5 d5Var = ah.e2.f768h;
                jh.j jVar4 = i4Var.f32905e;
                if (d5Var.f746g.contains(jVar4.f25967c.f22868a)) {
                    d5Var.G(jVar4);
                } else {
                    d5Var.e(jVar4);
                }
                boolean zContains = d5Var.f746g.contains(jVar4.f25967c.f22868a);
                iconWithText.m471setIconQDZElBA(zContains ? 99 : 100);
                if (!vh.m1.p(null)) {
                    if (zContains) {
                        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                        string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.player_menu_favorite_off_details);
                        j = 142283676581888L;
                    } else {
                        studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                        string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.player_menu_favorite_on_details);
                        j = 142352396058624L;
                    }
                    ah.a.f(j, strArr);
                    iconWithText.a(string, true);
                }
                break;
        }
    }
}
