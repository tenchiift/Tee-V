package re;

import androidx.appcompat.view.menu.r;
import java.security.NoSuchAlgorithmException;
import qe.y;

/* JADX INFO: loaded from: classes.dex */
public abstract class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f32136a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public String f32137b;

    public static c b(int i10) throws y {
        if (i10 == 0) {
            d dVar = new d();
            dVar.f32136a = 0;
            dVar.f32137b = "None";
            return dVar;
        }
        if (i10 == 1) {
            return new a();
        }
        if (i10 != 4) {
            if (i10 == 10) {
                try {
                    return new e();
                } catch (NoSuchAlgorithmException unused) {
                }
            }
            throw new y(r.f(i10, "Unsupported Check ID "));
        }
        b bVar = new b();
        bVar.f32135c = -1L;
        bVar.f32136a = 8;
        bVar.f32137b = "CRC64";
        return bVar;
    }

    public abstract byte[] a();

    public abstract void c(byte[] bArr, int i10, int i11);
}
