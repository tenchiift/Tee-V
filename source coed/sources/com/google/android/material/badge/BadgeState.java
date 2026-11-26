package com.google.android.material.badge;

import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.content.res.XmlResourceParser;
import android.os.Build;
import android.os.Parcel;
import android.os.Parcelable;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.util.Xml;
import d9.i;
import i9.c;
import java.io.IOException;
import java.util.Locale;
import org.iq80.snappy.SnappyFramed;
import org.xmlpull.v1.XmlPullParserException;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes.dex */
public final class BadgeState {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final State f11326a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final State f11327b = new State();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final float f11328c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final float f11329d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final float f11330e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final float f11331f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final float f11332g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final float f11333h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final int f11334i;
    public final int j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final int f11335k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f11336l;

    public static final class State implements Parcelable {
        public static final Parcelable.Creator<State> CREATOR = new a();
        public Integer A;
        public Integer B;
        public Integer C;
        public Boolean D;
        public Integer E;

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public int f11337a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public Integer f11338b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public Integer f11339c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public Integer f11340d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public Integer f11341e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public Integer f11342f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public Integer f11343g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public Integer f11344h;
        public String j;

        /* JADX INFO: renamed from: n, reason: collision with root package name */
        public Locale f11349n;

        /* JADX INFO: renamed from: o, reason: collision with root package name */
        public CharSequence f11350o;

        /* JADX INFO: renamed from: p, reason: collision with root package name */
        public CharSequence f11351p;

        /* JADX INFO: renamed from: q, reason: collision with root package name */
        public int f11352q;

        /* JADX INFO: renamed from: r, reason: collision with root package name */
        public int f11353r;

        /* JADX INFO: renamed from: s, reason: collision with root package name */
        public Integer f11354s;
        public Integer u;

        /* JADX INFO: renamed from: v, reason: collision with root package name */
        public Integer f11356v;

        /* JADX INFO: renamed from: w, reason: collision with root package name */
        public Integer f11357w;

        /* JADX INFO: renamed from: x, reason: collision with root package name */
        public Integer f11358x;

        /* JADX INFO: renamed from: y, reason: collision with root package name */
        public Integer f11359y;

        /* JADX INFO: renamed from: z, reason: collision with root package name */
        public Integer f11360z;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public int f11345i = SnappyFramed.STREAM_IDENTIFIER_FLAG;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        public int f11346k = -2;

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        public int f11347l = -2;

        /* JADX INFO: renamed from: m, reason: collision with root package name */
        public int f11348m = -2;

        /* JADX INFO: renamed from: t, reason: collision with root package name */
        public Boolean f11355t = Boolean.TRUE;

        public class a implements Parcelable.Creator<State> {
            @Override // android.os.Parcelable.Creator
            public final State createFromParcel(Parcel parcel) {
                State state = new State();
                state.f11345i = SnappyFramed.STREAM_IDENTIFIER_FLAG;
                state.f11346k = -2;
                state.f11347l = -2;
                state.f11348m = -2;
                state.f11355t = Boolean.TRUE;
                state.f11337a = parcel.readInt();
                state.f11338b = (Integer) parcel.readSerializable();
                state.f11339c = (Integer) parcel.readSerializable();
                state.f11340d = (Integer) parcel.readSerializable();
                state.f11341e = (Integer) parcel.readSerializable();
                state.f11342f = (Integer) parcel.readSerializable();
                state.f11343g = (Integer) parcel.readSerializable();
                state.f11344h = (Integer) parcel.readSerializable();
                state.f11345i = parcel.readInt();
                state.j = parcel.readString();
                state.f11346k = parcel.readInt();
                state.f11347l = parcel.readInt();
                state.f11348m = parcel.readInt();
                state.f11350o = parcel.readString();
                state.f11351p = parcel.readString();
                state.f11352q = parcel.readInt();
                state.f11354s = (Integer) parcel.readSerializable();
                state.u = (Integer) parcel.readSerializable();
                state.f11356v = (Integer) parcel.readSerializable();
                state.f11357w = (Integer) parcel.readSerializable();
                state.f11358x = (Integer) parcel.readSerializable();
                state.f11359y = (Integer) parcel.readSerializable();
                state.f11360z = (Integer) parcel.readSerializable();
                state.C = (Integer) parcel.readSerializable();
                state.A = (Integer) parcel.readSerializable();
                state.B = (Integer) parcel.readSerializable();
                state.f11355t = (Boolean) parcel.readSerializable();
                state.f11349n = (Locale) parcel.readSerializable();
                state.D = (Boolean) parcel.readSerializable();
                state.E = (Integer) parcel.readSerializable();
                return state;
            }

