package com.google.android.material.datepicker;

import android.app.Dialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.res.ColorStateList;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.InsetDrawable;
import android.graphics.drawable.StateListDrawable;
import android.os.Build;
import android.os.Bundle;
import android.text.TextUtils;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.fragment.app.FragmentManager;
import com.google.android.material.internal.CheckableImageButton;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.WeakHashMap;
import studio.scillarium.ottnavigator.R;
import t0.a1;
import t0.b1;
import t0.c1;
import t0.d1;
import t0.e1;
import t0.i0;
import t0.p0;
import t0.s0;

/* JADX INFO: loaded from: classes.dex */
public class s extends j1.a {
    public CharSequence A0;
    public int B0;
    public CharSequence C0;
    public int D0;
    public CharSequence E0;
    public int F0;
    public CharSequence G0;
    public TextView H0;
    public TextView I0;
    public CheckableImageButton J0;
    public l9.h K0;
    public Button L0;
    public boolean M0;
    public CharSequence N0;
    public CharSequence O0;

    /* JADX INFO: renamed from: l0, reason: collision with root package name */
    public final LinkedHashSet<t<? super S>> f11723l0 = new LinkedHashSet<>();

    /* JADX INFO: renamed from: m0, reason: collision with root package name */
    public final LinkedHashSet<View.OnClickListener> f11724m0 = new LinkedHashSet<>();

    /* JADX INFO: renamed from: n0, reason: collision with root package name */
    public final LinkedHashSet<DialogInterface.OnCancelListener> f11725n0 = new LinkedHashSet<>();
    public final LinkedHashSet<DialogInterface.OnDismissListener> o0 = new LinkedHashSet<>();

    /* JADX INFO: renamed from: p0, reason: collision with root package name */
    public int f11726p0;

    /* JADX INFO: renamed from: q0, reason: collision with root package name */
    public DateSelector<S> f11727q0;

    /* JADX INFO: renamed from: r0, reason: collision with root package name */
    public z<S> f11728r0;

    /* JADX INFO: renamed from: s0, reason: collision with root package name */
    public CalendarConstraints f11729s0;

    /* JADX INFO: renamed from: t0, reason: collision with root package name */
    public DayViewDecorator f11730t0;

    /* JADX INFO: renamed from: u0, reason: collision with root package name */
    public g<S> f11731u0;

    /* JADX INFO: renamed from: v0, reason: collision with root package name */
    public int f11732v0;

    /* JADX INFO: renamed from: w0, reason: collision with root package name */
    public CharSequence f11733w0;

    /* JADX INFO: renamed from: x0, reason: collision with root package name */
    public boolean f11734x0;

    /* JADX INFO: renamed from: y0, reason: collision with root package name */
    public int f11735y0;

    /* JADX INFO: renamed from: z0, reason: collision with root package name */
    public int f11736z0;

    /* JADX INFO: Add missing generic type declarations: [S] */
    public class a<S> extends y<S> {
        public a() {
        }

        @Override // com.google.android.material.datepicker.y
        public final void a(S s10) {
            s sVar = s.this;
            String strV = sVar.R().v();
            TextView textView = sVar.I0;
            DateSelector<S> dateSelectorR = sVar.R();
            sVar.L();
            textView.setContentDescription(dateSelectorR.r());
            sVar.I0.setText(strV);
            sVar.L0.setEnabled(sVar.R().A());
        }
    }

    public static int S(Context context) {
        Resources resources = context.getResources();
        int dimensionPixelOffset = resources.getDimensionPixelOffset(R.dimen.mtrl_calendar_content_padding);
        Month month = new Month(d0.d());
        int dimensionPixelSize = resources.getDimensionPixelSize(R.dimen.mtrl_calendar_day_width);
        int dimensionPixelOffset2 = resources.getDimensionPixelOffset(R.dimen.mtrl_calendar_month_horizontal_padding);
        int i10 = month.f11656d;
        return ((i10 - 1) * dimensionPixelOffset2) + (dimensionPixelSize * i10) + (dimensionPixelOffset * 2);
    }

    public static boolean T(int i10, Context context) {
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(i9.b.c(context, R.attr.materialCalendarStyle, g.class.getCanonicalName()).data, new int[]{i10});
        boolean z10 = typedArrayObtainStyledAttributes.getBoolean(0, false);
        typedArrayObtainStyledAttributes.recycle();
        return z10;
    }

