package androidx.appcompat.widget;

import com.unity3d.ads.InitializationListener;
import sh.b3;
import studio.scillarium.ottnavigator.ui.views.ScrollingTextView;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class r0 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f2118a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f2119b;

    public /* synthetic */ r0(Object obj, int i10) {
        this.f2118a = i10;
        this.f2119b = obj;
    }

    @Override // java.lang.Runnable
    public final void run() {
        int i10 = this.f2118a;
        Object obj = this.f2119b;
        switch (i10) {
            case 0:
                Toolbar.f fVar = ((Toolbar) obj).M;
                androidx.appcompat.view.menu.j jVar = fVar == null ? null : fVar.f1967b;
                if (jVar != null) {
                    jVar.collapseActionView();
                }
                break;
            case 1:
                ((InitializationListener) obj).onInitializationComplete(null);
                break;
            case 2:
                ScrollingTextView scrollingTextView = (ScrollingTextView) obj;
                int i11 = ScrollingTextView.j;
                if (scrollingTextView.isAttachedToWindow()) {
                    scrollingTextView.f33805h = false;
                    scrollingTextView.a();
                }
                break;
            default:
                ((b3) obj).b();
                break;
        }
    }
}
