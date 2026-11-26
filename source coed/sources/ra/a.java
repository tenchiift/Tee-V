package ra;

import android.view.View;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int[] f32131a = new int[2];

    public final JSONObject a(View view) {
        if (view == null) {
            return ta.a.a(0, 0, 0, 0);
        }
        int width = view.getWidth();
        int height = view.getHeight();
        int[] iArr = this.f32131a;
        view.getLocationOnScreen(iArr);
        return ta.a.a(iArr[0], iArr[1], width, height);
    }
}
