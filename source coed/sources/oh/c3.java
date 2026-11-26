package oh;

import android.app.Activity;
import android.view.KeyEvent;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class c3 implements pc.q {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ kotlin.jvm.internal.w f30200a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ h3 f30201b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Activity f30202c;

    public /* synthetic */ c3(kotlin.jvm.internal.w wVar, h3 h3Var, Activity activity) {
        this.f30200a = wVar;
        this.f30201b = h3Var;
        this.f30202c = activity;
    }

    @Override // pc.q
    public final Object invoke(Object obj, Object obj2, Object obj3) {
        return Boolean.valueOf(h3.q(this.f30200a, this.f30201b, this.f30202c, ((Integer) obj2).intValue(), (KeyEvent) obj3));
    }
}
