package androidx.appcompat.widget;

import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffColorFilter;
import android.graphics.Shader;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.LayerDrawable;
import android.os.Build;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes.dex */
public final class f {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final PorterDuff.Mode f2026b = PorterDuff.Mode.SRC_IN;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static f f2027c;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public h0 f2028a;

    public class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final int[] f2029a = {R.drawable.abc_textfield_search_default_mtrl_alpha, R.drawable.abc_textfield_default_mtrl_alpha, R.drawable.abc_ab_share_pack_mtrl_alpha};

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final int[] f2030b = {R.drawable.abc_ic_commit_search_api_mtrl_alpha, R.drawable.abc_seekbar_tick_mark_material, R.drawable.abc_ic_menu_share_mtrl_alpha, R.drawable.abc_ic_menu_copy_mtrl_am_alpha, R.drawable.abc_ic_menu_cut_mtrl_alpha, R.drawable.abc_ic_menu_selectall_mtrl_alpha, R.drawable.abc_ic_menu_paste_mtrl_am_alpha};

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final int[] f2031c = {R.drawable.abc_textfield_activated_mtrl_alpha, R.drawable.abc_textfield_search_activated_mtrl_alpha, R.drawable.abc_cab_background_top_mtrl_alpha, R.drawable.abc_text_cursor_material, R.drawable.abc_text_select_handle_left_mtrl, R.drawable.abc_text_select_handle_middle_mtrl, R.drawable.abc_text_select_handle_right_mtrl};

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final int[] f2032d = {R.drawable.abc_popup_background_mtrl_mult, R.drawable.abc_cab_background_internal_bg, R.drawable.abc_menu_hardkey_panel_mtrl_mult};

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final int[] f2033e = {R.drawable.abc_tab_indicator_material, R.drawable.abc_textfield_search_material};

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final int[] f2034f = {R.drawable.abc_btn_check_material, R.drawable.abc_btn_radio_material, R.drawable.abc_btn_check_material_anim, R.drawable.abc_btn_radio_material_anim};

        public static boolean a(int i10, int[] iArr) {
            for (int i11 : iArr) {
                if (i11 == i10) {
                    return true;
                }
            }
            return false;
        }

        public static ColorStateList b(int i10, Context context) {
            int iC = l0.c(R.attr.colorControlHighlight, context);
            return new ColorStateList(new int[][]{l0.f2093b, l0.f2095d, l0.f2094c, l0.f2097f}, new int[]{l0.b(R.attr.colorButtonNormal, context), l0.a.g(iC, i10), l0.a.g(iC, i10), i10});
        }

        public static LayerDrawable c(h0 h0Var, Context context, int i10) {
            BitmapDrawable bitmapDrawable;
            BitmapDrawable bitmapDrawable2;
            BitmapDrawable bitmapDrawable3;
            int dimensionPixelSize = context.getResources().getDimensionPixelSize(i10);
            Drawable drawableF = h0Var.f(R.drawable.abc_star_black_48dp, context);
            Drawable drawableF2 = h0Var.f(R.drawable.abc_star_half_black_48dp, context);
            if ((drawableF instanceof BitmapDrawable) && drawableF.getIntrinsicWidth() == dimensionPixelSize && drawableF.getIntrinsicHeight() == dimensionPixelSize) {
                bitmapDrawable = (BitmapDrawable) drawableF;
                bitmapDrawable2 = new BitmapDrawable(bitmapDrawable.getBitmap());
            } else {
                Bitmap bitmapCreateBitmap = Bitmap.createBitmap(dimensionPixelSize, dimensionPixelSize, Bitmap.Config.ARGB_8888);
                Canvas canvas = new Canvas(bitmapCreateBitmap);
                drawableF.setBounds(0, 0, dimensionPixelSize, dimensionPixelSize);
                drawableF.draw(canvas);
                bitmapDrawable = new BitmapDrawable(bitmapCreateBitmap);
                bitmapDrawable2 = new BitmapDrawable(bitmapCreateBitmap);
            }
            bitmapDrawable2.setTileModeX(Shader.TileMode.REPEAT);
            if ((drawableF2 instanceof BitmapDrawable) && drawableF2.getIntrinsicWidth() == dimensionPixelSize && drawableF2.getIntrinsicHeight() == dimensionPixelSize) {
                bitmapDrawable3 = (BitmapDrawable) drawableF2;
            } else {
                Bitmap bitmapCreateBitmap2 = Bitmap.createBitmap(dimensionPixelSize, dimensionPixelSize, Bitmap.Config.ARGB_8888);
                Canvas canvas2 = new Canvas(bitmapCreateBitmap2);
                drawableF2.setBounds(0, 0, dimensionPixelSize, dimensionPixelSize);
                drawableF2.draw(canvas2);
                bitmapDrawable3 = new BitmapDrawable(bitmapCreateBitmap2);
            }
            LayerDrawable layerDrawable = new LayerDrawable(new Drawable[]{bitmapDrawable, bitmapDrawable3, bitmapDrawable2});
            layerDrawable.setId(0, android.R.id.background);
            layerDrawable.setId(1, android.R.id.secondaryProgress);
            layerDrawable.setId(2, android.R.id.progress);
            return layerDrawable;
        }

