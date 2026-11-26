package sh;

import android.app.Activity;
import studio.scillarium.ottnavigator.PlayerActivity;
import studio.scillarium.ottnavigator.ui.Bread;

/* JADX INFO: loaded from: classes4.dex */
public final class o1 implements pc.p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ Activity f33063a;

    public o1(Activity activity) {
        this.f33063a = activity;
    }

    @Override // pc.p
    public final Object invoke(Object obj, Object obj2) {
        ng.h hVar = (ng.h) obj;
        ng.e eVar = (ng.e) obj2;
        PlayerActivity playerActivity = (PlayerActivity) this.f33063a;
        int i10 = PlayerActivity.O;
        playerActivity.w(true);
        ng.c cVar = eVar.f29048f;
        String str = (cVar == null && cVar == null) ? null : cVar.f29019c;
        PlayerActivity.B(playerActivity, 1, hVar, eVar, new Bread(str, eVar.f29043a), 0, 0L, false, 112);
        return cc.r.f5602a;
    }
}
