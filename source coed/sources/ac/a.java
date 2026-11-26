package ac;

import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Rect;
import java.util.ArrayList;
import java.util.LinkedHashMap;

/* JADX INFO: loaded from: classes3.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f527a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f528b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Bitmap f529c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final Canvas f530d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final LinkedHashMap f531e;

    static {
        Bitmap.CompressFormat[] compressFormatArrValues = Bitmap.CompressFormat.values();
        ArrayList arrayList = new ArrayList(compressFormatArrValues.length);
        for (Bitmap.CompressFormat compressFormat : compressFormatArrValues) {
            arrayList.add(compressFormat.name());
        }
    }

    public a(int i10, int i11) {
        this.f527a = i10;
        this.f528b = i11;
        Bitmap bitmapCreateBitmap = Bitmap.createBitmap(i10, i11, Bitmap.Config.ARGB_8888);
        this.f529c = bitmapCreateBitmap;
        this.f530d = new Canvas(bitmapCreateBitmap);
        this.f531e = new LinkedHashMap();
    }

    public final void a(int i10) {
        Rect rect = new Rect(0, 0, this.f527a, this.f528b);
        Paint.Style style = Paint.Style.FILL;
        Integer numValueOf = Integer.valueOf(i10);
        LinkedHashMap linkedHashMap = this.f531e;
        if (!linkedHashMap.containsKey(numValueOf)) {
            Integer numValueOf2 = Integer.valueOf(i10);
            Paint paint = new Paint();
            paint.setColor(i10);
            linkedHashMap.put(numValueOf2, paint);
        }
        Paint paint2 = (Paint) linkedHashMap.get(Integer.valueOf(i10));
        if (paint2.getStyle() != style) {
            paint2.setStyle(style);
        }
        this.f530d.drawRect(rect, paint2);
    }
}
