###### Class m4.e (m4.e)
.class public final Lm4/e;
.super Ljava/lang/Object;


# static fields
.field public static final a:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "OggS"

    invoke-static {v0}, Lb5/r;->g(Ljava/lang/String;)I

    move-result v0

    sput v0, Lm4/e;->a:I

    return-void
.end method

.method public static a(Lm4/e$b;ILm4/e$a;)V
    .registers 6

    const/4 v0, 0x0

    iput v0, p2, Lm4/e$a;->b:I

    iput v0, p2, Lm4/e$a;->a:I

    :cond_5
    iget v0, p2, Lm4/e$a;->b:I

    add-int v1, p1, v0

    iget v2, p0, Lm4/e$b;->c:I

    if-ge v1, v2, :cond_1e

    iget-object v2, p0, Lm4/e$b;->f:[I

    add-int/lit8 v0, v0, 0x1

    iput v0, p2, Lm4/e$a;->b:I

    aget v0, v2, v1

    iget v1, p2, Lm4/e$a;->a:I

    add-int/2addr v1, v0

    iput v1, p2, Lm4/e$a;->a:I

    const/16 v1, 0xff

    if-eq v0, v1, :cond_5

    :cond_1e
    return-void
.end method

.method public static b(Li4/b;Lm4/e$b;Lb5/m;Z)Z
    .registers 20
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    invoke-virtual {v2}, Lb5/m;->t()V

    const/4 v3, 0x0

    iput v3, v1, Lm4/e$b;->a:I

    const-wide/16 v4, 0x0

    iput-wide v4, v1, Lm4/e$b;->b:J

    iput v3, v1, Lm4/e$b;->c:I

    iput v3, v1, Lm4/e$b;->d:I

    iput v3, v1, Lm4/e$b;->e:I

    iget-object v4, v1, Lm4/e$b;->f:[I

    iget-wide v5, v0, Li4/b;->b:J

    const-wide/16 v7, -0x1

    cmp-long v9, v5, v7

    if-eqz v9, :cond_2d

    iget-wide v7, v0, Li4/b;->c:J

    iget v9, v0, Li4/b;->e:I

    int-to-long v9, v9

    add-long/2addr v7, v9

    sub-long/2addr v5, v7

    const-wide/16 v7, 0x1b

    cmp-long v9, v5, v7

    if-ltz v9, :cond_38

    :cond_2d
    iget-object v5, v2, Lb5/m;->a:[B

    const/16 v6, 0x1b

    const/4 v7, 0x1

    invoke-virtual {v0, v5, v3, v6, v7}, Li4/b;->b([BIIZ)Z

    move-result v5

    if-nez v5, :cond_41

    :cond_38
    if-eqz p3, :cond_3b

    goto :goto_5f

    :cond_3b
    new-instance v0, Ljava/io/EOFException;

    invoke-direct {v0}, Ljava/io/EOFException;-><init>()V

    throw v0

    :cond_41
    invoke-virtual {v2}, Lb5/m;->o()J

    move-result-wide v5

    sget v8, Lm4/e;->a:I

    int-to-long v8, v8

    cmp-long v10, v5, v8

    if-eqz v10, :cond_57

    if-eqz p3, :cond_4f

    goto :goto_5f

    :cond_4f
    new-instance v0, Lc4/b0;

    const-string v1, "expected OggS capture pattern at begin of page"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_57
    invoke-virtual {v2}, Lb5/m;->n()I

    move-result v5

    if-eqz v5, :cond_68

    if-eqz p3, :cond_60

    :goto_5f
    return v3

    :cond_60
    new-instance v0, Lc4/b0;

    const-string v1, "unsupported bit stream revision"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_68
    invoke-virtual {v2}, Lb5/m;->n()I

    move-result v5

    iput v5, v1, Lm4/e$b;->a:I

    iget-object v5, v2, Lb5/m;->a:[B

    iget v6, v2, Lb5/m;->b:I

    add-int/lit8 v8, v6, 0x1

    iput v8, v2, Lb5/m;->b:I

    aget-byte v9, v5, v6

    int-to-long v9, v9

    const-wide/16 v11, 0xff

    and-long/2addr v9, v11

    add-int/lit8 v13, v6, 0x2

    iput v13, v2, Lb5/m;->b:I

    aget-byte v8, v5, v8

    int-to-long v14, v8

    and-long/2addr v14, v11

    const/16 v8, 0x8

    shl-long/2addr v14, v8

    or-long/2addr v9, v14

    add-int/lit8 v14, v6, 0x3

    iput v14, v2, Lb5/m;->b:I

    aget-byte v13, v5, v13

    const/16 p3, 0x8

    const/4 v15, 0x1

    int-to-long v7, v13

    and-long/2addr v7, v11

    const/16 v13, 0x10

    shl-long/2addr v7, v13

    or-long/2addr v7, v9

    add-int/lit8 v9, v6, 0x4

    iput v9, v2, Lb5/m;->b:I

    aget-byte v10, v5, v14

    int-to-long v13, v10

    and-long/2addr v13, v11

    const/16 v10, 0x18

    shl-long/2addr v13, v10

    or-long/2addr v7, v13

    add-int/lit8 v10, v6, 0x5

    iput v10, v2, Lb5/m;->b:I

    aget-byte v9, v5, v9

    int-to-long v13, v9

    and-long/2addr v13, v11

    const/16 v9, 0x20

    shl-long/2addr v13, v9

    or-long/2addr v7, v13

    add-int/lit8 v9, v6, 0x6

    iput v9, v2, Lb5/m;->b:I

    aget-byte v10, v5, v10

    int-to-long v13, v10

    and-long/2addr v13, v11

    const/16 v10, 0x28

    shl-long/2addr v13, v10

    or-long/2addr v7, v13

    add-int/lit8 v10, v6, 0x7

    iput v10, v2, Lb5/m;->b:I

    aget-byte v9, v5, v9

    int-to-long v13, v9

    and-long/2addr v13, v11

    const/16 v9, 0x30

    shl-long/2addr v13, v9

    or-long/2addr v7, v13

    add-int/lit8 v6, v6, 0x8

    iput v6, v2, Lb5/m;->b:I

    aget-byte v5, v5, v10

    int-to-long v5, v5

    and-long/2addr v5, v11

    const/16 v9, 0x38

    shl-long/2addr v5, v9

    or-long/2addr v5, v7

    iput-wide v5, v1, Lm4/e$b;->b:J

    invoke-virtual {v2}, Lb5/m;->h()J

    invoke-virtual {v2}, Lb5/m;->h()J

    invoke-virtual {v2}, Lb5/m;->h()J

    invoke-virtual {v2}, Lb5/m;->n()I

    move-result v5

    iput v5, v1, Lm4/e$b;->c:I

    invoke-virtual {v2}, Lb5/m;->t()V

    iget v5, v1, Lm4/e$b;->c:I

    add-int/lit8 v6, v5, 0x1b

    iput v6, v1, Lm4/e$b;->d:I

    iget-object v6, v2, Lb5/m;->a:[B

    invoke-virtual {v0, v6, v3, v5, v3}, Li4/b;->b([BIIZ)Z

    :goto_f2
    iget v0, v1, Lm4/e$b;->c:I

    if-ge v3, v0, :cond_104

    invoke-virtual {v2}, Lb5/m;->n()I

    move-result v0

    aput v0, v4, v3

    iget v5, v1, Lm4/e$b;->e:I

    add-int/2addr v5, v0

    iput v5, v1, Lm4/e$b;->e:I

    add-int/lit8 v3, v3, 0x1

    goto :goto_f2

    :cond_104
    return v15
.end method

.method public static c(Li4/b;)V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    const/16 v0, 0x800

    new-array v1, v0, [B

    :goto_4
    iget-wide v2, p0, Li4/b;->b:J

    const-wide/16 v4, -0x1

    cmp-long v6, v2, v4

    if-eqz v6, :cond_20

    iget-wide v4, p0, Li4/b;->c:J

    int-to-long v6, v0

    add-long/2addr v6, v4

    cmp-long v8, v6, v2

    if-lez v8, :cond_20

    sub-long/2addr v2, v4

    long-to-int v0, v2

    const/4 v2, 0x4

    if-lt v0, v2, :cond_1a

    goto :goto_20

    :cond_1a
    new-instance p0, Ljava/io/EOFException;

    invoke-direct {p0}, Ljava/io/EOFException;-><init>()V

    throw p0

    :cond_20
    :goto_20
    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2, v0, v2}, Li4/b;->b([BIIZ)Z

    :goto_24
    add-int/lit8 v3, v0, -0x3

    if-ge v2, v3, :cond_4b

    aget-byte v3, v1, v2

    const/16 v4, 0x4f

    if-ne v3, v4, :cond_48

    add-int/lit8 v3, v2, 0x1

    aget-byte v3, v1, v3

    const/16 v4, 0x67

    if-ne v3, v4, :cond_48

    add-int/lit8 v3, v2, 0x2

    aget-byte v3, v1, v3

    if-ne v3, v4, :cond_48

    add-int/lit8 v3, v2, 0x3

    aget-byte v3, v1, v3

    const/16 v4, 0x53

    if-ne v3, v4, :cond_48

    invoke-virtual {p0, v2}, Li4/b;->f(I)V

    return-void

    :cond_48
    add-int/lit8 v2, v2, 0x1

    goto :goto_24

    :cond_4b
    invoke-virtual {p0, v3}, Li4/b;->f(I)V

    goto :goto_4
.end method

###### Class m4.e.a (m4.e$a)
.class public final Lm4/e$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field public a:I

.field public b:I

###### Class m4.e.b (m4.e$b)
.class public final Lm4/e$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation


# instance fields
.field public a:I

.field public b:J

.field public c:I

.field public d:I

.field public e:I

.field public final f:[I


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0xff

    new-array v0, v0, [I

    iput-object v0, p0, Lm4/e$b;->f:[I

    return-void
.end method
