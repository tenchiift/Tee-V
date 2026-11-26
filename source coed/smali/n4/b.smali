###### Class n4.b (n4.b)
.class public final Ln4/b;
.super Ljava/lang/Object;

# interfaces
.implements Li4/e;


# static fields
.field public static final f:I


# instance fields
.field public final b:J

.field public final c:Lb5/m;

.field public d:Ln4/c;

.field public e:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "ID3"

    invoke-static {v0}, Lb5/r;->g(Ljava/lang/String;)I

    move-result v0

    sput v0, Ln4/b;->f:I

    return-void
.end method

.method public constructor <init>()V
    .registers 3

    const-wide/16 v0, 0x0

    invoke-direct {p0, v0, v1}, Ln4/b;-><init>(J)V

    return-void
.end method

.method public constructor <init>(J)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Ln4/b;->b:J

    new-instance p1, Lb5/m;

    const/16 p2, 0xc8

    invoke-direct {p1, p2}, Lb5/m;-><init>(I)V

    iput-object p1, p0, Ln4/b;->c:Lb5/m;

    return-void
.end method


# virtual methods
.method public final b()V
    .registers 3

    const/4 v0, 0x0

    iput-boolean v0, p0, Ln4/b;->e:Z

    iget-object v1, p0, Ln4/b;->d:Ln4/c;

    iput v0, v1, Ln4/c;->e:I

    iput v0, v1, Ln4/c;->f:I

    const/16 v0, 0x100

    iput v0, v1, Ln4/c;->g:I

    return-void
.end method

.method public final e(Li4/b;)Z
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    new-instance v0, Lb5/m;

    const/16 v1, 0xa

    invoke-direct {v0, v1}, Lb5/m;-><init>(I)V

    new-instance v2, Lb5/l;

    iget-object v3, v0, Lb5/m;->a:[B

    array-length v4, v3

    invoke-direct {v2, v3, v4}, Lb5/l;-><init>([BI)V

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_11
    iget-object v5, v0, Lb5/m;->a:[B

    invoke-virtual {p1, v5, v3, v1, v3}, Li4/b;->b([BIIZ)Z

    invoke-virtual {v0, v3}, Lb5/m;->w(I)V

    invoke-virtual {v0}, Lb5/m;->p()I

    move-result v5

    sget v6, Ln4/b;->f:I

    const/16 v7, 0xe

    const/4 v8, 0x6

    if-eq v5, v6, :cond_73

    iput v3, p1, Li4/b;->e:I

    invoke-virtual {p1, v4, v3}, Li4/b;->a(IZ)Z

    move v5, v4

    :goto_2a
    const/4 v1, 0x0

    const/4 v6, 0x0

    :goto_2c
    iget-object v9, v0, Lb5/m;->a:[B

    const/4 v10, 0x2

    invoke-virtual {p1, v9, v3, v10, v3}, Li4/b;->b([BIIZ)Z

    invoke-virtual {v0, v3}, Lb5/m;->w(I)V

    invoke-virtual {v0}, Lb5/m;->s()I

    move-result v9

    const v10, 0xfff6

    and-int/2addr v9, v10

    const v10, 0xfff0

    if-eq v9, v10, :cond_51

    iput v3, p1, Li4/b;->e:I

    add-int/lit8 v5, v5, 0x1

    sub-int v1, v5, v4

    const/16 v6, 0x2000

    if-lt v1, v6, :cond_4d

    goto :goto_6b

    :cond_4d
    invoke-virtual {p1, v5, v3}, Li4/b;->a(IZ)Z

    goto :goto_2a

    :cond_51
    const/4 v9, 0x1

    add-int/2addr v1, v9

    const/4 v10, 0x4

    if-lt v1, v10, :cond_5b

    const/16 v11, 0xbc

    if-le v6, v11, :cond_5b

    return v9

    :cond_5b
    iget-object v9, v0, Lb5/m;->a:[B

    invoke-virtual {p1, v9, v3, v10, v3}, Li4/b;->b([BIIZ)Z

    invoke-virtual {v2, v7}, Lb5/l;->i(I)V

    const/16 v9, 0xd

    invoke-virtual {v2, v9}, Lb5/l;->f(I)I

    move-result v9

    if-gt v9, v8, :cond_6c

    :goto_6b
    return v3

    :cond_6c
    add-int/lit8 v10, v9, -0x6

    invoke-virtual {p1, v10, v3}, Li4/b;->a(IZ)Z

    add-int/2addr v6, v9

    goto :goto_2c

    :cond_73
    iget-object v5, v0, Lb5/m;->a:[B

    aget-byte v6, v5, v8

    and-int/lit8 v6, v6, 0x7f

    shl-int/lit8 v6, v6, 0x15

    const/4 v8, 0x7

    aget-byte v9, v5, v8

    and-int/lit8 v9, v9, 0x7f

    shl-int/lit8 v7, v9, 0xe

    or-int/2addr v6, v7

    const/16 v7, 0x8

    aget-byte v7, v5, v7

    and-int/lit8 v7, v7, 0x7f

    shl-int/2addr v7, v8

    or-int/2addr v6, v7

    const/16 v7, 0x9

    aget-byte v5, v5, v7

    and-int/lit8 v5, v5, 0x7f

    or-int/2addr v5, v6

    add-int/lit8 v6, v5, 0xa

    add-int/2addr v4, v6

    invoke-virtual {p1, v5, v3}, Li4/b;->a(IZ)Z

    goto/16 :goto_11
.end method

.method public final f(Li4/f;)V
    .registers 5

    new-instance v0, Ln4/c;

    const/4 v1, 0x0

    invoke-interface {p1, v1}, Li4/f;->k(I)Li4/m;

    move-result-object v1

    const/4 v2, 0x1

    invoke-interface {p1, v2}, Li4/f;->k(I)Li4/m;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ln4/c;-><init>(Li4/m;Li4/m;)V

    iput-object v0, p0, Ln4/b;->d:Ln4/c;

    invoke-interface {p1}, Li4/f;->e()V

    sget-object v0, Li4/l;->a:Li4/l$a;

    invoke-interface {p1, v0}, Li4/f;->d(Li4/l;)V

    return-void
.end method

.method public final g(Li4/b;Li4/j;)I
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    iget-object p2, p0, Ln4/b;->c:Lb5/m;

    iget-object v0, p2, Lb5/m;->a:[B

    const/16 v1, 0xc8

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2, v1}, Li4/b;->c([BII)I

    move-result p1

    const/4 v0, -0x1

    if-ne p1, v0, :cond_f

    return v0

    :cond_f
    invoke-virtual {p2, v2}, Lb5/m;->w(I)V

    invoke-virtual {p2, p1}, Lb5/m;->v(I)V

    iget-boolean p1, p0, Ln4/b;->e:Z

    if-nez p1, :cond_22

    iget-object p1, p0, Ln4/b;->d:Ln4/c;

    iget-wide v0, p0, Ln4/b;->b:J

    iput-wide v0, p1, Ln4/c;->l:J

    const/4 p1, 0x1

    iput-boolean p1, p0, Ln4/b;->e:Z

    :cond_22
    iget-object p1, p0, Ln4/b;->d:Ln4/c;

    invoke-virtual {p1, p2}, Ln4/c;->a(Lb5/m;)V

    return v2
.end method
