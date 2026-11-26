package com.huawei.openalliance.ad.ppskit;

import android.app.ActionBar;
import android.app.Activity;
import android.content.Context;
import android.content.pm.ApplicationInfo;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.view.View;
import android.view.WindowInsets;
import android.view.WindowManager;
import com.huawei.openalliance.ad.ppskit.utils.bz;

/* JADX INFO: loaded from: classes3.dex */
public interface al {
    int a(Context context);

    int a(ApplicationInfo applicationInfo);

    Rect a(WindowInsets windowInsets);

    bz a();

    void a(ActionBar actionBar, boolean z10, Drawable drawable, View.OnClickListener onClickListener);

    void a(WindowManager.LayoutParams layoutParams);

    boolean a(Activity activity);

    boolean b();

    int c();

    boolean d();

    String e();

    String f();

    String g();

    String h();

    int i();

    boolean j();
}
