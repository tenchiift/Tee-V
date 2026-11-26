package og;

import com.huawei.hms.framework.common.NetworkUtil;
import com.huawei.openalliance.ad.constant.ag;
import org.videolan.libvlc.MediaPlayer;

/* JADX INFO: loaded from: classes4.dex */
public enum i {
    Generic(3, 1034, 1, 4),
    Movies(1, 559, 3, 4),
    Children(5, 1677, 4, 4),
    Music(0, 1880, 8, 4),
    Adult(0, ag.f13172q, 2147483645, 4),
    Information(3, 910, 2, 4),
    Sports(4, 1207, 5, 4),
    Foreign(0, 56, 6, 4),
    News(0, 916, 7, 4),
    Games(0, 662, 9, 4),
    All(0, 1985, 2147483646, 4),
    Radio(0, 1080, 12, 4),
    Favorite(0, 1229, Integer.MIN_VALUE, 4),
    Recent(0, 239, -2147483647, 4),
    New(0, 1723, -2147483646, 4),
    QuickSwitch(0, 1248, NetworkUtil.UNAVAILABLE, 4),
    Fold(0, 586, 2147483644, 4),
    Tagged(0, 1272, -2147483645, 4),
    /* JADX INFO: Fake field, exist only in values array */
    Animal1(0, 1000, 0, 13),
    /* JADX INFO: Fake field, exist only in values array */
    Animal2(0, 282, 0, 13),
    /* JADX INFO: Fake field, exist only in values array */
    Animal3(0, 2309, 0, 13),
    /* JADX INFO: Fake field, exist only in values array */
    Sport1(4, 2052, 0, 12),
    /* JADX INFO: Fake field, exist only in values array */
    Sport2(4, 604, 0, 12),
    /* JADX INFO: Fake field, exist only in values array */
    Sport3(4, 606, 0, 12),
    /* JADX INFO: Fake field, exist only in values array */
    Sport4(4, 2129, 0, 12),
    /* JADX INFO: Fake field, exist only in values array */
    Sport5(4, 2090, 0, 12),
    /* JADX INFO: Fake field, exist only in values array */
    Sport6(4, 162, 0, 12),
    /* JADX INFO: Fake field, exist only in values array */
    Game1(4, 1465, 0, 12),
    /* JADX INFO: Fake field, exist only in values array */
    Fav1(0, 1230, 0, 13),
    /* JADX INFO: Fake field, exist only in values array */
    New2(0, 41, 0, 13),
    /* JADX INFO: Fake field, exist only in values array */
    Info1(3, 166, 0, 12),
    /* JADX INFO: Fake field, exist only in values array */
    Info2(3, 230, 0, 12),
    /* JADX INFO: Fake field, exist only in values array */
    Film1(1, 1292, 0, 12),
    /* JADX INFO: Fake field, exist only in values array */
    Food1(0, 601, 0, 13),
    /* JADX INFO: Fake field, exist only in values array */
    Food2(0, 603, 0, 13),
    /* JADX INFO: Fake field, exist only in values array */
    Travel1(0, 145, 0, 13),
    /* JADX INFO: Fake field, exist only in values array */
    Travel2(0, 1414, 0, 13),
    /* JADX INFO: Fake field, exist only in values array */
    Travel3(0, 2242, 0, 13),
    /* JADX INFO: Fake field, exist only in values array */
    Num1(0, 933, 0, 13),
    /* JADX INFO: Fake field, exist only in values array */
    Num2(0, 936, 0, 13),
    /* JADX INFO: Fake field, exist only in values array */
    Num3(0, 939, 0, 13),
    /* JADX INFO: Fake field, exist only in values array */
    Num4(0, 942, 0, 13),
    /* JADX INFO: Fake field, exist only in values array */
    Num5(0, 945, 0, 13),
    /* JADX INFO: Fake field, exist only in values array */
    Num6(0, 948, 0, 13),
    /* JADX INFO: Fake field, exist only in values array */
    Num7(0, 951, 0, 13),
    /* JADX INFO: Fake field, exist only in values array */
    Num8(0, 954, 0, 13),
    /* JADX INFO: Fake field, exist only in values array */
    Num9(0, 957, 0, 13),
    /* JADX INFO: Fake field, exist only in values array */
    Car1(0, MediaPlayer.Event.EncounteredError, 0, 13),
    /* JADX INFO: Fake field, exist only in values array */
    Car2(0, 1235, 0, 13),
    /* JADX INFO: Fake field, exist only in values array */
    Car3(0, MediaPlayer.Event.TimeChanged, 0, 13),
    /* JADX INFO: Fake field, exist only in values array */
    Season1(0, 1206, 0, 13),
    /* JADX INFO: Fake field, exist only in values array */
    Season2(0, 1813, 0, 13),
    /* JADX INFO: Fake field, exist only in values array */
    Season3(0, 809, 0, 13),
    /* JADX INFO: Fake field, exist only in values array */
    Season4(0, 1447, 0, 13);


    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final cc.n f29975d = new cc.n(new cg.y(10));

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f29993a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f29994b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f29995c;

    i() {
        throw null;
    }

    i(int i10, int i11, int i12, int i13) {
        i10 = (i13 & 1) != 0 ? 0 : i10;
        i12 = (i13 & 8) != 0 ? 100 : i12;
        this.f29993a = i10;
        this.f29994b = i11;
        this.f29995c = i12;
    }

    public final boolean k() {
        switch (ordinal()) {
            case 10:
            case 12:
            case 13:
            case 14:
            case 15:
            case 16:
            case 17:
                return true;
            case 11:
            default:
                return false;
        }
    }
}
