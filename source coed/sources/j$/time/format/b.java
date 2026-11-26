package j$.time.format;

import j$.time.ZoneId;
import j$.time.x;
import j$.util.a0;
import j$.util.function.BiFunction$CC;
import j$.util.function.Function$CC;
import j$.util.stream.Collectors;
import j$.util.y;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Set;
import java.util.function.BiConsumer;
import java.util.function.BiFunction;
import java.util.function.BinaryOperator;
import java.util.function.DoubleBinaryOperator;
import java.util.function.DoubleFunction;
import java.util.function.Function;
import java.util.function.IntFunction;
import java.util.function.ObjDoubleConsumer;
import java.util.function.Supplier;
import java.util.function.ToDoubleFunction;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class b implements IntFunction, Supplier, BiConsumer, BinaryOperator, Function, DoubleBinaryOperator, ObjDoubleConsumer, DoubleFunction, ToDoubleFunction {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f24680a;

    public /* synthetic */ b(int i10) {
        this.f24680a = i10;
    }

    public Object a(j$.time.temporal.n nVar) {
        switch (this.f24680a) {
            case 0:
                ZoneId zoneId = (ZoneId) nVar.l(j$.time.temporal.r.f24781a);
                if (zoneId == null || (zoneId instanceof x)) {
                    return null;
                }
                return zoneId;
            case 1:
                return (ZoneId) nVar.l(j$.time.temporal.r.f24781a);
            case 2:
                return (j$.time.chrono.m) nVar.l(j$.time.temporal.r.f24782b);
            case 3:
                return (j$.time.temporal.s) nVar.l(j$.time.temporal.r.f24783c);
            case 4:
                j$.time.temporal.a aVar = j$.time.temporal.a.OFFSET_SECONDS;
                if (nVar.e(aVar)) {
                    return x.J(nVar.i(aVar));
                }
                return null;
            case 5:
                ZoneId zoneId2 = (ZoneId) nVar.l(j$.time.temporal.r.f24781a);
                return zoneId2 != null ? zoneId2 : (ZoneId) nVar.l(j$.time.temporal.r.f24784d);
            case 6:
                j$.time.temporal.a aVar2 = j$.time.temporal.a.EPOCH_DAY;
                if (nVar.e(aVar2)) {
                    return j$.time.f.L(nVar.w(aVar2));
                }
                return null;
            default:
                j$.time.temporal.a aVar3 = j$.time.temporal.a.NANO_OF_DAY;
                if (nVar.e(aVar3)) {
                    return j$.time.j.G(nVar.w(aVar3));
                }
                return null;
        }
    }

    @Override // java.util.function.ObjDoubleConsumer
    public void accept(Object obj, double d10) {
        switch (this.f24680a) {
            case 23:
                double[] dArr = (double[]) obj;
                dArr[2] = dArr[2] + 1.0d;
                Collectors.a(dArr, d10);
                dArr[3] = dArr[3] + d10;
                break;
            default:
                ((j$.util.x) obj).accept(d10);
                break;
        }
    }

    @Override // java.util.function.BiConsumer
    public void accept(Object obj, Object obj2) {
        switch (this.f24680a) {
            case 11:
                ((List) obj).add(obj2);
                break;
            case 18:
                ((LinkedHashSet) obj).add(obj2);
                break;
            case 19:
                ((LinkedHashSet) obj).addAll((LinkedHashSet) obj2);
                break;
            case 20:
                double[] dArr = (double[]) obj;
                double[] dArr2 = (double[]) obj2;
                Collectors.a(dArr, dArr2[0]);
                Collectors.a(dArr, dArr2[1]);
                dArr[2] = dArr[2] + dArr2[2];
                break;
            case 24:
                double[] dArr3 = (double[]) obj;
                double[] dArr4 = (double[]) obj2;
                Collectors.a(dArr3, dArr4[0]);
                Collectors.a(dArr3, dArr4[1]);
                dArr3[2] = dArr3[2] + dArr4[2];
                dArr3[3] = dArr3[3] + dArr4[3];
                break;
            default:
                ((j$.util.x) obj).a((j$.util.x) obj2);
                break;
        }
    }

    public /* synthetic */ BiConsumer andThen(BiConsumer biConsumer) {
        switch (this.f24680a) {
            case 11:
                break;
            case 18:
                break;
            case 19:
                break;
            case 20:
                break;
            case 24:
                break;
        }
        return j$.com.android.tools.r8.a.b(this, biConsumer);
    }

    public /* synthetic */ BiFunction andThen(Function function) {
        return BiFunction$CC.$default$andThen(this, function);
    }

    /* JADX INFO: renamed from: andThen, reason: collision with other method in class */
    public /* synthetic */ Function m321andThen(Function function) {
        return Function$CC.$default$andThen(this, function);
    }

    @Override // java.util.function.DoubleFunction
    public Object apply(double d10) {
        return Double.valueOf(d10);
    }

    @Override // java.util.function.IntFunction
    public Object apply(int i10) {
        switch (this.f24680a) {
            case 8:
                return new Object[i10];
            default:
                return new Double[i10];
        }
    }

    @Override // java.util.function.Function
    public Object apply(Object obj) {
        Set set = Collectors.f25016a;
        return obj;
    }

    @Override // java.util.function.BiFunction
    public Object apply(Object obj, Object obj2) {
        List list = (List) obj;
        Set set = Collectors.f25016a;
        list.addAll((List) obj2);
        return list;
    }

    @Override // java.util.function.DoubleBinaryOperator
    public double applyAsDouble(double d10, double d11) {
        return Math.min(d10, d11);
    }

    @Override // java.util.function.ToDoubleFunction
    public double applyAsDouble(Object obj) {
        return ((Double) obj).doubleValue();
    }

    public /* synthetic */ Function compose(Function function) {
        return Function$CC.$default$compose(this, function);
    }

    @Override // java.util.function.Supplier
    public Object get() {
        switch (this.f24680a) {
            case 9:
                return new j$.util.x();
            case 10:
                return new ArrayList();
            case 11:
            case 14:
            case 15:
            default:
                return new double[4];
            case 12:
                return new y();
            case 13:
                return new a0();
            case 16:
                return new HashMap();
            case 17:
                return new LinkedHashSet();
        }
    }

    public String toString() {
        switch (this.f24680a) {
            case 1:
                return "ZoneId";
            case 2:
                return "Chronology";
            case 3:
                return "Precision";
            case 4:
                return "ZoneOffset";
            case 5:
                return "Zone";
            case 6:
                return "LocalDate";
            case 7:
                return "LocalTime";
            default:
                return super.toString();
        }
    }
}
