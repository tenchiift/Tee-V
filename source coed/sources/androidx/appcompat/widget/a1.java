package androidx.appcompat.widget;

import android.content.Context;
import android.graphics.Rect;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowManager;
import android.widget.TextView;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes.dex */
public final class a1 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f1976a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final View f1977b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final TextView f1978c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final WindowManager.LayoutParams f1979d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Rect f1980e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final int[] f1981f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final int[] f1982g;

    public a1(Context context) {
        WindowManager.LayoutParams layoutParams = new WindowManager.LayoutParams();
        this.f1979d = layoutParams;
        this.f1980e = new Rect();
        this.f1981f = new int[2];
        this.f1982g = new int[2];
        this.f1976a = context;
        View viewInflate = LayoutInflater.from(context).inflate(R.layout.abc_tooltip, (ViewGroup) null);
        this.f1977b = viewInflate;
        this.f1978c = (TextView) viewInflate.findViewById(R.id.message);
        layoutParams.setTitle(a1.class.getSimpleName());
        layoutParams.packageName = context.getPackageName();
        layoutParams.type = 1002;
        layoutParams.width = -2;
        layoutParams.height = -2;
        layoutParams.format = -3;
        layoutParams.windowAnimations = 2132017159;
        layoutParams.flags = 24;
    }
}
