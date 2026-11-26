package f5;

/* JADX INFO: loaded from: classes.dex */
public interface d {
    I dequeueInputBuffer() throws f;

    O dequeueOutputBuffer() throws f;

    void flush();

    String getName();

    void queueInputBuffer(I i10) throws f;

    void release();
}
