package androidx.appcompat.view.menu;

import android.content.Context;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewGroup;
import android.widget.AbsListView;
import android.widget.CheckBox;
import android.widget.CompoundButton;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.RadioButton;
import android.widget.TextView;
import androidx.appcompat.widget.q0;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes.dex */
public class ListMenuItemView extends LinearLayout implements n.a, AbsListView.SelectionBoundsAdjuster {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public j f1498a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public ImageView f1499b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public RadioButton f1500c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public TextView f1501d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public CheckBox f1502e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public TextView f1503f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public ImageView f1504g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public ImageView f1505h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public LinearLayout f1506i;
    public final Drawable j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final int f1507k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final Context f1508l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public boolean f1509m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final Drawable f1510n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final boolean f1511o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public LayoutInflater f1512p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public boolean f1513q;

    public ListMenuItemView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        q0 q0VarE = q0.e(getContext(), attributeSet, i.a.f24173r, R.attr.listMenuViewStyle);
        this.j = q0VarE.b(5);
        TypedArray typedArray = q0VarE.f2114b;
        this.f1507k = typedArray.getResourceId(1, -1);
        this.f1509m = typedArray.getBoolean(7, false);
        this.f1508l = context;
        this.f1510n = q0VarE.b(8);
        TypedArray typedArrayObtainStyledAttributes = context.getTheme().obtainStyledAttributes(null, new int[]{android.R.attr.divider}, R.attr.dropDownListViewStyle, 0);
        this.f1511o = typedArrayObtainStyledAttributes.hasValue(0);
        q0VarE.f();
        typedArrayObtainStyledAttributes.recycle();
    }

    private LayoutInflater getInflater() {
        if (this.f1512p == null) {
            this.f1512p = LayoutInflater.from(getContext());
        }
        return this.f1512p;
    }

    private void setSubMenuArrowVisible(boolean z10) {
        ImageView imageView = this.f1504g;
        if (imageView != null) {
            imageView.setVisibility(z10 ? 0 : 8);
        }
    }

    @Override // android.widget.AbsListView.SelectionBoundsAdjuster
    public final void adjustListItemSelectionBounds(Rect rect) {
        ImageView imageView = this.f1505h;
        if (imageView == null || imageView.getVisibility() != 0) {
            return;
        }
        LinearLayout.LayoutParams layoutParams = (LinearLayout.LayoutParams) this.f1505h.getLayoutParams();
        rect.top = this.f1505h.getHeight() + layoutParams.topMargin + layoutParams.bottomMargin + rect.top;
    }

    /* JADX WARN: Code duplicated, block: B:14:0x0036  */
    /* JADX WARN: Code duplicated, block: B:25:0x0055  */
    /* JADX WARN: Code duplicated, block: B:28:0x0059  */
    @Override // androidx.appcompat.view.menu.n.a
    public final void c(j jVar) {
        boolean z10;
        int i10;
        String string;
        boolean z11;
        this.f1498a = jVar;
        boolean zIsVisible = jVar.isVisible();
        h hVar = jVar.f1635n;
        setVisibility(zIsVisible ? 0 : 8);
        setTitle(jVar.f1627e);
        setCheckable(jVar.isCheckable());
        if (hVar.o()) {
            if ((hVar.n() ? jVar.j : jVar.f1630h) != 0) {
                z10 = true;
            } else {
                z10 = false;
            }
        } else {
            z10 = false;
        }
        hVar.n();
        if (z10) {
            j jVar2 = this.f1498a;
            h hVar2 = jVar2.f1635n;
            if (hVar2.o()) {
                if ((hVar2.n() ? jVar2.j : jVar2.f1630h) != 0) {
                    z11 = true;
                } else {
                    z11 = false;
                }
            } else {
                z11 = false;
            }
            i10 = z11 ? 0 : 8;
        }
        if (i10 == 0) {
            TextView textView = this.f1503f;
            j jVar3 = this.f1498a;
            h hVar3 = jVar3.f1635n;
            Context context = hVar3.f1598a;
            char c10 = hVar3.n() ? jVar3.j : jVar3.f1630h;
            if (c10 == 0) {
                string = "";
            } else {
                Resources resources = context.getResources();
                StringBuilder sb2 = new StringBuilder();
                if (ViewConfiguration.get(context).hasPermanentMenuKey()) {
                    sb2.append(resources.getString(R.string.abc_prepend_shortcut_label));
                }
                int i11 = hVar3.n() ? jVar3.f1632k : jVar3.f1631i;
                j.c(i11, 65536, resources.getString(R.string.abc_menu_meta_shortcut_label), sb2);
                j.c(i11, 4096, resources.getString(R.string.abc_menu_ctrl_shortcut_label), sb2);
                j.c(i11, 2, resources.getString(R.string.abc_menu_alt_shortcut_label), sb2);
                j.c(i11, 1, resources.getString(R.string.abc_menu_shift_shortcut_label), sb2);
                j.c(i11, 4, resources.getString(R.string.abc_menu_sym_shortcut_label), sb2);
                j.c(i11, 8, resources.getString(R.string.abc_menu_function_shortcut_label), sb2);
                if (c10 == '\b') {
                    sb2.append(resources.getString(R.string.abc_menu_delete_shortcut_label));
                } else if (c10 == '\n') {
                    sb2.append(resources.getString(R.string.abc_menu_enter_shortcut_label));
                } else if (c10 != ' ') {
                    sb2.append(c10);
                } else {
                    sb2.append(resources.getString(R.string.abc_menu_space_shortcut_label));
                }
                string = sb2.toString();
            }
            textView.setText(string);
        }
        if (this.f1503f.getVisibility() != i10) {
            this.f1503f.setVisibility(i10);
        }
        setIcon(jVar.getIcon());
        setEnabled(jVar.isEnabled());
        setSubMenuArrowVisible(jVar.hasSubMenu());
        setContentDescription(jVar.f1638q);
    }

    @Override // androidx.appcompat.view.menu.n.a
    public j getItemData() {
        return this.f1498a;
    }

    @Override // android.view.View
    public final void onFinishInflate() {
        super.onFinishInflate();
        setBackground(this.j);
        TextView textView = (TextView) findViewById(R.id.title);
        this.f1501d = textView;
        int i10 = this.f1507k;
        if (i10 != -1) {
            textView.setTextAppearance(this.f1508l, i10);
        }
        this.f1503f = (TextView) findViewById(R.id.shortcut);
        ImageView imageView = (ImageView) findViewById(R.id.submenuarrow);
        this.f1504g = imageView;
        if (imageView != null) {
            imageView.setImageDrawable(this.f1510n);
        }
        this.f1505h = (ImageView) findViewById(R.id.group_divider);
        this.f1506i = (LinearLayout) findViewById(R.id.content);
    }

    @Override // android.widget.LinearLayout, android.view.View
    public final void onMeasure(int i10, int i11) {
        if (this.f1499b != null && this.f1509m) {
            ViewGroup.LayoutParams layoutParams = getLayoutParams();
            LinearLayout.LayoutParams layoutParams2 = (LinearLayout.LayoutParams) this.f1499b.getLayoutParams();
            int i12 = layoutParams.height;
            if (i12 > 0 && layoutParams2.width <= 0) {
                layoutParams2.width = i12;
            }
        }
        super.onMeasure(i10, i11);
    }

    public void setCheckable(boolean z10) {
        CompoundButton compoundButton;
        View view;
        if (!z10 && this.f1500c == null && this.f1502e == null) {
            return;
        }
        if ((this.f1498a.f1644x & 4) != 0) {
            if (this.f1500c == null) {
                RadioButton radioButton = (RadioButton) getInflater().inflate(R.layout.abc_list_menu_item_radio, (ViewGroup) this, false);
                this.f1500c = radioButton;
                LinearLayout linearLayout = this.f1506i;
                if (linearLayout != null) {
                    linearLayout.addView(radioButton, -1);
                } else {
                    addView(radioButton, -1);
                }
            }
            compoundButton = this.f1500c;
            view = this.f1502e;
        } else {
            if (this.f1502e == null) {
                CheckBox checkBox = (CheckBox) getInflater().inflate(R.layout.abc_list_menu_item_checkbox, (ViewGroup) this, false);
                this.f1502e = checkBox;
                LinearLayout linearLayout2 = this.f1506i;
                if (linearLayout2 != null) {
                    linearLayout2.addView(checkBox, -1);
                } else {
                    addView(checkBox, -1);
                }
            }
            compoundButton = this.f1502e;
            view = this.f1500c;
        }
        if (z10) {
            compoundButton.setChecked(this.f1498a.isChecked());
            if (compoundButton.getVisibility() != 0) {
                compoundButton.setVisibility(0);
            }
            if (view == null || view.getVisibility() == 8) {
                return;
            }
            view.setVisibility(8);
            return;
        }
        CheckBox checkBox2 = this.f1502e;
        if (checkBox2 != null) {
            checkBox2.setVisibility(8);
        }
        RadioButton radioButton2 = this.f1500c;
        if (radioButton2 != null) {
            radioButton2.setVisibility(8);
        }
    }

    public void setChecked(boolean z10) {
        CompoundButton compoundButton;
        if ((this.f1498a.f1644x & 4) != 0) {
            if (this.f1500c == null) {
                RadioButton radioButton = (RadioButton) getInflater().inflate(R.layout.abc_list_menu_item_radio, (ViewGroup) this, false);
                this.f1500c = radioButton;
                LinearLayout linearLayout = this.f1506i;
                if (linearLayout != null) {
                    linearLayout.addView(radioButton, -1);
                } else {
                    addView(radioButton, -1);
                }
            }
            compoundButton = this.f1500c;
        } else {
            if (this.f1502e == null) {
                CheckBox checkBox = (CheckBox) getInflater().inflate(R.layout.abc_list_menu_item_checkbox, (ViewGroup) this, false);
                this.f1502e = checkBox;
                LinearLayout linearLayout2 = this.f1506i;
                if (linearLayout2 != null) {
                    linearLayout2.addView(checkBox, -1);
                } else {
                    addView(checkBox, -1);
                }
            }
            compoundButton = this.f1502e;
        }
        compoundButton.setChecked(z10);
    }

    public void setForceShowIcon(boolean z10) {
        this.f1513q = z10;
        this.f1509m = z10;
    }

    public void setGroupDividerEnabled(boolean z10) {
        ImageView imageView = this.f1505h;
        if (imageView != null) {
            imageView.setVisibility((this.f1511o || !z10) ? 8 : 0);
        }
    }

    public void setIcon(Drawable drawable) {
        h hVar = this.f1498a.f1635n;
        boolean z10 = this.f1513q;
        if (z10 || this.f1509m) {
            ImageView imageView = this.f1499b;
            if (imageView == null && drawable == null && !this.f1509m) {
                return;
            }
            if (imageView == null) {
                ImageView imageView2 = (ImageView) getInflater().inflate(R.layout.abc_list_menu_item_icon, (ViewGroup) this, false);
                this.f1499b = imageView2;
                LinearLayout linearLayout = this.f1506i;
                if (linearLayout != null) {
                    linearLayout.addView(imageView2, 0);
                } else {
                    addView(imageView2, 0);
                }
            }
            if (drawable == null && !this.f1509m) {
                this.f1499b.setVisibility(8);
                return;
            }
            ImageView imageView3 = this.f1499b;
            if (!z10) {
                drawable = null;
            }
            imageView3.setImageDrawable(drawable);
            if (this.f1499b.getVisibility() != 0) {
                this.f1499b.setVisibility(0);
            }
        }
    }

    public void setTitle(CharSequence charSequence) {
        if (charSequence == null) {
            if (this.f1501d.getVisibility() != 8) {
                this.f1501d.setVisibility(8);
            }
        } else {
            this.f1501d.setText(charSequence);
            if (this.f1501d.getVisibility() != 0) {
                this.f1501d.setVisibility(0);
            }
        }
    }
}
