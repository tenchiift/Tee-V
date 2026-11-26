package g;

import android.content.Intent;
import android.os.Bundle;
import android.util.Log;
import androidx.activity.result.ActivityResult;
import androidx.appcompat.app.r;
import androidx.lifecycle.k;
import androidx.lifecycle.p;
import ch.m;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.NoSuchElementException;

/* JADX INFO: loaded from: classes.dex */
public abstract class d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final LinkedHashMap f23040a = new LinkedHashMap();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final LinkedHashMap f23041b = new LinkedHashMap();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final LinkedHashMap f23042c = new LinkedHashMap();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final ArrayList f23043d = new ArrayList();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final transient LinkedHashMap f23044e = new LinkedHashMap();

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final LinkedHashMap f23045f = new LinkedHashMap();

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final Bundle f23046g = new Bundle();

    public static final class a<O> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final g.a<O> f23047a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final h.a<?, O> f23048b;

        public a(h.a aVar, g.a aVar2) {
            this.f23047a = aVar2;
            this.f23048b = aVar;
        }
    }

    public static final class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final k f23049a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final ArrayList f23050b = new ArrayList();

        public b(k kVar) {
            this.f23049a = kVar;
        }
    }

    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$PrimitiveArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    public final boolean a(int i10, int i11, Intent intent) {
        String str = (String) this.f23040a.get(Integer.valueOf(i10));
        if (str == null) {
            return false;
        }
        a aVar = (a) this.f23044e.get(str);
        if ((aVar != null ? aVar.f23047a : null) != null) {
            ArrayList arrayList = this.f23043d;
            if (arrayList.contains(str)) {
                aVar.f23047a.a(aVar.f23048b.c(i11, intent));
                arrayList.remove(str);
                return true;
            }
        }
        this.f23045f.remove(str);
        this.f23046g.putParcelable(str, new ActivityResult(i11, intent));
        return true;
    }

    public abstract void b(int i10, h.a aVar, Object obj);

    public final g c(String str, h.a aVar, g.a aVar2) {
        d(str);
        this.f23044e.put(str, new a(aVar, aVar2));
        LinkedHashMap linkedHashMap = this.f23045f;
        if (linkedHashMap.containsKey(str)) {
            Object obj = linkedHashMap.get(str);
            linkedHashMap.remove(str);
            aVar2.a(obj);
        }
        Bundle bundle = this.f23046g;
        ActivityResult activityResult = (ActivityResult) p0.b.a(bundle, str);
        if (activityResult != null) {
            bundle.remove(str);
            aVar2.a(aVar.c(activityResult.f1251a, activityResult.f1252b));
        }
        return new g(this, str, aVar);
    }

    public final void d(String str) {
        LinkedHashMap linkedHashMap = this.f23041b;
        if (((Integer) linkedHashMap.get(str)) != null) {
            return;
        }
        e eVar = e.f23051a;
        for (Number number : new wc.a(new wc.g(eVar, new m(eVar, 10)))) {
            Integer numValueOf = Integer.valueOf(number.intValue());
            LinkedHashMap linkedHashMap2 = this.f23040a;
            if (!linkedHashMap2.containsKey(numValueOf)) {
                int iIntValue = number.intValue();
                linkedHashMap2.put(Integer.valueOf(iIntValue), str);
                linkedHashMap.put(str, Integer.valueOf(iIntValue));
                return;
            }
        }
        throw new NoSuchElementException("Sequence contains no element matching the predicate.");
    }

    public final void e(String str) {
        Integer num;
        if (!this.f23043d.contains(str) && (num = (Integer) this.f23041b.remove(str)) != null) {
            this.f23040a.remove(num);
        }
        this.f23044e.remove(str);
        LinkedHashMap linkedHashMap = this.f23045f;
        if (linkedHashMap.containsKey(str)) {
            StringBuilder sbB = r.b("Dropping pending result for request ", str, ": ");
            sbB.append(linkedHashMap.get(str));
            Log.w("ActivityResultRegistry", sbB.toString());
            linkedHashMap.remove(str);
        }
        Bundle bundle = this.f23046g;
        if (bundle.containsKey(str)) {
            Log.w("ActivityResultRegistry", "Dropping pending result for request " + str + ": " + ((ActivityResult) p0.b.a(bundle, str)));
            bundle.remove(str);
        }
        LinkedHashMap linkedHashMap2 = this.f23042c;
        b bVar = (b) linkedHashMap2.get(str);
        if (bVar != null) {
            ArrayList arrayList = bVar.f23050b;
            int size = arrayList.size();
            int i10 = 0;
            while (i10 < size) {
                Object obj = arrayList.get(i10);
                i10++;
                bVar.f23049a.c((p) obj);
            }
            arrayList.clear();
            linkedHashMap2.remove(str);
        }
    }
}
