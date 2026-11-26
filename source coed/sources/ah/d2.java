package ah;

import java.util.LinkedList;
import java.util.List;
import java.util.concurrent.atomic.AtomicBoolean;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class d2 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f733a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f734b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ List f735c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Object f736d;

    public /* synthetic */ d2(Object obj, List list, Object obj2, int i10) {
        this.f733a = i10;
        this.f734b = obj;
        this.f735c = list;
        this.f736d = obj2;
    }

    @Override // java.lang.Runnable
    public final void run() {
        Object objPoll;
        switch (this.f733a) {
            case 0:
                AtomicBoolean atomicBoolean = (AtomicBoolean) this.f734b;
                LinkedList linkedList = (LinkedList) this.f735c;
                pc.l lVar = (pc.l) this.f736d;
                while (atomicBoolean.get() && (objPoll = linkedList.poll()) != null) {
                    try {
                        if (((Number) lVar.invoke(objPoll)).intValue() == 2) {
                            atomicBoolean.set(false);
                        }
                    } catch (InterruptedException unused) {
                    } catch (Exception e10) {
                        ag.g0.b(e10, null);
                    }
                }
                break;
            default:
                ((com.applovin.impl.g1) this.f734b).a(this.f735c, (s.i) this.f736d);
                break;
        }
    }
}
