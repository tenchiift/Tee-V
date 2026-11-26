package l9;

import ag.h0;
import android.graphics.Matrix;
import android.graphics.Path;
import android.graphics.PointF;
import android.graphics.RectF;
import java.util.ArrayList;
import java.util.BitSet;

/* JADX INFO: loaded from: classes.dex */
public final class l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final n[] f27595a = new n[4];

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Matrix[] f27596b = new Matrix[4];

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Matrix[] f27597c = new Matrix[4];

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final PointF f27598d = new PointF();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Path f27599e = new Path();

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final Path f27600f = new Path();

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final n f27601g = new n();

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final float[] f27602h = new float[2];

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final float[] f27603i = new float[2];
    public final Path j = new Path();

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final Path f27604k = new Path();

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final boolean f27605l = true;

    public static class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final l f27606a = new l();
    }

    public l() {
        for (int i10 = 0; i10 < 4; i10++) {
            this.f27595a[i10] = new n();
            this.f27596b[i10] = new Matrix();
            this.f27597c[i10] = new Matrix();
        }
    }

    public final void a(k kVar, float[] fArr, float f10, RectF rectF, h.b bVar, Path path) {
        Matrix[] matrixArr;
        float[] fArr2;
        int i10;
        n[] nVarArr;
        Matrix[] matrixArr2;
        char c10;
        f fVar;
        d cVar;
        h0 h0Var;
        l lVar = this;
        path.rewind();
        Path path2 = lVar.f27599e;
        path2.rewind();
        Path path3 = lVar.f27600f;
        path3.rewind();
        path3.addRect(rectF, Path.Direction.CW);
        int i11 = 0;
        while (true) {
            matrixArr = lVar.f27597c;
            fArr2 = lVar.f27602h;
            i10 = 4;
            nVarArr = lVar.f27595a;
            matrixArr2 = lVar.f27596b;
            c10 = 0;
            if (i11 >= 4) {
                break;
            }
            if (fArr != null) {
                cVar = new c(fArr[i11]);
            } else if (i11 == 1) {
                cVar = kVar.f27579g;
            } else if (i11 != 2) {
                cVar = i11 != 3 ? kVar.f27578f : kVar.f27577e;
            } else {
                cVar = kVar.f27580h;
            }
            if (i11 == 1) {
                h0Var = kVar.f27575c;
            } else if (i11 != 2) {
                h0Var = i11 != 3 ? kVar.f27574b : kVar.f27573a;
            } else {
                h0Var = kVar.f27576d;
            }
            n nVar = nVarArr[i11];
            h0Var.getClass();
            h0Var.q(nVar, f10, cVar.a(rectF));
            int i12 = i11 + 1;
            float f11 = (i12 % 4) * 90;
            matrixArr2[i11].reset();
            PointF pointF = lVar.f27598d;
            if (i11 == 1) {
                pointF.set(rectF.right, rectF.bottom);
            } else if (i11 == 2) {
                pointF.set(rectF.left, rectF.bottom);
            } else if (i11 != 3) {
                pointF.set(rectF.right, rectF.top);
            } else {
                pointF.set(rectF.left, rectF.top);
            }
            matrixArr2[i11].setTranslate(pointF.x, pointF.y);
            matrixArr2[i11].preRotate(f11);
            n nVar2 = nVarArr[i11];
            fArr2[0] = nVar2.f27611c;
            fArr2[1] = nVar2.f27612d;
            matrixArr2[i11].mapPoints(fArr2);
            matrixArr[i11].reset();
            matrixArr[i11].setTranslate(fArr2[0], fArr2[1]);
            matrixArr[i11].preRotate(f11);
            i11 = i12;
        }
        char c11 = 1;
        int i13 = 0;
        while (i13 < i10) {
            n nVar3 = nVarArr[i13];
            fArr2[c10] = nVar3.f27609a;
            fArr2[c11] = nVar3.f27610b;
            matrixArr2[i13].mapPoints(fArr2);
            if (i13 == 0) {
                path.moveTo(fArr2[c10], fArr2[c11]);
            } else {
                path.lineTo(fArr2[c10], fArr2[c11]);
            }
            nVarArr[i13].b(matrixArr2[i13], path);
            if (bVar != null) {
                n nVar4 = nVarArr[i13];
                Matrix matrix = matrixArr2[i13];
                h hVar = h.this;
                BitSet bitSet = hVar.f27533e;
                nVar4.getClass();
                bitSet.set(i13, false);
                n.f[] fVarArr = hVar.f27531c;
                nVar4.a(nVar4.f27614f);
                fVarArr[i13] = new m(new ArrayList(nVar4.f27616h), new Matrix(matrix));
            }
            int i14 = i13 + 1;
            int i15 = i14 % 4;
            n nVar5 = nVarArr[i13];
            fArr2[0] = nVar5.f27611c;
            fArr2[1] = nVar5.f27612d;
            matrixArr2[i13].mapPoints(fArr2);
            n nVar6 = nVarArr[i15];
            float f12 = nVar6.f27609a;
            float[] fArr3 = lVar.f27603i;
            fArr3[0] = f12;
            fArr3[1] = nVar6.f27610b;
            matrixArr2[i15].mapPoints(fArr3);
            n[] nVarArr2 = nVarArr;
            float fMax = Math.max(((float) Math.hypot(fArr2[0] - fArr3[0], fArr2[1] - fArr3[1])) - 0.001f, 0.0f);
            n nVar7 = nVarArr2[i13];
            fArr2[0] = nVar7.f27611c;
            fArr2[1] = nVar7.f27612d;
            matrixArr2[i13].mapPoints(fArr2);
            if (i13 == 1 || i13 == 3) {
                Math.abs(rectF.centerX() - fArr2[0]);
            } else {
                Math.abs(rectF.centerY() - fArr2[1]);
            }
            n nVar8 = lVar.f27601g;
            nVar8.d(0.0f, 0.0f, 270.0f, 0.0f);
            if (i13 == 1) {
                fVar = kVar.f27582k;
            } else if (i13 != 2) {
                fVar = i13 != 3 ? kVar.j : kVar.f27581i;
            } else {
                fVar = kVar.f27583l;
            }
            fVar.getClass();
            nVar8.c(fMax, 0.0f);
            Path path4 = lVar.j;
            path4.reset();
            nVar8.b(matrixArr[i13], path4);
            if (lVar.f27605l && ((fVar instanceof g) || lVar.b(path4, i13) || lVar.b(path4, i15))) {
                path4.op(path4, path3, Path.Op.DIFFERENCE);
                fArr2[0] = nVar8.f27609a;
                c11 = 1;
                fArr2[1] = nVar8.f27610b;
                matrixArr[i13].mapPoints(fArr2);
                path2.moveTo(fArr2[0], fArr2[1]);
                nVar8.b(matrixArr[i13], path2);
            } else {
                c11 = 1;
                nVar8.b(matrixArr[i13], path);
            }
            if (bVar != null) {
                Matrix matrix2 = matrixArr[i13];
                h hVar2 = h.this;
                hVar2.f27533e.set(i13 + 4, false);
                n.f[] fVarArr2 = hVar2.f27532d;
                nVar8.a(nVar8.f27614f);
                fVarArr2[i13] = new m(new ArrayList(nVar8.f27616h), new Matrix(matrix2));
            }
            lVar = this;
            i13 = i14;
            nVarArr = nVarArr2;
            i10 = 4;
            c10 = 0;
        }
        path.close();
        path2.close();
        if (path2.isEmpty()) {
            return;
        }
        path.op(path2, Path.Op.UNION);
    }

    public final boolean b(Path path, int i10) {
        Path path2 = this.f27604k;
        path2.reset();
        this.f27595a[i10].b(this.f27596b[i10], path2);
        RectF rectF = new RectF();
        path.computeBounds(rectF, true);
        path2.computeBounds(rectF, true);
        path.op(path2, Path.Op.INTERSECT);
        path.computeBounds(rectF, true);
        return !rectF.isEmpty() || (rectF.width() > 1.0f && rectF.height() > 1.0f);
    }
}
