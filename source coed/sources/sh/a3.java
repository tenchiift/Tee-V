package sh;

import android.annotation.SuppressLint;
import android.app.Activity;
import android.content.ClipData;
import android.content.ClipboardManager;
import android.content.Context;
import android.net.Uri;
import android.text.Editable;
import android.text.TextWatcher;
import android.view.KeyEvent;
import android.view.View;
import android.view.Window;
import android.view.inputmethod.InputMethodManager;
import android.widget.EditText;
import android.widget.TextView;
import java.util.List;
import org.iq80.snappy.SnappyFramed;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final class a3 extends d {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f32687e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final boolean f32688f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final pc.l<String, cc.r> f32689g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public String f32690h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public String f32691i;
    public String j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public List<String> f32692k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public EditText f32693l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public View f32694m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final boolean f32695n;

    public static final class a implements TextWatcher {
        public a() {
        }

        @Override // android.text.TextWatcher
        public final void afterTextChanged(Editable editable) {
        }

        @Override // android.text.TextWatcher
        public final void beforeTextChanged(CharSequence charSequence, int i10, int i11, int i12) {
        }

        @Override // android.text.TextWatcher
        public final void onTextChanged(CharSequence charSequence, int i10, int i11, int i12) {
            String strE = ag.h0.E(String.valueOf(charSequence));
            if (strE != null) {
                if (xc.n.J(strE)) {
                    strE = null;
                }
                if (strE != null) {
                    a3.this.f32689g.invoke(strE);
                }
            }
        }
    }

    public static final class b implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ View f32697a;

        public b(View view) {
            this.f32697a = view;
        }

        @Override // java.lang.Runnable
        public final void run() {
            try {
                this.f32697a.setVisibility(0);
            } catch (Exception e10) {
                ag.g0.b(e10, null);
            }
        }
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public a3(String str, boolean z10, hh.p pVar, int i10) {
        super(17);
        boolean z11 = false;
        z10 = (i10 & 2) != 0 ? false : z10;
        pVar = (i10 & 4) != 0 ? null : pVar;
        boolean z12 = (i10 & 8) != 0;
        this.f32687e = str;
        this.f32688f = z10;
        this.f32689g = pVar;
        this.f32691i = "";
        this.f32692k = dc.u.f21755a;
        if (z12 && kg.g3.f26707l3.l(true)) {
            z11 = true;
        }
        this.f32695n = z11;
    }

    public static void p(a3 a3Var, CharSequence charSequence, int i10) {
        if ((i10 & 1) != 0) {
            charSequence = null;
        }
        String str = (i10 & 2) == 0 ? "2:30" : null;
        if (charSequence != null) {
            a3Var.f32690h = charSequence.toString();
            a3Var.f32691i = charSequence.toString();
        }
        a3Var.j = str;
    }

    @Override // sh.d
    public final boolean g() {
        return false;
    }

    @Override // sh.d
    public final int h() {
        return R.layout.dlg_text_input;
    }

    @Override // sh.d
    public final void j(int i10, KeyEvent keyEvent) {
        if (keyEvent.getAction() == 0) {
            if (i10 == 85) {
                View view = this.f32694m;
                (view != null ? view : null).requestFocus();
                return;
            }
            if (i10 != 89) {
                if (i10 != 90) {
                    return;
                }
                EditText editText = this.f32693l;
                (editText != null ? editText : null).getText().append(' ');
                return;
            }
            EditText editText2 = this.f32693l;
            if (editText2 == null) {
                editText2 = null;
            }
            int length = editText2.getText().length();
            if (length > 0) {
                EditText editText3 = this.f32693l;
                (editText3 != null ? editText3 : null).getText().delete(length - 1, length);
            }
        }
    }

    @Override // sh.d
    public final int n() {
        return R.layout.dlg_text_input_vertical;
    }

    public final void o(Context context) {
        InputMethodManager inputMethodManager = (InputMethodManager) context.getSystemService("input_method");
        EditText editText = this.f32693l;
        if (editText == null) {
            editText = null;
        }
        inputMethodManager.hideSoftInputFromWindow(editText.getWindowToken(), 0);
    }

    /* JADX WARN: Code duplicated, block: B:73:0x0136  */
    /* JADX WARN: Type inference failed for: r13v17, types: [T, java.lang.String] */
    /* JADX WARN: Type inference failed for: r13v20, types: [T, java.lang.String] */
    @SuppressLint({"SetTextI18n"})
    public final void q(final Activity activity, final pc.a<cc.r> aVar, final pc.l<? super String, cc.r> lVar) {
        ClipData primaryClip;
        CharSequence text;
        String string;
        String string2;
        m(activity);
        boolean z10 = vh.m1.f35931a;
        if (!vh.m1.y(activity)) {
            w4 w4Var = this.f32751b;
            if (w4Var == null) {
                w4Var = null;
            }
            Window window = w4Var.getWindow();
            if (window != null) {
                window.setSoftInputMode(32);
            }
        }
        w4 w4Var2 = this.f32751b;
        if (w4Var2 == null) {
            w4Var2 = null;
        }
        ((TextView) w4Var2.findViewById(R.id.title)).setText(this.f32687e);
        w4 w4Var3 = this.f32751b;
        if (w4Var3 == null) {
            w4Var3 = null;
        }
        TextView textView = (TextView) w4Var3.findViewById(R.id.sample);
        String str = this.j;
        if (str == null || xc.n.J(str)) {
            textView.setVisibility(8);
        } else {
            textView.setText(activity.getString(R.string.example) + "\n" + this.j);
            textView.setVisibility(0);
        }
        w4 w4Var4 = this.f32751b;
        if (w4Var4 == null) {
            w4Var4 = null;
        }
        EditText editText = (EditText) w4Var4.findViewById(R.id.entry);
        this.f32693l = editText;
        editText.setOnEditorActionListener(new TextView.OnEditorActionListener() { // from class: sh.x2
            @Override // android.widget.TextView.OnEditorActionListener
            public final boolean onEditorAction(TextView textView2, int i10, KeyEvent keyEvent) {
                if ((i10 & SnappyFramed.STREAM_IDENTIFIER_FLAG) == 0) {
                    return false;
                }
                a3 a3Var = this.f33354a;
                a3Var.o(activity);
                View view = a3Var.f32694m;
                if (view == null) {
                    view = null;
                }
                view.requestFocus();
                return true;
            }
        });
        if (this.f32689g != null) {
            EditText editText2 = this.f32693l;
            if (editText2 == null) {
                editText2 = null;
            }
            editText2.addTextChangedListener(new a());
        }
        EditText editText3 = this.f32693l;
        if (editText3 == null) {
            editText3 = null;
        }
        editText3.setText(this.f32691i);
        int i10 = 2;
        boolean z11 = this.f32688f;
        if (z11) {
            EditText editText4 = this.f32693l;
            if (editText4 == null) {
                editText4 = null;
            }
            editText4.setInputType(2);
        }
        EditText editText5 = this.f32693l;
        if (editText5 == null) {
            editText5 = null;
        }
        editText5.selectAll();
        w4 w4Var5 = this.f32751b;
        if (w4Var5 == null) {
            w4Var5 = null;
        }
        View viewFindViewById = w4Var5.findViewById(R.id.btn_apply);
        this.f32694m = viewFindViewById;
        int i11 = 1;
        vh.m1.a(viewFindViewById);
        View view = this.f32694m;
        if (view == null) {
            view = null;
        }
        view.setOnClickListener(new oh.q3(i10, this, lVar));
        w4 w4Var6 = this.f32751b;
        if (w4Var6 == null) {
            w4Var6 = null;
        }
        View viewFindViewById2 = w4Var6.findViewById(R.id.btn_cancel);
        vh.m1.a(viewFindViewById2);
        viewFindViewById2.setOnClickListener(new View.OnClickListener() { // from class: sh.y2
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                pc.a aVar2 = aVar;
                a3 a3Var = this;
                if (aVar2 != null) {
                    aVar2.invoke();
                } else {
                    String str2 = a3Var.f32690h;
                    if (str2 != null) {
                        lVar.invoke(str2);
                    }
                }
                a3Var.d();
            }
        });
        final kotlin.jvm.internal.a0 a0Var = new kotlin.jvm.internal.a0();
        try {
            ClipboardManager clipboardManager = (ClipboardManager) activity.getSystemService("clipboard");
            if (clipboardManager != null && clipboardManager.hasPrimaryClip() && (primaryClip = clipboardManager.getPrimaryClip()) != null) {
                ClipData.Item itemAt = primaryClip.getItemAt(0);
                if (primaryClip.getDescription().hasMimeType("text/uri-list")) {
                    Uri uri = itemAt.getUri();
                    if (uri != null) {
                        string = uri.toString();
                    } else {
                        string = null;
                    }
                } else if (!primaryClip.getDescription().hasMimeType(com.huawei.openalliance.ad.ppskit.net.http.c.f17101l) || (text = itemAt.getText()) == null) {
                    string = null;
                } else {
                    string = text.toString();
                }
                if (string == null) {
                    string = itemAt.coerceToText(activity).toString();
                }
                ?? E = ag.h0.E(string);
                a0Var.f27018a = E;
                if (z11) {
                    if (E != 0) {
                        StringBuilder sb2 = new StringBuilder();
                        int length = E.length();
                        for (int i12 = 0; i12 < length; i12++) {
                            char cCharAt = E.charAt(i12);
                            if ('0' <= cCharAt && cCharAt < ':') {
                                sb2.append(cCharAt);
                            }
                        }
                        string2 = sb2.toString();
                    } else {
                        string2 = null;
                    }
                    a0Var.f27018a = ag.h0.E(string2);
                }
            }
        } catch (Exception e10) {
            ag.g0.b(e10, null);
        }
        w4 w4Var7 = this.f32751b;
        if (w4Var7 == null) {
            w4Var7 = null;
        }
        View viewFindViewById3 = w4Var7.findViewById(R.id.btn_recent);
        boolean z12 = vh.m1.f35931a;
        vh.m1.a(viewFindViewById3);
        viewFindViewById3.setVisibility(8);
        viewFindViewById3.setOnClickListener(new jg.v1(i10, activity, this));
        w4 w4Var8 = this.f32751b;
        if (w4Var8 == null) {
            w4Var8 = null;
        }
        View viewFindViewById4 = w4Var8.findViewById(R.id.btn_paste);
        if (a0Var.f27018a != 0) {
            vh.m1.a(viewFindViewById4);
            viewFindViewById4.setOnClickListener(new View.OnClickListener() { // from class: sh.z2
                @Override // android.view.View.OnClickListener
                public final void onClick(View view2) {
                    a3 a3Var = this.f33382a;
                    EditText editText6 = a3Var.f32693l;
                    if (editText6 == null) {
                        editText6 = null;
                    }
                    editText6.setText((CharSequence) a0Var.f27018a);
                    a3Var.o(activity);
                    View view3 = a3Var.f32694m;
                    (view3 != null ? view3 : null).requestFocus();
                }
            });
        } else {
            viewFindViewById4.setVisibility(8);
        }
        w4 w4Var9 = this.f32751b;
        if (w4Var9 == null) {
            w4Var9 = null;
        }
        View viewFindViewById5 = w4Var9.findViewById(R.id.btn_speech_to_text);
        if (viewFindViewById5 != null) {
            cc.n nVar = vh.p.f35950a;
            if (vh.p.e()) {
                viewFindViewById5.setOnClickListener(new oh.c4(i11, activity, this));
            } else {
                viewFindViewById5.setVisibility(8);
            }
        }
        EditText editText6 = this.f32693l;
        if (editText6 == null) {
            editText6 = null;
        }
        editText6.requestFocus();
        w4 w4Var10 = this.f32751b;
        (w4Var10 != null ? w4Var10 : null).show();
        if (this.f32695n) {
            ag.g0.d(new jg.q0(6, this, viewFindViewById3));
        }
    }
}
