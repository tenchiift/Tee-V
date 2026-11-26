package ff;

import java.io.IOException;
import java.io.OutputStream;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class d implements i {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f22840a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final List<g> f22841b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final String f22842c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final long f22843d;

    /* JADX WARN: Code duplicated, block: B:16:0x005d  */
    /* JADX WARN: Code duplicated, block: B:18:0x007f  */
    /* JADX WARN: Code duplicated, block: B:19:0x0081  */
    public d(String str, List<g> list) {
        long length;
        byte[] bArr;
        i iVar;
        long contentLength;
        this.f22840a = str;
        this.f22841b = list;
        this.f22842c = "multipart/form-data; boundary=".concat(str);
        List<g> list2 = list;
        long j = -1;
        if ((list2 instanceof Collection) && list2.isEmpty()) {
            List<g> list3 = this.f22841b;
            length = ((long) f.f22846b.length) + ((long) f.b(this.f22840a)) + ((long) f.f22845a.length);
            for (g gVar : list3) {
                long length2 = length + ((long) f.f22846b.length) + ((long) f.b(this.f22840a));
                bArr = f.f22845a;
                long length3 = length2 + ((long) bArr.length);
                iVar = gVar.f22847a;
                if (iVar.getContentLength() < 0) {
                    contentLength = -1;
                } else {
                    contentLength = iVar.getContentLength() + ((long) (f.b(gVar.f22848b) + bArr.length)) + ((long) bArr.length);
                }
                length = length3 + contentLength;
            }
            j = length;
        } else {
            Iterator<T> it = list2.iterator();
            while (true) {
                if (!it.hasNext()) {
                    break;
                } else if (((g) it.next()).f22847a.getContentLength() < 0) {
                }
            }
            List<g> list4 = this.f22841b;
            length = ((long) f.f22846b.length) + ((long) f.b(this.f22840a)) + ((long) f.f22845a.length);
            while (r13.hasNext()) {
                long length4 = length + ((long) f.f22846b.length) + ((long) f.b(this.f22840a));
                bArr = f.f22845a;
                long length5 = length4 + ((long) bArr.length);
                iVar = gVar.f22847a;
                if (iVar.getContentLength() < 0) {
                    contentLength = -1;
                } else {
                    contentLength = iVar.getContentLength() + ((long) (f.b(gVar.f22848b) + bArr.length)) + ((long) bArr.length);
                }
                length = length5 + contentLength;
            }
            j = length;
        }
        this.f22843d = j;
    }

    @Override // ff.i
    public final long getContentLength() {
        return this.f22843d;
    }

    @Override // ff.i
    public final String getContentType() {
        return this.f22842c;
    }

    @Override // ff.i
    public final void writeTo(OutputStream outputStream) throws IOException {
        Iterator<g> it = this.f22841b.iterator();
        while (true) {
            boolean zHasNext = it.hasNext();
            String str = this.f22840a;
            if (!zHasNext) {
                byte[] bArr = f.f22846b;
                outputStream.write(bArr);
                f.c(outputStream, str);
                outputStream.write(bArr);
                return;
            }
            g next = it.next();
            outputStream.write(f.f22846b);
            f.c(outputStream, str);
            byte[] bArr2 = f.f22845a;
            outputStream.write(bArr2);
            f.c(outputStream, next.f22848b);
            outputStream.write(bArr2);
            next.f22847a.writeTo(outputStream);
            outputStream.write(bArr2);
        }
    }
}
