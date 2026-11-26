package com.applovin.impl;

import android.content.ClipData;
import android.content.ClipDescription;
import android.content.ComponentName;
import android.content.Intent;
import android.graphics.Rect;
import android.net.Uri;
import com.applovin.impl.sdk.utils.JsonUtils;
import com.applovin.impl.sdk.utils.StringUtils;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class m7 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final Intent f7150a = new Intent();

    public Intent a() {
        return this.f7150a;
    }

    public m7 a(String str) {
        if (StringUtils.isValidString(str)) {
            for (String str2 : str.split(",")) {
                this.f7150a.addCategory(str2);
            }
        }
        return this;
    }

    public m7 a(String str, String str2) {
        boolean zIsValidString = StringUtils.isValidString(str);
        boolean zIsValidString2 = StringUtils.isValidString(str2);
        if (zIsValidString && zIsValidString2) {
            this.f7150a.setDataAndType(Uri.parse(str), str2);
            return this;
        }
        if (zIsValidString) {
            this.f7150a.setData(Uri.parse(str));
            return this;
        }
        if (zIsValidString2) {
            this.f7150a.setType(str2);
        }
        return this;
    }

    public m7 a(String str, String str2, String str3) {
        if (StringUtils.isValidString(str)) {
            Uri uri = Uri.parse(str);
            this.f7150a.setClipData(StringUtils.isValidString(str2) ? new ClipData(new ClipDescription(StringUtils.emptyIfNull(str3), new String[]{str2}), new ClipData.Item(uri)) : ClipData.newRawUri(StringUtils.emptyIfNull(str3), uri));
        }
        return this;
    }

    public m7 b(String str) {
        if (StringUtils.isValidString(str)) {
            this.f7150a.addFlags(Integer.parseInt(str));
        }
        return this;
    }

    public m7 b(String str, String str2, String str3) {
        if (StringUtils.isValidString(str)) {
            ComponentName componentNameUnflattenFromString = ComponentName.unflattenFromString(str);
            if (componentNameUnflattenFromString != null) {
                this.f7150a.setComponent(componentNameUnflattenFromString);
                return this;
            }
        } else {
            if (StringUtils.isValidString(str2) && StringUtils.isValidString(str3)) {
                this.f7150a.setClassName(str3, str2);
                return this;
            }
            if (StringUtils.isValidString(str3)) {
                this.f7150a.setPackage(str3);
            }
        }
        return this;
    }

    public Intent c(String str) {
        Intent intentCreateChooser = Intent.createChooser(this.f7150a, StringUtils.emptyIfNull(str));
        intentCreateChooser.addFlags(this.f7150a.getFlags());
        return intentCreateChooser;
    }

    public m7 d(String str) {
        if (StringUtils.isValidString(str)) {
            this.f7150a.setAction(str);
        }
        return this;
    }

    public m7 e(String str) {
        if (StringUtils.isValidString(str)) {
            this.f7150a.putExtras(JsonUtils.toBundle(JsonUtils.jsonObjectFromJsonString(str, new JSONObject())));
        }
        return this;
    }

    public m7 f(String str) {
        if (StringUtils.isValidString(str) && p0.g()) {
            this.f7150a.setIdentifier(str);
        }
        return this;
    }

    public m7 g(String str) {
        if (StringUtils.isValidString(str)) {
            this.f7150a.setSelector(new Intent(str));
        }
        return this;
    }

    public m7 h(String str) {
        if (StringUtils.isValidString(str)) {
            String[] strArrSplit = str.split(",");
            if (strArrSplit.length == 4) {
                this.f7150a.setSourceBounds(new Rect(Integer.parseInt(strArrSplit[0]), Integer.parseInt(strArrSplit[1]), Integer.parseInt(strArrSplit[2]), Integer.parseInt(strArrSplit[3])));
            }
        }
        return this;
    }
}