    @Override // j1.a, androidx.fragment.app.c
    public final void E(Bundle bundle) {
        super.E(bundle);
        bundle.putInt("OVERRIDE_THEME_RES_ID", this.f11726p0);
        bundle.putParcelable("DATE_SELECTOR_KEY", this.f11727q0);
        CalendarConstraints calendarConstraints = this.f11729s0;
        CalendarConstraints.b bVar = new CalendarConstraints.b();
        int i10 = CalendarConstraints.b.f11647c;
        int i11 = CalendarConstraints.b.f11647c;
        bVar.f11649b = new DateValidatorPointForward(Long.MIN_VALUE);
        long j = calendarConstraints.f11640a.f11658f;
        long j10 = calendarConstraints.f11641b.f11658f;
        bVar.f11648a = Long.valueOf(calendarConstraints.f11643d.f11658f);
        int i12 = calendarConstraints.f11644e;
        CalendarConstraints.DateValidator dateValidator = calendarConstraints.f11642c;
        bVar.f11649b = dateValidator;
        g<S> gVar = this.f11731u0;
        Month month = gVar == 0 ? null : gVar.f11688a0;
        if (month != null) {
            bVar.f11648a = Long.valueOf(month.f11658f);
        }
        Bundle bundle2 = new Bundle();
        bundle2.putParcelable("DEEP_COPY_VALIDATOR_KEY", dateValidator);
        Month monthC = Month.c(j);
        Month monthC2 = Month.c(j10);
        CalendarConstraints.DateValidator dateValidator2 = (CalendarConstraints.DateValidator) bundle2.getParcelable("DEEP_COPY_VALIDATOR_KEY");
        Long l10 = bVar.f11648a;
        bundle.putParcelable("CALENDAR_CONSTRAINTS_KEY", new CalendarConstraints(monthC, monthC2, dateValidator2, l10 == null ? null : Month.c(l10.longValue()), i12));
        bundle.putParcelable("DAY_VIEW_DECORATOR_KEY", this.f11730t0);
        bundle.putInt("TITLE_TEXT_RES_ID_KEY", this.f11732v0);
        bundle.putCharSequence("TITLE_TEXT_KEY", this.f11733w0);
        bundle.putInt("INPUT_MODE_KEY", this.f11735y0);
        bundle.putInt("POSITIVE_BUTTON_TEXT_RES_ID_KEY", this.f11736z0);
        bundle.putCharSequence("POSITIVE_BUTTON_TEXT_KEY", this.A0);
        bundle.putInt("POSITIVE_BUTTON_CONTENT_DESCRIPTION_RES_ID_KEY", this.B0);
        bundle.putCharSequence("POSITIVE_BUTTON_CONTENT_DESCRIPTION_KEY", this.C0);
        bundle.putInt("NEGATIVE_BUTTON_TEXT_RES_ID_KEY", this.D0);
        bundle.putCharSequence("NEGATIVE_BUTTON_TEXT_KEY", this.E0);
        bundle.putInt("NEGATIVE_BUTTON_CONTENT_DESCRIPTION_RES_ID_KEY", this.F0);
        bundle.putCharSequence("NEGATIVE_BUTTON_CONTENT_DESCRIPTION_KEY", this.G0);
    }

