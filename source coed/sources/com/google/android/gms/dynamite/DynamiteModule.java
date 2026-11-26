package com.google.android.gms.dynamite;

import a8.f;
import a8.g;
import a8.h;
import a8.i;
import android.content.Context;
import android.database.Cursor;
import android.net.Uri;
import android.os.IBinder;
import android.os.IInterface;
import android.util.Log;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import java.lang.reflect.InvocationTargetException;
import javax.annotation.concurrent.GuardedBy;

/* JADX INFO: loaded from: classes.dex */
public final class DynamiteModule {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    @GuardedBy("DynamiteModule.class")
    public static Boolean f10865d = null;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    @GuardedBy("DynamiteModule.class")
    public static String f10866e = null;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    @GuardedBy("DynamiteModule.class")
    public static boolean f10867f = false;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    @GuardedBy("DynamiteModule.class")
    public static int f10868g = -1;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    @GuardedBy("DynamiteModule.class")
    public static h f10871k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    @GuardedBy("DynamiteModule.class")
    public static i f10872l;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f10873a;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final ThreadLocal<g> f10869h = new ThreadLocal<>();

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final f f10870i = new f();
    public static final com.google.android.gms.dynamite.a j = new com.google.android.gms.dynamite.a();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final com.google.android.gms.dynamite.b f10863b = new com.google.android.gms.dynamite.b();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final c f10864c = new c();

    public static class DynamiteLoaderClassLoader {

        @GuardedBy("DynamiteLoaderClassLoader.class")
        public static ClassLoader sClassLoader;
    }

    public static class a extends Exception {
    }

    public interface b {

        public interface a {
            int a(Context context, String str, boolean z10) throws a;

            int b(Context context, String str);
        }

        /* JADX INFO: renamed from: com.google.android.gms.dynamite.DynamiteModule$b$b, reason: collision with other inner class name */
        public static class C0091b {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public int f10874a = 0;

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public int f10875b = 0;

            /* JADX INFO: renamed from: c, reason: collision with root package name */
            public int f10876c = 0;
        }

        C0091b a(Context context, String str, a aVar) throws a;
    }

    public DynamiteModule(Context context) {
        t7.g.f(context);
        this.f10873a = context;
    }

