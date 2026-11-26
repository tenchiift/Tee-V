###### Class m4.b (m4.b)
.class public Lm4/b;
.super Ljava/lang/Object;

# interfaces
.implements Li4/e;


# instance fields
.field public b:Lm4/f;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final b()V
    .registers 2

    iget-object v0, p0, Lm4/b;->b:Lm4/f;

    invoke-virtual {v0}, Lm4/f;->e()V

    return-void
.end method

.method public final e(Li4/b;)Z
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    const/4 v0, 0x0

    :try_start_1
    new-instance v1, Lb5/m;

    const/16 v2, 0x1b

    new-array v2, v2, [B

    invoke-direct {v1, v2, v0}, Lb5/m;-><init>([BI)V

    new-instance v2, Lm4/e$b;

    invoke-direct {v2}, Lm4/e$b;-><init>()V

    const/4 v3, 0x1

    invoke-static {p1, v2, v1, v3}, Lm4/e;->b(Li4/b;Lm4/e$b;Lb5/m;Z)Z

    move-result v4

    if-eqz v4, :cond_5c

    iget v4, v2, Lm4/e$b;->a:I

    const/4 v5, 0x2

    and-int/2addr v4, v5

    if-ne v4, v5, :cond_5c

    iget v2, v2, Lm4/e$b;->e:I

    const/4 v4, 0x7

    if-ge v2, v4, :cond_22

    goto :goto_5c

    :cond_22
    invoke-virtual {v1}, Lb5/m;->t()V

    iget-object v2, v1, Lb5/m;->a:[B

    invoke-virtual {p1, v2, v0, v4, v0}, Li4/b;->b([BIIZ)Z

    invoke-virtual {v1}, Lb5/m;->n()I

    move-result p1

    const/16 v2, 0x7f

    if-ne p1, v2, :cond_47

    invoke-virtual {v1}, Lb5/m;->o()J

    move-result-wide v4

    const-wide/32 v6, 0x464c4143

    cmp-long p1, v4, v6

    if-nez p1, :cond_47

    new-instance p1, Lm4/a;

    invoke-direct {p1}, Lm4/f;-><init>()V

    iput-object p1, p0, Lm4/b;->b:Lm4/f;

    return v3

    :catchall_45
    move-exception p1

    goto :goto_5b

    :cond_47
    invoke-virtual {v1}, Lb5/m;->t()V
    :try_end_4a
    .catch Lc4/b0; {:try_start_1 .. :try_end_4a} :catch_5c
    .catchall {:try_start_1 .. :try_end_4a} :catchall_45

    :try_start_4a
    invoke-static {v3, v1, v3}, Lm4/i;->a(ILb5/m;Z)Z

    move-result p1
    :try_end_4e
    .catch Lc4/b0; {:try_start_4a .. :try_end_4e} :catch_4f
    .catchall {:try_start_4a .. :try_end_4e} :catchall_45

    goto :goto_51

    :catch_4f
    nop

    const/4 p1, 0x0

    :goto_51
    if-eqz p1, :cond_5c

    :try_start_53
    new-instance p1, Lm4/h;

    invoke-direct {p1}, Lm4/h;-><init>()V

    iput-object p1, p0, Lm4/b;->b:Lm4/f;
    :try_end_5a
    .catch Lc4/b0; {:try_start_53 .. :try_end_5a} :catch_5c
    .catchall {:try_start_53 .. :try_end_5a} :catchall_45

    return v3

    :goto_5b
    throw p1

    :catch_5c
    :cond_5c
    :goto_5c
    return v0
.end method

.method public final f(Li4/f;)V
    .registers 4

    const/4 v0, 0x0

    invoke-interface {p1, v0}, Li4/f;->k(I)Li4/m;

    move-result-object v0

    invoke-interface {p1}, Li4/f;->e()V

    iget-object v1, p0, Lm4/b;->b:Lm4/f;

    iput-object p1, v1, Lm4/f;->e:Li4/f;

    iput-object v0, v1, Lm4/f;->d:Li4/m;

    return-void
.end method

.method public final g(Li4/b;Li4/j;)I
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    iget-object v0, p0, Lm4/b;->b:Lm4/f;

    invoke-virtual {v0, p1, p2}, Lm4/f;->b(Li4/b;Li4/j;)I

    move-result p1

    return p1
.end method
