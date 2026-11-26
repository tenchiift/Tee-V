###### Class com.ctc.wstx.shaded.msv_core.datatype.xsd.datetime.Util (com.ctc.wstx.shaded.msv_core.datatype.xsd.datetime.Util)
.class Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/Util;
.super Ljava/lang/Object;


# static fields
.field private static final dayInMonth:[I

.field protected static final decimal0:Ljava/math/BigDecimal;

.field protected static final int0:Ljava/lang/Integer;

.field protected static final the10:Ljava/math/BigInteger;

.field protected static final the100:Ljava/math/BigInteger;

.field protected static final the12:Ljava/math/BigInteger;

.field protected static final the210379680:Ljava/math/BigInteger;

.field protected static final the24:Ljava/math/BigInteger;

.field protected static final the4:Ljava/math/BigInteger;

.field protected static final the400:Ljava/math/BigInteger;

.field protected static final the60:Ljava/math/BigInteger;

.field protected static timeZoneNeg14:Ljava/util/TimeZone;

.field protected static timeZonePos14:Ljava/util/TimeZone;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    new-instance v0, Ljava/math/BigInteger;

    const-string v1, "4"

    invoke-direct {v0, v1}, Ljava/math/BigInteger;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/Util;->the4:Ljava/math/BigInteger;

    new-instance v0, Ljava/math/BigInteger;

    const-string v1, "10"

    invoke-direct {v0, v1}, Ljava/math/BigInteger;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/Util;->the10:Ljava/math/BigInteger;

    new-instance v0, Ljava/math/BigInteger;

    const-string v1, "12"

    invoke-direct {v0, v1}, Ljava/math/BigInteger;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/Util;->the12:Ljava/math/BigInteger;

    new-instance v0, Ljava/math/BigInteger;

    const-string v1, "24"

    invoke-direct {v0, v1}, Ljava/math/BigInteger;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/Util;->the24:Ljava/math/BigInteger;

    new-instance v0, Ljava/math/BigInteger;

    const-string v1, "60"

    invoke-direct {v0, v1}, Ljava/math/BigInteger;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/Util;->the60:Ljava/math/BigInteger;

    new-instance v0, Ljava/math/BigInteger;

    const-string v1, "100"

    invoke-direct {v0, v1}, Ljava/math/BigInteger;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/Util;->the100:Ljava/math/BigInteger;

    new-instance v0, Ljava/math/BigInteger;

    const-string v1, "400"

    invoke-direct {v0, v1}, Ljava/math/BigInteger;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/Util;->the400:Ljava/math/BigInteger;

    new-instance v0, Ljava/math/BigInteger;

    const-string v1, "210379680"

    invoke-direct {v0, v1}, Ljava/math/BigInteger;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/Util;->the210379680:Ljava/math/BigInteger;

    new-instance v0, Ljava/math/BigDecimal;

    sget-object v1, Ljava/math/BigInteger;->ZERO:Ljava/math/BigInteger;

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/math/BigDecimal;-><init>(Ljava/math/BigInteger;I)V

    sput-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/Util;->decimal0:Ljava/math/BigDecimal;

    new-instance v0, Ljava/lang/Integer;

    invoke-direct {v0, v2}, Ljava/lang/Integer;-><init>(I)V

    sput-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/Util;->int0:Ljava/lang/Integer;

    new-instance v0, Ljava/util/SimpleTimeZone;

    const v1, 0x3010b00

    const-string v2, ""

    invoke-direct {v0, v1, v2}, Ljava/util/SimpleTimeZone;-><init>(ILjava/lang/String;)V

    sput-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/Util;->timeZonePos14:Ljava/util/TimeZone;

    new-instance v0, Ljava/util/SimpleTimeZone;

    const v1, -0x3010b00

    invoke-direct {v0, v1, v2}, Ljava/util/SimpleTimeZone;-><init>(ILjava/lang/String;)V

    sput-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/Util;->timeZoneNeg14:Ljava/util/TimeZone;

    const/16 v0, 0xc

    new-array v0, v0, [I

    fill-array-data v0, :array_7a

    sput-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/Util;->dayInMonth:[I

    return-void

    nop

    :array_7a
    .array-data 4
        0x1f
        -0x1
        0x1f
        0x1e
        0x1f
        0x1e
        0x1f
        0x1f
        0x1e
        0x1f
        0x1e
        0x1f
    .end array-data
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static int2bi(I)Ljava/math/BigInteger;
    .registers 2

    new-instance v0, Ljava/math/BigInteger;

    invoke-static {p0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/math/BigInteger;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method public static int2bi(Ljava/lang/Integer;)Ljava/math/BigInteger;
    .registers 2

    if-nez p0, :cond_5

    sget-object p0, Ljava/math/BigInteger;->ZERO:Ljava/math/BigInteger;

    return-object p0

    :cond_5
    new-instance v0, Ljava/math/BigInteger;

    invoke-virtual {p0}, Ljava/lang/Integer;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/math/BigInteger;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method public static maximumDayInMonthFor(II)I
    .registers 3

    const/4 v0, 0x1

    if-ne p1, v0, :cond_16

    rem-int/lit16 p1, p0, 0x190

    const/16 v0, 0x1d

    if-nez p1, :cond_a

    return v0

    :cond_a
    rem-int/lit8 p1, p0, 0x4

    if-nez p1, :cond_13

    rem-int/lit8 p0, p0, 0x64

    if-eqz p0, :cond_13

    return v0

    :cond_13
    const/16 p0, 0x1c

    return p0

    :cond_16
    sget-object p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/Util;->dayInMonth:[I

    aget p0, p0, p1

    return p0
.end method

.method public static maximumDayInMonthFor(Ljava/math/BigInteger;I)I
    .registers 3

    const/4 v0, 0x1

    if-ne p1, v0, :cond_2e

    sget-object p1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/Util;->the400:Ljava/math/BigInteger;

    invoke-virtual {p0, p1}, Ljava/math/BigInteger;->mod(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object p1

    invoke-virtual {p1}, Ljava/math/BigInteger;->intValue()I

    move-result p1

    const/16 v0, 0x1d

    if-nez p1, :cond_12

    return v0

    :cond_12
    sget-object p1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/Util;->the4:Ljava/math/BigInteger;

    invoke-virtual {p0, p1}, Ljava/math/BigInteger;->mod(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object p1

    invoke-virtual {p1}, Ljava/math/BigInteger;->intValue()I

    move-result p1

    if-nez p1, :cond_2b

    sget-object p1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/Util;->the100:Ljava/math/BigInteger;

    invoke-virtual {p0, p1}, Ljava/math/BigInteger;->mod(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object p0

    invoke-virtual {p0}, Ljava/math/BigInteger;->intValue()I

    move-result p0

    if-eqz p0, :cond_2b

    return v0

    :cond_2b
    const/16 p0, 0x1c

    return p0

    :cond_2e
    sget-object p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/Util;->dayInMonth:[I

    aget p0, p0, p1

    return p0
.end method

.method public static objCompare(Ljava/lang/Comparable;Ljava/lang/Comparable;)I
    .registers 3

    const/4 v0, 0x0

    if-nez p0, :cond_6

    if-nez p1, :cond_6

    return v0

    :cond_6
    if-eqz p0, :cond_17

    if-eqz p1, :cond_17

    invoke-interface {p0, p1}, Ljava/lang/Comparable;->compareTo(Ljava/lang/Object;)I

    move-result p0

    if-gez p0, :cond_12

    const/4 p0, -0x1

    return p0

    :cond_12
    if-lez p0, :cond_16

    const/4 p0, 0x1

    return p0

    :cond_16
    return v0

    :cond_17
    const/16 p0, 0x3e7

    return p0
.end method

.method public static objEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    .registers 3

    const/4 v0, 0x1

    if-nez p0, :cond_6

    if-nez p1, :cond_6

    return v0

    :cond_6
    if-eqz p0, :cond_11

    if-eqz p1, :cond_11

    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_11

    return v0

    :cond_11
    const/4 p0, 0x0

    return p0
.end method

.method public static objHashCode(Ljava/lang/Object;)I
    .registers 1

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return p0

    :cond_4
    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    return p0
.end method