    /* JADX WARN: Bottom block not found for handler: all -> 0x0257 */
    /* JADX WARN: Code duplicated, block: B:101:0x01f0 A[Catch: all -> 0x012b, a -> 0x012f, RemoteException -> 0x0132, TryCatch #14 {RemoteException -> 0x0132, a -> 0x012f, all -> 0x012b, blocks: (B:50:0x0101, B:51:0x0106, B:58:0x0115, B:66:0x014a, B:68:0x0152, B:69:0x0159, B:70:0x0160, B:65:0x0135, B:73:0x0163, B:80:0x0172, B:81:0x017b, B:82:0x017c, B:83:0x0185, B:87:0x018a, B:90:0x018d, B:92:0x01b9, B:94:0x01cc, B:96:0x01d4, B:103:0x0211, B:105:0x0217, B:115:0x0238, B:116:0x023f, B:97:0x01e5, B:98:0x01ec, B:101:0x01f0, B:102:0x0201, B:117:0x0240, B:118:0x0247, B:119:0x0248, B:120:0x0251, B:124:0x0256), top: B:195:0x00b2 }] */
    /* JADX WARN: Code duplicated, block: B:102:0x0201 A[Catch: all -> 0x012b, a -> 0x012f, RemoteException -> 0x0132, TryCatch #14 {RemoteException -> 0x0132, a -> 0x012f, all -> 0x012b, blocks: (B:50:0x0101, B:51:0x0106, B:58:0x0115, B:66:0x014a, B:68:0x0152, B:69:0x0159, B:70:0x0160, B:65:0x0135, B:73:0x0163, B:80:0x0172, B:81:0x017b, B:82:0x017c, B:83:0x0185, B:87:0x018a, B:90:0x018d, B:92:0x01b9, B:94:0x01cc, B:96:0x01d4, B:103:0x0211, B:105:0x0217, B:115:0x0238, B:116:0x023f, B:97:0x01e5, B:98:0x01ec, B:101:0x01f0, B:102:0x0201, B:117:0x0240, B:118:0x0247, B:119:0x0248, B:120:0x0251, B:124:0x0256), top: B:195:0x00b2 }] */
    /* JADX WARN: Code duplicated, block: B:105:0x0217 A[Catch: all -> 0x012b, a -> 0x012f, RemoteException -> 0x0132, TRY_LEAVE, TryCatch #14 {RemoteException -> 0x0132, a -> 0x012f, all -> 0x012b, blocks: (B:50:0x0101, B:51:0x0106, B:58:0x0115, B:66:0x014a, B:68:0x0152, B:69:0x0159, B:70:0x0160, B:65:0x0135, B:73:0x0163, B:80:0x0172, B:81:0x017b, B:82:0x017c, B:83:0x0185, B:87:0x018a, B:90:0x018d, B:92:0x01b9, B:94:0x01cc, B:96:0x01d4, B:103:0x0211, B:105:0x0217, B:115:0x0238, B:116:0x023f, B:97:0x01e5, B:98:0x01ec, B:101:0x01f0, B:102:0x0201, B:117:0x0240, B:118:0x0247, B:119:0x0248, B:120:0x0251, B:124:0x0256), top: B:195:0x00b2 }] */
    /* JADX WARN: Code duplicated, block: B:108:0x0226  */
    /* JADX WARN: Code duplicated, block: B:109:0x022a  */
    /* JADX WARN: Code duplicated, block: B:112:0x0231  */
    /* JADX WARN: Code duplicated, block: B:115:0x0238 A[Catch: all -> 0x012b, a -> 0x012f, RemoteException -> 0x0132, TRY_ENTER, TryCatch #14 {RemoteException -> 0x0132, a -> 0x012f, all -> 0x012b, blocks: (B:50:0x0101, B:51:0x0106, B:58:0x0115, B:66:0x014a, B:68:0x0152, B:69:0x0159, B:70:0x0160, B:65:0x0135, B:73:0x0163, B:80:0x0172, B:81:0x017b, B:82:0x017c, B:83:0x0185, B:87:0x018a, B:90:0x018d, B:92:0x01b9, B:94:0x01cc, B:96:0x01d4, B:103:0x0211, B:105:0x0217, B:115:0x0238, B:116:0x023f, B:97:0x01e5, B:98:0x01ec, B:101:0x01f0, B:102:0x0201, B:117:0x0240, B:118:0x0247, B:119:0x0248, B:120:0x0251, B:124:0x0256), top: B:195:0x00b2 }] */
    /* JADX WARN: Code duplicated, block: B:117:0x0240 A[Catch: all -> 0x012b, a -> 0x012f, RemoteException -> 0x0132, TryCatch #14 {RemoteException -> 0x0132, a -> 0x012f, all -> 0x012b, blocks: (B:50:0x0101, B:51:0x0106, B:58:0x0115, B:66:0x014a, B:68:0x0152, B:69:0x0159, B:70:0x0160, B:65:0x0135, B:73:0x0163, B:80:0x0172, B:81:0x017b, B:82:0x017c, B:83:0x0185, B:87:0x018a, B:90:0x018d, B:92:0x01b9, B:94:0x01cc, B:96:0x01d4, B:103:0x0211, B:105:0x0217, B:115:0x0238, B:116:0x023f, B:97:0x01e5, B:98:0x01ec, B:101:0x01f0, B:102:0x0201, B:117:0x0240, B:118:0x0247, B:119:0x0248, B:120:0x0251, B:124:0x0256), top: B:195:0x00b2 }] */
    /* JADX WARN: Code duplicated, block: B:119:0x0248 A[Catch: all -> 0x012b, a -> 0x012f, RemoteException -> 0x0132, TryCatch #14 {RemoteException -> 0x0132, a -> 0x012f, all -> 0x012b, blocks: (B:50:0x0101, B:51:0x0106, B:58:0x0115, B:66:0x014a, B:68:0x0152, B:69:0x0159, B:70:0x0160, B:65:0x0135, B:73:0x0163, B:80:0x0172, B:81:0x017b, B:82:0x017c, B:83:0x0185, B:87:0x018a, B:90:0x018d, B:92:0x01b9, B:94:0x01cc, B:96:0x01d4, B:103:0x0211, B:105:0x0217, B:115:0x0238, B:116:0x023f, B:97:0x01e5, B:98:0x01ec, B:101:0x01f0, B:102:0x0201, B:117:0x0240, B:118:0x0247, B:119:0x0248, B:120:0x0251, B:124:0x0256), top: B:195:0x00b2 }] */
    /* JADX WARN: Code duplicated, block: B:144:0x0290 A[Catch: all -> 0x026d, TryCatch #8 {all -> 0x026d, blocks: (B:127:0x0259, B:131:0x0265, B:132:0x026c, B:130:0x025e, B:142:0x027e, B:144:0x0290, B:146:0x029b, B:148:0x02a2, B:150:0x02b0, B:160:0x02d0, B:161:0x02d7, B:145:0x0295, B:137:0x0272, B:138:0x0273, B:139:0x027a, B:162:0x02d8, B:163:0x02f2, B:164:0x02f3, B:165:0x0328), top: B:186:0x0075 }] */
    /* JADX WARN: Code duplicated, block: B:145:0x0295 A[Catch: all -> 0x026d, TryCatch #8 {all -> 0x026d, blocks: (B:127:0x0259, B:131:0x0265, B:132:0x026c, B:130:0x025e, B:142:0x027e, B:144:0x0290, B:146:0x029b, B:148:0x02a2, B:150:0x02b0, B:160:0x02d0, B:161:0x02d7, B:145:0x0295, B:137:0x0272, B:138:0x0273, B:139:0x027a, B:162:0x02d8, B:163:0x02f2, B:164:0x02f3, B:165:0x0328), top: B:186:0x0075 }] */
    /* JADX WARN: Code duplicated, block: B:162:0x02d8 A[Catch: all -> 0x026d, TryCatch #8 {all -> 0x026d, blocks: (B:127:0x0259, B:131:0x0265, B:132:0x026c, B:130:0x025e, B:142:0x027e, B:144:0x0290, B:146:0x029b, B:148:0x02a2, B:150:0x02b0, B:160:0x02d0, B:161:0x02d7, B:145:0x0295, B:137:0x0272, B:138:0x0273, B:139:0x027a, B:162:0x02d8, B:163:0x02f2, B:164:0x02f3, B:165:0x0328), top: B:186:0x0075 }] */
    /* JADX WARN: Code duplicated, block: B:180:0x00e5 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:187:0x00ae A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:189:0x00b3 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:20:0x0092 A[Catch: all -> 0x0084, TRY_LEAVE, TryCatch #2 {all -> 0x0084, blocks: (B:5:0x0047, B:9:0x007a, B:17:0x008c, B:20:0x0092, B:31:0x00ae), top: B:179:0x0047 }] */
    /* JADX WARN: Code duplicated, block: B:23:0x009a  */
    /* JADX WARN: Code duplicated, block: B:24:0x009e  */
    /* JADX WARN: Code duplicated, block: B:27:0x00a5  */
    /* JADX WARN: Code duplicated, block: B:30:0x00ac A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:37:0x00b8 A[Catch: all -> 0x0164, a -> 0x0168, RemoteException -> 0x016d, TRY_ENTER, TryCatch #15 {RemoteException -> 0x016d, a -> 0x0168, all -> 0x0164, blocks: (B:33:0x00b2, B:37:0x00b8, B:39:0x00be, B:40:0x00e4, B:44:0x00ea, B:46:0x00f2, B:48:0x00f6), top: B:195:0x00b2 }] */
    /* JADX WARN: Code duplicated, block: B:39:0x00be A[Catch: all -> 0x0164, a -> 0x0168, RemoteException -> 0x016d, TryCatch #15 {RemoteException -> 0x016d, a -> 0x0168, all -> 0x0164, blocks: (B:33:0x00b2, B:37:0x00b8, B:39:0x00be, B:40:0x00e4, B:44:0x00ea, B:46:0x00f2, B:48:0x00f6), top: B:195:0x00b2 }] */
    /* JADX WARN: Code duplicated, block: B:44:0x00ea A[Catch: all -> 0x0164, a -> 0x0168, RemoteException -> 0x016d, TRY_ENTER, TryCatch #15 {RemoteException -> 0x016d, a -> 0x0168, all -> 0x0164, blocks: (B:33:0x00b2, B:37:0x00b8, B:39:0x00be, B:40:0x00e4, B:44:0x00ea, B:46:0x00f2, B:48:0x00f6), top: B:195:0x00b2 }] */
    /* JADX WARN: Code duplicated, block: B:82:0x017c A[Catch: all -> 0x012b, a -> 0x012f, RemoteException -> 0x0132, TryCatch #14 {RemoteException -> 0x0132, a -> 0x012f, all -> 0x012b, blocks: (B:50:0x0101, B:51:0x0106, B:58:0x0115, B:66:0x014a, B:68:0x0152, B:69:0x0159, B:70:0x0160, B:65:0x0135, B:73:0x0163, B:80:0x0172, B:81:0x017b, B:82:0x017c, B:83:0x0185, B:87:0x018a, B:90:0x018d, B:92:0x01b9, B:94:0x01cc, B:96:0x01d4, B:103:0x0211, B:105:0x0217, B:115:0x0238, B:116:0x023f, B:97:0x01e5, B:98:0x01ec, B:101:0x01f0, B:102:0x0201, B:117:0x0240, B:118:0x0247, B:119:0x0248, B:120:0x0251, B:124:0x0256), top: B:195:0x00b2 }] */
    /* JADX WARN: Code duplicated, block: B:90:0x018d A[Catch: all -> 0x012b, a -> 0x012f, RemoteException -> 0x0132, TryCatch #14 {RemoteException -> 0x0132, a -> 0x012f, all -> 0x012b, blocks: (B:50:0x0101, B:51:0x0106, B:58:0x0115, B:66:0x014a, B:68:0x0152, B:69:0x0159, B:70:0x0160, B:65:0x0135, B:73:0x0163, B:80:0x0172, B:81:0x017b, B:82:0x017c, B:83:0x0185, B:87:0x018a, B:90:0x018d, B:92:0x01b9, B:94:0x01cc, B:96:0x01d4, B:103:0x0211, B:105:0x0217, B:115:0x0238, B:116:0x023f, B:97:0x01e5, B:98:0x01ec, B:101:0x01f0, B:102:0x0201, B:117:0x0240, B:118:0x0247, B:119:0x0248, B:120:0x0251, B:124:0x0256), top: B:195:0x00b2 }] */
    /* JADX WARN: Code duplicated, block: B:92:0x01b9 A[Catch: all -> 0x012b, a -> 0x012f, RemoteException -> 0x0132, TryCatch #14 {RemoteException -> 0x0132, a -> 0x012f, all -> 0x012b, blocks: (B:50:0x0101, B:51:0x0106, B:58:0x0115, B:66:0x014a, B:68:0x0152, B:69:0x0159, B:70:0x0160, B:65:0x0135, B:73:0x0163, B:80:0x0172, B:81:0x017b, B:82:0x017c, B:83:0x0185, B:87:0x018a, B:90:0x018d, B:92:0x01b9, B:94:0x01cc, B:96:0x01d4, B:103:0x0211, B:105:0x0217, B:115:0x0238, B:116:0x023f, B:97:0x01e5, B:98:0x01ec, B:101:0x01f0, B:102:0x0201, B:117:0x0240, B:118:0x0247, B:119:0x0248, B:120:0x0251, B:124:0x0256), top: B:195:0x00b2 }] */
    /* JADX WARN: Code duplicated, block: B:94:0x01cc A[Catch: all -> 0x012b, a -> 0x012f, RemoteException -> 0x0132, TryCatch #14 {RemoteException -> 0x0132, a -> 0x012f, all -> 0x012b, blocks: (B:50:0x0101, B:51:0x0106, B:58:0x0115, B:66:0x014a, B:68:0x0152, B:69:0x0159, B:70:0x0160, B:65:0x0135, B:73:0x0163, B:80:0x0172, B:81:0x017b, B:82:0x017c, B:83:0x0185, B:87:0x018a, B:90:0x018d, B:92:0x01b9, B:94:0x01cc, B:96:0x01d4, B:103:0x0211, B:105:0x0217, B:115:0x0238, B:116:0x023f, B:97:0x01e5, B:98:0x01ec, B:101:0x01f0, B:102:0x0201, B:117:0x0240, B:118:0x0247, B:119:0x0248, B:120:0x0251, B:124:0x0256), top: B:195:0x00b2 }] */
    /* JADX WARN: Code duplicated, block: B:96:0x01d4 A[Catch: all -> 0x012b, a -> 0x012f, RemoteException -> 0x0132, TryCatch #14 {RemoteException -> 0x0132, a -> 0x012f, all -> 0x012b, blocks: (B:50:0x0101, B:51:0x0106, B:58:0x0115, B:66:0x014a, B:68:0x0152, B:69:0x0159, B:70:0x0160, B:65:0x0135, B:73:0x0163, B:80:0x0172, B:81:0x017b, B:82:0x017c, B:83:0x0185, B:87:0x018a, B:90:0x018d, B:92:0x01b9, B:94:0x01cc, B:96:0x01d4, B:103:0x0211, B:105:0x0217, B:115:0x0238, B:116:0x023f, B:97:0x01e5, B:98:0x01ec, B:101:0x01f0, B:102:0x0201, B:117:0x0240, B:118:0x0247, B:119:0x0248, B:120:0x0251, B:124:0x0256), top: B:195:0x00b2 }] */
    /* JADX WARN: Code duplicated, block: B:97:0x01e5 A[Catch: all -> 0x012b, a -> 0x012f, RemoteException -> 0x0132, TryCatch #14 {RemoteException -> 0x0132, a -> 0x012f, all -> 0x012b, blocks: (B:50:0x0101, B:51:0x0106, B:58:0x0115, B:66:0x014a, B:68:0x0152, B:69:0x0159, B:70:0x0160, B:65:0x0135, B:73:0x0163, B:80:0x0172, B:81:0x017b, B:82:0x017c, B:83:0x0185, B:87:0x018a, B:90:0x018d, B:92:0x01b9, B:94:0x01cc, B:96:0x01d4, B:103:0x0211, B:105:0x0217, B:115:0x0238, B:116:0x023f, B:97:0x01e5, B:98:0x01ec, B:101:0x01f0, B:102:0x0201, B:117:0x0240, B:118:0x0247, B:119:0x0248, B:120:0x0251, B:124:0x0256), top: B:195:0x00b2 }] */
    /* JADX WARN: Code duplicated, block: B:99:0x01ed  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct code enable 'Show inconsistent code' option in preferences
    */
    public static com.google.android.gms.dynamite.DynamiteModule a(android.content.Context r22, com.google.android.gms.dynamite.DynamiteModule.b r23, java.lang.String r24) throws java.lang.Throwable {
        /*
            Method dump skipped, instruction units count: 842
            To view this dump change 'Code comments level' option to 'DEBUG'
        */
        throw new UnsupportedOperationException("Method not decompiled: com.google.android.gms.dynamite.DynamiteModule.a(android.content.Context, com.google.android.gms.dynamite.DynamiteModule$b, java.lang.String):com.google.android.gms.dynamite.DynamiteModule");
    }

