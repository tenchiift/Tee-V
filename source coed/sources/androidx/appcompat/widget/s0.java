package androidx.appcompat.widget;

import android.os.Handler;
import com.rubensousa.dpadrecyclerview.DpadRecyclerView;
import com.unity3d.services.ads.gmascar.managers.BiddingBaseManager;
import java.util.LinkedList;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class s0 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f2136a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f2137b;

    public /* synthetic */ s0(Object obj, int i10) {
        this.f2136a = i10;
        this.f2137b = obj;
    }

    @Override // java.lang.Runnable
    public final void run() {
        Handler handler;
        int i10 = this.f2136a;
        Object obj = this.f2137b;
        switch (i10) {
            case 0:
                ((Toolbar) obj).n();
                break;
            case 1:
                ((com.applovin.impl.sdk.l) obj).M0();
                break;
            case 2:
                ((BiddingBaseManager) obj).lambda$fetchSignals$1();
                break;
            case 3:
                ((g6.w) obj).y();
                break;
            case 4:
                wf.b bVar = (wf.b) obj;
                cc.n nVar = ag.g0.f588c;
                LinkedList<wf.c> linkedList = new LinkedList<>(bVar.f36395b);
                bVar.f36398e = linkedList;
                wf.c cVarPoll = linkedList.poll();
                if (cVarPoll != null) {
                    cVarPoll.f36402a = bVar;
                    cVarPoll.c();
                }
                s0 s0Var = bVar.f36397d;
                if (s0Var != null && (handler = bVar.f36396c) != null) {
                    Integer num = 30;
                    handler.postDelayed(s0Var, (long) (num.doubleValue() * 1000));
                    break;
                }
                break;
            default:
                int i11 = DpadRecyclerView.f21113a1;
                ((DpadRecyclerView) obj).requestLayout();
                break;
        }
    }
}
