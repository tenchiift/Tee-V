package mg;

import android.app.Activity;
import studio.scillarium.ottnavigator.PlayerActivity;
import studio.scillarium.ottnavigator.ui.Bread;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class e implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f28363a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f28364b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f28365c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Object f28366d;

    public /* synthetic */ e(Object obj, Object obj2, Object obj3, int i10) {
        this.f28363a = i10;
        this.f28365c = obj;
        this.f28364b = obj2;
        this.f28366d = obj3;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // pc.a
    public final Object invoke() {
        switch (this.f28363a) {
            case 0:
                ((h) this.f28365c).b((Activity) this.f28364b, (n) this.f28366d);
                break;
            case 1:
                oh.u.c((ng.c) this.f28365c, (Activity) this.f28364b, (pc.a) this.f28366d, 8);
                break;
            default:
                nh.u uVar = (nh.u) this.f28365c;
                cc.j jVar = (cc.j) this.f28364b;
                PlayerActivity.B(uVar.f29189a, 0, null, (ng.e) jVar.f5588a, (Bread) this.f28366d, 0, 0L, false, 112);
                break;
        }
        return cc.r.f5602a;
    }
}