            @Override // android.os.Parcelable.Creator
            public final State[] newArray(int i10) {
                return new State[i10];
            }
        }

        @Override // android.os.Parcelable
        public final int describeContents() {
            return 0;
        }

        @Override // android.os.Parcelable
        public final void writeToParcel(Parcel parcel, int i10) {
            parcel.writeInt(this.f11337a);
            parcel.writeSerializable(this.f11338b);
            parcel.writeSerializable(this.f11339c);
            parcel.writeSerializable(this.f11340d);
            parcel.writeSerializable(this.f11341e);
            parcel.writeSerializable(this.f11342f);
            parcel.writeSerializable(this.f11343g);
            parcel.writeSerializable(this.f11344h);
            parcel.writeInt(this.f11345i);
            parcel.writeString(this.j);
            parcel.writeInt(this.f11346k);
            parcel.writeInt(this.f11347l);
            parcel.writeInt(this.f11348m);
            CharSequence charSequence = this.f11350o;
            parcel.writeString(charSequence != null ? charSequence.toString() : null);
            CharSequence charSequence2 = this.f11351p;
            parcel.writeString(charSequence2 != null ? charSequence2.toString() : null);
            parcel.writeInt(this.f11352q);
            parcel.writeSerializable(this.f11354s);
            parcel.writeSerializable(this.u);
            parcel.writeSerializable(this.f11356v);
            parcel.writeSerializable(this.f11357w);
            parcel.writeSerializable(this.f11358x);
            parcel.writeSerializable(this.f11359y);
            parcel.writeSerializable(this.f11360z);
            parcel.writeSerializable(this.C);
            parcel.writeSerializable(this.A);
            parcel.writeSerializable(this.B);
            parcel.writeSerializable(this.f11355t);
            parcel.writeSerializable(this.f11349n);
            parcel.writeSerializable(this.D);
            parcel.writeSerializable(this.E);
        }
    }

