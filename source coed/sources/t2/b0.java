package t2;

import android.net.Uri;
import android.os.Build;
import java.io.ByteArrayInputStream;
import java.io.IOException;
import java.io.ObjectInputStream;

/* JADX INFO: loaded from: classes.dex */
public final class b0 {
    /* JADX WARN: Code duplicated, block: B:50:0x0058 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    public static k2.d a(byte[] bArr) throws Throwable {
        Throwable th2;
        ObjectInputStream objectInputStream;
        IOException e10;
        k2.d dVar = new k2.d();
        if (bArr != null) {
            ByteArrayInputStream byteArrayInputStream = new ByteArrayInputStream(bArr);
            ObjectInputStream objectInputStream2 = null;
            try {
                try {
                    objectInputStream = new ObjectInputStream(byteArrayInputStream);
                    try {
                        for (int i10 = objectInputStream.readInt(); i10 > 0; i10--) {
                            dVar.f26158a.add(new k2.d.a(objectInputStream.readBoolean(), Uri.parse(objectInputStream.readUTF())));
                        }
                    } catch (IOException e11) {
                        e10 = e11;
                        e10.printStackTrace();
                        if (objectInputStream != null) {
                        }
                        byteArrayInputStream.close();
                        return dVar;
                    }
                } catch (Throwable th3) {
                    th2 = th3;
                    if (0 != 0) {
                        try {
                            objectInputStream2.close();
                        } catch (IOException e12) {
                            e12.printStackTrace();
                        }
                    }
                    try {
                        byteArrayInputStream.close();
                        throw th2;
                    } catch (IOException e13) {
                        e13.printStackTrace();
                        throw th2;
                    }
                }
            } catch (IOException e14) {
                objectInputStream = null;
                e10 = e14;
            } catch (Throwable th4) {
                th2 = th4;
                if (0 != 0) {
                    objectInputStream2.close();
                }
                byteArrayInputStream.close();
                throw th2;
            }
            try {
                objectInputStream.close();
            } catch (IOException e15) {
                e15.printStackTrace();
            }
            try {
                byteArrayInputStream.close();
            } catch (IOException e16) {
                e16.printStackTrace();
            }
        }
        return dVar;
    }

    public static k2.a b(int i10) {
        if (i10 == 0) {
            return k2.a.f26144a;
        }
        if (i10 == 1) {
            return k2.a.f26145b;
        }
        throw new IllegalArgumentException(androidx.appcompat.widget.q.d(i10, "Could not convert ", " to BackoffPolicy"));
    }

    public static k2.l c(int i10) {
        if (i10 == 0) {
            return k2.l.f26175a;
        }
        if (i10 == 1) {
            return k2.l.f26176b;
        }
        if (i10 == 2) {
            return k2.l.f26177c;
        }
        if (i10 == 3) {
            return k2.l.f26178d;
        }
        if (i10 == 4) {
            return k2.l.f26179e;
        }
        if (Build.VERSION.SDK_INT < 30 || i10 != 5) {
            throw new IllegalArgumentException(androidx.appcompat.widget.q.d(i10, "Could not convert ", " to NetworkType"));
        }
        return k2.l.f26180f;
    }

    public static k2.o d(int i10) {
        if (i10 == 0) {
            return k2.o.f26185a;
        }
        if (i10 == 1) {
            return k2.o.f26186b;
        }
        throw new IllegalArgumentException(androidx.appcompat.widget.q.d(i10, "Could not convert ", " to OutOfQuotaPolicy"));
    }

    public static k2.p e(int i10) {
        if (i10 == 0) {
            return k2.p.f26188a;
        }
        if (i10 == 1) {
            return k2.p.f26189b;
        }
        if (i10 == 2) {
            return k2.p.f26190c;
        }
        if (i10 == 3) {
            return k2.p.f26191d;
        }
        if (i10 == 4) {
            return k2.p.f26192e;
        }
        if (i10 == 5) {
            return k2.p.f26193f;
        }
        throw new IllegalArgumentException(androidx.appcompat.widget.q.d(i10, "Could not convert ", " to State"));
    }

    public static int f(k2.p pVar) {
        int iOrdinal = pVar.ordinal();
        if (iOrdinal == 0) {
            return 0;
        }
        int i10 = 1;
        if (iOrdinal != 1) {
            i10 = 2;
            if (iOrdinal != 2) {
                i10 = 3;
                if (iOrdinal != 3) {
                    i10 = 4;
                    if (iOrdinal != 4) {
                        if (iOrdinal == 5) {
                            return 5;
                        }
                        throw new IllegalArgumentException("Could not convert " + pVar + " to int");
                    }
                }
            }
        }
        return i10;
    }
}
