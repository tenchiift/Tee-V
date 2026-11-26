package sh;

import android.app.Activity;
import android.content.DialogInterface;
import android.os.Handler;
import android.view.KeyEvent;
import android.view.View;
import android.widget.NumberPicker;
import android.widget.TextView;
import java.util.ArrayList;
import sh.e0.a;
import sh.e0.b;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final class e0 extends d {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f32766e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final pc.l<String, Boolean> f32767f;

    public static final class a implements Runnable {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ NumberPicker[] f32769b;

        public a(NumberPicker[] numberPickerArr) {
            this.f32769b = numberPickerArr;
        }

        @Override // java.lang.Runnable
        public final void run() {
            try {
                e0.this.o(this.f32769b);
            } catch (Exception e10) {
                ag.g0.b(e10, null);
            }
        }
    }

    public static final class b implements Runnable {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ NumberPicker[] f32771b;

        public b(NumberPicker[] numberPickerArr) {
            this.f32771b = numberPickerArr;
        }

        @Override // java.lang.Runnable
        public final void run() {
            try {
                e0.this.o(this.f32771b);
            } catch (Exception e10) {
                ag.g0.b(e10, null);
            }
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public e0(String str, pc.l<? super String, Boolean> lVar) {
        super(4);
        this.f32766e = str;
        this.f32767f = lVar;
    }

    @Override // sh.d
    public final int h() {
        return R.layout.number_input4_widget;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // sh.d
    public final void m(Activity activity) {
        super.m(activity);
        w4 w4Var = this.f32751b;
        if (w4Var == null) {
            w4Var = null;
        }
        View viewFindViewById = w4Var.findViewById(R.id.click_catcher);
        int i10 = 3;
        if (viewFindViewById != null) {
            viewFindViewById.setOnClickListener(new com.applovin.impl.mediation.debugger.ui.testmode.b(this, i10));
        }
        w4 w4Var2 = this.f32751b;
        if (w4Var2 == null) {
            w4Var2 = null;
        }
        final View viewFindViewById2 = w4Var2.findViewById(R.id.covering_layer);
        if (kg.f3.A.a() && viewFindViewById2 != null) {
            viewFindViewById2.setVisibility(0);
        }
        w4 w4Var3 = this.f32751b;
        if (w4Var3 == null) {
            w4Var3 = null;
        }
        TextView textView = (TextView) w4Var3.findViewById(R.id.title);
        String str = this.f32766e;
        if (str == null) {
            textView.setVisibility(8);
        } else {
            textView.setText(str);
        }
        final NumberPicker[] numberPickerArr = new NumberPicker[4];
        w4 w4Var4 = this.f32751b;
        if (w4Var4 == null) {
            w4Var4 = null;
        }
        numberPickerArr[0] = w4Var4.findViewById(R.id.digit1);
        w4 w4Var5 = this.f32751b;
        if (w4Var5 == null) {
            w4Var5 = null;
        }
        numberPickerArr[1] = w4Var5.findViewById(R.id.digit2);
        w4 w4Var6 = this.f32751b;
        if (w4Var6 == null) {
            w4Var6 = null;
        }
        numberPickerArr[2] = w4Var6.findViewById(R.id.digit3);
        w4 w4Var7 = this.f32751b;
        if (w4Var7 == null) {
            w4Var7 = null;
        }
        numberPickerArr[3] = w4Var7.findViewById(R.id.digit4);
        for (int i11 = 0; i11 < 4; i11++) {
            numberPickerArr[i11].setMinValue(0);
            numberPickerArr[i11].setMaxValue(9);
            numberPickerArr[i11].setOnValueChangedListener(new NumberPicker.OnValueChangeListener() { // from class: sh.c0
                @Override // android.widget.NumberPicker.OnValueChangeListener
                public final void onValueChange(NumberPicker numberPicker, int i12, int i13) {
                    this.f32734a.o(numberPickerArr);
                }
            });
            numberPickerArr[i11].setWrapSelectorWheel(true);
        }
        w4 w4Var8 = this.f32751b;
        if (w4Var8 == null) {
            w4Var8 = null;
        }
        w4Var8.setOnKeyListener(new DialogInterface.OnKeyListener() { // from class: sh.d0
            @Override // android.content.DialogInterface.OnKeyListener
            public final boolean onKey(DialogInterface dialogInterface, int i12, KeyEvent keyEvent) {
                View view;
                Integer num = -1;
                int i13 = 0;
                if (keyEvent.getAction() == 1) {
                    NumberPicker[] numberPickerArr2 = numberPickerArr;
                    e0 e0Var = this;
                    if (7 <= i12 && i12 < 17) {
                        while (i13 < 3) {
                            NumberPicker numberPicker = numberPickerArr2[i13];
                            i13++;
                            numberPicker.setValue(numberPickerArr2[i13].getValue());
                        }
                        numberPickerArr2[3].setValue(i12 - 7);
                        cc.n nVar = ag.g0.f588c;
                        long jLongValue = num.longValue();
                        e0.a aVar = e0Var.new a(numberPickerArr2);
                        if (jLongValue <= 0) {
                            ((Handler) ag.g0.f588c.getValue()).post(aVar);
                            return true;
                        }
                        ((Handler) ag.g0.f588c.getValue()).postDelayed(aVar, jLongValue);
                        return true;
                    }
                    if (144 <= i12 && i12 < 154) {
                        while (i13 < 3) {
                            NumberPicker numberPicker2 = numberPickerArr2[i13];
                            i13++;
                            numberPicker2.setValue(numberPickerArr2[i13].getValue());
                        }
                        numberPickerArr2[3].setValue(i12 - 144);
                        cc.n nVar2 = ag.g0.f588c;
                        long jLongValue2 = num.longValue();
                        e0.b bVar = e0Var.new b(numberPickerArr2);
                        if (jLongValue2 <= 0) {
                            ((Handler) ag.g0.f588c.getValue()).post(bVar);
                            return true;
                        }
                        ((Handler) ag.g0.f588c.getValue()).postDelayed(bVar, jLongValue2);
                        return true;
                    }
                } else if (keyEvent.getRepeatCount() == 1 && vh.k0.f35915a.contains(Integer.valueOf(i12)) && (view = viewFindViewById2) != null) {
                    view.setVisibility(view.getVisibility() == 0 ? 8 : 0);
                    return false;
                }
                return false;
            }
        });
        if (!vh.m1.p(null)) {
            studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
            vh.m1.B(activity, studio.scillarium.ottnavigator.b.a.a().getString(R.string.long_press) + " : 🆗 OK : " + studio.scillarium.ottnavigator.b.a.a().getString(R.string.toggle_password_visibility), null);
        }
        w4 w4Var9 = this.f32751b;
        (w4Var9 != null ? w4Var9 : null).show();
    }

    public final void o(NumberPicker[] numberPickerArr) {
        ArrayList arrayList = new ArrayList(numberPickerArr.length);
        for (NumberPicker numberPicker : numberPickerArr) {
            arrayList.add(Short.valueOf((short) numberPicker.getValue()));
        }
        if (((Boolean) this.f32767f.invoke(dc.s.h0(arrayList, "", null, null, null, 62))).booleanValue()) {
            w4 w4Var = this.f32751b;
            if (w4Var == null) {
                w4Var = null;
            }
            w4Var.dismiss();
        }
    }
}
