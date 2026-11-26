###### Class org.codehaus.stax2.ri.typed.NumberUtil (org.codehaus.stax2.ri.typed.NumberUtil)
.class public final Lorg/codehaus/stax2/ri/typed/NumberUtil;
.super Ljava/lang/Object;


# static fields
.field private static final BILLION:I = 0x3b9aca00

.field private static final BYTE_1:B = 0x31t

.field private static final BYTE_2:B = 0x32t

.field private static final BYTE_HYPHEN:B = 0x2dt

.field static final FULL_TRIPLETS:[C

.field static final LEADING_TRIPLETS:[C

.field public static final MAX_DOUBLE_CLEN:I = 0x20

.field public static final MAX_FLOAT_CLEN:I = 0x20

.field private static MAX_INT_AS_LONG:J = 0x7fffffffL

.field public static final MAX_INT_CLEN:I = 0xb

.field public static final MAX_LONG_CLEN:I = 0x15

.field private static final MILLION:I = 0xf4240

.field private static MIN_INT_AS_LONG:J = -0x7fffffffL

.field private static final NULL_CHAR:C = '\u0000'

.field private static final TEN_BILLION_L:J = 0x2540be400L

.field private static final THOUSAND_L:J = 0x3e8L


# direct methods
.method static constructor <clinit>()V
    .registers 14

    const/16 v0, 0xfa0

    new-array v1, v0, [C

    sput-object v1, Lorg/codehaus/stax2/ri/typed/NumberUtil;->LEADING_TRIPLETS:[C

    new-array v0, v0, [C

    sput-object v0, Lorg/codehaus/stax2/ri/typed/NumberUtil;->FULL_TRIPLETS:[C

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_d
    const/16 v3, 0xa

    if-ge v1, v3, :cond_4b

    add-int/lit8 v4, v1, 0x30

    int-to-char v4, v4

    if-nez v1, :cond_18

    const/4 v5, 0x0

    goto :goto_19

    :cond_18
    move v5, v4

    :goto_19
    const/4 v6, 0x0

    :goto_1a
    if-ge v6, v3, :cond_48

    add-int/lit8 v7, v6, 0x30

    int-to-char v7, v7

    if-nez v1, :cond_25

    if-nez v6, :cond_25

    const/4 v8, 0x0

    goto :goto_26

    :cond_25
    move v8, v7

    :goto_26
    const/4 v9, 0x0

    :goto_27
    if-ge v9, v3, :cond_45

    add-int/lit8 v10, v9, 0x30

    int-to-char v10, v10

    sget-object v11, Lorg/codehaus/stax2/ri/typed/NumberUtil;->LEADING_TRIPLETS:[C

    aput-char v5, v11, v2

    add-int/lit8 v12, v2, 0x1

    aput-char v8, v11, v12

    add-int/lit8 v13, v2, 0x2

    aput-char v10, v11, v13

    sget-object v11, Lorg/codehaus/stax2/ri/typed/NumberUtil;->FULL_TRIPLETS:[C

    aput-char v4, v11, v2

    aput-char v7, v11, v12

    aput-char v10, v11, v13

    add-int/lit8 v2, v2, 0x4

    add-int/lit8 v9, v9, 0x1

    goto :goto_27

    :cond_45
    add-int/lit8 v6, v6, 0x1

    goto :goto_1a

    :cond_48
    add-int/lit8 v1, v1, 0x1

    goto :goto_d

    :cond_4b
    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static calcLongStrLength(J)I
    .registers 8

    const/16 v0, 0xa

    const-wide v1, 0x2540be400L

    :goto_7
    cmp-long v3, p0, v1

    if-ltz v3, :cond_19

    const/16 v3, 0x13

    if-ne v0, v3, :cond_10

    goto :goto_19

    :cond_10
    add-int/lit8 v0, v0, 0x1

    const/4 v3, 0x3

    shl-long v3, v1, v3

    const/4 v5, 0x1

    shl-long/2addr v1, v5

    add-long/2addr v1, v3

    goto :goto_7

    :cond_19
    :goto_19
    return v0
.end method

.method private static getAsciiBytes(Ljava/lang/String;[BI)I
    .registers 7

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    :goto_5
    if-ge v1, v0, :cond_14

    add-int/lit8 v2, p2, 0x1

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v3

    int-to-byte v3, v3

    aput-byte v3, p1, p2

    add-int/lit8 v1, v1, 0x1

    move p2, v2

    goto :goto_5

    :cond_14
    return p2
.end method

.method private static getChars(Ljava/lang/String;[CI)I
    .registers 5

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0, p1, p2}, Ljava/lang/String;->getChars(II[CI)V

    add-int/2addr v0, p2

    return v0
.end method

.method public static writeDouble(D[BI)I
    .registers 4

    invoke-static {p0, p1}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, p2, p3}, Lorg/codehaus/stax2/ri/typed/NumberUtil;->getAsciiBytes(Ljava/lang/String;[BI)I

    move-result p0

    return p0
.end method

.method public static writeDouble(D[CI)I
    .registers 4

    invoke-static {p0, p1}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, p2, p3}, Lorg/codehaus/stax2/ri/typed/NumberUtil;->getChars(Ljava/lang/String;[CI)I

    move-result p0

    return p0
.end method

.method public static writeFloat(F[BI)I
    .registers 3

    invoke-static {p0}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, p1, p2}, Lorg/codehaus/stax2/ri/typed/NumberUtil;->getAsciiBytes(Ljava/lang/String;[BI)I

    move-result p0

    return p0
.end method

.method public static writeFloat(F[CI)I
    .registers 3

    invoke-static {p0}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, p1, p2}, Lorg/codehaus/stax2/ri/typed/NumberUtil;->getChars(Ljava/lang/String;[CI)I

    move-result p0

    return p0
.end method

.method private static writeFullTriplet(I[BI)I
    .registers 7

    shl-int/lit8 p0, p0, 0x2

    add-int/lit8 v0, p2, 0x1

    sget-object v1, Lorg/codehaus/stax2/ri/typed/NumberUtil;->FULL_TRIPLETS:[C

    add-int/lit8 v2, p0, 0x1

    aget-char v3, v1, p0

    int-to-byte v3, v3

    aput-byte v3, p1, p2

    add-int/lit8 v3, p2, 0x2

    add-int/lit8 p0, p0, 0x2

    aget-char v2, v1, v2

    int-to-byte v2, v2

    aput-byte v2, p1, v0

    add-int/lit8 p2, p2, 0x3

    aget-char p0, v1, p0

    int-to-byte p0, p0

    aput-byte p0, p1, v3

    return p2
.end method

.method private static writeFullTriplet(I[CI)I
    .registers 7

    shl-int/lit8 p0, p0, 0x2

    add-int/lit8 v0, p2, 0x1

    sget-object v1, Lorg/codehaus/stax2/ri/typed/NumberUtil;->FULL_TRIPLETS:[C

    add-int/lit8 v2, p0, 0x1

    aget-char v3, v1, p0

    aput-char v3, p1, p2

    add-int/lit8 v3, p2, 0x2

    add-int/lit8 p0, p0, 0x2

    aget-char v2, v1, v2

    aput-char v2, p1, v0

    add-int/lit8 p2, p2, 0x3

    aget-char p0, v1, p0

    aput-char p0, p1, v3

    return p2
.end method

.method public static writeInt(I[BI)I
    .registers 7

    if-gez p0, :cond_14

    const/high16 v0, -0x80000000

    if-ne p0, v0, :cond_c

    int-to-long v0, p0

    invoke-static {v0, v1, p1, p2}, Lorg/codehaus/stax2/ri/typed/NumberUtil;->writeLong(J[BI)I

    move-result p0

    return p0

    :cond_c
    add-int/lit8 v0, p2, 0x1

    const/16 v1, 0x2d

    aput-byte v1, p1, p2

    neg-int p0, p0

    move p2, v0

    :cond_14
    const v0, 0xf4240

    if-ge p0, v0, :cond_3c

    const/16 v0, 0x3e8

    if-ge p0, v0, :cond_2e

    const/16 v0, 0xa

    if-ge p0, v0, :cond_29

    add-int/lit8 v0, p2, 0x1

    add-int/lit8 p0, p0, 0x30

    int-to-byte p0, p0

    aput-byte p0, p1, p2

    return v0

    :cond_29
    invoke-static {p0, p1, p2}, Lorg/codehaus/stax2/ri/typed/NumberUtil;->writeLeadingTriplet(I[BI)I

    move-result p0

    return p0

    :cond_2e
    div-int/lit16 v0, p0, 0x3e8

    mul-int/lit16 v1, v0, 0x3e8

    sub-int/2addr p0, v1

    invoke-static {v0, p1, p2}, Lorg/codehaus/stax2/ri/typed/NumberUtil;->writeLeadingTriplet(I[BI)I

    move-result p2

    invoke-static {p0, p1, p2}, Lorg/codehaus/stax2/ri/typed/NumberUtil;->writeFullTriplet(I[BI)I

    move-result p0

    return p0

    :cond_3c
    const v0, 0x3b9aca00

    if-lt p0, v0, :cond_43

    const/4 v1, 0x1

    goto :goto_44

    :cond_43
    const/4 v1, 0x0

    :goto_44
    if-eqz v1, :cond_5e

    sub-int v2, p0, v0

    if-lt v2, v0, :cond_56

    const v0, 0x77359400

    sub-int/2addr p0, v0

    add-int/lit8 v0, p2, 0x1

    const/16 v2, 0x32

    aput-byte v2, p1, p2

    move p2, v0

    goto :goto_5e

    :cond_56
    add-int/lit8 p0, p2, 0x1

    const/16 v0, 0x31

    aput-byte v0, p1, p2

    move p2, p0

    move p0, v2

    :cond_5e
    :goto_5e
    div-int/lit16 v0, p0, 0x3e8

    mul-int/lit16 v2, v0, 0x3e8

    sub-int/2addr p0, v2

    div-int/lit16 v2, v0, 0x3e8

    mul-int/lit16 v3, v2, 0x3e8

    sub-int/2addr v0, v3

    if-eqz v1, :cond_6f

    invoke-static {v2, p1, p2}, Lorg/codehaus/stax2/ri/typed/NumberUtil;->writeFullTriplet(I[BI)I

    move-result p2

    goto :goto_73

    :cond_6f
    invoke-static {v2, p1, p2}, Lorg/codehaus/stax2/ri/typed/NumberUtil;->writeLeadingTriplet(I[BI)I

    move-result p2

    :goto_73
    invoke-static {v0, p1, p2}, Lorg/codehaus/stax2/ri/typed/NumberUtil;->writeFullTriplet(I[BI)I

    move-result p2

    invoke-static {p0, p1, p2}, Lorg/codehaus/stax2/ri/typed/NumberUtil;->writeFullTriplet(I[BI)I

    move-result p0

    return p0
.end method

.method public static writeInt(I[CI)I
    .registers 7

    if-gez p0, :cond_14

    const/high16 v0, -0x80000000

    if-ne p0, v0, :cond_c

    int-to-long v0, p0

    invoke-static {v0, v1, p1, p2}, Lorg/codehaus/stax2/ri/typed/NumberUtil;->writeLong(J[CI)I

    move-result p0

    return p0

    :cond_c
    add-int/lit8 v0, p2, 0x1

    const/16 v1, 0x2d

    aput-char v1, p1, p2

    neg-int p0, p0

    move p2, v0

    :cond_14
    const v0, 0xf4240

    if-ge p0, v0, :cond_3c

    const/16 v0, 0x3e8

    if-ge p0, v0, :cond_2e

    const/16 v0, 0xa

    if-ge p0, v0, :cond_29

    add-int/lit8 v0, p2, 0x1

    add-int/lit8 p0, p0, 0x30

    int-to-char p0, p0

    aput-char p0, p1, p2

    return v0

    :cond_29
    invoke-static {p0, p1, p2}, Lorg/codehaus/stax2/ri/typed/NumberUtil;->writeLeadingTriplet(I[CI)I

    move-result p0

    return p0

    :cond_2e
    div-int/lit16 v0, p0, 0x3e8

    mul-int/lit16 v1, v0, 0x3e8

    sub-int/2addr p0, v1

    invoke-static {v0, p1, p2}, Lorg/codehaus/stax2/ri/typed/NumberUtil;->writeLeadingTriplet(I[CI)I

    move-result p2

    invoke-static {p0, p1, p2}, Lorg/codehaus/stax2/ri/typed/NumberUtil;->writeFullTriplet(I[CI)I

    move-result p0

    return p0

    :cond_3c
    const v0, 0x3b9aca00

    if-lt p0, v0, :cond_43

    const/4 v1, 0x1

    goto :goto_44

    :cond_43
    const/4 v1, 0x0

    :goto_44
    if-eqz v1, :cond_5e

    sub-int v2, p0, v0

    if-lt v2, v0, :cond_56

    const v0, 0x77359400

    sub-int/2addr p0, v0

    add-int/lit8 v0, p2, 0x1

    const/16 v2, 0x32

    aput-char v2, p1, p2

    move p2, v0

    goto :goto_5e

    :cond_56
    add-int/lit8 p0, p2, 0x1

    const/16 v0, 0x31

    aput-char v0, p1, p2

    move p2, p0

    move p0, v2

    :cond_5e
    :goto_5e
    div-int/lit16 v0, p0, 0x3e8

    mul-int/lit16 v2, v0, 0x3e8

    sub-int/2addr p0, v2

    div-int/lit16 v2, v0, 0x3e8

    mul-int/lit16 v3, v2, 0x3e8

    sub-int/2addr v0, v3

    if-eqz v1, :cond_6f

    invoke-static {v2, p1, p2}, Lorg/codehaus/stax2/ri/typed/NumberUtil;->writeFullTriplet(I[CI)I

    move-result p2

    goto :goto_73

    :cond_6f
    invoke-static {v2, p1, p2}, Lorg/codehaus/stax2/ri/typed/NumberUtil;->writeLeadingTriplet(I[CI)I

    move-result p2

    :goto_73
    invoke-static {v0, p1, p2}, Lorg/codehaus/stax2/ri/typed/NumberUtil;->writeFullTriplet(I[CI)I

    move-result p2

    invoke-static {p0, p1, p2}, Lorg/codehaus/stax2/ri/typed/NumberUtil;->writeFullTriplet(I[CI)I

    move-result p0

    return p0
.end method

.method private static writeLeadingTriplet(I[BI)I
    .registers 7

    shl-int/lit8 p0, p0, 0x2

    sget-object v0, Lorg/codehaus/stax2/ri/typed/NumberUtil;->LEADING_TRIPLETS:[C

    add-int/lit8 v1, p0, 0x1

    aget-char v2, v0, p0

    if-eqz v2, :cond_10

    add-int/lit8 v3, p2, 0x1

    int-to-byte v2, v2

    aput-byte v2, p1, p2

    move p2, v3

    :cond_10
    add-int/lit8 p0, p0, 0x2

    aget-char v1, v0, v1

    if-eqz v1, :cond_1c

    add-int/lit8 v2, p2, 0x1

    int-to-byte v1, v1

    aput-byte v1, p1, p2

    move p2, v2

    :cond_1c
    add-int/lit8 v1, p2, 0x1

    aget-char p0, v0, p0

    int-to-byte p0, p0

    aput-byte p0, p1, p2

    return v1
.end method

.method private static writeLeadingTriplet(I[CI)I
    .registers 7

    shl-int/lit8 p0, p0, 0x2

    sget-object v0, Lorg/codehaus/stax2/ri/typed/NumberUtil;->LEADING_TRIPLETS:[C

    add-int/lit8 v1, p0, 0x1

    aget-char v2, v0, p0

    if-eqz v2, :cond_f

    add-int/lit8 v3, p2, 0x1

    aput-char v2, p1, p2

    move p2, v3

    :cond_f
    add-int/lit8 p0, p0, 0x2

    aget-char v1, v0, v1

    if-eqz v1, :cond_1a

    add-int/lit8 v2, p2, 0x1

    aput-char v1, p1, p2

    move p2, v2

    :cond_1a
    add-int/lit8 v1, p2, 0x1

    aget-char p0, v0, p0

    aput-char p0, p1, p2

    return v1
.end method

.method public static writeLong(J[BI)I
    .registers 10

    const-wide/16 v0, 0x0

    cmp-long v2, p0, v0

    if-gez v2, :cond_2a

    sget-wide v0, Lorg/codehaus/stax2/ri/typed/NumberUtil;->MIN_INT_AS_LONG:J

    cmp-long v2, p0, v0

    if-ltz v2, :cond_12

    long-to-int p1, p0

    invoke-static {p1, p2, p3}, Lorg/codehaus/stax2/ri/typed/NumberUtil;->writeInt(I[BI)I

    move-result p0

    return p0

    :cond_12
    const-wide/high16 v0, -0x8000000000000000L

    cmp-long v2, p0, v0

    if-nez v2, :cond_21

    invoke-static {p0, p1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, p2, p3}, Lorg/codehaus/stax2/ri/typed/NumberUtil;->getAsciiBytes(Ljava/lang/String;[BI)I

    move-result p0

    return p0

    :cond_21
    add-int/lit8 v0, p3, 0x1

    const/16 v1, 0x2d

    aput-byte v1, p2, p3

    neg-long p0, p0

    move p3, v0

    goto :goto_36

    :cond_2a
    sget-wide v0, Lorg/codehaus/stax2/ri/typed/NumberUtil;->MAX_INT_AS_LONG:J

    cmp-long v2, p0, v0

    if-gtz v2, :cond_36

    long-to-int p1, p0

    invoke-static {p1, p2, p3}, Lorg/codehaus/stax2/ri/typed/NumberUtil;->writeInt(I[BI)I

    move-result p0

    return p0

    :cond_36
    :goto_36
    invoke-static {p0, p1}, Lorg/codehaus/stax2/ri/typed/NumberUtil;->calcLongStrLength(J)I

    move-result v0

    add-int/2addr v0, p3

    move v1, v0

    :goto_3c
    sget-wide v2, Lorg/codehaus/stax2/ri/typed/NumberUtil;->MAX_INT_AS_LONG:J

    cmp-long v4, p0, v2

    if-lez v4, :cond_51

    add-int/lit8 v1, v1, -0x3

    const-wide/16 v2, 0x3e8

    div-long v4, p0, v2

    mul-long v2, v2, v4

    sub-long/2addr p0, v2

    long-to-int p1, p0

    invoke-static {p1, p2, v1}, Lorg/codehaus/stax2/ri/typed/NumberUtil;->writeFullTriplet(I[BI)I

    move-wide p0, v4

    goto :goto_3c

    :cond_51
    long-to-int p1, p0

    :goto_52
    const/16 p0, 0x3e8

    if-lt p1, p0, :cond_62

    add-int/lit8 v1, v1, -0x3

    div-int/lit16 p0, p1, 0x3e8

    mul-int/lit16 v2, p0, 0x3e8

    sub-int/2addr p1, v2

    invoke-static {p1, p2, v1}, Lorg/codehaus/stax2/ri/typed/NumberUtil;->writeFullTriplet(I[BI)I

    move p1, p0

    goto :goto_52

    :cond_62
    invoke-static {p1, p2, p3}, Lorg/codehaus/stax2/ri/typed/NumberUtil;->writeLeadingTriplet(I[BI)I

    return v0
.end method

.method public static writeLong(J[CI)I
    .registers 10

    const-wide/16 v0, 0x0

    cmp-long v2, p0, v0

    if-gez v2, :cond_2a

    sget-wide v0, Lorg/codehaus/stax2/ri/typed/NumberUtil;->MIN_INT_AS_LONG:J

    cmp-long v2, p0, v0

    if-ltz v2, :cond_12

    long-to-int p1, p0

    invoke-static {p1, p2, p3}, Lorg/codehaus/stax2/ri/typed/NumberUtil;->writeInt(I[CI)I

    move-result p0

    return p0

    :cond_12
    const-wide/high16 v0, -0x8000000000000000L

    cmp-long v2, p0, v0

    if-nez v2, :cond_21

    invoke-static {p0, p1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, p2, p3}, Lorg/codehaus/stax2/ri/typed/NumberUtil;->getChars(Ljava/lang/String;[CI)I

    move-result p0

    return p0

    :cond_21
    add-int/lit8 v0, p3, 0x1

    const/16 v1, 0x2d

    aput-char v1, p2, p3

    neg-long p0, p0

    move p3, v0

    goto :goto_36

    :cond_2a
    sget-wide v0, Lorg/codehaus/stax2/ri/typed/NumberUtil;->MAX_INT_AS_LONG:J

    cmp-long v2, p0, v0

    if-gtz v2, :cond_36

    long-to-int p1, p0

    invoke-static {p1, p2, p3}, Lorg/codehaus/stax2/ri/typed/NumberUtil;->writeInt(I[CI)I

    move-result p0

    return p0

    :cond_36
    :goto_36
    invoke-static {p0, p1}, Lorg/codehaus/stax2/ri/typed/NumberUtil;->calcLongStrLength(J)I

    move-result v0

    add-int/2addr v0, p3

    move v1, v0

    :goto_3c
    sget-wide v2, Lorg/codehaus/stax2/ri/typed/NumberUtil;->MAX_INT_AS_LONG:J

    cmp-long v4, p0, v2

    if-lez v4, :cond_51

    add-int/lit8 v1, v1, -0x3

    const-wide/16 v2, 0x3e8

    div-long v4, p0, v2

    mul-long v2, v2, v4

    sub-long/2addr p0, v2

    long-to-int p1, p0

    invoke-static {p1, p2, v1}, Lorg/codehaus/stax2/ri/typed/NumberUtil;->writeFullTriplet(I[CI)I

    move-wide p0, v4

    goto :goto_3c

    :cond_51
    long-to-int p1, p0

    :goto_52
    const/16 p0, 0x3e8

    if-lt p1, p0, :cond_62

    add-int/lit8 v1, v1, -0x3

    div-int/lit16 p0, p1, 0x3e8

    mul-int/lit16 v2, p0, 0x3e8

    sub-int/2addr p1, v2

    invoke-static {p1, p2, v1}, Lorg/codehaus/stax2/ri/typed/NumberUtil;->writeFullTriplet(I[CI)I

    move p1, p0

    goto :goto_52

    :cond_62
    invoke-static {p1, p2, p3}, Lorg/codehaus/stax2/ri/typed/NumberUtil;->writeLeadingTriplet(I[CI)I

    return v0
.end method
