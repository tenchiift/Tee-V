###### Class p4.c (p4.c)
.class public final Lp4/c;
.super Ljava/lang/Object;


# static fields
.field public static final d:[J


# instance fields
.field public final a:[B

.field public b:I

.field public c:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/16 v0, 0x8

    new-array v0, v0, [J

    fill-array-data v0, :array_a

    sput-object v0, Lp4/c;->d:[J

    return-void

    :array_a
    .array-data 8
        0x80
        0x40
        0x20
        0x10
        0x8
        0x4
        0x2
        0x1
    .end array-data
.end method

.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x8

    new-array v0, v0, [B

    iput-object v0, p0, Lp4/c;->a:[B

    return-void
.end method

.method public static a(IZ[B)J
    .registers 10

    const/4 v0, 0x0

    aget-byte v0, p2, v0

    int-to-long v0, v0

    const-wide/16 v2, 0xff

    and-long/2addr v0, v2

    if-eqz p1, :cond_11

    add-int/lit8 p1, p0, -0x1

    sget-object v4, Lp4/c;->d:[J

    aget-wide v5, v4, p1

    not-long v4, v5

    and-long/2addr v0, v4

    :cond_11
    const/4 p1, 0x1

    :goto_12
    if-ge p1, p0, :cond_1f

    const/16 v4, 0x8

    shl-long/2addr v0, v4

    aget-byte v4, p2, p1

    int-to-long v4, v4

    and-long/2addr v4, v2

    or-long/2addr v0, v4

    add-int/lit8 p1, p1, 0x1

    goto :goto_12

    :cond_1f
    return-wide v0
.end method


# virtual methods
.method public final b(Li4/b;ZZI)J
    .registers 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    iget v0, p0, Lp4/c;->b:I

    iget-object v1, p0, Lp4/c;->a:[B

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez v0, :cond_3c

    invoke-virtual {p1, v1, v3, v2, p2}, Li4/b;->e([BIIZ)Z

    move-result p2

    if-nez p2, :cond_11

    const-wide/16 p1, -0x1

    return-wide p1

    :cond_11
    aget-byte p2, v1, v3

    and-int/lit16 p2, p2, 0xff

    const/4 v0, 0x0

    :goto_16
    const/16 v4, 0x8

    const/4 v5, -0x1

    if-ge v0, v4, :cond_2c

    sget-object v4, Lp4/c;->d:[J

    aget-wide v6, v4, v0

    int-to-long v8, p2

    and-long/2addr v6, v8

    const-wide/16 v8, 0x0

    cmp-long v4, v6, v8

    if-eqz v4, :cond_29

    add-int/2addr v0, v2

    goto :goto_2d

    :cond_29
    add-int/lit8 v0, v0, 0x1

    goto :goto_16

    :cond_2c
    const/4 v0, -0x1

    :goto_2d
    iput v0, p0, Lp4/c;->c:I

    if-eq v0, v5, :cond_34

    iput v2, p0, Lp4/c;->b:I

    goto :goto_3c

    :cond_34
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "No valid varint length mask found"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_3c
    :goto_3c
    iget p2, p0, Lp4/c;->c:I

    if-le p2, p4, :cond_45

    iput v3, p0, Lp4/c;->b:I

    const-wide/16 p1, -0x2

    return-wide p1

    :cond_45
    if-eq p2, v2, :cond_4b

    sub-int/2addr p2, v2

    invoke-virtual {p1, v1, v2, p2, v3}, Li4/b;->e([BIIZ)Z

    :cond_4b
    iput v3, p0, Lp4/c;->b:I

    iget p1, p0, Lp4/c;->c:I

    invoke-static {p1, p3, v1}, Lp4/c;->a(IZ[B)J

    move-result-wide p1

    return-wide p1
.end method
