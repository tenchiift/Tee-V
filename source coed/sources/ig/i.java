package ig;

import java.io.File;
import java.lang.reflect.Array;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class i {

    public static final class a {
        public static void a(ClassLoader classLoader, File file) {
            String[] strArr = xa.i.f36807a;
            Object obj = i.b(classLoader, ah.a.f(635655159808L, strArr)).get(classLoader);
            String strF = ah.a.f(674309865472L, strArr);
            File[] fileArr = {file};
            Field fieldB = i.b(obj, strF);
            Object[] objArr = (Object[]) fieldB.get(obj);
            Object[] objArr2 = (Object[]) Array.newInstance(objArr.getClass().getComponentType(), objArr.length + 1);
            System.arraycopy(fileArr, 0, objArr2, 0, 1);
            System.arraycopy(objArr, 0, objArr2, 1, objArr.length);
            fieldB.set(obj, objArr2);
        }
    }

    public static final class b {
        public static void a(ClassLoader classLoader, File file) {
            String[] strArr = xa.i.f36807a;
            Object obj = i.b(classLoader, ah.a.f(781684047872L, strArr)).get(classLoader);
            List list = (List) i.b(obj, ah.a.f(820338753536L, strArr)).get(obj);
            list.add(0, file);
            List list2 = (List) i.b(obj, ah.a.f(927712935936L, strArr)).get(obj);
            Method methodA = i.a(obj, ah.a.f(1060856922112L, strArr), new Class[]{List.class, File.class, List.class});
            ArrayList arrayList = new ArrayList();
            list.addAll(list2);
            Object[] objArr = (Object[]) methodA.invoke(obj, list, null, arrayList);
            Field fieldB = i.b(obj, ah.a.f(1133871366144L, strArr));
            fieldB.setAccessible(true);
            fieldB.set(obj, objArr);
        }
    }

    public static final class c {
        public static void a(ClassLoader classLoader, File file) throws IllegalAccessException, NoSuchFieldException, NoSuchMethodException {
            String[] strArr = xa.i.f36807a;
            Object obj = i.b(classLoader, ah.a.f(1516123455488L, strArr)).get(classLoader);
            List list = (List) i.b(obj, ah.a.f(1554778161152L, strArr)).get(obj);
            list.add(0, file);
            List list2 = (List) i.b(obj, ah.a.f(1662152343552L, strArr)).get(obj);
            Method methodA = i.a(obj, ah.a.f(1795296329728L, strArr), new Class[]{List.class});
            list.addAll(list2);
            Object[] objArr = (Object[]) methodA.invoke(obj, list);
            Field fieldB = i.b(obj, ah.a.f(1868310773760L, strArr));
            fieldB.setAccessible(true);
            fieldB.set(obj, objArr);
        }
    }

    public static Method a(Object obj, String str, Class[] clsArr) throws NoSuchMethodException {
        for (Class<?> superclass = obj.getClass(); superclass != null; superclass = superclass.getSuperclass()) {
            try {
                Method declaredMethod = superclass.getDeclaredMethod(str, clsArr);
                if (!declaredMethod.isAccessible()) {
                    declaredMethod.setAccessible(true);
                }
                return declaredMethod;
            } catch (NoSuchMethodException unused) {
            }
        }
        StringBuilder sb2 = new StringBuilder();
        String[] strArr = xa.i.f36807a;
        sb2.append(ah.a.f(1245540515840L, strArr));
        sb2.append(str);
        sb2.append(ah.a.f(1279900254208L, strArr));
        sb2.append(Arrays.asList(clsArr));
        sb2.append(ah.a.f(1357209665536L, strArr));
        sb2.append(obj.getClass());
        throw new NoSuchMethodException(sb2.toString());
    }

    public static Field b(Object obj, String str) throws NoSuchFieldException {
        for (Class<?> superclass = obj.getClass(); superclass != null; superclass = superclass.getSuperclass()) {
            try {
                Field declaredField = superclass.getDeclaredField(str);
                if (!declaredField.isAccessible()) {
                    declaredField.setAccessible(true);
                }
                return declaredField;
            } catch (NoSuchFieldException unused) {
            }
        }
        StringBuilder sb2 = new StringBuilder();
        String[] strArr = xa.i.f36807a;
        sb2.append(ah.a.f(1421634174976L, strArr));
        sb2.append(str);
        sb2.append(ah.a.f(1451698946048L, strArr));
        sb2.append(obj.getClass());
        throw new NoSuchFieldException(sb2.toString());
    }
}
