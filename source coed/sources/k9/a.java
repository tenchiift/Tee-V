package k9;

import android.graphics.Paint;
import android.graphics.Path;

/* JADX INFO: loaded from: classes.dex */
public final class a {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final int[] f26418i = new int[3];
    public static final float[] j = {0.0f, 0.5f, 1.0f};

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final int[] f26419k = new int[4];

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final float[] f26420l = {0.0f, 0.0f, 0.5f, 1.0f};

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Paint f26421a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Paint f26422b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Paint f26423c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f26424d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f26425e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final int f26426f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final Path f26427g = new Path();

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Paint f26428h;

    public a() {
        Paint paint = new Paint();
        this.f26428h = paint;
        Paint paint2 = new Paint();
        this.f26421a = paint2;
        this.f26424d = l0.a.i(-16777216, 68);
        this.f26425e = l0.a.i(-16777216, 20);
        this.f26426f = l0.a.i(-16777216, 0);
        paint2.setColor(this.f26424d);
        paint.setColor(0);
        Paint paint3 = new Paint(4);
        this.f26422b = paint3;
        paint3.setStyle(Paint.Style.FILL);
        this.f26423c = new Paint(paint3);
    }
}
