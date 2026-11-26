###### Class t5.d (t5.d)
.class public final Lt5/d;
.super Ljava/lang/Object;


# instance fields
.field public final a:Lt5/e;

.field public final b:Ld7/x;

.field public c:I

.field public d:I

.field public e:Z


# direct methods
.method public constructor <init>()V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lt5/e;

    invoke-direct {v0}, Lt5/e;-><init>()V

    iput-object v0, p0, Lt5/d;->a:Lt5/e;

    new-instance v0, Ld7/x;

    const v1, 0xfe01

    new-array v1, v1, [B

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ld7/x;-><init>([BI)V

    iput-object v0, p0, Lt5/d;->b:Ld7/x;

    const/4 v0, -0x1

    iput v0, p0, Lt5/d;->c:I

    return-void
.end method


# virtual methods
.method public final a(I)I
    .registers 7

    const/4 v0, 0x0

    iput v0, p0, Lt5/d;->d:I

    :cond_3
    iget v1, p0, Lt5/d;->d:I

    add-int v2, p1, v1

    iget-object v3, p0, Lt5/d;->a:Lt5/e;

    iget v4, v3, Lt5/e;->c:I

    if-ge v2, v4, :cond_1a

    iget-object v3, v3, Lt5/e;->f:[I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lt5/d;->d:I

    aget v1, v3, v2

    add-int/2addr v0, v1

    const/16 v2, 0xff

    if-eq v1, v2, :cond_3

    :cond_1a
    return v0
.end method

.method public final b(Ll5/i;)Z
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p1, :cond_6

    const/4 v2, 0x1

    goto :goto_7

    :cond_6
    const/4 v2, 0x0

    :goto_7
    invoke-static {v2}, Ld7/a;->d(Z)V

    iget-boolean v2, p0, Lt5/d;->e:Z

    iget-object v3, p0, Lt5/d;->b:Ld7/x;

    if-eqz v2, :cond_15

    iput-boolean v1, p0, Lt5/d;->e:Z

    invoke-virtual {v3, v1}, Ld7/x;->x(I)V

    :cond_15
    :goto_15
    iget-boolean v2, p0, Lt5/d;->e:Z

    if-nez v2, :cond_82

    iget v2, p0, Lt5/d;->c:I

    iget-object v4, p0, Lt5/d;->a:Lt5/e;

    if-gez v2, :cond_49

    const-wide/16 v5, -0x1

    invoke-virtual {v4, p1, v5, v6}, Lt5/e;->b(Ll5/i;J)Z

    move-result v2

    if-eqz v2, :cond_48

    invoke-virtual {v4, p1, v0}, Lt5/e;->a(Ll5/i;Z)Z

    move-result v2

    if-nez v2, :cond_2e

    goto :goto_48

    :cond_2e
    iget v2, v4, Lt5/e;->d:I

    iget v5, v4, Lt5/e;->a:I

    and-int/2addr v5, v0

    if-ne v5, v0, :cond_41

    iget v5, v3, Ld7/x;->c:I

    if-nez v5, :cond_41

    invoke-virtual {p0, v1}, Lt5/d;->a(I)I

    move-result v5

    add-int/2addr v2, v5

    iget v5, p0, Lt5/d;->d:I

    goto :goto_42

    :cond_41
    const/4 v5, 0x0

    :goto_42
    :try_start_42
    invoke-interface {p1, v2}, Ll5/i;->n(I)V
    :try_end_45
    .catch Ljava/io/EOFException; {:try_start_42 .. :try_end_45} :catch_48

    iput v5, p0, Lt5/d;->c:I

    goto :goto_49

    :catch_48
    :cond_48
    :goto_48
    return v1

    :cond_49
    :goto_49
    iget v2, p0, Lt5/d;->c:I

    invoke-virtual {p0, v2}, Lt5/d;->a(I)I

    move-result v2

    iget v5, p0, Lt5/d;->c:I

    iget v6, p0, Lt5/d;->d:I

    add-int/2addr v5, v6

    if-lez v2, :cond_7a

    iget v6, v3, Ld7/x;->c:I

    add-int/2addr v6, v2

    invoke-virtual {v3, v6}, Ld7/x;->b(I)V

    iget-object v6, v3, Ld7/x;->a:[B

    iget v7, v3, Ld7/x;->c:I

    :try_start_60
    invoke-interface {p1, v6, v7, v2}, Ll5/i;->readFully([BII)V
    :try_end_63
    .catch Ljava/io/EOFException; {:try_start_60 .. :try_end_63} :catch_79

    iget v6, v3, Ld7/x;->c:I

    add-int/2addr v6, v2

    invoke-virtual {v3, v6}, Ld7/x;->z(I)V

    iget-object v2, v4, Lt5/e;->f:[I

    add-int/lit8 v6, v5, -0x1

    aget v2, v2, v6

    const/16 v6, 0xff

    if-eq v2, v6, :cond_75

    const/4 v2, 0x1

    goto :goto_76

    :cond_75
    const/4 v2, 0x0

    :goto_76
    iput-boolean v2, p0, Lt5/d;->e:Z

    goto :goto_7a

    :catch_79
    return v1

    :cond_7a
    :goto_7a
    iget v2, v4, Lt5/e;->c:I

    if-ne v5, v2, :cond_7f

    const/4 v5, -0x1

    :cond_7f
    iput v5, p0, Lt5/d;->c:I

    goto :goto_15

    :cond_82
    return v0
.end method
