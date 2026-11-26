###### Class k6.j (k6.j)
.class public abstract Lk6/j;
.super Ljava/lang/Object;


# instance fields
.field public final a:Lcom/google/android/exoplayer2/Format;

.field public final b:Lq9/r;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lq9/r<",
            "Lk6/b;",
            ">;"
        }
    .end annotation
.end field

.field public final c:J

.field public final d:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lk6/e;",
            ">;"
        }
    .end annotation
.end field

.field public final e:Lk6/i;


# direct methods
.method public constructor <init>()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public constructor <init>(Lcom/google/android/exoplayer2/Format;Ljava/util/List;Lk6/k;Ljava/util/List;)V
    .registers 11

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Ld7/a;->b(Z)V

    iput-object p1, p0, Lk6/j;->a:Lcom/google/android/exoplayer2/Format;

    invoke-static {p2}, Lq9/r;->H(Ljava/util/Collection;)Lq9/r;

    move-result-object p1

    iput-object p1, p0, Lk6/j;->b:Lq9/r;

    if-nez p4, :cond_19

    sget-object p1, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    goto :goto_1d

    :cond_19
    invoke-static {p4}, Lj$/util/DesugarCollections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    :goto_1d
    iput-object p1, p0, Lk6/j;->d:Ljava/util/List;

    invoke-virtual {p3, p0}, Lk6/k;->a(Lk6/j;)Lk6/i;

    move-result-object p1

    iput-object p1, p0, Lk6/j;->e:Lk6/i;

    iget-wide v0, p3, Lk6/k;->c:J

    const-wide/32 v2, 0xf4240

    iget-wide v4, p3, Lk6/k;->b:J

    invoke-static/range {v0 .. v5}, Ld7/j0;->K(JJJ)J

    move-result-wide p1

    iput-wide p1, p0, Lk6/j;->c:J

    return-void
.end method


# virtual methods
.method public abstract g()Ljava/lang/String;
.end method

.method public abstract h()Lj6/c;
.end method

.method public abstract l()Lk6/i;
.end method

###### Class k6.j.a (k6.j$a)
.class public final Lk6/j$a;
.super Lk6/j;

# interfaces
.implements Lj6/c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field public final f:Lk6/k$a;


# direct methods
.method public constructor <init>(Lcom/google/android/exoplayer2/Format;Lq9/r;Lk6/k$a;Ljava/util/ArrayList;)V
    .registers 5

    invoke-direct {p0, p1, p2, p3, p4}, Lk6/j;-><init>(Lcom/google/android/exoplayer2/Format;Ljava/util/List;Lk6/k;Ljava/util/List;)V

    iput-object p3, p0, Lk6/j$a;->f:Lk6/k$a;

    return-void
.end method


# virtual methods
.method public final a(J)J
    .registers 4

    iget-object v0, p0, Lk6/j$a;->f:Lk6/k$a;

    invoke-virtual {v0, p1, p2}, Lk6/k$a;->g(J)J

    move-result-wide p1

    return-wide p1
.end method

.method public final b(JJ)J
    .registers 6

    iget-object v0, p0, Lk6/j$a;->f:Lk6/k$a;

    invoke-virtual {v0, p1, p2, p3, p4}, Lk6/k$a;->f(JJ)J

    move-result-wide p1

    return-wide p1
.end method

.method public final c()Z
    .registers 2

    iget-object v0, p0, Lk6/j$a;->f:Lk6/k$a;

    invoke-virtual {v0}, Lk6/k$a;->i()Z

    move-result v0

    return v0
.end method

.method public final d()J
    .registers 3

    iget-object v0, p0, Lk6/j$a;->f:Lk6/k$a;

    iget-wide v0, v0, Lk6/k$a;->d:J

    return-wide v0
.end method

.method public final e(JJ)J
    .registers 6

    iget-object v0, p0, Lk6/j$a;->f:Lk6/k$a;

    invoke-virtual {v0, p1, p2, p3, p4}, Lk6/k$a;->e(JJ)J

    move-result-wide p1

    return-wide p1
.end method

.method public final f(JJ)J
    .registers 6

    iget-object v0, p0, Lk6/j$a;->f:Lk6/k$a;

    invoke-virtual {v0, p1, p2, p3, p4}, Lk6/k$a;->c(JJ)J

    move-result-wide p1

    return-wide p1
.end method

.method public final g()Ljava/lang/String;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public final h()Lj6/c;
    .registers 1

    return-object p0
