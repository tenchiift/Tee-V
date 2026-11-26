package a1;

import java.io.InputStream;
import java.io.OutputStream;

/* JADX INFO: loaded from: classes.dex */
public interface n {
    T getDefaultValue();

    Object readFrom(InputStream inputStream, gc.d<? super T> dVar);

    Object writeTo(T t10, OutputStream outputStream, gc.d<? super cc.r> dVar);
}
