package oh;

import android.view.View;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class q1 implements View.OnClickListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f30569a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f30570b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f30571c;

    public /* synthetic */ q1(int i10, Object obj, Object obj2) {
        this.f30569a = i10;
        this.f30570b = obj;
        this.f30571c = obj2;
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        switch (this.f30569a) {
            case 0:
                p1 p1Var = (p1) this.f30570b;
                p1.c cVar = (p1.c) this.f30571c;
                List<jh.j> list = p1Var.f30487b0;
                ArrayList arrayList = new ArrayList(dc.m.O(list));
                for (jh.j jVar : list) {
                    arrayList.add(new cc.j(jVar.f25967c.f22868a, jVar));
                }
                new sh.v(arrayList, null, new cg.a(1, p1Var, cVar), 14).b(p1Var.K());
                break;
            default:
                sh.p3 p3Var = (sh.p3) this.f30570b;
                cc.j<Long, String> jVar2 = (cc.j) this.f30571c;
                if (!p3Var.f33101q.j) {
                    p3Var.j(jVar2);
                }
                break;
        }
    }
}
