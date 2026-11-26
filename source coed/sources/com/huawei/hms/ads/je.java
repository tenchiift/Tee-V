package com.huawei.hms.ads;

import android.app.Activity;
import android.content.Context;
import android.text.TextUtils;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;
import com.huawei.openalliance.ad.views.PPSNativeView;
import j$.util.concurrent.ConcurrentHashMap;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public class je {
    private static final int C = 0;
    private static final String Code = "ClctCtxProcessor";
    private static je Z;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private Context f12862d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private Class<?> f12863e;
    private static final byte[] V = new byte[0];
    private static final byte[] I = new byte[0];
    private static Map<String, String[]> B = new ConcurrentHashMap();
    private int S = 0;
    private int F = 0;
    private int D = 0;
    private int L = 0;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private int f12859a = 0;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private int f12860b = 0;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private int f12861c = 100;

    private je(Context context) {
        this.f12862d = context.getApplicationContext();
        try {
            int i10 = PPSNativeView.A;
            this.f12863e = PPSNativeView.class;
        } catch (Throwable unused) {
            ex.I(Code, "init unClctViewClass error");
        }
    }

    public static je Code(Context context) {
        return I(context);
    }

    private List<String> Code(View view, int i10, int i11) {
        if (view == null) {
            return null;
        }
        ArrayList arrayList = new ArrayList();
        if (view instanceof ViewGroup) {
            int i12 = i11 + 1;
            if (i12 >= this.f12861c) {
                ex.Code(Code, "autoContentRur outer round %s ", Integer.valueOf(i12));
                return arrayList;
            }
            ViewGroup viewGroup = (ViewGroup) view;
            for (int i13 = 0; i13 < viewGroup.getChildCount(); i13++) {
                View childAt = viewGroup.getChildAt(i13);
                if (!Code(childAt)) {
                    if ((childAt instanceof TextView) && childAt.isShown()) {
                        synchronized (I) {
                            try {
                                String string = ((TextView) childAt).getText().toString();
                                int i14 = this.S;
                                if (i14 >= i10 || i14 + string.length() <= i10) {
                                    int i15 = this.S;
                                    if (i15 < i10) {
                                        this.S = i15 + string.length();
                                        if (!TextUtils.isEmpty(string)) {
                                            arrayList.add(string);
                                        }
                                    }
                                } else {
                                    this.S += string.length();
                                    int length = (string.length() - this.S) + i10;
                                    if (length > string.length()) {
                                        length = string.length();
                                    }
                                    string = string.substring(0, length);
                                    if (!TextUtils.isEmpty(string)) {
                                        arrayList.add(string);
                                    }
                                }
                            } catch (Throwable th2) {
                                throw th2;
                            }
                        }
                    }
                    if (this.S >= i10) {
                        ex.Code(Code, "autoContentSize maxSize %s", Integer.valueOf(i10));
                        return arrayList;
                    }
                    arrayList.addAll(Code(childAt, i10, i12));
                }
            }
        }
        return arrayList;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public Map<Integer, String> Code(Context context, Map<String, String> map) {
        HashMap map2 = new HashMap();
        if (!com.huawei.openalliance.ad.utils.ai.Code(map)) {
            Code(context, com.huawei.openalliance.ad.constant.w.ck, map, map2);
            Code(context, "content", map, map2);
            Code(context, com.huawei.openalliance.ad.constant.w.cl, map, map2);
            Code(context, com.huawei.openalliance.ad.constant.w.cm, map, map2);
        }
        return map2;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void Code(Activity activity, Map<Integer, String> map, int i10) {
        HashMap map2 = new HashMap();
        this.F = 0;
        this.L = 0;
        this.f12859a = 0;
        this.D = 0;
        Code(activity.getWindow().getDecorView(), map, map2, i10, this.f12860b);
        if (com.huawei.openalliance.ad.utils.ai.Code(map2)) {
            ex.Code(Code, "no get cfg, getAutoContent");
            String[] strArrCode = Code(activity, i10);
            if (strArrCode == null || strArrCode.length <= 0) {
                return;
            }
            B.put("contentAuto", strArrCode);
            return;
        }
        Code(map2, com.huawei.openalliance.ad.constant.w.ck, B);
        if (!Code(map2, "content", B)) {
            ex.Code(Code, "no get cfg content, getAutoContent");
            String[] strArrCode2 = Code(activity, i10);
            if (strArrCode2 != null && strArrCode2.length > 0) {
                B.put("contentAuto", strArrCode2);
            }
        }
        Code(map2, com.huawei.openalliance.ad.constant.w.cl, B);
        Code(map2, com.huawei.openalliance.ad.constant.w.cm, B);
    }

    private void Code(Context context, String str, Map<String, String> map, Map<Integer, String> map2) {
        List list = (List) com.huawei.openalliance.ad.utils.aa.V(map.get(str), List.class, new Class[0]);
        if (com.huawei.openalliance.ad.utils.ad.Code(list)) {
            return;
        }
        Iterator it = list.iterator();
        while (it.hasNext()) {
            int identifier = context.getResources().getIdentifier((String) it.next(), "id", context.getPackageName());
            if (identifier != 0) {
                map2.put(Integer.valueOf(identifier), str);
            }
        }
    }

    private void Code(View view, Map<Integer, String> map, Map<String, List<String>> map2, int i10, int i11) {
        int i12;
        int i13;
        if (view instanceof ViewGroup) {
            int i14 = i11 + 1;
            if (i14 >= this.f12861c) {
                ex.Code(Code, "clctCfgContentDepth outer round " + this.f12861c);
                return;
            }
            ViewGroup viewGroup = (ViewGroup) view;
            int i15 = 0;
            while (i15 < viewGroup.getChildCount()) {
                View childAt = viewGroup.getChildAt(i15);
                if (childAt instanceof TextView) {
                    int id2 = childAt.getId();
                    if (map.containsKey(Integer.valueOf(id2))) {
                        String string = ((TextView) childAt).getText().toString();
                        int length = string.length();
                        String str = map.get(Integer.valueOf(id2));
                        List<String> arrayList = map2.containsKey(str) ? map2.get(str) : new ArrayList<>();
                        str.getClass();
                        switch (str) {
                            case "category":
                                i12 = this.L;
                                i13 = length + i12;
                                this.L = i13;
                                break;
                            case "title":
                                i12 = this.D;
                                i13 = length + i12;
                                this.D = i13;
                                break;
                            case "content":
                                i12 = this.F;
                                i13 = length + i12;
                                this.F = i13;
                                break;
                            case "subcategory":
                                i12 = this.f12859a;
                                i13 = length + i12;
                                this.f12859a = i13;
                                break;
                            default:
                                i13 = 0;
                                i12 = 0;
                                break;
                        }
                        if (i12 >= i10 || i13 >= i10) {
                            if (i12 < i10 && i13 >= i10) {
                                int length2 = (string.length() + i10) - i13;
                                if (!TextUtils.isEmpty(string.substring(0, length2))) {
                                    string = string.substring(0, length2);
                                    arrayList.add(string);
                                }
                            }
                        } else if (!TextUtils.isEmpty(string)) {
                            arrayList.add(string);
                        }
                        map2.put(str, arrayList);
                    }
                }
                Map<Integer, String> map3 = map;
                Map<String, List<String>> map4 = map2;
                int i16 = i10;
                Code(childAt, map3, map4, i16, i14);
                i15++;
                map = map3;
                map2 = map4;
                i10 = i16;
            }
        }
    }

    private boolean Code(View view) {
        Class<?> cls = this.f12863e;
        return cls != null && cls.isInstance(view);
    }

    private boolean Code(Map<String, List<String>> map, String str, Map<String, String[]> map2) {
        if (!map.containsKey(str)) {
            return false;
        }
        List<String> list = map.get(str);
        if (!com.huawei.openalliance.ad.utils.ad.Code(list)) {
            map2.put(str, (String[]) list.toArray(new String[list.size()]));
            return true;
        }
        ex.Code(Code, "get %s is null " + str);
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public String[] Code(Activity activity, int i10) {
        this.S = 0;
        String[] strArr = new String[0];
        List<String> listCode = Code(activity.getWindow().getDecorView(), i10, this.f12860b);
        if (!com.huawei.openalliance.ad.utils.ad.Code(listCode)) {
            return (String[]) listCode.toArray(new String[listCode.size()]);
        }
        ex.Code(Code, "get contentAuto is null");
        return strArr;
    }

    private static je I(Context context) {
        je jeVar;
        synchronized (V) {
            try {
                if (Z == null) {
                    Z = new je(context);
                }
                jeVar = Z;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return jeVar;
    }

    public String Code() {
        if (ec.Code(this.f12862d).ae()) {
            ex.Code(Code, "get AutoContentBundle");
            return com.huawei.openalliance.ad.utils.aa.V(B);
        }
        ex.Code(Code, "get AutoContentBundle off");
        B.clear();
        return null;
    }

    public void V(final Context context) {
        com.huawei.openalliance.ad.utils.g.B(new Runnable() { // from class: com.huawei.hms.ads.je.1
            @Override // java.lang.Runnable
            public void run() {
                String str;
                try {
                    ec ecVarCode = ec.Code(context);
                    if (ecVarCode.ae()) {
                        int iN = ecVarCode.N() * 1000;
                        long jCurrentTimeMillis = System.currentTimeMillis();
                        if (jCurrentTimeMillis - ecVarCode.af() <= iN && iN != 0) {
                            ex.Code(je.Code, "collect AutoContentBundle is limited in %s ", Integer.valueOf(iN));
                            return;
                        }
                        ex.Code(je.Code, "collectAutoContentBundle");
                        ecVarCode.I(jCurrentTimeMillis);
                        Context context2 = context;
                        if (context2 instanceof Activity) {
                            Activity activity = (Activity) context2;
                            String simpleName = activity.getClass().getSimpleName();
                            ex.Code(je.Code, "getActivityInfo-name: %s", activity.getClass().getSimpleName());
                            if (!com.huawei.openalliance.ad.utils.ax.Code(simpleName)) {
                                je.B.clear();
                                je.B.put("activityName", new String[]{simpleName});
                            }
                            Map mapCode = je.this.Code(activity, ecVarCode.P());
                            int iO = ecVarCode.O();
                            if (!com.huawei.openalliance.ad.utils.ai.Code(mapCode)) {
                                je.this.Code(activity, (Map<Integer, String>) mapCode, iO);
                                return;
                            }
                            ex.Code(je.Code, "no id list, getAutoContent");
                            String[] strArrCode = je.this.Code(activity, iO);
                            if (strArrCode == null || strArrCode.length <= 0) {
                                return;
                            }
                            je.B.put("contentAuto", strArrCode);
                            return;
                        }
                        str = "getActivityInfo-name: not Activity";
                    } else {
                        je.B.clear();
                        str = "collectAutoContentBundle off";
                    }
                    ex.Code(je.Code, str);
                } catch (Throwable th2) {
                    ex.Code(je.Code, "collect AutoContentBundle error: %s", th2.getClass().getSimpleName());
                }
            }
        });
    }
}
