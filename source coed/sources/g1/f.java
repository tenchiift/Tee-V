package g1;

import android.text.InputFilter;
import android.text.method.PasswordTransformationMethod;
import android.text.method.TransformationMethod;
import android.util.SparseArray;
import android.widget.TextView;

/* JADX INFO: loaded from: classes.dex */
public final class f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final b f23078a;

    public static class a extends b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final TextView f23079a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final d f23080b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public boolean f23081c = true;

        public a(TextView textView) {
            this.f23079a = textView;
            this.f23080b = new d(textView);
        }

        @Override // g1.f.b
        public final InputFilter[] a(InputFilter[] inputFilterArr) {
            if (!this.f23081c) {
                SparseArray sparseArray = new SparseArray(1);
                for (int i10 = 0; i10 < inputFilterArr.length; i10++) {
                    InputFilter inputFilter = inputFilterArr[i10];
                    if (inputFilter instanceof d) {
                        sparseArray.put(i10, inputFilter);
                    }
                }
                if (sparseArray.size() == 0) {
                    return inputFilterArr;
                }
                int length = inputFilterArr.length;
                InputFilter[] inputFilterArr2 = new InputFilter[inputFilterArr.length - sparseArray.size()];
                int i11 = 0;
                for (int i12 = 0; i12 < length; i12++) {
                    if (sparseArray.indexOfKey(i12) < 0) {
                        inputFilterArr2[i11] = inputFilterArr[i12];
                        i11++;
                    }
                }
                return inputFilterArr2;
            }
            int length2 = inputFilterArr.length;
            int i13 = 0;
            while (true) {
                d dVar = this.f23080b;
                if (i13 >= length2) {
                    InputFilter[] inputFilterArr3 = new InputFilter[inputFilterArr.length + 1];
                    System.arraycopy(inputFilterArr, 0, inputFilterArr3, 0, length2);
                    inputFilterArr3[length2] = dVar;
                    return inputFilterArr3;
                }
                if (inputFilterArr[i13] == dVar) {
                    return inputFilterArr;
                }
                i13++;
            }
        }

        @Override // g1.f.b
        public final boolean b() {
            return this.f23081c;
        }

        @Override // g1.f.b
        public final void c(boolean z10) {
            if (z10) {
                TextView textView = this.f23079a;
                textView.setTransformationMethod(e(textView.getTransformationMethod()));
            }
        }

        @Override // g1.f.b
        public final void d(boolean z10) {
            this.f23081c = z10;
            TextView textView = this.f23079a;
            textView.setTransformationMethod(e(textView.getTransformationMethod()));
            textView.setFilters(a(textView.getFilters()));
        }

        @Override // g1.f.b
        public final TransformationMethod e(TransformationMethod transformationMethod) {
            if (this.f23081c) {
                return ((transformationMethod instanceof h) || (transformationMethod instanceof PasswordTransformationMethod)) ? transformationMethod : new h(transformationMethod);
            }
            return transformationMethod instanceof h ? ((h) transformationMethod).f23087a : transformationMethod;
        }
    }

    public static class b {
        public InputFilter[] a(InputFilter[] inputFilterArr) {
            throw null;
        }

        public boolean b() {
            throw null;
        }

        public void c(boolean z10) {
            throw null;
        }

        public void d(boolean z10) {
            throw null;
        }

        public TransformationMethod e(TransformationMethod transformationMethod) {
            throw null;
        }
    }

    public static class c extends b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final a f23082a;

        public c(TextView textView) {
            this.f23082a = new a(textView);
        }

        @Override // g1.f.b
        public final InputFilter[] a(InputFilter[] inputFilterArr) {
            return !(androidx.emoji2.text.d.f2649k != null) ? inputFilterArr : this.f23082a.a(inputFilterArr);
        }

        @Override // g1.f.b
        public final boolean b() {
            return this.f23082a.f23081c;
        }

        @Override // g1.f.b
        public final void c(boolean z10) {
            if (androidx.emoji2.text.d.f2649k != null) {
                this.f23082a.c(z10);
            }
        }

        @Override // g1.f.b
        public final void d(boolean z10) {
            a aVar = this.f23082a;
            if (androidx.emoji2.text.d.f2649k != null) {
                aVar.d(z10);
            } else {
                aVar.f23081c = z10;
            }
        }

        @Override // g1.f.b
        public final TransformationMethod e(TransformationMethod transformationMethod) {
            return !(androidx.emoji2.text.d.f2649k != null) ? transformationMethod : this.f23082a.e(transformationMethod);
        }
    }

    public f(TextView textView) {
        this.f23078a = new c(textView);
    }
}
