package androidx.appcompat.widget;

import android.app.Activity;
import android.content.ClipData;
import android.content.ClipboardManager;
import android.content.Context;
import android.content.ContextWrapper;
import android.content.res.ColorStateList;
import android.graphics.PorterDuff;
import android.graphics.drawable.Drawable;
import android.os.Build;
import android.text.Editable;
import android.text.method.KeyListener;
import android.text.method.NumberKeyListener;
import android.util.AttributeSet;
import android.util.Log;
import android.view.ActionMode;
import android.view.DragEvent;
import android.view.inputmethod.EditorInfo;
import android.view.inputmethod.InputConnection;
import android.view.inputmethod.InputMethodManager;
import android.view.textclassifier.TextClassifier;
import android.widget.EditText;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes.dex */
public class AppCompatEditText extends EditText implements t0.v, w0.i {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final c f1795a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final s f1796b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final r f1797c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final w0.g f1798d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final g f1799e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public a f1800f;

    public class a {
        public a() {
        }
    }

    public AppCompatEditText(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public AppCompatEditText(Context context, AttributeSet attributeSet, int i10) {
        super(context, attributeSet, R.attr.editTextStyle);
        n0.a(context);
        l0.a(getContext(), this);
        c cVar = new c(this);
        this.f1795a = cVar;
        cVar.d(attributeSet, R.attr.editTextStyle);
        s sVar = new s(this);
        this.f1796b = sVar;
        sVar.f(attributeSet, R.attr.editTextStyle);
        sVar.b();
        r rVar = new r();
        rVar.f2116a = this;
        this.f1797c = rVar;
        this.f1798d = new w0.g();
        g gVar = new g(this);
        this.f1799e = gVar;
        gVar.b(attributeSet, R.attr.editTextStyle);
        KeyListener keyListener = getKeyListener();
        if (keyListener instanceof NumberKeyListener) {
            return;
        }
        boolean zIsFocusable = super.isFocusable();
        boolean zIsClickable = super.isClickable();
        boolean zIsLongClickable = super.isLongClickable();
        int inputType = super.getInputType();
        KeyListener keyListenerA = gVar.a(keyListener);
        if (keyListenerA == keyListener) {
            return;
        }
        super.setKeyListener(keyListenerA);
        super.setRawInputType(inputType);
        super.setFocusable(zIsFocusable);
        super.setClickable(zIsClickable);
        super.setLongClickable(zIsLongClickable);
    }

    private a getSuperCaller() {
        if (this.f1800f == null) {
            this.f1800f = new a();
        }
        return this.f1800f;
    }

    @Override // t0.v
    public final t0.d a(t0.d dVar) {
        return this.f1798d.a(this, dVar);
    }

    @Override // android.widget.TextView, android.view.View
    public final void drawableStateChanged() {
        super.drawableStateChanged();
        c cVar = this.f1795a;
        if (cVar != null) {
            cVar.a();
        }
        s sVar = this.f1796b;
        if (sVar != null) {
            sVar.b();
        }
    }

    @Override // android.widget.TextView
    public ActionMode.Callback getCustomSelectionActionModeCallback() {
        return w0.f.g(super.getCustomSelectionActionModeCallback());
    }

    public ColorStateList getSupportBackgroundTintList() {
        c cVar = this.f1795a;
        if (cVar != null) {
            return cVar.b();
        }
        return null;
    }

    public PorterDuff.Mode getSupportBackgroundTintMode() {
        c cVar = this.f1795a;
        if (cVar != null) {
            return cVar.c();
        }
        return null;
    }

    public ColorStateList getSupportCompoundDrawablesTintList() {
        return this.f1796b.d();
    }

    public PorterDuff.Mode getSupportCompoundDrawablesTintMode() {
        return this.f1796b.e();
    }

    @Override // android.widget.EditText, android.widget.TextView
    public Editable getText() {
        return Build.VERSION.SDK_INT >= 28 ? super.getText() : super.getEditableText();
    }

    @Override // android.widget.TextView
    public TextClassifier getTextClassifier() {
        r rVar;
        if (Build.VERSION.SDK_INT >= 28 || (rVar = this.f1797c) == null) {
            return super.getTextClassifier();
        }
        TextClassifier textClassifier = rVar.f2117b;
        return textClassifier == null ? r.a.a(rVar.f2116a) : textClassifier;
    }

    @Override // android.widget.TextView, android.view.View
    public InputConnection onCreateInputConnection(EditorInfo editorInfo) {
        int i10;
        String[] strArrH;
        InputConnection cVar;
        InputConnection inputConnectionOnCreateInputConnection = super.onCreateInputConnection(editorInfo);
        this.f1796b.getClass();
        s.h(editorInfo, inputConnectionOnCreateInputConnection, this);
        i.p(editorInfo, inputConnectionOnCreateInputConnection, this);
        if (inputConnectionOnCreateInputConnection != null && (i10 = Build.VERSION.SDK_INT) <= 30 && (strArrH = t0.i0.h(this)) != null) {
            v0.a.b(editorInfo, strArrH);
            androidx.core.view.insets.a aVar = new androidx.core.view.insets.a(this);
            if (i10 >= 25) {
                cVar = new v0.b(inputConnectionOnCreateInputConnection, aVar);
            } else if (v0.a.a(editorInfo).length != 0) {
                cVar = new v0.c(inputConnectionOnCreateInputConnection, aVar);
            }
            inputConnectionOnCreateInputConnection = cVar;
        }
        return this.f1799e.c(inputConnectionOnCreateInputConnection, editorInfo);
    }

    @Override // android.view.View
    public final void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        int i10 = Build.VERSION.SDK_INT;
        if (i10 < 30 || i10 >= 33) {
            return;
        }
        ((InputMethodManager) getContext().getSystemService("input_method")).isActive(this);
    }