    @Override // j1.a, androidx.fragment.app.c
    public final void F() {
        ed.j b1Var;
        ed.j b1Var2;
        super.F();
        Dialog dialog = this.f25443g0;
        if (dialog == null) {
            throw new IllegalStateException("DialogFragment " + this + " does not have a Dialog.");
        }
        Window window = dialog.getWindow();
        if (this.f11734x0) {
            window.setLayout(-1, -1);
            window.setBackgroundDrawable(this.K0);
            if (!this.M0) {
                View viewFindViewById = M().findViewById(R.id.fullscreen_header);
                ColorStateList colorStateListD = a9.c.d(viewFindViewById.getBackground());
                Integer numValueOf = colorStateListD != null ? Integer.valueOf(colorStateListD.getDefaultColor()) : null;
                boolean z10 = false;
                boolean z11 = numValueOf == null || numValueOf.intValue() == 0;
                int iE = ah.a.e(window.getContext(), android.R.attr.colorBackground, -16777216);
                if (z11) {
                    numValueOf = Integer.valueOf(iE);
                }
                int i10 = Build.VERSION.SDK_INT;
                if (i10 >= 35) {
                    s0.a(window, false);
                } else if (i10 >= 30) {
                    mf.a.b(window, false);
                } else {
                    View decorView = window.getDecorView();
                    decorView.setSystemUiVisibility(decorView.getSystemUiVisibility() | 1792);
                }
                int i11 = i10 < 23 ? l0.a.i(ah.a.e(window.getContext(), android.R.attr.statusBarColor, -16777216), 128) : 0;
                int i12 = i10 < 27 ? l0.a.i(ah.a.e(window.getContext(), android.R.attr.navigationBarColor, -16777216), 128) : 0;
                window.setStatusBarColor(i11);
                window.setNavigationBarColor(i12);
                int iIntValue = numValueOf.intValue();
                boolean z12 = (i11 != 0 && l0.a.e(i11) > 0.5d) || (i11 == 0 && (iIntValue != 0 && (l0.a.e(iIntValue) > 0.5d ? 1 : (l0.a.e(iIntValue) == 0.5d ? 0 : -1)) > 0));
                t0.z zVar = new t0.z(window.getDecorView());
                int i13 = Build.VERSION.SDK_INT;
                if (i13 >= 35) {
                    b1Var = new e1(window, zVar);
                } else if (i13 >= 30) {
                    b1Var = new d1(window, zVar);
                } else if (i13 >= 26) {
                    b1Var = new c1(window, zVar);
                } else {
                    b1Var = i13 >= 23 ? new b1(window, zVar) : new a1(window, zVar);
                }
                b1Var.e(z12);
                boolean z13 = iE != 0 && l0.a.e(iE) > 0.5d;
                if ((i12 != 0 && l0.a.e(i12) > 0.5d) || (i12 == 0 && z13)) {
                    z10 = true;
                }
                t0.z zVar2 = new t0.z(window.getDecorView());
                int i14 = Build.VERSION.SDK_INT;
                if (i14 >= 35) {
                    b1Var2 = new e1(window, zVar2);
                } else if (i14 >= 30) {
                    b1Var2 = new d1(window, zVar2);
                } else if (i14 >= 26) {
                    b1Var2 = new c1(window, zVar2);
                } else {
                    b1Var2 = i14 >= 23 ? new b1(window, zVar2) : new a1(window, zVar2);
                }
                b1Var2.d(z10);
                r rVar = new r(viewFindViewById, viewFindViewById.getLayoutParams().height, viewFindViewById.getPaddingLeft(), viewFindViewById.getPaddingTop(), viewFindViewById.getPaddingRight());
                WeakHashMap<View, p0> weakHashMap = i0.f33904a;
                i0.d.l(viewFindViewById, rVar);
                this.M0 = true;
            }
        } else {
            window.setLayout(-2, -2);
            int dimensionPixelOffset = m().getDimensionPixelOffset(R.dimen.mtrl_calendar_dialog_background_inset);
            Rect rect = new Rect(dimensionPixelOffset, dimensionPixelOffset, dimensionPixelOffset, dimensionPixelOffset);
            window.setBackgroundDrawable(new InsetDrawable((Drawable) this.K0, dimensionPixelOffset, dimensionPixelOffset, dimensionPixelOffset, dimensionPixelOffset));
            View decorView2 = window.getDecorView();
            Dialog dialog2 = this.f25443g0;
            if (dialog2 == null) {
                throw new IllegalStateException("DialogFragment " + this + " does not have a Dialog.");
            }
            decorView2.setOnTouchListener(new z8.a(dialog2, rect));
        }
        U();
    }

    @Override // j1.a, androidx.fragment.app.c
    public final void G() {
        this.f11728r0.V.clear();
        super.G();
    }

    @Override // j1.a
    public final Dialog Q() {
        Context contextL = L();
        L();
        int iQ = this.f11726p0;
        if (iQ == 0) {
            iQ = R().q();
        }
        Dialog dialog = new Dialog(contextL, iQ);
        Context context = dialog.getContext();
        this.f11734x0 = T(android.R.attr.windowFullscreen, context);
        this.K0 = new l9.h(context, null, R.attr.materialCalendarStyle, R.style.Widget_MaterialComponents_MaterialCalendar);
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(null, n8.a.f28939p, R.attr.materialCalendarStyle, R.style.Widget_MaterialComponents_MaterialCalendar);
        int color = typedArrayObtainStyledAttributes.getColor(1, 0);
        typedArrayObtainStyledAttributes.recycle();
        this.K0.l(context);
        this.K0.o(ColorStateList.valueOf(color));
        this.K0.n(dialog.getWindow().getDecorView().getElevation());
        return dialog;
    }

    public final DateSelector<S> R() {
        if (this.f11727q0 == null) {
            this.f11727q0 = (DateSelector) this.f2809f.getParcelable("DATE_SELECTOR_KEY");
        }
        return this.f11727q0;
    }

