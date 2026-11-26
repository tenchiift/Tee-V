package wf;

import ag.g0;
import android.os.Handler;
import android.view.View;
import android.view.ViewGroup;
import androidx.appcompat.widget.s0;
import cc.n;
import com.applovin.impl.yb;
import java.lang.ref.WeakReference;
import java.util.LinkedList;

/* JADX INFO: loaded from: classes.dex */
public final class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final WeakReference<ViewGroup> f36394a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final LinkedList<c> f36395b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public Handler f36396c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public s0 f36397d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public LinkedList<c> f36398e = new LinkedList<>();

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public boolean f36399f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public yb f36400g;

    public static final class a implements Runnable {
        public a() {
        }

        @Override // java.lang.Runnable
        public final void run() {
            try {
                b bVar = b.this;
                c cVarPoll = bVar.f36398e.poll();
                if (cVarPoll == null) {
                    return;
                }
                cVarPoll.f36402a = bVar;
                cVarPoll.c();
            } catch (Exception e10) {
                g0.b(e10, null);
            }
        }
    }

    public b(WeakReference<ViewGroup> weakReference, LinkedList<c> linkedList) {
        this.f36394a = weakReference;
        this.f36395b = linkedList;
    }

    public final boolean a() {
        return (this.f36397d == null || this.f36396c == null || this.f36394a.get() == null) ? false : true;
    }

    public final void b() {
        if (a()) {
            n nVar = g0.f588c;
            WeakReference<ViewGroup> weakReference = this.f36394a;
            ViewGroup viewGroup = weakReference.get();
            int i10 = 1;
            if (viewGroup != null) {
                int i11 = 0;
                while (true) {
                    if (!(i11 < viewGroup.getChildCount())) {
                        break;
                    }
                    int i12 = i11 + 1;
                    View childAt = viewGroup.getChildAt(i11);
                    if (childAt == null) {
                        throw new IndexOutOfBoundsException();
                    }
                    childAt.setVisibility(8);
                    i11 = i12;
                }
            }
            if (this.f36399f) {
                return;
            }
            this.f36399f = true;
            ViewGroup viewGroup2 = weakReference.get();
            if (viewGroup2 == null) {
                return;
            }
            View view = new View(viewGroup2.getContext());
            view.setLayoutParams(new ViewGroup.LayoutParams(-1, -1));
            view.setClickable(true);
            view.setElevation(100.0f);
            view.setTag("click_blocker");
            viewGroup2.addView(view);
            yb ybVar = new yb(viewGroup2, view, this, i10);
            this.f36400g = ybVar;
            Handler handler = this.f36396c;
            if (handler != null) {
                handler.postDelayed(ybVar, 500L);
            }
        }
    }

    public final void c() {
        if (a()) {
            n nVar = g0.f588c;
            Integer num = -1;
            long jLongValue = num.longValue();
            a aVar = new a();
            if (jLongValue <= 0) {
                ((Handler) g0.f588c.getValue()).post(aVar);
            } else {
                ((Handler) g0.f588c.getValue()).postDelayed(aVar, jLongValue);
            }
        }
    }
}
