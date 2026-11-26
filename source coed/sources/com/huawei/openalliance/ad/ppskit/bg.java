package com.huawei.openalliance.ad.ppskit;

import com.huawei.openalliance.ad.ppskit.annotations.h;
import com.huawei.openalliance.ad.ppskit.utils.cs;
import java.lang.reflect.Field;

/* JADX INFO: loaded from: classes3.dex */
public class bg implements bf {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f14029a = "ValueConstraintProcessor";

    private void a(Object obj, Field field, h hVar, Class cls) throws IllegalAccessException {
        Object objValueOf;
        Field[] fieldArrA = cs.a(cls);
        Object obj2 = field.get(obj);
        for (Field field2 : fieldArrA) {
            Object obj3 = field2.get(null);
            if (obj3 != null && (obj3 == obj2 || obj3.equals(obj2))) {
                return;
            }
            if (obj3 == null && obj2 == null) {
                return;
            }
        }
        lw.c(f14029a, "%s - field %s not in constraint values, set default value", obj.getClass().getSimpleName(), field.getName());
        Class<?> type = field.getType();
        if (String.class == type) {
            objValueOf = hVar.d();
        } else if (Integer.TYPE != type && Integer.class != type) {
            return;
        } else {
            objValueOf = Integer.valueOf(hVar.c());
        }
        field.set(obj, objValueOf);
    }

    private void b(Object obj, Field field, h hVar) throws IllegalAccessException {
        int[] iArrE = hVar.e();
        if (iArrE.length != 2) {
            lw.c(f14029a, "%s - field %s the length of range constraint must be 2", obj.getClass().getSimpleName(), field.getName());
            return;
        }
        int i10 = iArrE[0];
        int i11 = iArrE[1];
        if (i11 < i10) {
            i10 = i11;
            i11 = i10;
        }
        Object obj2 = field.get(obj);
        if (obj2 instanceof Number) {
            int iIntValue = ((Number) obj2).intValue();
            if (iIntValue < i10 || iIntValue > i11) {
                lw.c(f14029a, "%s - field %s not in constraint range, set default value", obj.getClass().getSimpleName(), field.getName());
                field.set(obj, Integer.valueOf(hVar.f()));
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.bf
    public void a(Object obj, Field field, h hVar) throws IllegalAccessException {
        if (hVar.a()) {
            Class clsB = hVar.b();
            if (clsB != Void.class) {
                a(obj, field, hVar, clsB);
            } else {
                b(obj, field, hVar);
            }
        }
    }
}
