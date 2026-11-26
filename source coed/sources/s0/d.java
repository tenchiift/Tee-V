package s0;

/* JADX INFO: loaded from: classes.dex */
public class d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Object[] f32334a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f32335b;

    public d() {
        this.f32334a = new Object[256];
    }

    public d(int i10) {
        if (i10 <= 0) {
            throw new IllegalArgumentException("The max pool size must be > 0");
        }
        this.f32334a = new Object[i10];
    }

    public Object a() {
        int i10 = this.f32335b;
        if (i10 <= 0) {
            return null;
        }
        int i11 = i10 - 1;
        Object[] objArr = this.f32334a;
        Object obj = objArr[i11];
        objArr[i11] = null;
        this.f32335b = i10 - 1;
        return obj;
    }

    public void b(y.b bVar) {
        int i10 = this.f32335b;
        Object[] objArr = this.f32334a;
        if (i10 < objArr.length) {
            objArr[i10] = bVar;
            this.f32335b = i10 + 1;
        }
    }

    public boolean c(Object obj) {
        Object[] objArr;
        boolean z10;
        int i10 = this.f32335b;
        int i11 = 0;
        while (true) {
            objArr = this.f32334a;
            if (i11 >= i10) {
                z10 = false;
                break;
            }
            if (objArr[i11] == obj) {
                z10 = true;
                break;
            }
            i11++;
        }
        if (z10) {
            throw new IllegalStateException("Already in the pool!");
        }
        int i12 = this.f32335b;
        if (i12 >= objArr.length) {
            return false;
        }
        objArr[i12] = obj;
        this.f32335b = i12 + 1;
        return true;
    }
}