.end method

.method public final i(JJ)J
    .registers 8

    iget-object v0, p0, Lk6/j$a;->f:Lk6/k$a;

    iget-object v1, v0, Lk6/k$a;->f:Ljava/util/List;

    if-eqz v1, :cond_c

    const-wide p1, -0x7fffffffffffffffL    # -4.9E-324

    return-wide p1

    :cond_c
    invoke-virtual {v0, p1, p2, p3, p4}, Lk6/k$a;->c(JJ)J

    move-result-wide v1

    invoke-virtual {v0, p1, p2, p3, p4}, Lk6/k$a;->b(JJ)J

    move-result-wide p3

    add-long/2addr p3, v1

    invoke-virtual {v0, p3, p4}, Lk6/k$a;->g(J)J

    move-result-wide v1

    invoke-virtual {v0, p3, p4, p1, p2}, Lk6/k$a;->e(JJ)J

    move-result-wide p1

    add-long/2addr p1, v1

    iget-wide p3, v0, Lk6/k$a;->i:J

    sub-long/2addr p1, p3

    return-wide p1
.end method

.method public final j(J)Lk6/i;
    .registers 4

    iget-object v0, p0, Lk6/j$a;->f:Lk6/k$a;

    invoke-virtual {v0, p0, p1, p2}, Lk6/k$a;->h(Lk6/j$a;J)Lk6/i;

    move-result-object p1

    return-object p1
.end method

.method public final k(J)J
    .registers 4

    iget-object v0, p0, Lk6/j$a;->f:Lk6/k$a;

    invoke-virtual {v0, p1, p2}, Lk6/k$a;->d(J)J

    move-result-wide p1

    return-wide p1
.end method

.method public final l()Lk6/i;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public final n(JJ)J
    .registers 6

    iget-object v0, p0, Lk6/j$a;->f:Lk6/k$a;

    invoke-virtual {v0, p1, p2, p3, p4}, Lk6/k$a;->b(JJ)J

    move-result-wide p1

    return-wide p1
.end method

###### Class k6.j.b (k6.j$b)
.class public final Lk6/j$b;
.super Lk6/j;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# instance fields
.field public final f:Lk6/i;

.field public final g:Lg4/c;


# direct methods
.method public constructor <init>(Lcom/google/android/exoplayer2/Format;Lq9/r;Lk6/k$e;Ljava/util/ArrayList;)V
    .registers 11

    invoke-direct {p0, p1, p2, p3, p4}, Lk6/j;-><init>(Lcom/google/android/exoplayer2/Format;Ljava/util/List;Lk6/k;Ljava/util/List;)V

    const/4 p1, 0x0

    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lk6/b;

    iget-object p1, p1, Lk6/b;->a:Ljava/lang/String;

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    iget-wide v4, p3, Lk6/k$e;->e:J

    const-wide/16 p1, 0x0

    const/4 p4, 0x0

    cmp-long v0, v4, p1

    if-gtz v0, :cond_1a

    move-object v0, p4

    goto :goto_22

    :cond_1a
    new-instance v0, Lk6/i;

    const/4 v1, 0x0

    iget-wide v2, p3, Lk6/k$e;->d:J

    invoke-direct/range {v0 .. v5}, Lk6/i;-><init>(Ljava/lang/String;JJ)V

    :goto_22
    iput-object v0, p0, Lk6/j$b;->f:Lk6/i;

    if-eqz v0, :cond_27

    goto :goto_37

    :cond_27
    new-instance p4, Lg4/c;

    new-instance v0, Lk6/i;

    const/4 v1, 0x0

    const-wide/16 v2, 0x0

    const-wide/16 v4, -0x1

    invoke-direct/range {v0 .. v5}, Lk6/i;-><init>(Ljava/lang/String;JJ)V

    const/4 p1, 0x1

    invoke-direct {p4, v0, p1}, Lg4/c;-><init>(Ljava/lang/Object;I)V

    :goto_37
    iput-object p4, p0, Lk6/j$b;->g:Lg4/c;

    return-void
.end method


# virtual methods
.method public final g()Ljava/lang/String;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public final h()Lj6/c;
    .registers 2

    iget-object v0, p0, Lk6/j$b;->g:Lg4/c;

    return-object v0
.end method

.method public final l()Lk6/i;
    .registers 2

    iget-object v0, p0, Lk6/j$b;->f:Lk6/i;

    return-object v0
.end method