    @Override // android.widget.TextView, android.view.View
    public final boolean onDragEvent(DragEvent dragEvent) {
        Activity activity;
        int i10 = Build.VERSION.SDK_INT;
        boolean zA = false;
        if (i10 < 31 && i10 >= 24 && dragEvent.getLocalState() == null && t0.i0.h(this) != null) {
            Context context = getContext();
            while (true) {
                if (!(context instanceof ContextWrapper)) {
                    activity = null;
                    break;
                }
                if (context instanceof Activity) {
                    activity = (Activity) context;
                    break;
                }
                context = ((ContextWrapper) context).getBaseContext();
            }
            if (activity == null) {
                Log.i("ReceiveContent", "Can't handle drop: no activity: view=" + this);
            } else if (dragEvent.getAction() != 1 && dragEvent.getAction() == 3) {
                zA = m.a(dragEvent, this, activity);
            }
        }
        if (zA) {
            return true;
        }
        return super.onDragEvent(dragEvent);
    }

    @Override // android.widget.EditText, android.widget.TextView
    public final boolean onTextContextMenuItem(int i10) {
        t0.d.c cVar;
        t0.d.b bVar;
        int i11;
        t0.d.a aVar;
        int i12 = Build.VERSION.SDK_INT;
        if (i12 >= 31 || t0.i0.h(this) == null || !(i10 == 16908322 || i10 == 16908337)) {
            return super.onTextContextMenuItem(i10);
        }
        ClipboardManager clipboardManager = (ClipboardManager) getContext().getSystemService("clipboard");
        ClipData primaryClip = clipboardManager == null ? null : clipboardManager.getPrimaryClip();
        if (primaryClip != null && primaryClip.getItemCount() > 0) {
            if (i12 >= 31) {
                aVar = new t0.d.a(primaryClip, 1);
            } else {
                cVar = new t0.d.c();
                cVar.f33878a = primaryClip;
                cVar.f33879b = 1;
            }
            if (i10 == 16908322) {
                bVar = cVar;
                bVar = aVar;
                i11 = 0;
            } else {
                bVar = cVar;
                bVar = aVar;
                i11 = 1;
            }
            bVar.b(i11);
            t0.i0.m(this, bVar.build());
        }
        return true;
    }

    @Override // android.view.View
    public void setBackgroundDrawable(Drawable drawable) {
        super.setBackgroundDrawable(drawable);
        c cVar = this.f1795a;
        if (cVar != null) {
            cVar.e();
        }
    }

    @Override // android.view.View
    public void setBackgroundResource(int i10) {
        super.setBackgroundResource(i10);
        c cVar = this.f1795a;
        if (cVar != null) {
            cVar.f(i10);
        }
    }

    @Override // android.widget.TextView
    public final void setCompoundDrawables(Drawable drawable, Drawable drawable2, Drawable drawable3, Drawable drawable4) {
        super.setCompoundDrawables(drawable, drawable2, drawable3, drawable4);
        s sVar = this.f1796b;
        if (sVar != null) {
            sVar.b();
        }
    }

    @Override // android.widget.TextView
    public final void setCompoundDrawablesRelative(Drawable drawable, Drawable drawable2, Drawable drawable3, Drawable drawable4) {
        super.setCompoundDrawablesRelative(drawable, drawable2, drawable3, drawable4);
        s sVar = this.f1796b;
        if (sVar != null) {
            sVar.b();
        }
    }

    @Override // android.widget.TextView
    public void setCustomSelectionActionModeCallback(ActionMode.Callback callback) {
        super.setCustomSelectionActionModeCallback(w0.f.h(callback, this));
    }

    public void setEmojiCompatEnabled(boolean z10) {
        this.f1799e.d(z10);
    }

    @Override // android.widget.TextView
    public void setKeyListener(KeyListener keyListener) {
        super.setKeyListener(this.f1799e.a(keyListener));
    }

    public void setSupportBackgroundTintList(ColorStateList colorStateList) {
        c cVar = this.f1795a;
        if (cVar != null) {
            cVar.h(colorStateList);
        }
    }

    public void setSupportBackgroundTintMode(PorterDuff.Mode mode) {
        c cVar = this.f1795a;
        if (cVar != null) {
            cVar.i(mode);
        }
    }

    @Override // w0.i
    public void setSupportCompoundDrawablesTintList(ColorStateList colorStateList) {
        s sVar = this.f1796b;
        sVar.l(colorStateList);
        sVar.b();
    }

    @Override // w0.i
    public void setSupportCompoundDrawablesTintMode(PorterDuff.Mode mode) {
        s sVar = this.f1796b;
        sVar.m(mode);
        sVar.b();
    }

    @Override // android.widget.TextView
    public final void setTextAppearance(Context context, int i10) {
        super.setTextAppearance(context, i10);
        s sVar = this.f1796b;
        if (sVar != null) {
            sVar.g(i10, context);
        }
    }

    @Override // android.widget.TextView
    public void setTextClassifier(TextClassifier textClassifier) {
        r rVar;
        if (Build.VERSION.SDK_INT >= 28 || (rVar = this.f1797c) == null) {
            super.setTextClassifier(textClassifier);
        } else {
            rVar.f2117b = textClassifier;
        }
    }
}