    public final void U() {
        L();
        int iQ = this.f11726p0;
        if (iQ == 0) {
            iQ = R().q();
        }
        DateSelector dateSelectorR = R();
        CalendarConstraints calendarConstraints = this.f11729s0;
        DayViewDecorator dayViewDecorator = this.f11730t0;
        g<S> gVar = new g<>();
        Bundle bundle = new Bundle();
        bundle.putInt("THEME_RES_ID_KEY", iQ);
        bundle.putParcelable("GRID_SELECTOR_KEY", dateSelectorR);
        bundle.putParcelable("CALENDAR_CONSTRAINTS_KEY", calendarConstraints);
        bundle.putParcelable("DAY_VIEW_DECORATOR_KEY", dayViewDecorator);
        bundle.putParcelable("CURRENT_MONTH_KEY", calendarConstraints.f11643d);
        gVar.O(bundle);
        this.f11731u0 = gVar;
        z<S> zVar = gVar;
        if (this.f11735y0 == 1) {
            DateSelector dateSelectorR2 = R();
            CalendarConstraints calendarConstraints2 = this.f11729s0;
            u uVar = new u();
            Bundle bundle2 = new Bundle();
            bundle2.putInt("THEME_RES_ID_KEY", iQ);
            bundle2.putParcelable("DATE_SELECTOR_KEY", dateSelectorR2);
            bundle2.putParcelable("CALENDAR_CONSTRAINTS_KEY", calendarConstraints2);
            uVar.O(bundle2);
            zVar = uVar;
        }
        this.f11728r0 = zVar;
        this.H0.setText((this.f11735y0 == 1 && m().getConfiguration().orientation == 2) ? this.O0 : this.N0);
        String strV = R().v();
        TextView textView = this.I0;
        DateSelector dateSelectorR3 = R();
        L();
        textView.setContentDescription(dateSelectorR3.r());
        this.I0.setText(strV);
        FragmentManager fragmentManagerI = i();
        fragmentManagerI.getClass();
        androidx.fragment.app.a aVar = new androidx.fragment.app.a(fragmentManagerI);
        aVar.d(R.id.mtrl_calendar_frame, this.f11728r0);
        if (aVar.f2861g) {
            throw new IllegalStateException("This transaction is already being added to the back stack");
        }
        aVar.f2783q.B(aVar, false);
        this.f11728r0.P(new a());
    }

    public final void V(CheckableImageButton checkableImageButton) {
        this.J0.setContentDescription(this.f11735y0 == 1 ? checkableImageButton.getContext().getString(R.string.mtrl_picker_toggle_to_calendar_input_mode) : checkableImageButton.getContext().getString(R.string.mtrl_picker_toggle_to_text_input_mode));
    }

    @Override // j1.a, android.content.DialogInterface.OnCancelListener
    public final void onCancel(DialogInterface dialogInterface) {
        Iterator<DialogInterface.OnCancelListener> it = this.f11725n0.iterator();
        while (it.hasNext()) {
            it.next().onCancel(dialogInterface);
        }
    }

    @Override // j1.a, android.content.DialogInterface.OnDismissListener
    public final void onDismiss(DialogInterface dialogInterface) {
        Iterator<DialogInterface.OnDismissListener> it = this.o0.iterator();
        while (it.hasNext()) {
            it.next().onDismiss(dialogInterface);
        }
        ViewGroup viewGroup = (ViewGroup) this.G;
        if (viewGroup != null) {
            viewGroup.removeAllViews();
        }
        super.onDismiss(dialogInterface);
    }

