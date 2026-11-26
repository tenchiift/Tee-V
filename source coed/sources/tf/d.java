package tf;

import ah.p5;
import cc.n;
import cc.r;
import dc.v;
import java.io.BufferedInputStream;
import java.io.DataInputStream;
import java.io.File;
import java.io.FileInputStream;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.concurrent.atomic.AtomicReference;
import kotlin.jvm.internal.m;

/* JADX INFO: loaded from: classes.dex */
public final class d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final m f34436a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final n f34437b = new n(new a());

    public static final class a extends m implements pc.a<AtomicReference<Map<String, ? extends Object>>> {
        public a() {
            super(0);
        }

        /* JADX WARN: Code duplicated, block: B:34:0x00c2 A[LOOP:0: B:13:0x003b->B:34:0x00c2, LOOP_END] */
        /* JADX WARN: Code duplicated, block: B:49:0x00c6 A[SYNTHETIC] */
        /* JADX WARN: Type inference failed for: r1v1, types: [kotlin.jvm.internal.m, pc.a] */
        @Override // pc.a
        public final Object invoke() {
            Map linkedHashMap;
            Object utf;
            d dVar = d.this;
            Map map = v.f21756a;
            try {
                File file = (File) dVar.f34436a.invoke();
                if (file.exists()) {
                    DataInputStream dataInputStream = new DataInputStream(new BufferedInputStream(new FileInputStream(file)));
                    try {
                        if (dataInputStream.readInt() > 1) {
                            linkedHashMap = map;
                        } else {
                            int i10 = dataInputStream.readInt();
                            linkedHashMap = new LinkedHashMap();
                            if (1 <= i10) {
                                int i11 = 1;
                                while (true) {
                                    String utf2 = dataInputStream.readUTF();
                                    int i12 = dataInputStream.readInt();
                                    switch (i12) {
                                        case 1:
                                            utf = dataInputStream.readUTF();
                                            linkedHashMap.put(utf2, utf);
                                            if (i11 != i10) {
                                                i11++;
                                            }
                                            break;
                                        case 2:
                                            utf = Boolean.valueOf(dataInputStream.readBoolean());
                                            linkedHashMap.put(utf2, utf);
                                            if (i11 != i10) {
                                                i11++;
                                            }
                                            break;
                                        case 3:
                                            utf = Integer.valueOf(dataInputStream.readInt());
                                            linkedHashMap.put(utf2, utf);
                                            if (i11 != i10) {
                                                i11++;
                                            }
                                            break;
                                        case 4:
                                            utf = Long.valueOf(dataInputStream.readLong());
                                            linkedHashMap.put(utf2, utf);
                                            if (i11 != i10) {
                                                i11++;
                                            }
                                            break;
                                        case 5:
                                            utf = Float.valueOf(dataInputStream.readFloat());
                                            linkedHashMap.put(utf2, utf);
                                            if (i11 != i10) {
                                                i11++;
                                            }
                                            break;
                                        case 6:
                                            utf = Double.valueOf(dataInputStream.readDouble());
                                            linkedHashMap.put(utf2, utf);
                                            if (i11 != i10) {
                                                i11++;
                                            }
                                            break;
                                        case 7:
                                            int i13 = dataInputStream.readInt();
                                            int i14 = dataInputStream.readInt();
                                            for (int i15 = 0; i15 < i14; i15++) {
                                                dataInputStream.readUTF();
                                                dataInputStream.readLong();
                                                dataInputStream.readUTF();
                                                dataInputStream.readUTF();
                                                dataInputStream.readLong();
                                                if (i13 == 1) {
                                                    dataInputStream.readInt();
                                                }
                                            }
                                            utf = r.f5602a;
                                            linkedHashMap.put(utf2, utf);
                                            if (i11 != i10) {
                                                i11++;
                                            }
                                            break;
                                        default:
                                            throw new IllegalArgumentException("Read unknown type " + i12 + " with key " + utf2);
                                    }
                                }
                            }
                        }
                        dataInputStream.close();
                        map = linkedHashMap;
                    } catch (Throwable th2) {
                        try {
                            throw th2;
                        } catch (Throwable th3) {
                            jd.a.c(dataInputStream, th2);
                            throw th3;
                        }
                    }
                }
            } catch (Exception unused) {
            }
            return new AtomicReference(map);
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public d(pc.a<? extends File> aVar) {
        this.f34436a = (m) aVar;
    }

    public final void a(Object obj, String str) {
        AtomicReference atomicReference = (AtomicReference) this.f34437b.getValue();
        while (true) {
            Map map = (Map) atomicReference.get();
            LinkedHashMap linkedHashMap = new LinkedHashMap(map);
            if (obj == null) {
                linkedHashMap.remove(str);
            } else {
                linkedHashMap.put(str, obj);
            }
            while (!atomicReference.compareAndSet(map, linkedHashMap)) {
                if (atomicReference.get() != map) {
                }
            }
            return;
        }
    }

    public final void b() {
        h.a(new p5(this, 11));
    }
}
