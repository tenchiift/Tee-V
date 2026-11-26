package l9;

import android.graphics.Canvas;
import android.graphics.Matrix;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class m extends n.f {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ ArrayList f27607c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Matrix f27608d;

    public m(ArrayList arrayList, Matrix matrix) {
        this.f27607c = arrayList;
        this.f27608d = matrix;
    }

    @Override // l9.n.f
    public final void a(Matrix matrix, k9.a aVar, int i10, Canvas canvas) {
        ArrayList arrayList = this.f27607c;
        int size = arrayList.size();
        int i11 = 0;
        while (i11 < size) {
            Object obj = arrayList.get(i11);
            i11++;
            ((n.f) obj).a(this.f27608d, aVar, i10, canvas);
        }
    }
}
