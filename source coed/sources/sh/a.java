package sh;

import android.app.Activity;
import android.os.Handler;
import android.text.method.ScrollingMovementMethod;
import android.view.View;
import android.widget.TextView;
import java.lang.ref.WeakReference;
import studio.scillarium.ottnavigator.EditProviderActivity;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final class a extends d {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final og.a0.a f32671e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final boolean f32672f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final og.v f32673g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final pc.a<cc.r> f32674h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public TextView f32675i;
    public View j;

    /* JADX INFO: renamed from: sh.a$a, reason: collision with other inner class name */
    public static final class RunnableC0343a implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ WeakReference f32676a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ a f32677b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ boolean f32678c;

        public RunnableC0343a(WeakReference weakReference, a aVar, boolean z10) {
            this.f32676a = weakReference;
            this.f32677b = aVar;
            this.f32678c = z10;
        }

        @Override // java.lang.Runnable
        public final void run() {
            String string;
            WeakReference<oh.h3> weakReference;
            oh.h3 h3Var;
            try {
                View view = (View) this.f32676a.get();
                if (view != null && view.isAttachedToWindow()) {
                    if (!studio.scillarium.ottnavigator.a.f33453f && (weakReference = EditProviderActivity.f33392m) != null && (h3Var = weakReference.get()) != null) {
                        h3Var.r();
                    }
                    TextView textView = this.f32677b.f32675i;
                    TextView textView2 = textView == null ? null : textView;
                    if (textView == null) {
                        textView = null;
                    }
                    CharSequence text = textView.getText();
                    cc.n nVar = ag.g0.f588c;
                    String str = vh.j1.f35909m.get().format(Long.valueOf(vh.j1.k(System.currentTimeMillis() + ag.g0.f586a)));
                    String strF = vh.j1.f(System.currentTimeMillis() + ag.g0.f586a, vh.j1.f35898a);
                    if (this.f32678c) {
                        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                        string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_provider_select_status_success);
                    } else {
                        studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                        string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_provider_select_status_error) + "\n" + studio.scillarium.ottnavigator.b.a.a().getString(R.string.menu_error_require_live_but_no_playlist_text);
                    }
                    textView2.setText(((Object) text) + "[" + str + ", " + strF + "]  " + string + "\n");
                    View view2 = this.f32677b.j;
                    if (view2 == null) {
                        view2 = null;
                    }
                    view2.setVisibility(0);
                    View view3 = this.f32677b.j;
                    if (view3 == null) {
                        view3 = null;
                    }
                    view3.requestFocus();
                }
            } catch (Exception e10) {
                ag.g0.b(e10, null);
            }
        }
    }

    public static final class b implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ WeakReference f32679a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ a f32680b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ String f32681c;

        public b(WeakReference weakReference, a aVar, String str) {
            this.f32679a = weakReference;
            this.f32680b = aVar;
            this.f32681c = str;
        }

        @Override // java.lang.Runnable
        public final void run() {
            try {
                View view = (View) this.f32679a.get();
                if (view != null && view.isAttachedToWindow()) {
                    TextView textView = this.f32680b.f32675i;
                    TextView textView2 = textView == null ? null : textView;
                    if (textView == null) {
                        textView = null;
                    }
                    CharSequence text = textView.getText();
                    textView2.setText(((Object) text) + this.f32681c + "\n");
                }
            } catch (Exception e10) {
                ag.g0.b(e10, null);
            }
        }
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public a(og.a0.a aVar, og.v vVar, pc.a aVar2, int i10) {
        super(6);
        boolean z10 = (i10 & 2) == 0;
        if ((i10 & 4) != 0 && (vVar = aVar.f29896l) == null) {
            vVar = null;
        }
        aVar2 = (i10 & 8) != 0 ? null : aVar2;
        this.f32671e = aVar;
        this.f32672f = z10;
        this.f32673g = vVar;
        this.f32674h = aVar2;
    }

    @Override // sh.d
    public final int h() {
        return R.layout.apply_provider_widget;
    }

    @Override // sh.d
    public final void m(Activity activity) {
        super.m(activity);
        w4 w4Var = this.f32751b;
        if (w4Var == null) {
            w4Var = null;
        }
        TextView textView = (TextView) w4Var.findViewById(R.id.apply_provider_widget_title);
        if (textView != null) {
            textView.setVisibility(!this.f32672f ? 0 : 8);
            textView.setText(this.f32671e.f29889d);
        }
        w4 w4Var2 = this.f32751b;
        if (w4Var2 == null) {
            w4Var2 = null;
        }
        TextView textView2 = (TextView) w4Var2.findViewById(R.id.apply_provider_widget_status);
        textView2.setMovementMethod(new ScrollingMovementMethod());
        textView2.setFocusable(true);
        textView2.setFocusableInTouchMode(true);
        textView2.requestFocus();
        this.f32675i = textView2;
        w4 w4Var3 = this.f32751b;
        if (w4Var3 == null) {
            w4Var3 = null;
        }
        View viewFindViewById = w4Var3.findViewById(R.id.apply_provider_widget_close);
        this.j = viewFindViewById;
        if (viewFindViewById == null) {
            viewFindViewById = null;
        }
        viewFindViewById.setVisibility(8);
        View view = this.j;
        if (view == null) {
            view = null;
        }
        view.setOnClickListener(new oh.y3(this, 2));
        ah.e2.f(ah.e2.f761a, new lh.r(5, this, activity));
        w4 w4Var4 = this.f32751b;
        (w4Var4 != null ? w4Var4 : null).show();
    }

    @Override // sh.d
    public final int n() {
        return R.layout.apply_provider_widget_vert;
    }

    public final void o(boolean z10) {
        cc.n nVar = ag.g0.f588c;
        TextView textView = this.f32675i;
        if (textView == null) {
            textView = null;
        }
        Integer num = -1;
        long jLongValue = num.longValue();
        RunnableC0343a runnableC0343a = new RunnableC0343a(new WeakReference(textView), this, z10);
        if (jLongValue <= 0) {
            ((Handler) ag.g0.f588c.getValue()).post(runnableC0343a);
        } else {
            ((Handler) ag.g0.f588c.getValue()).postDelayed(runnableC0343a, jLongValue);
        }
    }

    public final void p(String str) {
        cc.n nVar = ag.g0.f588c;
        TextView textView = this.f32675i;
        if (textView == null) {
            textView = null;
        }
        Integer num = -1;
        long jLongValue = num.longValue();
        b bVar = new b(new WeakReference(textView), this, str);
        if (jLongValue <= 0) {
            ((Handler) ag.g0.f588c.getValue()).post(bVar);
        } else {
            ((Handler) ag.g0.f588c.getValue()).postDelayed(bVar, jLongValue);
        }
    }
}
