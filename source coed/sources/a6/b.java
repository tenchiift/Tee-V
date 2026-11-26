package a6;

import com.google.android.exoplayer2.metadata.emsg.EventMessage;
import java.io.ByteArrayOutputStream;
import java.io.DataOutputStream;
import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public final class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final ByteArrayOutputStream f409a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final DataOutputStream f410b;

    public b() {
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream(512);
        this.f409a = byteArrayOutputStream;
        this.f410b = new DataOutputStream(byteArrayOutputStream);
    }

    public final byte[] a(EventMessage eventMessage) {
        DataOutputStream dataOutputStream = this.f410b;
        ByteArrayOutputStream byteArrayOutputStream = this.f409a;
        byteArrayOutputStream.reset();
        try {
            dataOutputStream.writeBytes(eventMessage.f9562a);
            dataOutputStream.writeByte(0);
            String str = eventMessage.f9563b;
            if (str == null) {
                str = "";
            }
            dataOutputStream.writeBytes(str);
            dataOutputStream.writeByte(0);
            dataOutputStream.writeLong(eventMessage.f9564c);
            dataOutputStream.writeLong(eventMessage.f9565d);
            dataOutputStream.write(eventMessage.f9566e);
            dataOutputStream.flush();
            return byteArrayOutputStream.toByteArray();
        } catch (IOException e10) {
            throw new RuntimeException(e10);
        }
    }
}