    public static int b(Context context, String str, boolean z10) throws Throwable {
        Throwable th2;
        Exception exc;
        boolean z11;
        Cursor cursor = null;
        try {
            try {
                boolean z12 = true;
                Cursor cursorQuery = context.getContentResolver().query(new Uri.Builder().scheme("content").authority("com.google.android.gms.chimera").path(true != z10 ? "api" : "api_force_staging").appendPath(str).appendQueryParameter("requestStartTime", String.valueOf(((Long) f10870i.get()).longValue())).build(), null, null, null, null);
                if (cursorQuery != null) {
                    try {
                        if (cursorQuery.moveToFirst()) {
                            boolean z13 = false;
                            int i10 = cursorQuery.getInt(0);
                            if (i10 > 0) {
                                synchronized (DynamiteModule.class) {
                                    try {
                                        f10866e = cursorQuery.getString(2);
                                        int columnIndex = cursorQuery.getColumnIndex("loaderVersion");
                                        if (columnIndex >= 0) {
                                            f10868g = cursorQuery.getInt(columnIndex);
                                        }
                                        int columnIndex2 = cursorQuery.getColumnIndex("disableStandaloneDynamiteLoader");
                                        if (columnIndex2 >= 0) {
                                            z11 = cursorQuery.getInt(columnIndex2) != 0;
                                            f10867f = z11;
                                        } else {
                                            z11 = false;
                                        }
                                    } catch (Throwable th3) {
                                        throw th3;
                                    }
                                }
                                g gVar = f10869h.get();
                                if (gVar == null || gVar.f468a != null) {
                                    z12 = false;
                                } else {
                                    gVar.f468a = cursorQuery;
                                }
                                cursor = z12 ? null : cursorQuery;
                                z13 = z11;
                            } else {
                                cursor = cursorQuery;
                            }
                            if (z13) {
                                throw new a("forcing fallback to container DynamiteLoader impl");
                            }
                            if (cursor != null) {
                                cursor.close();
                            }
                            return i10;
                            if (exc instanceof a) {
                                throw exc;
                            }
                            throw new a("V2 version check failed", exc);
                        }
                    } catch (Exception e10) {
                        exc = e10;
                    } catch (Throwable th4) {
                        cursor = cursorQuery;
                        th2 = th4;
                        if (cursor == null) {
                            throw th2;
                        }
                        cursor.close();
                        throw th2;
                    }
                }
                Log.w("DynamiteModule", "Failed to retrieve remote module version.");
                throw new a("Failed to connect to dynamite module ContentResolver.");
            } catch (Exception e11) {
                exc = e11;
            }
        } catch (Throwable th5) {
            th2 = th5;
        }
    }