    @Override // j1.a, androidx.fragment.app.c
    public final void w(Bundle bundle) {
        super.w(bundle);
        if (bundle == null) {
            bundle = this.f2809f;
        }
        this.f11726p0 = bundle.getInt("OVERRIDE_THEME_RES_ID");
        this.f11727q0 = (DateSelector) bundle.getParcelable("DATE_SELECTOR_KEY");
        this.f11729s0 = (CalendarConstraints) bundle.getParcelable("CALENDAR_CONSTRAINTS_KEY");
        this.f11730t0 = (DayViewDecorator) bundle.getParcelable("DAY_VIEW_DECORATOR_KEY");
        this.f11732v0 = bundle.getInt("TITLE_TEXT_RES_ID_KEY");
        this.f11733w0 = bundle.getCharSequence("TITLE_TEXT_KEY");
        this.f11735y0 = bundle.getInt("INPUT_MODE_KEY");
        this.f11736z0 = bundle.getInt("POSITIVE_BUTTON_TEXT_RES_ID_KEY");
        this.A0 = bundle.getCharSequence("POSITIVE_BUTTON_TEXT_KEY");
        this.B0 = bundle.getInt("POSITIVE_BUTTON_CONTENT_DESCRIPTION_RES_ID_KEY");
        this.C0 = bundle.getCharSequence("POSITIVE_BUTTON_CONTENT_DESCRIPTION_KEY");
        this.D0 = bundle.getInt("NEGATIVE_BUTTON_TEXT_RES_ID_KEY");
        this.E0 = bundle.getCharSequence("NEGATIVE_BUTTON_TEXT_KEY");
        this.F0 = bundle.getInt("NEGATIVE_BUTTON_CONTENT_DESCRIPTION_RES_ID_KEY");
        this.G0 = bundle.getCharSequence("NEGATIVE_BUTTON_CONTENT_DESCRIPTION_KEY");
        CharSequence text = this.f11733w0;
        if (text == null) {
            text = L().getResources().getText(this.f11732v0);
        }
        this.N0 = text;
        if (text != null) {
            CharSequence[] charSequenceArrSplit = TextUtils.split(String.valueOf(text), "\n");
            if (charSequenceArrSplit.length > 1) {
                text = charSequenceArrSplit[0];
            }
        } else {
            text = null;
        }
        this.O0 = text;
    }

    @Override // androidx.fragment.app.c
    public final View x(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        View viewInflate = layoutInflater.inflate(this.f11734x0 ? R.layout.mtrl_picker_fullscreen : R.layout.mtrl_picker_dialog, viewGroup);
        Context context = viewInflate.getContext();
        if (this.f11734x0) {
            viewInflate.findViewById(R.id.mtrl_calendar_frame).setLayoutParams(new LinearLayout.LayoutParams(S(context), -2));
        } else {
            viewInflate.findViewById(R.id.mtrl_calendar_main_pane).setLayoutParams(new LinearLayout.LayoutParams(S(context), -1));
        }
        TextView textView = (TextView) viewInflate.findViewById(R.id.mtrl_picker_header_selection_text);
        this.I0 = textView;
        textView.setAccessibilityLiveRegion(1);
        this.J0 = (CheckableImageButton) viewInflate.findViewById(R.id.mtrl_picker_header_toggle);
        this.H0 = (TextView) viewInflate.findViewById(R.id.mtrl_picker_title_text);
        this.J0.setTag("TOGGLE_BUTTON_TAG");
        CheckableImageButton checkableImageButton = this.J0;
        StateListDrawable stateListDrawable = new StateListDrawable();
        stateListDrawable.addState(new int[]{android.R.attr.state_checked}, cc.f.d(R.drawable.material_ic_calendar_black_24dp, context));
        stateListDrawable.addState(new int[0], cc.f.d(R.drawable.material_ic_edit_black_24dp, context));
        checkableImageButton.setImageDrawable(stateListDrawable);
        this.J0.setChecked(this.f11735y0 != 0);
        i0.q(this.J0, null);
        V(this.J0);
        this.J0.setOnClickListener(new q(this, 0));
        this.L0 = (Button) viewInflate.findViewById(R.id.confirm_button);
        if (R().A()) {
            this.L0.setEnabled(true);
        } else {
            this.L0.setEnabled(false);
        }
        this.L0.setTag("CONFIRM_BUTTON_TAG");
        CharSequence charSequence = this.A0;
        if (charSequence != null) {
            this.L0.setText(charSequence);
        } else {
            int i10 = this.f11736z0;
            if (i10 != 0) {
                this.L0.setText(i10);
            }
        }
        CharSequence charSequence2 = this.C0;
        if (charSequence2 != null) {
            this.L0.setContentDescription(charSequence2);
        } else if (this.B0 != 0) {
            this.L0.setContentDescription(j().getResources().getText(this.B0));
        }
        this.L0.setOnClickListener(new o(this, 0));
        Button button = (Button) viewInflate.findViewById(R.id.cancel_button);
        button.setTag("CANCEL_BUTTON_TAG");
        CharSequence charSequence3 = this.E0;
        if (charSequence3 != null) {
            button.setText(charSequence3);
        } else {
            int i11 = this.D0;
            if (i11 != 0) {
                button.setText(i11);
            }
        }
        CharSequence charSequence4 = this.G0;
        if (charSequence4 != null) {
            button.setContentDescription(charSequence4);
        } else if (this.F0 != 0) {
            button.setContentDescription(j().getResources().getText(this.F0));
        }
        button.setOnClickListener(new p(this, 0));
        return viewInflate;
    }
}
