package com.google.protobuf;

import j$.util.DesugarCollections;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public abstract class v {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final a f12594a = new a();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final b f12595b = new b();

    public static final class a extends v {

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public static final Class<?> f12596c = DesugarCollections.unmodifiableList(Collections.EMPTY_LIST).getClass();

        public static <L> List<L> d(Object obj, long j, int i10) {
            List<L> listMutableCopyWithCapacity2;
            List<L> list = (List) x0.f12606c.m(obj, j);
            if (list.isEmpty()) {
                if (list instanceof LazyStringList) {
                    listMutableCopyWithCapacity2 = new LazyStringArrayList(i10);
                } else {
                    listMutableCopyWithCapacity2 = ((list instanceof l0) && (list instanceof Internal.ProtobufList)) ? ((Internal.ProtobufList) list).mutableCopyWithCapacity2(i10) : new ArrayList<>(i10);
                }
                x0.s(j, obj, listMutableCopyWithCapacity2);
                return listMutableCopyWithCapacity2;
            }
            if (f12596c.isAssignableFrom(list.getClass())) {
                ArrayList arrayList = new ArrayList(list.size() + i10);
                arrayList.addAll(list);
                x0.s(j, obj, arrayList);
                return arrayList;
            }
            if (list instanceof UnmodifiableLazyStringList) {
                LazyStringArrayList lazyStringArrayList = new LazyStringArrayList(list.size() + i10);
                lazyStringArrayList.addAll((UnmodifiableLazyStringList) list);
                x0.s(j, obj, lazyStringArrayList);
                return lazyStringArrayList;
            }
            if ((list instanceof l0) && (list instanceof Internal.ProtobufList)) {
                Internal.ProtobufList protobufList = (Internal.ProtobufList) list;
                if (!protobufList.isModifiable()) {
                    Internal.ProtobufList protobufListMutableCopyWithCapacity2 = protobufList.mutableCopyWithCapacity2(list.size() + i10);
                    x0.s(j, obj, protobufListMutableCopyWithCapacity2);
                    return protobufListMutableCopyWithCapacity2;
                }
            }
            return list;
        }

        @Override // com.google.protobuf.v
        public final void a(Object obj, long j) {
            Object objUnmodifiableList;
            List list = (List) x0.f12606c.m(obj, j);
            if (list instanceof LazyStringList) {
                objUnmodifiableList = ((LazyStringList) list).getUnmodifiableView();
            } else {
                if (f12596c.isAssignableFrom(list.getClass())) {
                    return;
                }
                if ((list instanceof l0) && (list instanceof Internal.ProtobufList)) {
                    Internal.ProtobufList protobufList = (Internal.ProtobufList) list;
                    if (protobufList.isModifiable()) {
                        protobufList.makeImmutable();
                        return;
                    }
                    return;
                }
                objUnmodifiableList = DesugarCollections.unmodifiableList(list);
            }
            x0.s(j, obj, objUnmodifiableList);
        }

        @Override // com.google.protobuf.v
        public final void b(long j, Object obj, Object obj2) {
            List list = (List) x0.f12606c.m(obj2, j);
            List listD = d(obj, j, list.size());
            int size = listD.size();
            int size2 = list.size();
            if (size > 0 && size2 > 0) {
                listD.addAll(list);
            }
            if (size > 0) {
                list = listD;
            }
            x0.s(j, obj, list);
        }

        @Override // com.google.protobuf.v
        public final <L> List<L> c(Object obj, long j) {
            return d(obj, j, 10);
        }
    }

    public static final class b extends v {
        @Override // com.google.protobuf.v
        public final void a(Object obj, long j) {
            ((Internal.ProtobufList) x0.f12606c.m(obj, j)).makeImmutable();
        }

        @Override // com.google.protobuf.v
        public final void b(long j, Object obj, Object obj2) {
            x0.e eVar = x0.f12606c;
            Internal.ProtobufList protobufListMutableCopyWithCapacity2 = (Internal.ProtobufList) eVar.m(obj, j);
            Internal.ProtobufList protobufList = (Internal.ProtobufList) eVar.m(obj2, j);
            int size = protobufListMutableCopyWithCapacity2.size();
            int size2 = protobufList.size();
            if (size > 0 && size2 > 0) {
                if (!protobufListMutableCopyWithCapacity2.isModifiable()) {
                    protobufListMutableCopyWithCapacity2 = protobufListMutableCopyWithCapacity2.mutableCopyWithCapacity2(size2 + size);
                }
                protobufListMutableCopyWithCapacity2.addAll(protobufList);
            }
            if (size > 0) {
                protobufList = protobufListMutableCopyWithCapacity2;
            }
            x0.s(j, obj, protobufList);
        }

        @Override // com.google.protobuf.v
        public final <L> List<L> c(Object obj, long j) {
            Internal.ProtobufList protobufList = (Internal.ProtobufList) x0.f12606c.m(obj, j);
            if (protobufList.isModifiable()) {
                return protobufList;
            }
            int size = protobufList.size();
            Internal.ProtobufList protobufListMutableCopyWithCapacity2 = protobufList.mutableCopyWithCapacity2(size == 0 ? 10 : size * 2);
            x0.s(j, obj, protobufListMutableCopyWithCapacity2);
            return protobufListMutableCopyWithCapacity2;
        }
    }

    public abstract void a(Object obj, long j);

    public abstract void b(long j, Object obj, Object obj2);

    public abstract <L> List<L> c(Object obj, long j);
}