    public static DynamiteModule c(Context context, String str) {
        Log.i("DynamiteModule", str.length() != 0 ? "Selected local version of ".concat(str) : new String("Selected local version of "));
        return new DynamiteModule(context.getApplicationContext());
    }

    @GuardedBy("DynamiteModule.class")
    public static void d(ClassLoader classLoader) throws a {
        try {
            i iVar = null;
            IBinder iBinder = (IBinder) classLoader.loadClass("com.google.android.gms.dynamiteloader.DynamiteLoaderV2").getConstructor(null).newInstance(null);
            if (iBinder != null) {
                IInterface iInterfaceQueryLocalInterface = iBinder.queryLocalInterface("com.google.android.gms.dynamite.IDynamiteLoaderV2");
                iVar = iInterfaceQueryLocalInterface instanceof i ? (i) iInterfaceQueryLocalInterface : new i(iBinder, "com.google.android.gms.dynamite.IDynamiteLoaderV2");
            }
            f10872l = iVar;
        } catch (ClassNotFoundException | IllegalAccessException | InstantiationException | NoSuchMethodException | InvocationTargetException e10) {
            throw new a("Failed to instantiate dynamite loader", e10);
        }
    }

    public static h e(Context context) {
        h hVar;
        synchronized (DynamiteModule.class) {
            h hVar2 = f10871k;
            if (hVar2 != null) {
                return hVar2;
            }
            try {
                IBinder iBinder = (IBinder) context.createPackageContext(aw.gJ, 3).getClassLoader().loadClass("com.google.android.gms.chimera.container.DynamiteLoaderImpl").newInstance();
                if (iBinder == null) {
                    hVar = null;
                } else {
                    IInterface iInterfaceQueryLocalInterface = iBinder.queryLocalInterface("com.google.android.gms.dynamite.IDynamiteLoader");
                    hVar = iInterfaceQueryLocalInterface instanceof h ? (h) iInterfaceQueryLocalInterface : new h(iBinder, "com.google.android.gms.dynamite.IDynamiteLoader");
                }
                if (hVar != null) {
                    f10871k = hVar;
                    return hVar;
                }
            } catch (Exception e10) {
                String strValueOf = String.valueOf(e10.getMessage());
                Log.e("DynamiteModule", strValueOf.length() != 0 ? "Failed to load IDynamiteLoader from GmsCore: ".concat(strValueOf) : new String("Failed to load IDynamiteLoader from GmsCore: "));
            }
            return null;
        }
    }
}
