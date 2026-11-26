package com.huawei.openalliance.ad.ppskit;

import android.graphics.Rect;
import android.graphics.Typeface;
import android.graphics.drawable.Drawable;
import com.huawei.openalliance.ad.ppskit.download.app.AppStatus;

/* JADX INFO: loaded from: classes3.dex */
public interface yj {
    void a(int i10);

    void a(Drawable drawable, int i10);

    boolean a();

    int getProgress();

    Drawable getProgressDrawable();

    Rect getPromptRect();

    AppStatus getStatus();

    CharSequence getText();

    void setFixedWidth(boolean z10);

    void setFontFamily(String str);

    void setMax(int i10);

    void setMaxWidth(int i10);

    void setMinWidth(int i10);

    void setPaintTypeface(Typeface typeface);

    void setProgress(int i10);

    void setProgressDrawable(Drawable drawable);

    void setResetWidth(boolean z10);

    void setText(CharSequence charSequence);

    void setTextColor(int i10);

    void setTextSize(float f10);
}
