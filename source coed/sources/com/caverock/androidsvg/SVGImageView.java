package com.caverock.androidsvg;

import android.content.Context;
import android.content.res.Resources;
import android.graphics.Paint;
import android.graphics.Picture;
import android.graphics.drawable.PictureDrawable;
import android.net.Uri;
import android.os.AsyncTask;
import android.util.Log;
import android.view.View;
import android.widget.ImageView;
import java.io.ByteArrayInputStream;
import java.io.FileNotFoundException;
import java.io.IOException;
import java.io.InputStream;
import java.lang.reflect.Method;
import o3.g;
import o3.i;
import o3.j;

/* JADX INFO: loaded from: classes.dex */
public class SVGImageView extends ImageView {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final Method f9364b;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public g f9365a;

    public class a extends AsyncTask<Integer, Integer, g> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final Context f9366a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final int f9367b;

        public a(Context context, int i10) {
            this.f9366a = context;
            this.f9367b = i10;
        }

        @Override // android.os.AsyncTask
        public final g doInBackground(Integer[] numArr) {
            int i10 = this.f9367b;
            try {
                Resources resources = this.f9366a.getResources();
                j jVar = new j();
                InputStream inputStreamOpenRawResource = resources.openRawResource(i10);
                try {
                    g gVarF = jVar.f(inputStreamOpenRawResource);
                    try {
                        return gVarF;
                    } catch (IOException unused) {
                        return gVarF;
                    }
                } finally {
                    try {
                        inputStreamOpenRawResource.close();
                    } catch (IOException unused2) {
                    }
                }
            } catch (i e10) {
                Log.e("SVGImageView", String.format("Error loading resource 0x%x: %s", Integer.valueOf(i10), e10.getMessage()));
                return null;
            }
        }

        @Override // android.os.AsyncTask
        public final void onPostExecute(g gVar) {
            SVGImageView sVGImageView = SVGImageView.this;
            sVGImageView.f9365a = gVar;
            sVGImageView.a();
        }
    }

    public class b extends AsyncTask<InputStream, Integer, g> {
        public b() {
        }

        /* JADX WARN: Multi-variable type inference failed */
        /* JADX WARN: Type inference failed for: r2v1, types: [java.io.InputStream] */
        /* JADX WARN: Type inference failed for: r3v1, types: [o3.j] */
        /* JADX WARN: Type inference failed for: r6v1, types: [java.io.InputStream[]] */
        /* JADX WARN: Type inference failed for: r6v2 */
        /* JADX WARN: Type inference failed for: r6v3 */
        /* JADX WARN: Type inference failed for: r6v4, types: [java.io.InputStream] */
        /* JADX WARN: Type inference failed for: r6v5 */
        /* JADX WARN: Type inference failed for: r6v6, types: [java.io.InputStream] */
        /* JADX WARN: Type inference failed for: r6v7, types: [java.io.InputStream] */
        @Override // android.os.AsyncTask
        public final g doInBackground(InputStream[] inputStreamArr) {
            g gVarF;
            InputStream[] inputStreamArr2 = inputStreamArr;
            try {
                try {
                    gVarF = new j().f(inputStreamArr2[0]);
                    try {
                        inputStreamArr2[0].close();
                        return gVarF;
                    } catch (IOException unused) {
                        return gVarF;
                    }
                } catch (Throwable th2) {
                    try {
                        inputStreamArr2[0].close();
                    } catch (IOException unused2) {
                    }
                    throw th2;
                }
            } catch (i e10) {
                Log.e("SVGImageView", "Parse error loading URI: " + e10.getMessage());
                try {
                    inputStreamArr2 = inputStreamArr2[0];
                    inputStreamArr2.close();
                } catch (IOException unused3) {
                }
                gVarF = null;
            }
        }

        @Override // android.os.AsyncTask
        public final void onPostExecute(g gVar) {
            SVGImageView sVGImageView = SVGImageView.this;
            sVGImageView.f9365a = gVar;
            sVGImageView.a();
        }
    }

    static {
        try {
            f9364b = View.class.getMethod("setLayerType", Integer.TYPE, Paint.class);
        } catch (NoSuchMethodException unused) {
        }
    }

    private void setFromString(String str) {
        try {
            this.f9365a = new j().f(new ByteArrayInputStream(str.getBytes()));
            a();
        } catch (i unused) {
            Log.e("SVGImageView", "Could not find SVG at: " + str);
        }
    }

    /* JADX WARN: Code duplicated, block: B:14:0x0038  */
    /* JADX WARN: Code duplicated, block: B:17:0x0058  */
    /* JADX WARN: Code duplicated, block: B:19:0x005c A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:21:0x007a  */
    public final void a() {
        g.o oVar;
        Picture pictureC;
        g.o oVar2;
        g gVar = this.f9365a;
        if (gVar == null) {
            return;
        }
        g.e0 e0Var = gVar.f29335a;
        g.a aVar = e0Var.f29492o;
        g.o oVar3 = e0Var.f29433r;
        if (oVar3 != null) {
            g.c1 c1Var = oVar3.f29476b;
            g.c1 c1Var2 = g.c1.f29361e;
            if (c1Var != c1Var2 && (oVar2 = e0Var.f29434s) != null && oVar2.f29476b != c1Var2) {
                pictureC = gVar.c((int) Math.ceil(oVar3.c()), (int) Math.ceil(gVar.f29335a.f29434s.c()));
            } else if (oVar3 != null || aVar == null) {
                oVar = e0Var.f29434s;
                if (oVar != null || aVar == null) {
                    pictureC = gVar.c(512, 512);
                } else {
                    float fC = oVar.c();
                    pictureC = gVar.c((int) Math.ceil((aVar.f29340c * fC) / aVar.f29341d), (int) Math.ceil(fC));
                }
            } else {
                float fC2 = oVar3.c();
                pictureC = gVar.c((int) Math.ceil(fC2), (int) Math.ceil((aVar.f29341d * fC2) / aVar.f29340c));
            }
        } else if (oVar3 != null) {
            oVar = e0Var.f29434s;
            if (oVar != null) {
                pictureC = gVar.c(512, 512);
            } else {
                pictureC = gVar.c(512, 512);
            }
        } else {
            oVar = e0Var.f29434s;
            if (oVar != null) {
                pictureC = gVar.c(512, 512);
            } else {
                pictureC = gVar.c(512, 512);
            }
        }
        Method method = f9364b;
        if (method != null) {
            try {
                method.invoke(this, Integer.valueOf(View.class.getField("LAYER_TYPE_SOFTWARE").getInt(new View(getContext()))), null);
            } catch (Exception e10) {
                Log.w("SVGImageView", "Unexpected failure calling setLayerType", e10);
            }
        }
        setImageDrawable(new PictureDrawable(pictureC));
    }

    public void setCSS(String str) {
        throw null;
    }

    public void setImageAsset(String str) {
        try {
            new b().execute(getContext().getAssets().open(str));
        } catch (IOException unused) {
            Log.e("SVGImageView", "File not found: " + str);
        }
    }

    @Override // android.widget.ImageView
    public void setImageResource(int i10) {
        new a(getContext(), i10).execute(new Integer[0]);
    }

    @Override // android.widget.ImageView
    public void setImageURI(Uri uri) {
        try {
            new b().execute(getContext().getContentResolver().openInputStream(uri));
        } catch (FileNotFoundException unused) {
            Log.e("SVGImageView", "File not found: " + uri);
        }
    }

    public void setSVG(g gVar) {
        if (gVar == null) {
            throw new IllegalArgumentException("Null value passed to setSVG()");
        }
        this.f9365a = gVar;
        a();
    }
}
