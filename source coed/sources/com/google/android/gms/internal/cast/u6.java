package com.google.android.gms.internal.cast;

import j$.util.DesugarCollections;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class u6 extends w6 {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final Class<?> f11201c = DesugarCollections.unmodifiableList(Collections.EMPTY_LIST).getClass();

    @Override // com.google.android.gms.internal.cast.w6
    public final void a(Object obj, long j) {
        Object objUnmodifiableList;
        List list = (List) p8.f11111c.m(obj, j);
        if (list instanceof t6) {
            objUnmodifiableList = ((t6) list).p();
        } else {
            if (f11201c.isAssignableFrom(list.getClass())) {
                return;
            }
            if ((list instanceof p7) && (list instanceof o6)) {
                o6 o6Var = (o6) list;
                if (o6Var.zzc()) {
                    o6Var.a0();
                    return;
                }
                return;
            }
            objUnmodifiableList = DesugarCollections.unmodifiableList(list);
        }
        p8.h(j, obj, objUnmodifiableList);
    }

    @Override // com.google.android.gms.internal.cast.w6
    public final void b(long j, Object obj, Object obj2) {
        List list;
        List list2;
        List listC;
        o8 o8Var = p8.f11111c;
        List list3 = (List) o8Var.m(obj2, j);
        int size = list3.size();
        List list4 = (List) o8Var.m(obj, j);
        if (list4.isEmpty()) {
            if (list4 instanceof t6) {
                listC = new s6(size);
            } else {
                listC = ((list4 instanceof p7) && (list4 instanceof o6)) ? ((o6) list4).c(size) : new ArrayList(size);
            }
            p8.h(j, obj, listC);
            list2 = listC;
        } else {
            if (f11201c.isAssignableFrom(list4.getClass())) {
                ArrayList arrayList = new ArrayList(list4.size() + size);
                arrayList.addAll(list4);
                p8.h(j, obj, arrayList);
                list = arrayList;
            } else if (list4 instanceof k8) {
                s6 s6Var = new s6(list4.size() + size);
                s6Var.addAll(s6Var.f11170b.size(), (k8) list4);
                p8.h(j, obj, s6Var);
                list = s6Var;
            } else if ((list4 instanceof p7) && (list4 instanceof o6)) {
                o6 o6Var = (o6) list4;
                if (!o6Var.zzc()) {
                    list2 = list4;
                    list2 = list4;
                    list2 = list4;
                    o6 o6VarC = o6Var.c(list4.size() + size);
                    p8.h(j, obj, o6VarC);
                    list2 = o6VarC;
                }
            }
            list2 = list;
        }
        list2 = list4;
        list2 = list4;
        list2 = list4;
        list2 = list4;
        list2 = list4;
        list2 = list4;
        int size2 = list2.size();
        int size3 = list3.size();
        if (size2 > 0 && size3 > 0) {
            list2.addAll(list3);
        }
        if (size2 > 0) {
            list3 = list2;
        }
        p8.h(j, obj, list3);
    }
}
