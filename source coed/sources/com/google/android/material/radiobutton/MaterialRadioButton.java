package com.google.android.material.radiobutton;

import ah.a;
import android.R;
import android.content.res.ColorStateList;
import androidx.appcompat.widget.AppCompatRadioButton;

/* JADX INFO: loaded from: classes.dex */
public class MaterialRadioButton extends AppCompatRadioButton {

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final int[][] f11920g = {new int[]{R.attr.state_enabled, R.attr.state_checked}, new int[]{R.attr.state_enabled, -16842912}, new int[]{-16842910, R.attr.state_checked}, new int[]{-16842910, -16842912}};

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public ColorStateList f11921e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public boolean f11922f;

    private ColorStateList getMaterialThemeColorsTintList() {
        if (this.f11921e == null) {
            int iD = a.d(studio.scillarium.ottnavigator.R.attr.colorControlActivated, this);
            int iD2 = a.d(studio.scillarium.ottnavigator.R.attr.colorOnSurface, this);
            int iD3 = a.d(studio.scillarium.ottnavigator.R.attr.colorSurface, this);
            this.f11921e = new ColorStateList(f11920g, new int[]{a.g(iD3, 1.0f, iD), a.g(iD3, 0.54f, iD2), a.g(iD3, 0.38f, iD2), a.g(iD3, 0.38f, iD2)});
        }
        return this.f11921e;
    }

    @Override // android.widget.TextView, android.view.View
    public final void onAttachedToWindow() {
        super.onAttachedToWindow();
        if (this.f11922f && getButtonTintList() == null) {
            setUseMaterialThemeColors(true);
        }
    }

    public void setUseMaterialThemeColors(boolean z10) {
        this.f11922f = z10;
        if (z10) {
            setButtonTintList(getMaterialThemeColorsTintList());
        } else {
            setButtonTintList(null);
        }
    }
}
