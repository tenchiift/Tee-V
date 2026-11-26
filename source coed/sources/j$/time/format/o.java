package j$.time.format;

import j$.util.Objects;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;

/* JADX INFO: loaded from: classes2.dex */
public final class o {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final b f24706f = new b(0);

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public o f24707a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final o f24708b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final List f24709c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final boolean f24710d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f24711e;

    static {
        HashMap map = new HashMap();
        map.put('G', j$.time.temporal.a.ERA);
        map.put('y', j$.time.temporal.a.YEAR_OF_ERA);
        map.put('u', j$.time.temporal.a.YEAR);
        j$.time.temporal.h hVar = j$.time.temporal.j.f24771a;
        map.put('Q', hVar);
        map.put('q', hVar);
        j$.time.temporal.a aVar = j$.time.temporal.a.MONTH_OF_YEAR;
        map.put('M', aVar);
        map.put('L', aVar);
        map.put('D', j$.time.temporal.a.DAY_OF_YEAR);
        map.put('d', j$.time.temporal.a.DAY_OF_MONTH);
        map.put('F', j$.time.temporal.a.ALIGNED_DAY_OF_WEEK_IN_MONTH);
        j$.time.temporal.a aVar2 = j$.time.temporal.a.DAY_OF_WEEK;
        map.put('E', aVar2);
        map.put('c', aVar2);
        map.put('e', aVar2);
        map.put('a', j$.time.temporal.a.AMPM_OF_DAY);
        map.put('H', j$.time.temporal.a.HOUR_OF_DAY);
        map.put('k', j$.time.temporal.a.CLOCK_HOUR_OF_DAY);
        map.put('K', j$.time.temporal.a.HOUR_OF_AMPM);
        map.put('h', j$.time.temporal.a.CLOCK_HOUR_OF_AMPM);
        map.put('m', j$.time.temporal.a.MINUTE_OF_HOUR);
        map.put('s', j$.time.temporal.a.SECOND_OF_MINUTE);
        j$.time.temporal.a aVar3 = j$.time.temporal.a.NANO_OF_SECOND;
        map.put('S', aVar3);
        map.put('A', j$.time.temporal.a.MILLI_OF_DAY);
        map.put('n', aVar3);
        map.put('N', j$.time.temporal.a.NANO_OF_DAY);
        map.put('g', j$.time.temporal.l.f24778a);
    }

    public o() {
        this.f24707a = this;
        this.f24709c = new ArrayList();
        this.f24711e = -1;
        this.f24708b = null;
        this.f24710d = false;
    }

    public o(o oVar) {
        this.f24707a = this;
        this.f24709c = new ArrayList();
        this.f24711e = -1;
        this.f24708b = oVar;
        this.f24710d = true;
    }

    public final void a(a aVar) {
        Objects.requireNonNull(aVar, "formatter");
        f fVar = aVar.f24676a;
        if (fVar.f24686b) {
            fVar = new f(fVar.f24685a, false);
        }
        b(fVar);
    }

    public final int b(g gVar) {
        Objects.requireNonNull(gVar, "pp");
        o oVar = this.f24707a;
        oVar.getClass();
        ((ArrayList) oVar.f24709c).add(gVar);
        o oVar2 = this.f24707a;
        oVar2.f24711e = -1;
        return ((ArrayList) oVar2.f24709c).size() - 1;
    }

    public final void c(char c10) {
        b(new e(c10));
    }

    public final void d(String str) {
        Objects.requireNonNull(str, "literal");
        if (str.isEmpty()) {
            return;
        }
        if (str.length() == 1) {
            b(new e(str.charAt(0)));
        } else {
            b(new m(str));
        }
    }

    public final void e(j$.time.temporal.a aVar, Map map) {
        Objects.requireNonNull(aVar, "field");
        Objects.requireNonNull(map, "textLookup");
        LinkedHashMap linkedHashMap = new LinkedHashMap(map);
        w wVar = w.FULL;
        b(new n(aVar, wVar, new c(new s(0, Collections.singletonMap(wVar, linkedHashMap)))));
    }

    public final void f(j jVar) {
        j jVarA;
        o oVar = this.f24707a;
        int i10 = oVar.f24711e;
        if (i10 < 0) {
            oVar.f24711e = b(jVar);
            return;
        }
        j jVar2 = (j) ((ArrayList) oVar.f24709c).get(i10);
        int i11 = jVar.f24691b;
        int i12 = jVar.f24692c;
        if (i11 == i12 && jVar.f24693d == v.NOT_NEGATIVE) {
            jVarA = jVar2.b(i12);
            b(jVar.a());
            this.f24707a.f24711e = i10;
        } else {
            jVarA = jVar2.a();
            this.f24707a.f24711e = b(jVar);
        }
        ((ArrayList) this.f24707a.f24709c).set(i10, jVarA);
    }

    public final void g(j$.time.temporal.q qVar, int i10) {
        Objects.requireNonNull(qVar, "field");
        if (i10 >= 1 && i10 <= 19) {
            f(new j(qVar, i10, i10, v.NOT_NEGATIVE));
        } else {
            throw new IllegalArgumentException("The width must be from 1 to 19 inclusive but was " + i10);
        }
    }

    public final void h(j$.time.temporal.q qVar, int i10, int i11, v vVar) {
        if (i10 == i11 && vVar == v.NOT_NEGATIVE) {
            g(qVar, i11);
            return;
        }
        Objects.requireNonNull(qVar, "field");
        Objects.requireNonNull(vVar, "signStyle");
        if (i10 < 1 || i10 > 19) {
            throw new IllegalArgumentException("The minimum width must be from 1 to 19 inclusive but was " + i10);
        }
        if (i11 < 1 || i11 > 19) {
            throw new IllegalArgumentException("The maximum width must be from 1 to 19 inclusive but was " + i11);
        }
        if (i11 >= i10) {
            f(new j(qVar, i10, i11, vVar));
            return;
        }
        throw new IllegalArgumentException("The maximum width must exceed or equal the minimum width but " + i11 + " < " + i10);
    }

    public final void i() {
        o oVar = this.f24707a;
        if (oVar.f24708b == null) {
            throw new IllegalStateException("Cannot call optionalEnd() as there was no previous call to optionalStart()");
        }
        if (((ArrayList) oVar.f24709c).size() <= 0) {
            this.f24707a = this.f24707a.f24708b;
            return;
        }
        o oVar2 = this.f24707a;
        f fVar = new f(oVar2.f24709c, oVar2.f24710d);
        this.f24707a = this.f24707a.f24708b;
        b(fVar);
    }

    public final void j() {
        o oVar = this.f24707a;
        oVar.f24711e = -1;
        this.f24707a = new o(oVar);
    }

    public final a k(u uVar, j$.time.chrono.m mVar) {
        return l(Locale.getDefault(), uVar, mVar);
    }

    public final a l(Locale locale, u uVar, j$.time.chrono.m mVar) {
        Objects.requireNonNull(locale, "locale");
        while (this.f24707a.f24708b != null) {
            i();
        }
        f fVar = new f(this.f24709c, false);
        t tVar = t.f24720a;
        return new a(fVar, locale, uVar, mVar);
    }
}
