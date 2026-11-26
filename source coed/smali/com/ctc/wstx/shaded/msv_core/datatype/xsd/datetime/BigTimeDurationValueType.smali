###### Class com.ctc.wstx.shaded.msv_core.datatype.xsd.datetime.BigTimeDurationValueType (com.ctc.wstx.shaded.msv_core.datatype.xsd.datetime.BigTimeDurationValueType)
.class public Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/ITimeDurationValueType;


# static fields
.field private static final serialVersionUID:J = 0x1L

.field private static final testInstance:[Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigDateTimeValueType;


# instance fields
.field protected day:Ljava/math/BigInteger;

.field protected hour:Ljava/math/BigInteger;

.field protected minute:Ljava/math/BigInteger;

.field protected month:Ljava/math/BigInteger;

.field protected second:Ljava/math/BigDecimal;

.field protected signum:I

.field protected year:Ljava/math/BigInteger;


# direct methods
.method static constructor <clinit>()V
    .registers 17

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigDateTimeValueType;

    new-instance v1, Ljava/math/BigInteger;

    const-string v2, "1696"

    invoke-direct {v1, v2}, Ljava/math/BigInteger;-><init>(Ljava/lang/String;)V

    new-instance v6, Ljava/math/BigDecimal;

    const/4 v8, 0x0

    invoke-direct {v6, v8}, Ljava/math/BigDecimal;-><init>(I)V

    sget-object v16, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/TimeZone;->ZERO:Ljava/util/TimeZone;

    const/16 v2, 0x8

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object/from16 v7, v16

    invoke-direct/range {v0 .. v7}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigDateTimeValueType;-><init>(Ljava/math/BigInteger;IIIILjava/math/BigDecimal;Ljava/util/TimeZone;)V

    new-instance v9, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigDateTimeValueType;

    new-instance v10, Ljava/math/BigInteger;

    const-string v1, "1697"

    invoke-direct {v10, v1}, Ljava/math/BigInteger;-><init>(Ljava/lang/String;)V

    new-instance v15, Ljava/math/BigDecimal;

    invoke-direct {v15, v8}, Ljava/math/BigDecimal;-><init>(I)V

    const/4 v11, 0x1

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    invoke-direct/range {v9 .. v16}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigDateTimeValueType;-><init>(Ljava/math/BigInteger;IIIILjava/math/BigDecimal;Ljava/util/TimeZone;)V

    move-object v1, v9

    new-instance v9, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigDateTimeValueType;

    new-instance v10, Ljava/math/BigInteger;

    const-string v2, "1903"

    invoke-direct {v10, v2}, Ljava/math/BigInteger;-><init>(Ljava/lang/String;)V

    new-instance v15, Ljava/math/BigDecimal;

    invoke-direct {v15, v8}, Ljava/math/BigDecimal;-><init>(I)V

    const/4 v11, 0x2

    invoke-direct/range {v9 .. v16}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigDateTimeValueType;-><init>(Ljava/math/BigInteger;IIIILjava/math/BigDecimal;Ljava/util/TimeZone;)V

    move-object v3, v9

    new-instance v9, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigDateTimeValueType;

    new-instance v10, Ljava/math/BigInteger;

    invoke-direct {v10, v2}, Ljava/math/BigInteger;-><init>(Ljava/lang/String;)V

    new-instance v15, Ljava/math/BigDecimal;

    invoke-direct {v15, v8}, Ljava/math/BigDecimal;-><init>(I)V

    const/4 v11, 0x6

    invoke-direct/range {v9 .. v16}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigDateTimeValueType;-><init>(Ljava/math/BigInteger;IIIILjava/math/BigDecimal;Ljava/util/TimeZone;)V

    const/4 v2, 0x4

    new-array v2, v2, [Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigDateTimeValueType;

    aput-object v0, v2, v8

    const/4 v0, 0x1

    aput-object v1, v2, v0

    const/4 v0, 0x2

    aput-object v3, v2, v0

    const/4 v0, 0x3

    aput-object v9, v2, v0

    sput-object v2, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->testInstance:[Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigDateTimeValueType;

    return-void
.end method

.method public constructor <init>(ILjava/math/BigInteger;Ljava/math/BigInteger;Ljava/math/BigInteger;Ljava/math/BigInteger;Ljava/math/BigInteger;Ljava/math/BigDecimal;)V
    .registers 8

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->signum:I

    if-eqz p2, :cond_8

    goto :goto_a

    :cond_8
    sget-object p2, Ljava/math/BigInteger;->ZERO:Ljava/math/BigInteger;

    :goto_a
    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->year:Ljava/math/BigInteger;

    if-eqz p3, :cond_f

    goto :goto_11

    :cond_f
    sget-object p3, Ljava/math/BigInteger;->ZERO:Ljava/math/BigInteger;

    :goto_11
    iput-object p3, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->month:Ljava/math/BigInteger;

    if-eqz p4, :cond_16

    goto :goto_18

    :cond_16
    sget-object p4, Ljava/math/BigInteger;->ZERO:Ljava/math/BigInteger;

    :goto_18
    iput-object p4, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->day:Ljava/math/BigInteger;

    if-eqz p5, :cond_1d

    goto :goto_1f

    :cond_1d
    sget-object p5, Ljava/math/BigInteger;->ZERO:Ljava/math/BigInteger;

    :goto_1f
    iput-object p5, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->hour:Ljava/math/BigInteger;

    if-eqz p6, :cond_24

    goto :goto_26

    :cond_24
    sget-object p6, Ljava/math/BigInteger;->ZERO:Ljava/math/BigInteger;

    :goto_26
    iput-object p6, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->minute:Ljava/math/BigInteger;

    if-eqz p7, :cond_2b

    goto :goto_2d

    :cond_2b
    sget-object p7, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/Util;->decimal0:Ljava/math/BigDecimal;

    :goto_2d
    iput-object p7, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->second:Ljava/math/BigDecimal;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .registers 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    new-array v1, v0, [I

    const/4 v2, 0x0

    aget v3, v1, v2

    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x2d

    if-ne v3, v4, :cond_18

    aget v3, v1, v2

    add-int/2addr v3, v0

    aput v3, v1, v2

    const/4 v3, 0x0

    goto :goto_19

    :cond_18
    const/4 v3, 0x1

    :goto_19
    aget v4, v1, v2

    add-int/lit8 v5, v4, 0x1

    aput v5, v1, v2

    invoke-virtual {p1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const/16 v5, 0x50

    if-ne v4, v5, :cond_15f

    const/4 v4, 0x3

    new-array v5, v4, [Ljava/lang/String;

    new-array v6, v4, [I

    const/4 v7, 0x0

    :goto_2d
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v8

    aget v9, v1, v2

    if-eq v8, v9, :cond_4f

    invoke-virtual {p1, v9}, Ljava/lang/String;->charAt(I)C

    move-result v8

    invoke-static {v8}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->isDigit(C)Z

    move-result v8

    if-eqz v8, :cond_4f

    if-ge v7, v4, :cond_4f

    aget v8, v1, v2

    aput v8, v6, v7

    add-int/lit8 v8, v7, 0x1

    invoke-static {p1, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->parsePiece(Ljava/lang/String;[I)Ljava/lang/String;

    move-result-object v9

    aput-object v9, v5, v7

    move v7, v8

    goto :goto_2d

    :cond_4f
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v8

    aget v9, v1, v2

    if-eq v8, v9, :cond_6a

    add-int/lit8 v8, v9, 0x1

    aput v8, v1, v2

    invoke-virtual {p1, v9}, Ljava/lang/String;->charAt(I)C

    move-result v8

    const/16 v9, 0x54

    if-ne v8, v9, :cond_64

    goto :goto_6a

    :cond_64
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_6a
    :goto_6a
    new-array v8, v4, [Ljava/lang/String;

    new-array v9, v4, [I

    const/4 v10, 0x0

    :goto_6f
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v11

    aget v12, v1, v2

    if-eq v11, v12, :cond_91

    invoke-virtual {p1, v12}, Ljava/lang/String;->charAt(I)C

    move-result v11

    invoke-static {v11}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->isDigitOrPeriod(C)Z

    move-result v11

    if-eqz v11, :cond_91

    if-ge v10, v4, :cond_91

    aget v11, v1, v2

    aput v11, v9, v10

    add-int/lit8 v11, v10, 0x1

    invoke-static {p1, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->parsePiece(Ljava/lang/String;[I)Ljava/lang/String;

    move-result-object v12

    aput-object v12, v8, v10

    move v10, v11

    goto :goto_6f

    :cond_91
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v4

    aget v1, v1, v2

    if-ne v4, v1, :cond_159

    if-nez v7, :cond_a4

    if-eqz v10, :cond_9e

    goto :goto_a4

    :cond_9e
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_a4
    :goto_a4
    const-string v1, "YMD"

    invoke-static {p1, v5, v6, v7, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->organizeParts(Ljava/lang/String;[Ljava/lang/String;[IILjava/lang/String;)V

    const-string v1, "HMS"

    invoke-static {p1, v8, v9, v10, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->organizeParts(Ljava/lang/String;[Ljava/lang/String;[IILjava/lang/String;)V

    aget-object v1, v5, v2

    aget v4, v6, v2

    invoke-static {p1, v1, v4}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->parseBigInteger(Ljava/lang/String;Ljava/lang/String;I)Ljava/math/BigInteger;

    move-result-object v1

    iput-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->year:Ljava/math/BigInteger;

    aget-object v1, v5, v0

    aget v4, v6, v0

    invoke-static {p1, v1, v4}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->parseBigInteger(Ljava/lang/String;Ljava/lang/String;I)Ljava/math/BigInteger;

    move-result-object v1

    iput-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->month:Ljava/math/BigInteger;

    const/4 v1, 0x2

    aget-object v4, v5, v1

    aget v5, v6, v1

    invoke-static {p1, v4, v5}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->parseBigInteger(Ljava/lang/String;Ljava/lang/String;I)Ljava/math/BigInteger;

    move-result-object v4

    iput-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->day:Ljava/math/BigInteger;

    aget-object v4, v8, v2

    aget v5, v9, v2

    invoke-static {p1, v4, v5}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->parseBigInteger(Ljava/lang/String;Ljava/lang/String;I)Ljava/math/BigInteger;

    move-result-object v4

    iput-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->hour:Ljava/math/BigInteger;

    aget-object v4, v8, v0

    aget v5, v9, v0

    invoke-static {p1, v4, v5}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->parseBigInteger(Ljava/lang/String;Ljava/lang/String;I)Ljava/math/BigInteger;

    move-result-object v4

    iput-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->minute:Ljava/math/BigInteger;

    aget-object v4, v8, v1

    aget v1, v9, v1

    invoke-static {p1, v4, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->parseBigDecimal(Ljava/lang/String;Ljava/lang/String;I)Ljava/math/BigDecimal;

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->second:Ljava/math/BigDecimal;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->year:Ljava/math/BigInteger;

    if-eqz v1, :cond_f0

    goto :goto_f2

    :cond_f0
    sget-object v1, Ljava/math/BigInteger;->ZERO:Ljava/math/BigInteger;

    :goto_f2
    iput-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->year:Ljava/math/BigInteger;

    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->month:Ljava/math/BigInteger;

    if-eqz v4, :cond_f9

    goto :goto_fb

    :cond_f9
    sget-object v4, Ljava/math/BigInteger;->ZERO:Ljava/math/BigInteger;

    :goto_fb
    iput-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->month:Ljava/math/BigInteger;

    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->day:Ljava/math/BigInteger;

    if-eqz v4, :cond_102

    goto :goto_104

    :cond_102
    sget-object v4, Ljava/math/BigInteger;->ZERO:Ljava/math/BigInteger;

    :goto_104
    iput-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->day:Ljava/math/BigInteger;

    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->hour:Ljava/math/BigInteger;

    if-eqz v4, :cond_10b

    goto :goto_10d

    :cond_10b
    sget-object v4, Ljava/math/BigInteger;->ZERO:Ljava/math/BigInteger;

    :goto_10d
    iput-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->hour:Ljava/math/BigInteger;

    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->minute:Ljava/math/BigInteger;

    if-eqz v4, :cond_114

    goto :goto_116

    :cond_114
    sget-object v4, Ljava/math/BigInteger;->ZERO:Ljava/math/BigInteger;

    :goto_116
    iput-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->minute:Ljava/math/BigInteger;

    if-eqz p1, :cond_11b

    goto :goto_11d

    :cond_11b
    sget-object p1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/Util;->decimal0:Ljava/math/BigDecimal;

    :goto_11d
    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->second:Ljava/math/BigDecimal;

    invoke-direct {p0, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->getSignum(Ljava/math/BigInteger;)I

    move-result p1

    if-nez p1, :cond_150

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->month:Ljava/math/BigInteger;

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->getSignum(Ljava/math/BigInteger;)I

    move-result p1

    if-nez p1, :cond_150

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->day:Ljava/math/BigInteger;

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->getSignum(Ljava/math/BigInteger;)I

    move-result p1

    if-nez p1, :cond_150

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->hour:Ljava/math/BigInteger;

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->getSignum(Ljava/math/BigInteger;)I

    move-result p1

    if-nez p1, :cond_150

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->minute:Ljava/math/BigInteger;

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->getSignum(Ljava/math/BigInteger;)I

    move-result p1

    if-nez p1, :cond_150

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->second:Ljava/math/BigDecimal;

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->getSignum(Ljava/math/BigDecimal;)I

    move-result p1

    if-nez p1, :cond_150

    iput v2, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->signum:I

    return-void

    :cond_150
    if-eqz v3, :cond_155

    iput v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->signum:I

    return-void

    :cond_155
    const/4 p1, -0x1

    iput p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->signum:I

    return-void

    :cond_159
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_15f
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static compare(Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;)I
    .registers 11

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_5
    sget-object v5, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->testInstance:[Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigDateTimeValueType;

    array-length v6, v5

    const/4 v7, 0x1

    if-ge v1, v6, :cond_31

    aget-object v6, v5, v1

    invoke-virtual {v6, p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigDateTimeValueType;->add(Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/ITimeDurationValueType;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/IDateTimeValueType;

    move-result-object v6

    check-cast v6, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigDateTimeValueType;

    aget-object v5, v5, v1

    invoke-virtual {v5, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigDateTimeValueType;->add(Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/ITimeDurationValueType;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/IDateTimeValueType;

    move-result-object v5

    check-cast v5, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigDateTimeValueType;

    invoke-static {v6, v5}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigDateTimeValueType;->compare(Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigDateTimeValueType;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigDateTimeValueType;)I

    move-result v8

    if-gez v8, :cond_22

    const/4 v3, 0x1

    :cond_22
    if-lez v8, :cond_25

    const/4 v4, 0x1

    :cond_25
    if-nez v8, :cond_2e

    invoke-virtual {v6, v5}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigDateTimeValueType;->equals(Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/IDateTimeValueType;)Z

    move-result v5

    if-nez v5, :cond_2e

    const/4 v2, 0x1

    :cond_2e
    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    :cond_31
    const/16 p0, 0x3e7

    if-eqz v2, :cond_36

    return p0

    :cond_36
    if-eqz v3, :cond_3b

    if-eqz v4, :cond_3b

    return p0

    :cond_3b
    if-eqz v3, :cond_3f

    const/4 p0, -0x1

    return p0

    :cond_3f
    if-eqz v4, :cond_42

    return v7

    :cond_42
    return v0
.end method

.method public static fromMinutes(I)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;
    .registers 1

    invoke-static {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/Util;->int2bi(I)Ljava/math/BigInteger;

    move-result-object p0

    invoke-static {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->fromMinutes(Ljava/math/BigInteger;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;

    move-result-object p0

    return-object p0
.end method

.method public static fromMinutes(Ljava/math/BigInteger;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;
    .registers 9

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;

    invoke-virtual {p0}, Ljava/math/BigInteger;->signum()I

    move-result v1

    invoke-virtual {p0}, Ljava/math/BigInteger;->abs()Ljava/math/BigInteger;

    move-result-object v6

    const/4 v7, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-direct/range {v0 .. v7}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;-><init>(ILjava/math/BigInteger;Ljava/math/BigInteger;Ljava/math/BigInteger;Ljava/math/BigInteger;Ljava/math/BigInteger;Ljava/math/BigDecimal;)V

    return-object v0
.end method

.method private getSignum(Ljava/math/BigDecimal;)I
    .registers 2

    if-nez p1, :cond_4

    const/4 p1, 0x0

    return p1

    :cond_4
    invoke-virtual {p1}, Ljava/math/BigDecimal;->signum()I

    move-result p1

    return p1
.end method

.method private getSignum(Ljava/math/BigInteger;)I
    .registers 2

    if-nez p1, :cond_4

    const/4 p1, 0x0

    return p1

    :cond_4
    invoke-virtual {p1}, Ljava/math/BigInteger;->signum()I

    move-result p1

    return p1
.end method

.method private static isDigit(C)Z
    .registers 2

    const/16 v0, 0x30

    if-gt v0, p0, :cond_a

    const/16 v0, 0x39

    if-gt p0, v0, :cond_a

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0
.end method

.method private static isDigitOrPeriod(C)Z
    .registers 2

    invoke-static {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->isDigit(C)Z

    move-result v0

    if-nez v0, :cond_d

    const/16 v0, 0x2e

    if-ne p0, v0, :cond_b

    goto :goto_d

    :cond_b
    const/4 p0, 0x0

    return p0

    :cond_d
    :goto_d
    const/4 p0, 0x1

    return p0
.end method

.method private nullAsZero(Ljava/math/BigInteger;)Ljava/math/BigInteger;
    .registers 2

    if-nez p1, :cond_4

    sget-object p1, Ljava/math/BigInteger;->ZERO:Ljava/math/BigInteger;

    :cond_4
    return-object p1
.end method

.method private static organizeParts(Ljava/lang/String;[Ljava/lang/String;[IILjava/lang/String;)V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    invoke-virtual {p4}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 p3, p3, -0x1

    :goto_6
    const/4 v1, 0x0

    const/4 v2, -0x1

    if-ltz p3, :cond_39

    aget-object v3, p1, p3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    invoke-virtual {v3, v4}, Ljava/lang/String;->charAt(I)C

    move-result v3

    add-int/lit8 v4, v0, -0x1

    invoke-virtual {p4, v3, v4}, Ljava/lang/String;->lastIndexOf(II)I

    move-result v3

    if-eq v3, v2, :cond_33

    add-int/lit8 v2, v3, 0x1

    :goto_20
    if-ge v2, v0, :cond_27

    aput-object v1, p1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_20

    :cond_27
    aget-object v0, p1, p3

    aput-object v0, p1, v3

    aget v0, p2, p3

    aput v0, p2, v3

    add-int/lit8 p3, p3, -0x1

    move v0, v3

    goto :goto_6

    :cond_33
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_39
    add-int/2addr v0, v2

    :goto_3a
    if-ltz v0, :cond_41

    aput-object v1, p1, v0

    add-int/lit8 v0, v0, -0x1

    goto :goto_3a

    :cond_41
    return-void
.end method

.method private static parseBigDecimal(Ljava/lang/String;Ljava/lang/String;I)Ljava/math/BigDecimal;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    if-nez p1, :cond_4

    const/4 p0, 0x0

    return-object p0

    :cond_4
    const/4 p0, 0x0

    const/4 p2, 0x1

    invoke-static {p2, p0, p1}, Landroidx/appcompat/widget/z;->d(IILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/math/BigDecimal;

    invoke-direct {p1, p0}, Ljava/math/BigDecimal;-><init>(Ljava/lang/String;)V

    return-object p1
.end method

.method private static parseBigInteger(Ljava/lang/String;Ljava/lang/String;I)Ljava/math/BigInteger;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    if-nez p1, :cond_4

    const/4 p0, 0x0

    return-object p0

    :cond_4
    const/4 p0, 0x0

    const/4 p2, 0x1

    invoke-static {p2, p0, p1}, Landroidx/appcompat/widget/z;->d(IILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/math/BigInteger;

    invoke-direct {p1, p0}, Ljava/math/BigInteger;-><init>(Ljava/lang/String;)V

    return-object p1
.end method

.method private static parsePiece(Ljava/lang/String;[I)Ljava/lang/String;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    const/4 v0, 0x0

    aget v1, p1, v0

    :goto_3
    aget v2, p1, v0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v2, v3, :cond_1e

    aget v2, p1, v0

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->isDigitOrPeriod(C)Z

    move-result v2

    if-eqz v2, :cond_1e

    aget v2, p1, v0

    add-int/lit8 v2, v2, 0x1

    aput v2, p1, v0

    goto :goto_3

    :cond_1e
    aget v2, p1, v0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-eq v2, v3, :cond_31

    aget v2, p1, v0

    add-int/lit8 v2, v2, 0x1

    aput v2, p1, v0

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_31
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private readObject(Ljava/io/ObjectInputStream;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/ClassNotFoundException;
        }
    .end annotation

    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->defaultReadObject()V

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->year:Ljava/math/BigInteger;

    invoke-virtual {p1}, Ljava/math/BigInteger;->signum()I

    move-result p1

    const/4 v0, -0x1

    if-eq p1, v0, :cond_8e

    const/4 v1, 0x1

    if-eq p1, v1, :cond_8b

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->month:Ljava/math/BigInteger;

    invoke-virtual {p1}, Ljava/math/BigInteger;->signum()I

    move-result p1

    if-eq p1, v0, :cond_80

    if-eq p1, v1, :cond_7d

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->day:Ljava/math/BigInteger;

    invoke-virtual {p1}, Ljava/math/BigInteger;->signum()I

    move-result p1

    if-eq p1, v0, :cond_72

    if-eq p1, v1, :cond_6f

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->hour:Ljava/math/BigInteger;

    invoke-virtual {p1}, Ljava/math/BigInteger;->signum()I

    move-result p1

    if-eq p1, v0, :cond_64

    if-eq p1, v1, :cond_61

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->minute:Ljava/math/BigInteger;

    invoke-virtual {p1}, Ljava/math/BigInteger;->signum()I

    move-result p1

    if-eq p1, v0, :cond_56

    if-eq p1, v1, :cond_53

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->second:Ljava/math/BigDecimal;

    invoke-virtual {p1}, Ljava/math/BigDecimal;->signum()I

    move-result p1

    if-eq p1, v0, :cond_48

    if-eq p1, v1, :cond_45

    const/4 p1, 0x0

    iput p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->signum:I

    return-void

    :cond_45
    iput v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->signum:I

    return-void

    :cond_48
    iput v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->signum:I

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->second:Ljava/math/BigDecimal;

    invoke-virtual {p1}, Ljava/math/BigDecimal;->negate()Ljava/math/BigDecimal;

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->second:Ljava/math/BigDecimal;

    return-void

    :cond_53
    iput v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->signum:I

    return-void

    :cond_56
    iput v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->signum:I

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->minute:Ljava/math/BigInteger;

    invoke-virtual {p1}, Ljava/math/BigInteger;->negate()Ljava/math/BigInteger;

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->minute:Ljava/math/BigInteger;

    return-void

    :cond_61
    iput v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->signum:I

    return-void

    :cond_64
    iput v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->signum:I

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->hour:Ljava/math/BigInteger;

    invoke-virtual {p1}, Ljava/math/BigInteger;->negate()Ljava/math/BigInteger;

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->hour:Ljava/math/BigInteger;

    return-void

    :cond_6f
    iput v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->signum:I

    return-void

    :cond_72
    iput v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->signum:I

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->day:Ljava/math/BigInteger;

    invoke-virtual {p1}, Ljava/math/BigInteger;->negate()Ljava/math/BigInteger;

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->day:Ljava/math/BigInteger;

    return-void

    :cond_7d
    iput v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->signum:I

    return-void

    :cond_80
    iput v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->signum:I

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->month:Ljava/math/BigInteger;

    invoke-virtual {p1}, Ljava/math/BigInteger;->negate()Ljava/math/BigInteger;

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->month:Ljava/math/BigInteger;

    return-void

    :cond_8b
    iput v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->signum:I

    return-void

    :cond_8e
    iput v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->signum:I

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->year:Ljava/math/BigInteger;

    invoke-virtual {p1}, Ljava/math/BigInteger;->negate()Ljava/math/BigInteger;

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->year:Ljava/math/BigInteger;

    return-void
.end method


# virtual methods
.method public compare(Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/ITimeDurationValueType;)I
    .registers 3

    instance-of v0, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;

    if-nez v0, :cond_8

    invoke-interface {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/ITimeDurationValueType;->getBigValue()Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;

    move-result-object p1

    :cond_8
    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;

    invoke-static {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->compare(Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;)I

    move-result p1

    return p1
.end method

.method public equals(Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/ITimeDurationValueType;)Z
    .registers 2

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->compare(Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/ITimeDurationValueType;)I

    move-result p1

    if-nez p1, :cond_8

    const/4 p1, 0x1

    return p1

    :cond_8
    const/4 p1, 0x0

    return p1
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 2

    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/ITimeDurationValueType;

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->equals(Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/ITimeDurationValueType;)Z

    move-result p1

    return p1
.end method

.method public getBigValue()Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;
    .registers 1

    return-object p0
.end method

.method public getDay()Ljava/math/BigInteger;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->day:Ljava/math/BigInteger;

    return-object v0
.end method

.method public getHour()Ljava/math/BigInteger;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->hour:Ljava/math/BigInteger;

    return-object v0
.end method

.method public getMinute()Ljava/math/BigInteger;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->minute:Ljava/math/BigInteger;

    return-object v0
.end method

.method public getMonth()Ljava/math/BigInteger;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->month:Ljava/math/BigInteger;

    return-object v0
.end method

.method public getSecond()Ljava/math/BigDecimal;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->second:Ljava/math/BigDecimal;

    return-object v0
.end method

.method public getYear()Ljava/math/BigInteger;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->year:Ljava/math/BigInteger;

    return-object v0
.end method

.method public hashCode()I
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->day:Ljava/math/BigInteger;

    invoke-direct {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->nullAsZero(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v0

    sget-object v1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/Util;->the24:Ljava/math/BigInteger;

    invoke-virtual {v0, v1}, Ljava/math/BigInteger;->multiply(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v0

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->hour:Ljava/math/BigInteger;

    invoke-direct {p0, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->nullAsZero(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/math/BigInteger;->add(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v0

    sget-object v1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/Util;->the60:Ljava/math/BigInteger;

    invoke-virtual {v0, v1}, Ljava/math/BigInteger;->multiply(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v0

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->minute:Ljava/math/BigInteger;

    invoke-direct {p0, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->nullAsZero(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/math/BigInteger;->add(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v0

    sget-object v1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/Util;->the210379680:Ljava/math/BigInteger;

    invoke-virtual {v0, v1}, Ljava/math/BigInteger;->mod(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v0

    invoke-virtual {v0}, Ljava/math/BigInteger;->hashCode()I

    move-result v0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 5

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->signum:I

    const-string v2, ""

    if-gez v1, :cond_e

    const-string v1, "-"

    goto :goto_f

    :cond_e
    move-object v1, v2

    :goto_f
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "P"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->year:Ljava/math/BigInteger;

    invoke-direct {p0, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->nullAsZero(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v1

    invoke-virtual {v1}, Ljava/math/BigInteger;->abs()Ljava/math/BigInteger;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "Y"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->month:Ljava/math/BigInteger;

    invoke-direct {p0, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->nullAsZero(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "M"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->day:Ljava/math/BigInteger;

    invoke-direct {p0, v3}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->nullAsZero(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, "DT"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->hour:Ljava/math/BigInteger;

    invoke-direct {p0, v3}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->nullAsZero(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, "H"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->minute:Ljava/math/BigInteger;

    invoke-direct {p0, v3}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->nullAsZero(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;->second:Ljava/math/BigDecimal;

    if-nez v1, :cond_64

    goto :goto_68

    :cond_64
    invoke-virtual {v1}, Ljava/math/BigDecimal;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_68
    const-string v1, "S"

    invoke-static {v0, v2, v1}, La0/a;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
