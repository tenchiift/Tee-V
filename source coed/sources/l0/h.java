package l0;

import android.content.Context;
import android.content.res.Resources;
import android.graphics.Typeface;
import android.net.Uri;
import android.util.Log;
import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.lang.reflect.Array;
import java.lang.reflect.Constructor;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.nio.ByteBuffer;
import java.nio.MappedByteBuffer;
import java.nio.channels.FileChannel;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class h extends m {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final Class<?> f27052a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final Constructor<?> f27053b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final Method f27054c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final Method f27055d;

    static {
        Class<?> cls;
        Method method;
        Method method2;
        Constructor<?> constructor = null;
        try {
            cls = Class.forName("android.graphics.FontFamily");
            Constructor<?> constructor2 = cls.getConstructor(null);
            Class<?> cls2 = Integer.TYPE;
            method2 = cls.getMethod("addFontWeightStyle", ByteBuffer.class, cls2, List.class, cls2, Boolean.TYPE);
            method = Typeface.class.getMethod("createFromFamiliesWithDefault", Array.newInstance(cls, 1).getClass());
            constructor = constructor2;
        } catch (ClassNotFoundException | NoSuchMethodException e10) {
            Log.e("TypefaceCompatApi24Impl", e10.getClass().getName(), e10);
            cls = null;
            method = null;
            method2 = null;
        }
        f27053b = constructor;
        f27052a = cls;
        f27054c = method2;
        f27055d = method;
    }

    public static boolean g(Object obj, ByteBuffer byteBuffer, int i10, int i11, boolean z10) {
        try {
            return ((Boolean) f27054c.invoke(obj, byteBuffer, Integer.valueOf(i10), null, Integer.valueOf(i11), Boolean.valueOf(z10))).booleanValue();
        } catch (IllegalAccessException | InvocationTargetException unused) {
            return false;
        }
    }

    public static Typeface h(Object obj) {
        try {
            Object objNewInstance = Array.newInstance(f27052a, 1);
            Array.set(objNewInstance, 0, obj);
            return (Typeface) f27055d.invoke(null, objNewInstance);
        } catch (IllegalAccessException | InvocationTargetException unused) {
            return null;
        }
    }

    @Override // l0.m
    public final Typeface a(Context context, k0.f.b bVar, Resources resources, int i10) throws IllegalAccessException, InstantiationException, InvocationTargetException {
        Object objNewInstance;
        MappedByteBuffer map;
        try {
            objNewInstance = f27053b.newInstance(null);
        } catch (IllegalAccessException | InstantiationException | InvocationTargetException unused) {
            objNewInstance = null;
        }
        if (objNewInstance != null) {
            for (k0.f.c cVar : bVar.f26105a) {
                int i11 = cVar.f26111f;
                File fileD = n.d(context);
                if (fileD != null) {
                    try {
                        if (n.b(fileD, resources, i11)) {
                            try {
                                FileInputStream fileInputStream = new FileInputStream(fileD);
                                try {
                                    FileChannel channel = fileInputStream.getChannel();
                                    map = channel.map(FileChannel.MapMode.READ_ONLY, 0L, channel.size());
                                    fileInputStream.close();
                                    fileD.delete();
                                } catch (Throwable th2) {
                                    try {
                                        fileInputStream.close();
                                    } catch (Throwable th3) {
                                        th2.addSuppressed(th3);
                                    }
                                    throw th2;
                                }
                            } catch (IOException unused2) {
                                map = null;
                            }
                        } else {
                            fileD.delete();
                        }
                        if (map != null && g(objNewInstance, map, cVar.f26110e, cVar.f26107b, cVar.f26108c)) {
                        }
                    } catch (Throwable th4) {
                        fileD.delete();
                        throw th4;
                    }
                }
                map = null;
                if (map != null) {
                }
            }
            return h(objNewInstance);
        }
        return null;
    }

    @Override // l0.m
    public final Typeface b(Context context, q0.j[] jVarArr, int i10) {
        Object objNewInstance;
        try {
            objNewInstance = f27053b.newInstance(null);
        } catch (IllegalAccessException | InstantiationException | InvocationTargetException unused) {
            objNewInstance = null;
        }
        if (objNewInstance != null) {
            v.g gVar = new v.g();
            int length = jVarArr.length;
            int i11 = 0;
            while (true) {
                if (i11 < length) {
                    q0.j jVar = jVarArr[i11];
                    Uri uri = jVar.f31117a;
                    ByteBuffer byteBufferE = (ByteBuffer) gVar.get(uri);
                    if (byteBufferE == null) {
                        byteBufferE = n.e(context, uri);
                        gVar.put(uri, byteBufferE);
                    }
                    if (byteBufferE == null || !g(objNewInstance, byteBufferE, jVar.f31118b, jVar.f31119c, jVar.f31120d)) {
                        break;
                    }
                    i11++;
                } else {
                    Typeface typefaceH = h(objNewInstance);
                    if (typefaceH == null) {
                        break;
                    }
                    return Typeface.create(typefaceH, i10);
                }
            }
        }
        return null;
    }
}
