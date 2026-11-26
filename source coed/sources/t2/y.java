package t2;

/* JADX INFO: loaded from: classes.dex */
public final class y extends v1.k {
    @Override // v1.k
    public final String b() {
        return "UPDATE workspec SET schedule_requested_at=-1 WHERE state NOT IN (2, 3, 5)";
    }
}
