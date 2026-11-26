package dd;

import ed.w;
import zc.j1;

/* JADX INFO: loaded from: classes3.dex */
public final class p extends kotlin.jvm.internal.m implements pc.p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ n<?> f21807a;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public p(n<?> nVar) {
        super(2);
        this.f21807a = nVar;
    }

    @Override // pc.p
    public final Object invoke(Object obj, Object obj2) {
        int iIntValue = ((Number) obj).intValue();
        gc.f.b bVar = (gc.f.b) obj2;
        gc.f.c<?> key = bVar.getKey();
        gc.f.b bVar2 = this.f21807a.f21800b.get(key);
        if (key != j1.a.f37523a) {
            return Integer.valueOf(bVar != bVar2 ? Integer.MIN_VALUE : iIntValue + 1);
        }
        j1 j1Var = (j1) bVar2;
        j1 parent = (j1) bVar;
        while (true) {
            if (parent != null) {
                if (parent == j1Var || !(parent instanceof w)) {
                    break;
                }
                parent = parent.getParent();
            } else {
                parent = null;
                break;
            }
        }
        if (parent == j1Var) {
            if (j1Var != null) {
                iIntValue++;
            }
            return Integer.valueOf(iIntValue);
        }
        throw new IllegalStateException(("Flow invariant is violated:\n\t\tEmission from another coroutine is detected.\n\t\tChild of " + parent + ", expected child of " + j1Var + ".\n\t\tFlowCollector is not thread-safe and concurrent emissions are prohibited.\n\t\tTo mitigate this restriction please use 'channelFlow' builder instead of 'flow'").toString());
    }
}
