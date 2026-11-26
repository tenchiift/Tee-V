package sh;

import android.R;
import android.app.Activity;
import android.os.Handler;
import android.os.Looper;
import android.view.KeyEvent;
import android.view.Window;
import android.widget.TextView;
import java.util.List;

/* JADX INFO: loaded from: classes4.dex */
public final class b3 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f32723a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final pc.a<List<String>> f32724b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public TextView f32725c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final Handler f32726d = new Handler(Looper.getMainLooper());

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public androidx.appcompat.widget.r0 f32727e;

    public static final class a extends androidx.appcompat.app.w {

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final /* synthetic */ b3 f32728f;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public a(Activity activity, b3 b3Var) {
            super(activity, 0);
            this.f32728f = b3Var;
        }

        @Override // android.app.Dialog, android.view.KeyEvent.Callback
        public final boolean onKeyUp(int i10, KeyEvent keyEvent) {
            if (!vh.k0.f35917c.contains(Integer.valueOf(i10))) {
                return super.onKeyUp(i10, keyEvent);
            }
            b3 b3Var = this.f32728f;
            androidx.appcompat.widget.r0 r0Var = b3Var.f32727e;
            if (r0Var != null) {
                b3Var.f32726d.removeCallbacks(r0Var);
                b3Var.f32727e = null;
            }
            dismiss();
            return true;
        }
    }

    public b3(String str, pc.a aVar) {
        this.f32723a = str;
        this.f32724b = aVar;
    }

    public final void a(Activity activity) {
        Window window;
        a aVar = new a(activity, this);
        if (kg.g3.f26665d4.l(true) && (window = aVar.getWindow()) != null) {
            window.clearFlags(2);
        }
        Window window2 = aVar.getWindow();
        if (window2 != null) {
            window2.setBackgroundDrawableResource(R.color.transparent);
        }
        aVar.requestWindowFeature(1);
        aVar.setCancelable(true);
        boolean z10 = vh.m1.f35931a;
        aVar.setContentView(vh.m1.y(activity) ? studio.scillarium.ottnavigator.R.layout.text_status_widget_vert : studio.scillarium.ottnavigator.R.layout.text_status_widget);
        TextView textView = (TextView) aVar.findViewById(studio.scillarium.ottnavigator.R.id.status_title);
        String str = this.f32723a;
        if (str == null) {
            textView.setVisibility(8);
        } else {
            textView.setText(str);
        }
        this.f32725c = (TextView) aVar.findViewById(studio.scillarium.ottnavigator.R.id.strings);
        b();
        aVar.show();
        vh.e.b(new ah.m2(aVar, 18));
    }

    public final void b() {
        pc.a<List<String>> aVar = this.f32724b;
        if (aVar == null) {
            TextView textView = this.f32725c;
            if (textView == null) {
                textView = null;
            }
            textView.setText((CharSequence) null);
            return;
        }
        List list = (List) aVar.invoke();
        List list2 = list;
        if (list2 != null && !list2.isEmpty()) {
            TextView textView2 = this.f32725c;
            (textView2 == null ? null : textView2).setText(dc.s.h0(list, "\n", (textView2 != null ? textView2 : null).getText(), "\n", null, 56));
        }
        androidx.appcompat.widget.r0 r0Var = new androidx.appcompat.widget.r0(this, 3);
        this.f32726d.postDelayed(r0Var, 1000L);
        this.f32727e = r0Var;
    }
}
