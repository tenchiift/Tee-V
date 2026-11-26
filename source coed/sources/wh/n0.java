package wh;

import android.app.Activity;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class n0 implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f36512a;

    public /* synthetic */ n0(int i10) {
        this.f36512a = i10;
    }

    @Override // pc.l
    public final Object invoke(Object obj) {
        switch (this.f36512a) {
            case 0:
                new e((Activity) obj, null);
                return cc.r.f5602a;
            default:
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                return a9.b.c(studio.scillarium.ottnavigator.b.a.a().getString(R.string.sleep_timer), ". ", studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_player_auto_stop_live));
        }
    }
}
