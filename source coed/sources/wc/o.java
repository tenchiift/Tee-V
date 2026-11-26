package wc;

import java.util.Iterator;

/* JADX INFO: loaded from: classes3.dex */
@ic.e(c = "kotlin.sequences.SequencesKt___SequencesKt$runningFold$1", f = "_Sequences.kt", l = {2423, 2427}, m = "invokeSuspend")
public final class o extends ic.h implements pc.p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public Object f36258a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public Iterator f36259b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f36260c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public /* synthetic */ Object f36261d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ cc.j f36262e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final /* synthetic */ p f36263f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final /* synthetic */ pc.p<Object, Object, Object> f36264g;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public o(cc.j jVar, p pVar, pc.p pVar2, gc.d dVar) {
        super(2, dVar);
        this.f36262e = jVar;
        this.f36263f = pVar;
        this.f36264g = pVar2;
    }

    @Override // ic.a
    public final gc.d<cc.r> create(Object obj, gc.d<?> dVar) {
        o oVar = new o(this.f36262e, this.f36263f, this.f36264g, dVar);
        oVar.f36261d = obj;
        return oVar;
    }

    @Override // pc.p
    public final Object invoke(Object obj, Object obj2) {
        return ((o) create((j) obj, (gc.d) obj2)).invokeSuspend(cc.r.f5602a);
    }

    @Override // ic.a
    public final Object invokeSuspend(Object obj) {
        Iterator<Object> it;
        j jVar = (j) this.f36261d;
        int i10 = this.f36260c;
        Object obj2 = this.f36262e;
        hc.a aVar = hc.a.f23978a;
        if (i10 == 0) {
            cc.l.a(obj);
            this.f36261d = jVar;
            this.f36260c = 1;
            jVar.a(obj2, this);
            return aVar;
        }
        if (i10 == 1) {
            cc.l.a(obj);
            it = this.f36263f.iterator();
        } else {
            if (i10 != 2) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            it = this.f36259b;
            obj2 = this.f36258a;
            cc.l.a(obj);
        }
        if (!it.hasNext()) {
            return cc.r.f5602a;
        }
        Object objInvoke = this.f36264g.invoke(obj2, it.next());
        this.f36261d = jVar;
        this.f36258a = objInvoke;
        this.f36259b = it;
        this.f36260c = 2;
        jVar.a(objInvoke, this);
        return aVar;
    }
}
