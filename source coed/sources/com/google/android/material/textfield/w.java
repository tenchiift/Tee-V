package com.google.android.material.textfield;

import android.text.method.PasswordTransformationMethod;
import android.view.View;
import android.widget.EditText;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes.dex */
public final class w extends q {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f12267e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public EditText f12268f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final com.google.android.material.datepicker.o f12269g;

    public w(EndCompoundLayout endCompoundLayout, int i10) {
        super(endCompoundLayout);
        this.f12267e = R.drawable.design_password_eye;
        this.f12269g = new com.google.android.material.datepicker.o(this, 1);
        if (i10 != 0) {
            this.f12267e = i10;
        }
    }

    @Override // com.google.android.material.textfield.q
    public final void b() {
        p();
    }

    @Override // com.google.android.material.textfield.q
    public final int c() {
        return R.string.password_toggle_content_description;
    }

    @Override // com.google.android.material.textfield.q
    public final int d() {
        return this.f12267e;
    }

    @Override // com.google.android.material.textfield.q
    public final View.OnClickListener f() {
        return this.f12269g;
    }

    @Override // com.google.android.material.textfield.q
    public final boolean j() {
        return true;
    }

    @Override // com.google.android.material.textfield.q
    public final boolean k() {
        EditText editText = this.f12268f;
        return !(editText != null && (editText.getTransformationMethod() instanceof PasswordTransformationMethod));
    }

    @Override // com.google.android.material.textfield.q
    public final void l(EditText editText) {
        this.f12268f = editText;
        p();
    }

    @Override // com.google.android.material.textfield.q
    public final void q() {
        EditText editText = this.f12268f;
        if (editText != null) {
            if (editText.getInputType() == 16 || editText.getInputType() == 128 || editText.getInputType() == 144 || editText.getInputType() == 224) {
                this.f12268f.setTransformationMethod(PasswordTransformationMethod.getInstance());
            }
        }
    }

    @Override // com.google.android.material.textfield.q
    public final void r() {
        EditText editText = this.f12268f;
        if (editText != null) {
            editText.setTransformationMethod(PasswordTransformationMethod.getInstance());
        }
    }
}
