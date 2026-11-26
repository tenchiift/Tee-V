package com.google.android.material.datepicker;

import ah.m3;
import android.text.method.PasswordTransformationMethod;
import android.view.View;
import android.widget.EditText;
import java.io.IOException;
import org.json.JSONException;
import sh.h2;
import sh.r2;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class o implements View.OnClickListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f11712a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f11713b;

    public /* synthetic */ o(Object obj, int i10) {
        this.f11712a = i10;
        this.f11713b = obj;
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) throws JSONException, IOException {
        switch (this.f11712a) {
            case 0:
                s sVar = (s) this.f11713b;
                for (t tVar : sVar.f11723l0) {
                    sVar.R().E();
                    tVar.a();
                }
                sVar.P(false, false);
                break;
            case 1:
                com.google.android.material.textfield.w wVar = (com.google.android.material.textfield.w) this.f11713b;
                EditText editText = wVar.f12268f;
                if (editText != null) {
                    int selectionEnd = editText.getSelectionEnd();
                    EditText editText2 = wVar.f12268f;
                    if (editText2 == null || !(editText2.getTransformationMethod() instanceof PasswordTransformationMethod)) {
                        wVar.f12268f.setTransformationMethod(PasswordTransformationMethod.getInstance());
                    } else {
                        wVar.f12268f.setTransformationMethod(null);
                    }
                    if (selectionEnd >= 0) {
                        wVar.f12268f.setSelection(selectionEnd);
                    }
                    wVar.p();
                    break;
                }
                break;
            case 2:
                ((m3) this.f11713b).invoke(view);
                break;
            case 3:
                sh.b0 b0Var = (sh.b0) this.f11713b;
                b0Var.f32703b += b0Var.f32705d;
                b0Var.d();
                break;
            case 4:
                ((h2) this.f11713b).d();
                break;
            default:
                ((r2) this.f11713b).c("archive", false);
                break;
        }
    }
}
