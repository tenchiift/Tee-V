###### Class e5.x (e5.x)
.class public final Le5/x;
.super Ljava/lang/Object;


# static fields
.field public static final a:[Ljava/lang/String;

.field public static final b:[I

.field public static final c:[I

.field public static final d:[I

.field public static final e:[I

.field public static final f:[I

.field public static final g:[I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    const-string v0, "audio/mpeg-L2"

    const-string v1, "audio/mpeg"

    const-string v2, "audio/mpeg-L1"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Le5/x;->a:[Ljava/lang/String;

    const v0, 0xbb80

    const/16 v1, 0x7d00

    const v2, 0xac44

    filled-new-array {v2, v0, v1}, [I

    move-result-object v0

    sput-object v0, Le5/x;->b:[I

    const/16 v0, 0xe

    new-array v1, v0, [I

    fill-array-data v1, :array_40

    sput-object v1, Le5/x;->c:[I

    new-array v1, v0, [I

    fill-array-data v1, :array_60

    sput-object v1, Le5/x;->d:[I

    new-array v1, v0, [I

    fill-array-data v1, :array_80

    sput-object v1, Le5/x;->e:[I

    new-array v1, v0, [I

    fill-array-data v1, :array_a0

    sput-object v1, Le5/x;->f:[I

    new-array v0, v0, [I

    fill-array-data v0, :array_c0

    sput-object v0, Le5/x;->g:[I

    return-void

    :array_40
    .array-data 4
        0x7d00
        0xfa00
        0x17700
        0x1f400
        0x27100
        0x2ee00
        0x36b00
        0x3e800
        0x46500
        0x4e200
        0x55f00
        0x5dc00
        0x65900
        0x6d600
    .end array-data

    :array_60
    .array-data 4
        0x7d00
        0xbb80
        0xdac0
        0xfa00
        0x13880
        0x17700
        0x1b580
        0x1f400
        0x23280
        0x27100
        0x2af80
        0x2ee00
        0x36b00
        0x3e800
    .end array-data

    :array_80
    .array-data 4
        0x7d00
        0xbb80
        0xdac0
        0xfa00
        0x13880
        0x17700
        0x1b580
        0x1f400
        0x27100
        0x2ee00
        0x36b00
        0x3e800
        0x4e200
        0x5dc00
    .end array-data

    :array_a0
    .array-data 4
        0x7d00
        0x9c40
        0xbb80
        0xdac0
        0xfa00
        0x13880
        0x17700
        0x1b580
        0x1f400
        0x27100
        0x2ee00
        0x36b00
        0x3e800
        0x4e200
    .end array-data

    :array_c0
    .array-data 4
        0x1f40
        0x3e80
        0x5dc0
        0x7d00
        0x9c40
        0xbb80
        0xdac0
        0xfa00
        0x13880
        0x17700
        0x1b580
        0x1f400
        0x23280
        0x27100
    .end array-data
.end method

.method public static a(I)I
    .registers 8

    const/high16 v0, -0x200000

    and-int v1, p0, v0

    const/4 v2, -0x1

    if-ne v1, v0, :cond_74

    ushr-int/lit8 v0, p0, 0x13

    const/4 v1, 0x3

    and-int/2addr v0, v1

    const/4 v3, 0x1

    if-ne v0, v3, :cond_10

    goto/16 :goto_74

    :cond_10
    ushr-int/lit8 v4, p0, 0x11

    and-int/2addr v4, v1

    if-nez v4, :cond_16

    goto :goto_74

    :cond_16
    ushr-int/lit8 v5, p0, 0xc

    const/16 v6, 0xf

    and-int/2addr v5, v6

    if-eqz v5, :cond_74

    if-ne v5, v6, :cond_20

    goto :goto_74

    :cond_20
    ushr-int/lit8 v6, p0, 0xa

    and-int/2addr v6, v1

    if-ne v6, v1, :cond_26

    goto :goto_74

    :cond_26
    sget-object v2, Le5/x;->b:[I

    aget v2, v2, v6

    const/4 v6, 0x2

    if-ne v0, v6, :cond_30

    div-int/lit8 v2, v2, 0x2

    goto :goto_34

    :cond_30
    if-nez v0, :cond_34

    div-int/lit8 v2, v2, 0x4

    :cond_34
    :goto_34
    ushr-int/lit8 p0, p0, 0x9

    and-int/2addr p0, v3

    if-ne v4, v1, :cond_4d

    if-ne v0, v1, :cond_41

    sget-object v0, Le5/x;->c:[I

    sub-int/2addr v5, v3

    aget v0, v0, v5

    goto :goto_46

    :cond_41
    sget-object v0, Le5/x;->d:[I

    sub-int/2addr v5, v3

    aget v0, v0, v5

    :goto_46
    mul-int/lit8 v0, v0, 0xc

    div-int/2addr v0, v2

    add-int/2addr v0, p0

    mul-int/lit8 v0, v0, 0x4

    return v0

    :cond_4d
    if-ne v0, v1, :cond_5d

    if-ne v4, v6, :cond_57

    sget-object v6, Le5/x;->e:[I

    sub-int/2addr v5, v3

    aget v5, v6, v5

    goto :goto_62

    :cond_57
    sget-object v6, Le5/x;->f:[I

    sub-int/2addr v5, v3

    aget v5, v6, v5

    goto :goto_62

    :cond_5d
    sget-object v6, Le5/x;->g:[I

    sub-int/2addr v5, v3

    aget v5, v6, v5

    :goto_62
    const/16 v6, 0x90

    if-ne v0, v1, :cond_6b

    invoke-static {v5, v6, v2, p0}, Landroidx/appcompat/app/r;->a(IIII)I

    move-result p0

    return p0

    :cond_6b
    if-ne v4, v3, :cond_6f

    const/16 v6, 0x48

    :cond_6f
    invoke-static {v6, v5, v2, p0}, Landroidx/appcompat/app/r;->a(IIII)I

    move-result p0

    return p0

    :cond_74
    :goto_74
    return v2
.end method

.method public static b(I)I
    .registers 8

    const/high16 v0, -0x200000

    and-int v1, p0, v0

    const/4 v2, -0x1

    if-ne v1, v0, :cond_3c

    ushr-int/lit8 v0, p0, 0x13

    const/4 v1, 0x3

    and-int/2addr v0, v1

    const/4 v3, 0x1

    if-ne v0, v3, :cond_f

    goto :goto_3c

    :cond_f
    ushr-int/lit8 v4, p0, 0x11

    and-int/2addr v4, v1

    if-nez v4, :cond_15

    goto :goto_3c

    :cond_15
    ushr-int/lit8 v5, p0, 0xc

    const/16 v6, 0xf

    and-int/2addr v5, v6

    ushr-int/lit8 p0, p0, 0xa

    and-int/2addr p0, v1

    if-eqz v5, :cond_3c

    if-eq v5, v6, :cond_3c

    if-ne p0, v1, :cond_24

    goto :goto_3c

    :cond_24
    if-eq v4, v3, :cond_34

    const/4 p0, 0x2

    if-eq v4, p0, :cond_36

    if-ne v4, v1, :cond_2e

    const/16 p0, 0x180

    return p0

    :cond_2e
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p0

    :cond_34
    if-ne v0, v1, :cond_39

    :cond_36
    const/16 p0, 0x480

    return p0

    :cond_39
    const/16 p0, 0x240

    return p0

    :cond_3c
    :goto_3c
    return v2
.end method

###### Class e5.x.a (e5.x$a)
.class public final Le5/x$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public a:I

.field public b:Ljava/lang/String;

.field public c:I

.field public d:I

.field public e:I

.field public f:I

.field public g:I


# virtual methods
.method public final a(I)Z
    .registers 10

    const/high16 v0, -0x200000

    and-int v1, p1, v0

    const/4 v2, 0x0

    if-ne v1, v0, :cond_b5

    ushr-int/lit8 v0, p1, 0x13

    const/4 v1, 0x3

    and-int/2addr v0, v1

    const/4 v3, 0x1

    if-ne v0, v3, :cond_10

    goto/16 :goto_b5

    :cond_10
    ushr-int/lit8 v4, p1, 0x11

    and-int/2addr v4, v1

    if-nez v4, :cond_17

    goto/16 :goto_b5

    :cond_17
    ushr-int/lit8 v5, p1, 0xc

    const/16 v6, 0xf

    and-int/2addr v5, v6

    if-eqz v5, :cond_b5

    if-ne v5, v6, :cond_22

    goto/16 :goto_b5

    :cond_22
    ushr-int/lit8 v6, p1, 0xa

    and-int/2addr v6, v1

    if-ne v6, v1, :cond_29

    goto/16 :goto_b5

    :cond_29
    iput v0, p0, Le5/x$a;->a:I

    rsub-int/lit8 v2, v4, 0x3

    sget-object v7, Le5/x;->a:[Ljava/lang/String;

    aget-object v2, v7, v2

    iput-object v2, p0, Le5/x$a;->b:Ljava/lang/String;

    sget-object v2, Le5/x;->b:[I

    aget v2, v2, v6

    iput v2, p0, Le5/x$a;->d:I

    const/4 v6, 0x2

    if-ne v0, v6, :cond_40

    div-int/2addr v2, v6

    iput v2, p0, Le5/x$a;->d:I

    goto :goto_46

    :cond_40
    if-nez v0, :cond_46

    div-int/lit8 v2, v2, 0x4

    iput v2, p0, Le5/x$a;->d:I

    :cond_46
    :goto_46
    ushr-int/lit8 v2, p1, 0x9

    and-int/2addr v2, v3

    const/16 v7, 0x480

    if-eq v4, v3, :cond_5a

    if-eq v4, v6, :cond_5f

    if-ne v4, v1, :cond_54

    const/16 v7, 0x180

    goto :goto_5f

    :cond_54
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1

    :cond_5a
    if-ne v0, v1, :cond_5d

    goto :goto_5f

    :cond_5d
    const/16 v7, 0x240

    :cond_5f
    :goto_5f
    iput v7, p0, Le5/x$a;->g:I

    if-ne v4, v1, :cond_7d

    if-ne v0, v1, :cond_6b

    sget-object v0, Le5/x;->c:[I

    sub-int/2addr v5, v3

    aget v0, v0, v5

    goto :goto_70

    :cond_6b
    sget-object v0, Le5/x;->d:[I

    sub-int/2addr v5, v3

    aget v0, v0, v5

    :goto_70
    iput v0, p0, Le5/x$a;->f:I

    mul-int/lit8 v0, v0, 0xc

    iget v4, p0, Le5/x$a;->d:I

    div-int/2addr v0, v4

    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x4

    iput v0, p0, Le5/x$a;->c:I

    goto :goto_ac

    :cond_7d
    const/16 v7, 0x90

    if-ne v0, v1, :cond_99

    if-ne v4, v6, :cond_89

    sget-object v0, Le5/x;->e:[I

    sub-int/2addr v5, v3

    aget v0, v0, v5

    goto :goto_8e

    :cond_89
    sget-object v0, Le5/x;->f:[I

    sub-int/2addr v5, v3

    aget v0, v0, v5

    :goto_8e
    iput v0, p0, Le5/x$a;->f:I

    mul-int/lit16 v0, v0, 0x90

    iget v4, p0, Le5/x$a;->d:I

    div-int/2addr v0, v4

    add-int/2addr v0, v2

    iput v0, p0, Le5/x$a;->c:I

    goto :goto_ac

    :cond_99
    sget-object v0, Le5/x;->g:[I

    sub-int/2addr v5, v3

    aget v0, v0, v5

    iput v0, p0, Le5/x$a;->f:I

    if-ne v4, v3, :cond_a4

    const/16 v7, 0x48

    :cond_a4
    mul-int v7, v7, v0

    iget v0, p0, Le5/x$a;->d:I

    div-int/2addr v7, v0

    add-int/2addr v7, v2

    iput v7, p0, Le5/x$a;->c:I

    :goto_ac
    shr-int/lit8 p1, p1, 0x6

    and-int/2addr p1, v1

    if-ne p1, v1, :cond_b2

    const/4 v6, 0x1

    :cond_b2
    iput v6, p0, Le5/x$a;->e:I

    return v3

    :cond_b5
    :goto_b5
    return v2
.end method
