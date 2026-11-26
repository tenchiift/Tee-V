package j7;

import android.os.Parcel;
import android.os.RemoteException;

/* JADX INFO: loaded from: classes.dex */
public abstract class v extends com.google.android.gms.internal.cast.o {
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
    @Override // com.google.android.gms.internal.cast.o
    public final boolean U0(int i10, Parcel parcel, Parcel parcel2) throws RemoteException {
        h<T> hVar;
        h<T> hVar2;
        h<T> hVar3;
        h<T> hVar4;
        h<T> hVar5;
        h<T> hVar6;
        h<T> hVar7;
        h<T> hVar8;
        h<T> hVar9;
        switch (i10) {
            case 1:
                z7.b bVar = new z7.b(((z) this).f25613a);
                parcel2.writeNoException();
                com.google.android.gms.internal.cast.c0.c(parcel2, bVar);
                return true;
            case 2:
                z7.a aVarE1 = z7.a.AbstractBinderC0405a.e1(parcel.readStrongBinder());
                z zVar = (z) this;
                f fVar = (f) z7.b.t1(aVarE1);
                Class<T> cls = zVar.f25614b;
                if (cls.isInstance(fVar) && (hVar = zVar.f25613a) != 0) {
                    hVar.c((f) cls.cast(fVar));
                }
                parcel2.writeNoException();
                return true;
            case 3:
                z7.a aVarE2 = z7.a.AbstractBinderC0405a.e1(parcel.readStrongBinder());
                String string = parcel.readString();
                z zVar2 = (z) this;
                f fVar2 = (f) z7.b.t1(aVarE2);
                Class<T> cls2 = zVar2.f25614b;
                if (cls2.isInstance(fVar2) && (hVar2 = zVar2.f25613a) != 0) {
                    hVar2.h((f) cls2.cast(fVar2), string);
                }
                parcel2.writeNoException();
                return true;
            case 4:
                z7.a aVarE3 = z7.a.AbstractBinderC0405a.e1(parcel.readStrongBinder());
                int i11 = parcel.readInt();
                z zVar3 = (z) this;
                f fVar3 = (f) z7.b.t1(aVarE3);
                Class<T> cls3 = zVar3.f25614b;
                if (cls3.isInstance(fVar3) && (hVar3 = zVar3.f25613a) != 0) {
                    hVar3.m((f) cls3.cast(fVar3), i11);
                }
                parcel2.writeNoException();
                return true;
            case 5:
                z7.a aVarE4 = z7.a.AbstractBinderC0405a.e1(parcel.readStrongBinder());
                z zVar4 = (z) this;
                f fVar4 = (f) z7.b.t1(aVarE4);
                Class<T> cls4 = zVar4.f25614b;
                if (cls4.isInstance(fVar4) && (hVar4 = zVar4.f25613a) != 0) {
                    hVar4.k((f) cls4.cast(fVar4));
                }
                parcel2.writeNoException();
                return true;
            case 6:
                z7.a aVarE5 = z7.a.AbstractBinderC0405a.e1(parcel.readStrongBinder());
                int i12 = parcel.readInt();
                z zVar5 = (z) this;
                f fVar5 = (f) z7.b.t1(aVarE5);
                Class<T> cls5 = zVar5.f25614b;
                if (cls5.isInstance(fVar5) && (hVar5 = zVar5.f25613a) != 0) {
                    hVar5.g((f) cls5.cast(fVar5), i12);
                }
                parcel2.writeNoException();
                return true;
            case 7:
                z7.a aVarE6 = z7.a.AbstractBinderC0405a.e1(parcel.readStrongBinder());
                String string2 = parcel.readString();
                z zVar6 = (z) this;
                f fVar6 = (f) z7.b.t1(aVarE6);
                Class<T> cls6 = zVar6.f25614b;
                if (cls6.isInstance(fVar6) && (hVar6 = zVar6.f25613a) != 0) {
                    hVar6.o((f) cls6.cast(fVar6), string2);
                }
                parcel2.writeNoException();
                return true;
            case 8:
                z7.a aVarE7 = z7.a.AbstractBinderC0405a.e1(parcel.readStrongBinder());
                int i13 = com.google.android.gms.internal.cast.c0.f10932a;
                boolean z10 = parcel.readInt() != 0;
                z zVar7 = (z) this;
                f fVar7 = (f) z7.b.t1(aVarE7);
                Class<T> cls7 = zVar7.f25614b;
                if (cls7.isInstance(fVar7) && (hVar7 = zVar7.f25613a) != 0) {
                    hVar7.j((f) cls7.cast(fVar7), z10);
                }
                parcel2.writeNoException();
                return true;
            case 9:
                z7.a aVarE8 = z7.a.AbstractBinderC0405a.e1(parcel.readStrongBinder());
                int i14 = parcel.readInt();
                z zVar8 = (z) this;
                f fVar8 = (f) z7.b.t1(aVarE8);
                Class<T> cls8 = zVar8.f25614b;
                if (cls8.isInstance(fVar8) && (hVar8 = zVar8.f25613a) != 0) {
                    hVar8.i((f) cls8.cast(fVar8), i14);
                }
                parcel2.writeNoException();
                return true;
            case 10:
                z7.a aVarE9 = z7.a.AbstractBinderC0405a.e1(parcel.readStrongBinder());
                int i15 = parcel.readInt();
                z zVar9 = (z) this;
                f fVar9 = (f) z7.b.t1(aVarE9);
                Class<T> cls9 = zVar9.f25614b;
                if (cls9.isInstance(fVar9) && (hVar9 = zVar9.f25613a) != 0) {
                    hVar9.f((f) cls9.cast(fVar9), i15);
                }
                parcel2.writeNoException();
                return true;
            case 11:
                parcel2.writeNoException();
                parcel2.writeInt(12451000);
                return true;
            default:
                return false;
        }
    }
}
