package ag;

import android.util.Base64;
import android.util.JsonReader;
import android.util.JsonToken;
import java.io.EOFException;
import java.io.IOException;
import java.io.Reader;
import java.io.StringReader;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public final class k {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final cc.n f605a = new cc.n(new d(0));

    public static final /* synthetic */ class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final /* synthetic */ int[] f606a;

        static {
            int[] iArr = new int[JsonToken.values().length];
            try {
                iArr[JsonToken.BOOLEAN.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                iArr[JsonToken.NUMBER.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                iArr[JsonToken.STRING.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                iArr[JsonToken.BEGIN_OBJECT.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                iArr[JsonToken.BEGIN_ARRAY.ordinal()] = 5;
            } catch (NoSuchFieldError unused5) {
            }
            try {
                iArr[JsonToken.NULL.ordinal()] = 6;
            } catch (NoSuchFieldError unused6) {
            }
            f606a = iArr;
        }
    }

    public static List a(JsonReader jsonReader, pc.a aVar) throws IOException {
        try {
            jsonReader.peek();
            ArrayList arrayList = new ArrayList();
            jsonReader.beginArray();
            while (jsonReader.hasNext()) {
                arrayList.add(aVar.invoke());
            }
            jsonReader.endArray();
            return arrayList;
        } catch (EOFException unused) {
            cc.n nVar = g0.f588c;
            return dc.u.f21755a;
        }
    }

    public static String b(JsonReader jsonReader, String str, Set set) throws IOException {
        JsonToken jsonTokenPeek = jsonReader.peek();
        int i10 = jsonTokenPeek == null ? -1 : a.f606a[jsonTokenPeek.ordinal()];
        if (i10 == 4) {
            JSONObject jSONObject = new JSONObject();
            d(jsonReader, new f(0, jsonReader, jSONObject));
            return jSONObject.toString();
        }
        if (i10 == 5 || i10 == 6) {
            jsonReader.skipValue();
            return "";
        }
        String strNextString = jsonReader.nextString();
        if (str != null && set != null && !set.isEmpty() && (set.contains("*") || set.contains(str))) {
            try {
                return xc.n.l0(new String(Base64.decode(strNextString, 3), xc.a.f36811b)).toString();
            } catch (Exception e10) {
                g0.b(e10, null);
            }
        }
        return strNextString;
    }

    public static String c(JsonReader jsonReader, String str, String str2, Set set) throws IOException {
        JsonToken jsonTokenPeek = jsonReader.peek();
        return (jsonTokenPeek == null ? -1 : a.f606a[jsonTokenPeek.ordinal()]) == 5 ? dc.s.h0(a(jsonReader, new i(jsonReader, str2, set, 0)), str, null, null, null, 62) : b(jsonReader, str2, set);
    }

    public static void d(JsonReader jsonReader, pc.l lVar) {
        try {
            if (jsonReader.peek() != JsonToken.BEGIN_OBJECT) {
                cc.n nVar = g0.f588c;
                jsonReader.skipValue();
                return;
            }
            jsonReader.beginObject();
            while (jsonReader.hasNext()) {
                String strNextName = jsonReader.nextName();
                if (jsonReader.peek() == JsonToken.NULL) {
                    jsonReader.nextNull();
                } else {
                    lVar.invoke(strNextName);
                }
            }
            jsonReader.endObject();
        } catch (EOFException unused) {
            cc.n nVar2 = g0.f588c;
        }
    }

    public static JsonReader e(Reader reader) {
        JsonReader jsonReader = new JsonReader(reader);
        jsonReader.setLenient(true);
        return jsonReader;
    }

    public static JsonReader f(String str) {
        JsonReader jsonReader = new JsonReader(new StringReader(str));
        jsonReader.setLenient(true);
        return jsonReader;
    }

    public static void g(JsonReader jsonReader, pc.a aVar) throws IOException {
        try {
            jsonReader.peek();
            jsonReader.beginArray();
            while (jsonReader.hasNext()) {
                aVar.invoke();
            }
            jsonReader.endArray();
        } catch (EOFException unused) {
            cc.n nVar = g0.f588c;
        }
    }

    public static boolean h(JsonReader jsonReader) throws IOException {
        JsonToken jsonTokenPeek = jsonReader.peek();
        int i10 = jsonTokenPeek == null ? -1 : a.f606a[jsonTokenPeek.ordinal()];
        if (i10 == 1) {
            return jsonReader.nextBoolean();
        }
        if (i10 == 2) {
            return jsonReader.nextInt() != 0;
        }
        if (i10 == 3) {
            return ((List) f605a.getValue()).contains(jsonReader.nextString().toLowerCase(Locale.ROOT));
        }
        jsonReader.skipValue();
        return false;
    }

    public static Map i(String str) {
        if ((str != null ? h0.E(str) : null) == null) {
            return dc.v.f21756a;
        }
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        JsonReader jsonReaderF = f(str);
        d(jsonReaderF, new g(0, linkedHashMap, jsonReaderF));
        return linkedHashMap;
    }

    public static Map j(String str) {
        if ((str != null ? h0.E(str) : null) == null) {
            return dc.v.f21756a;
        }
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        JsonReader jsonReaderF = f(str);
        d(jsonReaderF, new e(0, linkedHashMap, jsonReaderF));
        return linkedHashMap;
    }
}
