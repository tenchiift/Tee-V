package sh;

import android.app.Activity;
import android.view.View;
import android.widget.TextView;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final class o extends d {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f33055e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final String f33056f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final pc.a<cc.r> f33057g;

    public o(String str, String str2, pc.a<cc.r> aVar) {
        super(24);
        this.f33055e = str;
        this.f33056f = str2;
        this.f33057g = aVar;
    }

    @Override // sh.d
    public final boolean g() {
        return true;
    }

    @Override // sh.d
    public final int h() {
        return R.layout.w_error;
    }

    @Override // sh.d
    public final void i() {
        pc.a<cc.r> aVar = this.f33057g;
        if (aVar != null) {
            aVar.invoke();
        }
    }

    @Override // sh.d
    public final void m(Activity activity) {
        super.m(activity);
        w4 w4Var = this.f32751b;
        if (w4Var == null) {
            w4Var = null;
        }
        TextView textView = (TextView) w4Var.findViewById(R.id.err_title);
        if (textView != null) {
            String string = this.f33055e;
            if (string == null) {
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.error_occurred);
            }
            textView.setText(string);
        }
        w4 w4Var2 = this.f32751b;
        if (w4Var2 == null) {
            w4Var2 = null;
        }
        TextView textView2 = (TextView) w4Var2.findViewById(R.id.err_message);
        if (textView2 != null) {
            textView2.setText(this.f33056f);
        }
        w4 w4Var3 = this.f32751b;
        if (w4Var3 == null) {
            w4Var3 = null;
        }
        View viewFindViewById = w4Var3.findViewById(R.id.btn_close);
        if (viewFindViewById != null) {
            viewFindViewById.setOnClickListener(new oh.r2(this, 1));
            viewFindViewById.requestFocus();
        }
        w4 w4Var4 = this.f32751b;
        (w4Var4 != null ? w4Var4 : null).show();
    }
}