        public static void e(Drawable drawable, int i10, PorterDuff.Mode mode) {
            Drawable drawableMutate = drawable.mutate();
            if (mode == null) {
                mode = f.f2026b;
            }
            drawableMutate.setColorFilter(f.c(i10, mode));
        }

        public final ColorStateList d(int i10, Context context) {
            if (i10 == R.drawable.abc_edit_text_material) {
                return j0.a.c(R.color.abc_tint_edittext, context);
            }
            if (i10 == R.drawable.abc_switch_track_mtrl_alpha) {
                return j0.a.c(R.color.abc_tint_switch_track, context);
            }
            if (i10 != R.drawable.abc_switch_thumb_material) {
                if (i10 == R.drawable.abc_btn_default_mtrl_shape) {
                    return b(l0.c(R.attr.colorButtonNormal, context), context);
                }
                if (i10 == R.drawable.abc_btn_borderless_material) {
                    return b(0, context);
                }
                if (i10 == R.drawable.abc_btn_colored_material) {
                    return b(l0.c(R.attr.colorAccent, context), context);
                }
                if (i10 == R.drawable.abc_spinner_mtrl_am_alpha || i10 == R.drawable.abc_spinner_textfield_background_material) {
                    return j0.a.c(R.color.abc_tint_spinner, context);
                }
                if (a(i10, this.f2030b)) {
                    return l0.d(R.attr.colorControlNormal, context);
                }
                if (a(i10, this.f2033e)) {
                    return j0.a.c(R.color.abc_tint_default, context);
                }
                if (a(i10, this.f2034f)) {
                    return j0.a.c(R.color.abc_tint_btn_checkable, context);
                }
                if (i10 == R.drawable.abc_seekbar_thumb_material) {
                    return j0.a.c(R.color.abc_tint_seek_thumb, context);
                }
                return null;
            }
            int[][] iArr = new int[3][];
            int[] iArr2 = new int[3];
            ColorStateList colorStateListD = l0.d(R.attr.colorSwitchThumbNormal, context);
            if (colorStateListD == null || !colorStateListD.isStateful()) {
                iArr[0] = l0.f2093b;
                iArr2[0] = l0.b(R.attr.colorSwitchThumbNormal, context);
                iArr[1] = l0.f2096e;
                iArr2[1] = l0.c(R.attr.colorControlActivated, context);
                iArr[2] = l0.f2097f;
                iArr2[2] = l0.c(R.attr.colorSwitchThumbNormal, context);
            } else {
                int[] iArr3 = l0.f2093b;
                iArr[0] = iArr3;
                iArr2[0] = colorStateListD.getColorForState(iArr3, 0);
                iArr[1] = l0.f2096e;
                iArr2[1] = l0.c(R.attr.colorControlActivated, context);
                iArr[2] = l0.f2097f;
                iArr2[2] = colorStateListD.getDefaultColor();
            }
            return new ColorStateList(iArr, iArr2);
        }
    }

    public static synchronized f a() {
        try {
            if (f2027c == null) {
                d();
            }
        } catch (Throwable th2) {
            throw th2;
        }
        return f2027c;
    }

    public static synchronized PorterDuffColorFilter c(int i10, PorterDuff.Mode mode) {
        return h0.h(i10, mode);
    }

    public static synchronized void d() {
        if (f2027c == null) {
            f fVar = new f();
            f2027c = fVar;
            fVar.f2028a = h0.d();
            f2027c.f2028a.m(new a());
        }
    }

    public static void e(Drawable drawable, o0 o0Var, int[] iArr) {
        PorterDuff.Mode mode = h0.f2068h;
        int[] state = drawable.getState();
        if (drawable.mutate() == drawable) {
            if ((drawable instanceof LayerDrawable) && drawable.isStateful()) {
                drawable.setState(new int[0]);
                drawable.setState(state);
            }
            boolean z10 = o0Var.f2110d;
            if (z10 || o0Var.f2109c) {
                PorterDuffColorFilter porterDuffColorFilterH = null;
                ColorStateList colorStateList = z10 ? o0Var.f2107a : null;
                PorterDuff.Mode mode2 = o0Var.f2109c ? o0Var.f2108b : h0.f2068h;
                if (colorStateList != null && mode2 != null) {
                    porterDuffColorFilterH = h0.h(colorStateList.getColorForState(iArr, 0), mode2);
                }
                drawable.setColorFilter(porterDuffColorFilterH);
            } else {
                drawable.clearColorFilter();
            }
            if (Build.VERSION.SDK_INT <= 23) {
                drawable.invalidateSelf();
            }
        }
    }

    public final synchronized Drawable b(int i10, Context context) {
        return this.f2028a.f(i10, context);
    }
}
