###### Class p4.b (p4.b)
.class public final Lp4/b;
.super Ljava/lang/Object;


# instance fields
.field public final a:Lb5/m;

.field public b:I


# direct methods
.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lb5/m;

    const/16 v1, 0x8

    invoke-direct {v0, v1}, Lb5/m;-><init>(I)V

    iput-object v0, p0, Lp4/b;->a:Lb5/m;

    return-void
.end method


# virtual methods
.method public final a(Li4/b;)J
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    iget-object v0, p0, Lp4/b;->a:Lb5/m;

    iget-object v1, v0, Lb5/m;->a:[B

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-virtual {p1, v1, v2, v3, v2}, Li4/b;->b([BIIZ)Z

    iget-object v1, v0, Lb5/m;->a:[B

    aget-byte v1, v1, v2

    and-int/lit16 v1, v1, 0xff

    if-nez v1, :cond_14

    const-wide/high16 v0, -0x8000000000000000L

    return-wide v0

    :cond_14
    const/16 v4, 0x80

    const/4 v5, 0x0

    :goto_17
    and-int v6, v1, v4

    if-nez v6, :cond_20

    shr-int/lit8 v4, v4, 0x1

    add-int/lit8 v5, v5, 0x1

    goto :goto_17

    :cond_20
    not-int v4, v4

    and-int/2addr v1, v4

    iget-object v4, v0, Lb5/m;->a:[B

    invoke-virtual {p1, v4, v3, v5, v2}, Li4/b;->b([BIIZ)Z

    :goto_27
    if-ge v2, v5, :cond_35

    shl-int/lit8 p1, v1, 0x8

    iget-object v1, v0, Lb5/m;->a:[B

    add-int/lit8 v2, v2, 0x1

    aget-byte v1, v1, v2

    and-int/lit16 v1, v1, 0xff

    add-int/2addr v1, p1

    goto :goto_27

    :cond_35
    iget p1, p0, Lp4/b;->b:I

    add-int/2addr v5, v3

    add-int/2addr v5, p1

    iput v5, p0, Lp4/b;->b:I

    int-to-long v0, v1

    return-wide v0
.end method
