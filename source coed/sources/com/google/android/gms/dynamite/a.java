package com.google.android.gms.dynamite;

import a8.e;
import a8.h;
import android.content.Context;
import android.database.Cursor;
import android.os.Build;
import android.os.Parcel;
import android.os.RemoteException;
import android.util.Log;
import java.lang.reflect.Field;
import t7.f;
import t7.g;

/* JADX INFO: loaded from: classes.dex */
public final class a implements DynamiteModule.b.a {
    /* JADX WARN: Code duplicated, block: B:100:0x0181  */
    /* JADX WARN: Code duplicated, block: B:46:0x00a5 A[Catch: all -> 0x0037, TryCatch #11 {all -> 0x0037, blocks: (B:9:0x0025, B:11:0x002d, B:13:0x0033, B:47:0x00ae, B:17:0x003a, B:18:0x003d, B:19:0x0041, B:21:0x0045, B:24:0x004e, B:26:0x0056, B:29:0x005d, B:36:0x0089, B:37:0x0091, B:32:0x0064, B:34:0x006a, B:35:0x007b, B:42:0x0098, B:45:0x009b, B:46:0x00a5), top: B:152:0x0025, inners: #6 }] */
    @Override // com.google.android.gms.dynamite.DynamiteModule.b.a
    public final int a(Context context, String str, boolean z10) throws DynamiteModule.a {
        Throwable th2;
        RemoteException remoteException;
        int i10;
        Cursor cursor;
        try {
            synchronized (DynamiteModule.class) {
                Boolean bool = DynamiteModule.f10865d;
                Cursor cursor2 = null;
                if (bool == null) {
                    try {
                        Field declaredField = context.getApplicationContext().getClassLoader().loadClass(DynamiteModule.DynamiteLoaderClassLoader.class.getName()).getDeclaredField("sClassLoader");
                        synchronized (declaredField.getDeclaringClass()) {
                            try {
                                ClassLoader classLoader = (ClassLoader) declaredField.get(null);
                                if (classLoader != null) {
                                    if (classLoader == ClassLoader.getSystemClassLoader()) {
                                        bool = Boolean.FALSE;
                                    } else {
                                        try {
                                            DynamiteModule.d(classLoader);
                                        } catch (DynamiteModule.a unused) {
                                        }
                                        bool = Boolean.TRUE;
                                    }
                                } else if (DynamiteModule.f10867f) {
                                    declaredField.set(null, ClassLoader.getSystemClassLoader());
                                    bool = Boolean.FALSE;
                                } else {
                                    Boolean bool2 = Boolean.TRUE;
                                    if (bool2.equals(null)) {
                                        declaredField.set(null, ClassLoader.getSystemClassLoader());
                                        bool = Boolean.FALSE;
                                    } else {
                                        try {
                                            int iB = DynamiteModule.b(context, str, z10);
                                            String str2 = DynamiteModule.f10866e;
                                            if (str2 != null && !str2.isEmpty()) {
                                                ClassLoader classLoaderP = a8.d.p();
                                                if (classLoaderP == null) {
                                                    if (Build.VERSION.SDK_INT >= 29) {
                                                        a8.b.a();
                                                        String str3 = DynamiteModule.f10866e;
                                                        g.f(str3);
                                                        classLoaderP = a8.a.a(ClassLoader.getSystemClassLoader(), str3);
                                                    } else {
                                                        String str4 = DynamiteModule.f10866e;
                                                        g.f(str4);
                                                        classLoaderP = new e(str4, ClassLoader.getSystemClassLoader());
                                                    }
                                                }
                                                DynamiteModule.d(classLoaderP);
                                                declaredField.set(null, classLoaderP);
                                                DynamiteModule.f10865d = bool2;
                                                return iB;
                                            }
                                            return iB;
                                        } catch (DynamiteModule.a unused2) {
                                            declaredField.set(null, ClassLoader.getSystemClassLoader());
                                            bool = Boolean.FALSE;
                                        }
                                    }
                                }
                                DynamiteModule.f10865d = bool;
                            } catch (Throwable th3) {
                                throw th3;
                            }
                        }
                    } catch (ClassNotFoundException | IllegalAccessException | NoSuchFieldException e10) {
                        String string = e10.toString();
                        StringBuilder sb2 = new StringBuilder(string.length() + 30);
                        sb2.append("Failed to load module via V2: ");
                        sb2.append(string);
                        Log.w("DynamiteModule", sb2.toString());
                        bool = Boolean.FALSE;
                    }
                }
                boolean z11 = false;
                if (bool.booleanValue()) {
                    try {
                        return DynamiteModule.b(context, str, z10);
                    } catch (DynamiteModule.a e11) {
                        String strValueOf = String.valueOf(e11.getMessage());
                        Log.w("DynamiteModule", strValueOf.length() != 0 ? "Failed to retrieve remote module version: ".concat(strValueOf) : new String("Failed to retrieve remote module version: "));
                        return 0;
                    }
                }
                h hVarE = DynamiteModule.e(context);
                try {
                    if (hVarE == null) {
                        return 0;
                    }
                    try {
                        Parcel parcelU0 = hVarE.U0(hVarE.e1(), 6);
                        int i11 = parcelU0.readInt();
                        parcelU0.recycle();
                        if (i11 >= 3) {
                            ThreadLocal<a8.g> threadLocal = DynamiteModule.f10869h;
                            a8.g gVar = threadLocal.get();
                            if (gVar != null && (cursor = gVar.f468a) != null) {
                                return cursor.getInt(0);
                            }
                            Cursor cursor3 = (Cursor) z7.b.t1(hVarE.w1(new z7.b(context), str, z10, ((Long) DynamiteModule.f10870i.get()).longValue()));
                            if (cursor3 != null) {
                                try {
                                    if (cursor3.moveToFirst()) {
                                        i10 = cursor3.getInt(0);
                                        if (i10 > 0) {
                                            a8.g gVar2 = threadLocal.get();
                                            if (gVar2 != null && gVar2.f468a == null) {
                                                gVar2.f468a = cursor3;
                                                z11 = true;
                                            }
                                            cursor2 = z11 ? null : cursor3;
                                        }
                                        if (cursor2 != null) {
                                            cursor2.close();
                                        }
                                    }
                                } catch (RemoteException e12) {
                                    remoteException = e12;
                                    cursor2 = cursor3;
                                    String strValueOf2 = String.valueOf(remoteException.getMessage());
                                    Log.w("DynamiteModule", strValueOf2.length() != 0 ? "Failed to retrieve remote module version: ".concat(strValueOf2) : new String("Failed to retrieve remote module version: "));
                                    if (cursor2 == null) {
                                        return 0;
                                    }
                                    cursor2.close();
                                    return 0;
                                } catch (Throwable th4) {
                                    th2 = th4;
                                    cursor2 = cursor3;
                                    if (cursor2 == null) {
                                        throw th2;
                                    }
                                    cursor2.close();
                                    throw th2;
                                }
                            }
                            Log.w("DynamiteModule", "Failed to retrieve remote module version.");
                            if (cursor3 == null) {
                                return 0;
                            }
                            cursor3.close();
                            return 0;
                        }
                        if (i11 == 2) {
                            Log.w("DynamiteModule", "IDynamite loader version = 2, no high precision latency measurement.");
                            z7.b bVar = new z7.b(context);
                            Parcel parcelE1 = hVarE.e1();
                            g8.c.b(parcelE1, bVar);
                            parcelE1.writeString(str);
                            parcelE1.writeInt(z10 ? 1 : 0);
                            Parcel parcelU1 = hVarE.U0(parcelE1, 5);
                            i10 = parcelU1.readInt();
                            parcelU1.recycle();
                        } else {
                            Log.w("DynamiteModule", "IDynamite loader version < 2, falling back to getModuleVersion2");
                            z7.b bVar2 = new z7.b(context);
                            Parcel parcelE2 = hVarE.e1();
                            g8.c.b(parcelE2, bVar2);
                            parcelE2.writeString(str);
                            parcelE2.writeInt(z10 ? 1 : 0);
                            Parcel parcelU2 = hVarE.U0(parcelE2, 3);
                            i10 = parcelU2.readInt();
                            parcelU2.recycle();
                        }
                        return i10;
                    } catch (RemoteException e13) {
                        remoteException = e13;
                    }
                } catch (Throwable th5) {
                    th2 = th5;
                }
            }
        } catch (Throwable th6) {
            try {
                g.f(context);
                throw th6;
            } catch (Exception e14) {
                Log.e("CrashUtils", "Error adding exception to DropBox!", e14);
                throw th6;
            }
        }
    }