    public BadgeState(Context context) {
        AttributeSet attributeSet;
        int styleAttribute;
        int next;
        State state = new State();
        int i10 = state.f11337a;
        if (i10 != 0) {
            try {
                XmlResourceParser xml = context.getResources().getXml(i10);
                do {
                    next = xml.next();
                    if (next == 2) {
                        break;
                    }
                } while (next != 1);
                if (next != 2) {
                    throw new XmlPullParserException("No start tag found");
                }
                if (!TextUtils.equals(xml.getName(), "badge")) {
                    throw new XmlPullParserException("Must have a <" + ((Object) "badge") + "> start tag");
                }
                AttributeSet attributeSetAsAttributeSet = Xml.asAttributeSet(xml);
                attributeSet = attributeSetAsAttributeSet;
                styleAttribute = attributeSetAsAttributeSet.getStyleAttribute();
            } catch (IOException | XmlPullParserException e10) {
                Resources.NotFoundException notFoundException = new Resources.NotFoundException("Can't load badge resource ID #0x" + Integer.toHexString(i10));
                notFoundException.initCause(e10);
                throw notFoundException;
            }
        } else {
            attributeSet = null;
            styleAttribute = 0;
        }
        TypedArray typedArrayD = i.d(context, attributeSet, n8.a.f28926b, R.attr.badgeStyle, styleAttribute == 0 ? R.style.Widget_MaterialComponents_Badge : styleAttribute, new int[0]);
        Resources resources = context.getResources();
        this.f11328c = typedArrayD.getDimensionPixelSize(5, -1);
        this.f11334i = context.getResources().getDimensionPixelSize(R.dimen.mtrl_badge_horizontal_edge_offset);
        this.j = context.getResources().getDimensionPixelSize(R.dimen.mtrl_badge_text_horizontal_edge_offset);
        this.f11329d = typedArrayD.getDimensionPixelSize(15, -1);
        this.f11330e = typedArrayD.getDimension(13, resources.getDimension(R.dimen.m3_badge_size));
        this.f11332g = typedArrayD.getDimension(18, resources.getDimension(R.dimen.m3_badge_with_text_size));
        this.f11331f = typedArrayD.getDimension(4, resources.getDimension(R.dimen.m3_badge_size));
        this.f11333h = typedArrayD.getDimension(14, resources.getDimension(R.dimen.m3_badge_with_text_size));
        this.f11335k = typedArrayD.getInt(25, 1);
        this.f11336l = typedArrayD.getInt(2, 0);
        State state2 = this.f11327b;
        int i11 = state.f11345i;
        state2.f11345i = i11 == -2 ? SnappyFramed.STREAM_IDENTIFIER_FLAG : i11;
        int i12 = state.f11346k;
        if (i12 != -2) {
            state2.f11346k = i12;
        } else if (typedArrayD.hasValue(24)) {
            this.f11327b.f11346k = typedArrayD.getInt(24, 0);
        } else {
            this.f11327b.f11346k = -1;
        }
        String str = state.j;
        if (str != null) {
            this.f11327b.j = str;
        } else if (typedArrayD.hasValue(8)) {
            this.f11327b.j = typedArrayD.getString(8);
        }
        State state3 = this.f11327b;
        state3.f11350o = state.f11350o;
        CharSequence charSequence = state.f11351p;
        state3.f11351p = charSequence == null ? context.getString(R.string.mtrl_badge_numberless_content_description) : charSequence;
        State state4 = this.f11327b;
        int i13 = state.f11352q;
        state4.f11352q = i13 == 0 ? R.plurals.mtrl_badge_content_description : i13;
        int i14 = state.f11353r;
        state4.f11353r = i14 == 0 ? R.string.mtrl_exceed_max_badge_number_content_description : i14;
        Boolean bool = state.f11355t;
        state4.f11355t = Boolean.valueOf(bool == null || bool.booleanValue());
        State state5 = this.f11327b;
        int i15 = state.f11347l;
        state5.f11347l = i15 == -2 ? typedArrayD.getInt(22, -2) : i15;
        State state6 = this.f11327b;
        int i16 = state.f11348m;
        state6.f11348m = i16 == -2 ? typedArrayD.getInt(23, -2) : i16;
        State state7 = this.f11327b;
        Integer num = state.f11341e;
        state7.f11341e = Integer.valueOf(num == null ? typedArrayD.getResourceId(6, R.style.ShapeAppearance_M3_Sys_Shape_Corner_Full) : num.intValue());
        State state8 = this.f11327b;
        Integer num2 = state.f11342f;
        state8.f11342f = Integer.valueOf(num2 == null ? typedArrayD.getResourceId(7, 0) : num2.intValue());
        State state9 = this.f11327b;
        Integer num3 = state.f11343g;
        state9.f11343g = Integer.valueOf(num3 == null ? typedArrayD.getResourceId(16, R.style.ShapeAppearance_M3_Sys_Shape_Corner_Full) : num3.intValue());
        State state10 = this.f11327b;
        Integer num4 = state.f11344h;
        state10.f11344h = Integer.valueOf(num4 == null ? typedArrayD.getResourceId(17, 0) : num4.intValue());
        State state11 = this.f11327b;
        Integer num5 = state.f11338b;
        state11.f11338b = Integer.valueOf(num5 == null ? c.a(context, typedArrayD, 1).getDefaultColor() : num5.intValue());
        State state12 = this.f11327b;
        Integer num6 = state.f11340d;
        state12.f11340d = Integer.valueOf(num6 == null ? typedArrayD.getResourceId(9, R.style.TextAppearance_MaterialComponents_Badge) : num6.intValue());
        Integer num7 = state.f11339c;
        if (num7 != null) {
            this.f11327b.f11339c = num7;
        } else if (typedArrayD.hasValue(10)) {
            this.f11327b.f11339c = Integer.valueOf(c.a(context, typedArrayD, 10).getDefaultColor());
        } else {
            int iIntValue = this.f11327b.f11340d.intValue();
            TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(iIntValue, i.a.f24177w);
            typedArrayObtainStyledAttributes.getDimension(0, 0.0f);
            ColorStateList colorStateListA = c.a(context, typedArrayObtainStyledAttributes, 3);
            c.a(context, typedArrayObtainStyledAttributes, 4);
            c.a(context, typedArrayObtainStyledAttributes, 5);
            typedArrayObtainStyledAttributes.getInt(2, 0);
            typedArrayObtainStyledAttributes.getInt(1, 1);
            int i17 = typedArrayObtainStyledAttributes.hasValue(12) ? 12 : 10;
            typedArrayObtainStyledAttributes.getResourceId(i17, 0);
            typedArrayObtainStyledAttributes.getString(i17);
            typedArrayObtainStyledAttributes.getBoolean(14, false);
            c.a(context, typedArrayObtainStyledAttributes, 6);
            typedArrayObtainStyledAttributes.getFloat(7, 0.0f);
            typedArrayObtainStyledAttributes.getFloat(8, 0.0f);
            typedArrayObtainStyledAttributes.getFloat(9, 0.0f);
            typedArrayObtainStyledAttributes.recycle();
            TypedArray typedArrayObtainStyledAttributes2 = context.obtainStyledAttributes(iIntValue, n8.a.f28945w);
            typedArrayObtainStyledAttributes2.hasValue(0);
            typedArrayObtainStyledAttributes2.getFloat(0, 0.0f);
            if (Build.VERSION.SDK_INT >= 26) {
                typedArrayObtainStyledAttributes2.getString(typedArrayObtainStyledAttributes2.hasValue(3) ? 3 : 1);
            }
            typedArrayObtainStyledAttributes2.recycle();
            this.f11327b.f11339c = Integer.valueOf(colorStateListA.getDefaultColor());
        }
        State state13 = this.f11327b;
        Integer num8 = state.f11354s;
        state13.f11354s = Integer.valueOf(num8 == null ? typedArrayD.getInt(3, 8388661) : num8.intValue());
        State state14 = this.f11327b;
        Integer num9 = state.u;
        state14.u = Integer.valueOf(num9 == null ? typedArrayD.getDimensionPixelSize(12, resources.getDimensionPixelSize(R.dimen.mtrl_badge_long_text_horizontal_padding)) : num9.intValue());
        State state15 = this.f11327b;
        Integer num10 = state.f11356v;
        state15.f11356v = Integer.valueOf(num10 == null ? typedArrayD.getDimensionPixelSize(11, resources.getDimensionPixelSize(R.dimen.m3_badge_with_text_vertical_padding)) : num10.intValue());
        State state16 = this.f11327b;
        Integer num11 = state.f11357w;
        state16.f11357w = Integer.valueOf(num11 == null ? typedArrayD.getDimensionPixelOffset(19, 0) : num11.intValue());
        State state17 = this.f11327b;
        Integer num12 = state.f11358x;
        state17.f11358x = Integer.valueOf(num12 == null ? typedArrayD.getDimensionPixelOffset(26, 0) : num12.intValue());
        State state18 = this.f11327b;
        Integer num13 = state.f11359y;
        state18.f11359y = Integer.valueOf(num13 == null ? typedArrayD.getDimensionPixelOffset(20, state18.f11357w.intValue()) : num13.intValue());
        State state19 = this.f11327b;
        Integer num14 = state.f11360z;
        state19.f11360z = Integer.valueOf(num14 == null ? typedArrayD.getDimensionPixelOffset(27, state19.f11358x.intValue()) : num14.intValue());
        State state20 = this.f11327b;
        Integer num15 = state.C;
        state20.C = Integer.valueOf(num15 == null ? typedArrayD.getDimensionPixelOffset(21, 0) : num15.intValue());
        State state21 = this.f11327b;
        Integer num16 = state.A;
        state21.A = Integer.valueOf(num16 == null ? 0 : num16.intValue());
        State state22 = this.f11327b;
        Integer num17 = state.B;
        state22.B = Integer.valueOf(num17 == null ? 0 : num17.intValue());
        State state23 = this.f11327b;
        Boolean bool2 = state.D;
        state23.D = Boolean.valueOf(bool2 == null ? typedArrayD.getBoolean(0, false) : bool2.booleanValue());
        typedArrayD.recycle();
        Locale locale = state.f11349n;
        if (locale == null) {
            this.f11327b.f11349n = Build.VERSION.SDK_INT >= 24 ? Locale.getDefault(Locale.Category.FORMAT) : Locale.getDefault();
        } else {
            this.f11327b.f11349n = locale;
        }
        this.f11326a = state;
    }
}
