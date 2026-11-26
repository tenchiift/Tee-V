package kotlin.jvm.internal;

/* JADX INFO: loaded from: classes3.dex */
public final class c0 {
    public static String a(i iVar) {
        String string = iVar.getClass().getGenericInterfaces()[0].toString();
        return string.startsWith("kotlin.jvm.functions.") ? string.substring(21) : string;
    }
}