    @Override // com.google.android.gms.dynamite.DynamiteModule.b.a
    public final int b(Context context, String str) {
        try {
            ClassLoader classLoader = context.getApplicationContext().getClassLoader();
            StringBuilder sb2 = new StringBuilder(str.length() + 61);
            sb2.append("com.google.android.gms.dynamite.descriptors.");
            sb2.append(str);
            sb2.append(".ModuleDescriptor");
            Class<?> clsLoadClass = classLoader.loadClass(sb2.toString());
            Field declaredField = clsLoadClass.getDeclaredField("MODULE_ID");
            Field declaredField2 = clsLoadClass.getDeclaredField("MODULE_VERSION");
            if (f.a(declaredField.get(null), str)) {
                return declaredField2.getInt(null);
            }
            String strValueOf = String.valueOf(declaredField.get(null));
            StringBuilder sb3 = new StringBuilder(strValueOf.length() + 51 + str.length());
            sb3.append("Module descriptor id '");
            sb3.append(strValueOf);
            sb3.append("' didn't match expected id '");
            sb3.append(str);
            sb3.append("'");
            Log.e("DynamiteModule", sb3.toString());
            return 0;
        } catch (ClassNotFoundException unused) {
            StringBuilder sb4 = new StringBuilder(str.length() + 45);
            sb4.append("Local module descriptor class for ");
            sb4.append(str);
            sb4.append(" not found.");
            Log.w("DynamiteModule", sb4.toString());
            return 0;
        } catch (Exception e10) {
            String strValueOf2 = String.valueOf(e10.getMessage());
            Log.e("DynamiteModule", strValueOf2.length() != 0 ? "Failed to load module descriptor class: ".concat(strValueOf2) : new String("Failed to load module descriptor class: "));
            return 0;
        }
    }
}
