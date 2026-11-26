package sh;

import android.view.View;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class r3 implements View.OnLongClickListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f33266a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f33267b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f33268c;

    public /* synthetic */ r3(int i10, Object obj, Object obj2) {
        this.f33266a = i10;
        this.f33267b = obj;
        this.f33268c = obj2;
    }

    @Override // android.view.View.OnLongClickListener
    public final boolean onLongClick(View view) {
        int i10 = this.f33266a;
        Object obj = this.f33268c;
        Object obj2 = this.f33267b;
        switch (i10) {
            case 0:
                p3 p3Var = (p3) obj2;
                ng.e eVar = (ng.e) obj;
                cc.n nVar = ag.g0.f588c;
                Integer num = 1;
                if (p3Var.f33100p + ((long) (num.doubleValue() * 1000)) < System.currentTimeMillis() + ag.g0.f586a) {
                    return p3Var.i(eVar);
                }
                return true;
            default:
                ((th.c) obj2).e((ng.i) obj);
                return true;
        }
    }
}
