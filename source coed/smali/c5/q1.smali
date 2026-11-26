###### Class c5.q1 (c5.q1)
.class public abstract Lc5/q1;
.super Ljava/lang/Object;


# static fields
.field public static final a:Lc5/q1$a;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lc5/q1$a;

    invoke-direct {v0}, Lc5/q1;-><init>()V

    sput-object v0, Lc5/q1;->a:Lc5/q1$a;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Z)I
    .registers 2

    invoke-virtual {p0}, Lc5/q1;->p()Z

    move-result p1

    if-eqz p1, :cond_8

    const/4 p1, -0x1

    return p1

    :cond_8
    const/4 p1, 0x0

    return p1
.end method

.method public abstract b(Ljava/lang/Object;)I
.end method

.method public c(Z)I
    .registers 2

    invoke-virtual {p0}, Lc5/q1;->p()Z

    move-result p1

    if-eqz p1, :cond_8

    const/4 p1, -0x1

    return p1

    :cond_8
    invoke-virtual {p0}, Lc5/q1;->o()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    return p1
.end method

.method public final d(ILc5/q1$b;Lc5/q1$c;IZ)I
    .registers 9

    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, v0}, Lc5/q1;->f(ILc5/q1$b;Z)Lc5/q1$b;

    move-result-object p2

    iget p2, p2, Lc5/q1$b;->c:I

    const-wide/16 v0, 0x0

    invoke-virtual {p0, p2, p3, v0, v1}, Lc5/q1;->m(ILc5/q1$c;J)Lc5/q1$c;

    move-result-object v2

    iget v2, v2, Lc5/q1$c;->p:I

    if-ne v2, p1, :cond_20

    invoke-virtual {p0, p2, p4, p5}, Lc5/q1;->e(IIZ)I

    move-result p1

    const/4 p2, -0x1

    if-ne p1, p2, :cond_19

    return p2

    :cond_19
    invoke-virtual {p0, p1, p3, v0, v1}, Lc5/q1;->m(ILc5/q1$c;J)Lc5/q1$c;

    move-result-object p1

    iget p1, p1, Lc5/q1$c;->o:I

    return p1

    :cond_20
    add-int/lit8 p1, p1, 0x1

    return p1
.end method

.method public e(IIZ)I
    .registers 6

    const/4 v0, 0x1

    if-eqz p2, :cond_1c

    if-eq p2, v0, :cond_1b

    const/4 v1, 0x2

    if-ne p2, v1, :cond_15

    invoke-virtual {p0, p3}, Lc5/q1;->c(Z)I

    move-result p2

    if-ne p1, p2, :cond_13

    invoke-virtual {p0, p3}, Lc5/q1;->a(Z)I

    move-result p1

    return p1

    :cond_13
    add-int/2addr p1, v0

    return p1

    :cond_15
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1}, Ljava/lang/IllegalStateException;-><init>()V

    throw p1

    :cond_1b
    return p1

    :cond_1c
    invoke-virtual {p0, p3}, Lc5/q1;->c(Z)I

    move-result p2

    if-ne p1, p2, :cond_24

    const/4 p1, -0x1

    return p1

    :cond_24
    add-int/2addr p1, v0

    return p1
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 12

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    goto :goto_69

    :cond_4
    instance-of v1, p1, Lc5/q1;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    goto :goto_6a

    :cond_a
    check-cast p1, Lc5/q1;

    invoke-virtual {p1}, Lc5/q1;->o()I

    move-result v1

    invoke-virtual {p0}, Lc5/q1;->o()I

    move-result v3

    if-ne v1, v3, :cond_6a

    invoke-virtual {p1}, Lc5/q1;->h()I

    move-result v1

    invoke-virtual {p0}, Lc5/q1;->h()I

    move-result v3

    if-eq v1, v3, :cond_21

    goto :goto_6a

    :cond_21
    new-instance v1, Lc5/q1$c;

    invoke-direct {v1}, Lc5/q1$c;-><init>()V

    new-instance v3, Lc5/q1$b;

    invoke-direct {v3}, Lc5/q1$b;-><init>()V

    new-instance v4, Lc5/q1$c;

    invoke-direct {v4}, Lc5/q1$c;-><init>()V

    new-instance v5, Lc5/q1$b;

    invoke-direct {v5}, Lc5/q1$b;-><init>()V

    const/4 v6, 0x0

    :goto_36
    invoke-virtual {p0}, Lc5/q1;->o()I

    move-result v7

    if-ge v6, v7, :cond_50

    const-wide/16 v7, 0x0

    invoke-virtual {p0, v6, v1, v7, v8}, Lc5/q1;->m(ILc5/q1$c;J)Lc5/q1$c;

    move-result-object v9

    invoke-virtual {p1, v6, v4, v7, v8}, Lc5/q1;->m(ILc5/q1$c;J)Lc5/q1$c;

    move-result-object v7

    invoke-virtual {v9, v7}, Lc5/q1$c;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_4d

    goto :goto_6a

    :cond_4d
    add-int/lit8 v6, v6, 0x1

    goto :goto_36

    :cond_50
    const/4 v1, 0x0

    :goto_51
    invoke-virtual {p0}, Lc5/q1;->h()I

    move-result v4

    if-ge v1, v4, :cond_69

    invoke-virtual {p0, v1, v3, v0}, Lc5/q1;->f(ILc5/q1$b;Z)Lc5/q1$b;

    move-result-object v4

    invoke-virtual {p1, v1, v5, v0}, Lc5/q1;->f(ILc5/q1$b;Z)Lc5/q1$b;

    move-result-object v6

    invoke-virtual {v4, v6}, Lc5/q1$b;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_66

    goto :goto_6a

    :cond_66
    add-int/lit8 v1, v1, 0x1

    goto :goto_51

    :cond_69
    :goto_69
    return v0

    :cond_6a
    :goto_6a
    return v2
.end method

.method public abstract f(ILc5/q1$b;Z)Lc5/q1$b;
.end method

.method public g(Ljava/lang/Object;Lc5/q1$b;)Lc5/q1$b;
    .registers 4

    invoke-virtual {p0, p1}, Lc5/q1;->b(Ljava/lang/Object;)I

    move-result p1

    const/4 v0, 0x1

    invoke-virtual {p0, p1, p2, v0}, Lc5/q1;->f(ILc5/q1$b;Z)Lc5/q1$b;

    move-result-object p1

    return-object p1
.end method

.method public abstract h()I
.end method

.method public hashCode()I
    .registers 8

    new-instance v0, Lc5/q1$c;

    invoke-direct {v0}, Lc5/q1$c;-><init>()V

    new-instance v1, Lc5/q1$b;

    invoke-direct {v1}, Lc5/q1$b;-><init>()V

    invoke-virtual {p0}, Lc5/q1;->o()I

    move-result v2

    add-int/lit16 v2, v2, 0xd9

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_12
    invoke-virtual {p0}, Lc5/q1;->o()I

    move-result v5

    if-ge v4, v5, :cond_28

    mul-int/lit8 v2, v2, 0x1f

    const-wide/16 v5, 0x0

    invoke-virtual {p0, v4, v0, v5, v6}, Lc5/q1;->m(ILc5/q1$c;J)Lc5/q1$c;

    move-result-object v5

    invoke-virtual {v5}, Lc5/q1$c;->hashCode()I

    move-result v5

    add-int/2addr v2, v5

    add-int/lit8 v4, v4, 0x1

    goto :goto_12

    :cond_28
    mul-int/lit8 v2, v2, 0x1f

    invoke-virtual {p0}, Lc5/q1;->h()I

    move-result v0

    add-int/2addr v0, v2

    :goto_2f
    invoke-virtual {p0}, Lc5/q1;->h()I

    move-result v2

    if-ge v3, v2, :cond_44

    mul-int/lit8 v0, v0, 0x1f

    const/4 v2, 0x1

    invoke-virtual {p0, v3, v1, v2}, Lc5/q1;->f(ILc5/q1$b;Z)Lc5/q1$b;

    move-result-object v2

    invoke-virtual {v2}, Lc5/q1$b;->hashCode()I

    move-result v2

    add-int/2addr v0, v2

    add-int/lit8 v3, v3, 0x1

    goto :goto_2f

    :cond_44
    return v0
.end method

.method public final i(Lc5/q1$c;Lc5/q1$b;IJ)Landroid/util/Pair;
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lc5/q1$c;",
            "Lc5/q1$b;",
            "IJ)",
            "Landroid/util/Pair<",
            "Ljava/lang/Object;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    const-wide/16 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move-wide v4, p4

    invoke-virtual/range {v0 .. v7}, Lc5/q1;->j(Lc5/q1$c;Lc5/q1$b;IJJ)Landroid/util/Pair;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-object p1
.end method

.method public final j(Lc5/q1$c;Lc5/q1$b;IJJ)Landroid/util/Pair;
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lc5/q1$c;",
            "Lc5/q1$b;",
            "IJJ)",
            "Landroid/util/Pair<",
            "Ljava/lang/Object;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    invoke-virtual {p0}, Lc5/q1;->o()I

    move-result v0

    invoke-static {p3, v0}, Ld7/a;->c(II)V

    invoke-virtual {p0, p3, p1, p6, p7}, Lc5/q1;->m(ILc5/q1$c;J)Lc5/q1$c;

    const-wide p6, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long p3, p4, p6

    if-nez p3, :cond_1b

    iget-wide p4, p1, Lc5/q1$c;->m:J

    cmp-long p3, p4, p6

    if-nez p3, :cond_1b

    const/4 p1, 0x0

    return-object p1

    :cond_1b
    iget p3, p1, Lc5/q1$c;->o:I

    const/4 v0, 0x0

    invoke-virtual {p0, p3, p2, v0}, Lc5/q1;->f(ILc5/q1$b;Z)Lc5/q1$b;

    :goto_21
    iget v1, p1, Lc5/q1$c;->p:I

    if-ge p3, v1, :cond_39

    iget-wide v1, p2, Lc5/q1$b;->e:J

    cmp-long v3, v1, p4

    if-eqz v3, :cond_39

    add-int/lit8 v1, p3, 0x1

    invoke-virtual {p0, v1, p2, v0}, Lc5/q1;->f(ILc5/q1$b;Z)Lc5/q1$b;

    move-result-object v2

    iget-wide v2, v2, Lc5/q1$b;->e:J

    cmp-long v4, v2, p4

    if-gtz v4, :cond_39

    move p3, v1

    goto :goto_21

    :cond_39
    const/4 p1, 0x1

    invoke-virtual {p0, p3, p2, p1}, Lc5/q1;->f(ILc5/q1$b;Z)Lc5/q1$b;

    iget-wide v0, p2, Lc5/q1$b;->e:J

    sub-long/2addr p4, v0

    iget-wide v0, p2, Lc5/q1$b;->d:J

    cmp-long p1, v0, p6

    if-eqz p1, :cond_4d

    const-wide/16 p6, 0x1

    sub-long/2addr v0, p6

    invoke-static {p4, p5, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p4

    :cond_4d
    const-wide/16 p6, 0x0

    invoke-static {p6, p7, p4, p5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p3

    const-wide/16 p5, 0x9

    cmp-long p1, p3, p5

    if-nez p1, :cond_60

    const-string p1, "XXX"

    const-string p5, "YYY"

    invoke-static {p1, p5}, Ld7/p;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_60
    iget-object p1, p2, Lc5/q1$b;->b:Ljava/lang/Object;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object p1

    return-object p1
.end method

.method public k(IIZ)I
    .registers 6

    const/4 v0, 0x1

    if-eqz p2, :cond_1c

    if-eq p2, v0, :cond_1b

    const/4 v1, 0x2

    if-ne p2, v1, :cond_15

    invoke-virtual {p0, p3}, Lc5/q1;->a(Z)I

    move-result p2

    if-ne p1, p2, :cond_13

    invoke-virtual {p0, p3}, Lc5/q1;->c(Z)I

    move-result p1

    return p1

    :cond_13
    sub-int/2addr p1, v0

    return p1

    :cond_15
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1}, Ljava/lang/IllegalStateException;-><init>()V

    throw p1

    :cond_1b
    return p1

    :cond_1c
    invoke-virtual {p0, p3}, Lc5/q1;->a(Z)I

    move-result p2

    if-ne p1, p2, :cond_24

    const/4 p1, -0x1

    return p1

    :cond_24
    sub-int/2addr p1, v0

    return p1
.end method

.method public abstract l(I)Ljava/lang/Object;
.end method

.method public abstract m(ILc5/q1$c;J)Lc5/q1$c;
.end method

.method public final n(ILc5/q1$c;)V
    .registers 5

    const-wide/16 v0, 0x0

    invoke-virtual {p0, p1, p2, v0, v1}, Lc5/q1;->m(ILc5/q1$c;J)Lc5/q1$c;

    return-void
.end method

.method public abstract o()I
.end method

.method public final p()Z
    .registers 2

    invoke-virtual {p0}, Lc5/q1;->o()I

    move-result v0

    if-nez v0, :cond_8

    const/4 v0, 0x1

    return v0

    :cond_8
    const/4 v0, 0x0

    return v0
.end method

###### Class c5.q1.a (c5.q1$a)
.class public final Lc5/q1$a;
.super Lc5/q1;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# virtual methods
.method public final b(Ljava/lang/Object;)I
    .registers 2

    const/4 p1, -0x1

    return p1
.end method

.method public final f(ILc5/q1$b;Z)Lc5/q1$b;
    .registers 4

    new-instance p1, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {p1}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw p1
.end method

.method public final h()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public final l(I)Ljava/lang/Object;
    .registers 2

    new-instance p1, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {p1}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw p1
.end method

.method public final m(ILc5/q1$c;J)Lc5/q1$c;
    .registers 5

    new-instance p1, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {p1}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw p1
.end method

.method public final o()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

###### Class c5.q1.b (c5.q1$b)
.class public final Lc5/q1$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation


# instance fields
.field public a:Ljava/lang/Object;

.field public b:Ljava/lang/Object;

.field public c:I

.field public d:J

.field public e:J

.field public f:Z

.field public g:Lh6/a;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v0, Lh6/a;->c:Lh6/a;

    iput-object v0, p0, Lc5/q1$b;->g:Lh6/a;

    return-void
.end method


# virtual methods
.method public final a(II)J
    .registers 5

    iget-object v0, p0, Lc5/q1$b;->g:Lh6/a;

    invoke-virtual {v0, p1}, Lh6/a;->a(I)Lh6/a$a;

    move-result-object p1

    iget v0, p1, Lh6/a$a;->a:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_10

    iget-object p1, p1, Lh6/a$a;->d:[J

    aget-wide v0, p1, p2

    return-wide v0

    :cond_10
    const-wide p1, -0x7fffffffffffffffL    # -4.9E-324

    return-wide p1
.end method

.method public final b(J)I
    .registers 11

    iget-object v0, p0, Lc5/q1$b;->g:Lh6/a;

    iget-wide v1, p0, Lc5/q1$b;->d:J

    iget v3, v0, Lh6/a;->a:I

    const-wide/high16 v4, -0x8000000000000000L

    const/4 v6, -0x1

    cmp-long v7, p1, v4

    if-eqz v7, :cond_47

    const-wide v4, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v7, v1, v4

    if-eqz v7, :cond_1b

    cmp-long v4, p1, v1

    if-ltz v4, :cond_1b

    goto :goto_47

    :cond_1b
    const/4 v1, 0x0

    :goto_1c
    if-ge v1, v3, :cond_44

    invoke-virtual {v0, v1}, Lh6/a;->a(I)Lh6/a$a;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v0, v1}, Lh6/a;->a(I)Lh6/a$a;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-wide/16 v4, 0x0

    cmp-long v2, v4, p1

    if-lez v2, :cond_41

    invoke-virtual {v0, v1}, Lh6/a;->a(I)Lh6/a$a;

    move-result-object v2

    iget v4, v2, Lh6/a$a;->a:I

    if-eq v4, v6, :cond_44

    invoke-virtual {v2, v6}, Lh6/a$a;->a(I)I

    move-result v2

    if-ge v2, v4, :cond_41

    goto :goto_44

    :cond_41
    add-int/lit8 v1, v1, 0x1

    goto :goto_1c

    :cond_44
    :goto_44
    if-ge v1, v3, :cond_47

    return v1

    :cond_47
    :goto_47
    return v6
.end method

.method public final c(I)I
    .registers 3

    iget-object v0, p0, Lc5/q1$b;->g:Lh6/a;

    invoke-virtual {v0, p1}, Lh6/a;->a(I)Lh6/a$a;

    move-result-object p1

    const/4 v0, -0x1

    invoke-virtual {p1, v0}, Lh6/a$a;->a(I)I

    move-result p1

    return p1
.end method

.method public final d(I)Z
    .registers 3

    iget-object v0, p0, Lc5/q1$b;->g:Lh6/a;

    invoke-virtual {v0, p1}, Lh6/a;->a(I)Lh6/a$a;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 p1, 0x0

    return p1
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 7

    if-ne p0, p1, :cond_3

    goto :goto_4e

    :cond_3
    if-eqz p1, :cond_50

    const-class v0, Lc5/q1$b;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_12

    goto :goto_50

    :cond_12
    check-cast p1, Lc5/q1$b;

    iget-object v0, p0, Lc5/q1$b;->a:Ljava/lang/Object;

    iget-object v1, p1, Lc5/q1$b;->a:Ljava/lang/Object;

    invoke-static {v0, v1}, Ld7/j0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_50

    iget-object v0, p0, Lc5/q1$b;->b:Ljava/lang/Object;

    iget-object v1, p1, Lc5/q1$b;->b:Ljava/lang/Object;

    invoke-static {v0, v1}, Ld7/j0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_50

    iget v0, p0, Lc5/q1$b;->c:I

    iget v1, p1, Lc5/q1$b;->c:I

    if-ne v0, v1, :cond_50

    iget-wide v0, p0, Lc5/q1$b;->d:J

    iget-wide v2, p1, Lc5/q1$b;->d:J

    cmp-long v4, v0, v2

    if-nez v4, :cond_50

    iget-wide v0, p0, Lc5/q1$b;->e:J

    iget-wide v2, p1, Lc5/q1$b;->e:J

    cmp-long v4, v0, v2

    if-nez v4, :cond_50

    iget-boolean v0, p0, Lc5/q1$b;->f:Z

    iget-boolean v1, p1, Lc5/q1$b;->f:Z

    if-ne v0, v1, :cond_50

    iget-object v0, p0, Lc5/q1$b;->g:Lh6/a;

    iget-object p1, p1, Lc5/q1$b;->g:Lh6/a;

    invoke-static {v0, p1}, Ld7/j0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_50

    :goto_4e
    const/4 p1, 0x1

    return p1

    :cond_50
    :goto_50
    const/4 p1, 0x0

    return p1
.end method

.method public final hashCode()I
    .registers 7

    iget-object v0, p0, Lc5/q1$b;->a:Ljava/lang/Object;

    const/4 v1, 0x0

    if-nez v0, :cond_7

    const/4 v0, 0x0

    goto :goto_b

    :cond_7
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    :goto_b
    const/16 v2, 0xd9

    add-int/2addr v2, v0

    mul-int/lit8 v2, v2, 0x1f

    iget-object v0, p0, Lc5/q1$b;->b:Ljava/lang/Object;

    if-nez v0, :cond_15

    goto :goto_19

    :cond_15
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v1

    :goto_19
    add-int/2addr v2, v1

    mul-int/lit8 v2, v2, 0x1f

    iget v0, p0, Lc5/q1$b;->c:I

    add-int/2addr v2, v0

    mul-int/lit8 v2, v2, 0x1f

    iget-wide v0, p0, Lc5/q1$b;->d:J

    const/16 v3, 0x20

    ushr-long v4, v0, v3

    xor-long/2addr v0, v4

    long-to-int v1, v0

    add-int/2addr v2, v1

    mul-int/lit8 v2, v2, 0x1f

    iget-wide v0, p0, Lc5/q1$b;->e:J

    ushr-long v3, v0, v3

    xor-long/2addr v0, v3

    long-to-int v1, v0

    add-int/2addr v2, v1

    mul-int/lit8 v2, v2, 0x1f

    iget-boolean v0, p0, Lc5/q1$b;->f:Z

    add-int/2addr v2, v0

    mul-int/lit8 v2, v2, 0x1f

    iget-object v0, p0, Lc5/q1$b;->g:Lh6/a;

    invoke-virtual {v0}, Lh6/a;->hashCode()I

    move-result v0

    add-int/2addr v0, v2

    return v0
.end method

###### Class c5.q1.c (c5.q1$c)
.class public final Lc5/q1$c;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "c"
.end annotation


# static fields
.field public static final r:Ljava/lang/Object;

.field public static final s:Lc5/t0;


# instance fields
.field public a:Ljava/lang/Object;

.field public b:Ljava/lang/Object;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public c:Lc5/t0;

.field public d:Ljava/lang/Object;

.field public e:J

.field public f:J

.field public g:J

.field public h:Z

.field public i:Z

.field public j:Z
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public k:Lc5/t0$e;

.field public l:Z

.field public m:J

.field public n:J

.field public o:I

.field public p:I

.field public q:J


# direct methods
.method static constructor <clinit>()V
    .registers 18

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lc5/q1$c;->r:Ljava/lang/Object;

    sget-object v6, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    sget-object v0, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    sget-object v2, Landroid/net/Uri;->EMPTY:Landroid/net/Uri;

    const/4 v4, 0x0

    if-eqz v2, :cond_1b

    new-instance v1, Lc5/t0$f;

    const/4 v3, 0x0

    const/4 v8, 0x0

    move-object v5, v4

    move-object v7, v6

    invoke-direct/range {v1 .. v8}, Lc5/t0$f;-><init>(Landroid/net/Uri;Ljava/lang/String;Lc5/t0$d;Lc5/t0$a;Ljava/util/List;Ljava/util/List;Ljava/lang/Object;)V

    move-object v8, v1

    goto :goto_1c

    :cond_1b
    move-object v8, v4

    :goto_1c
    new-instance v5, Lc5/t0;

    new-instance v7, Lc5/t0$c;

    const-wide/high16 v0, -0x8000000000000000L

    invoke-direct {v7, v0, v1}, Lc5/t0$c;-><init>(J)V

    new-instance v9, Lc5/t0$e;

    const-wide v10, -0x7fffffffffffffffL    # -4.9E-324

    const v16, -0x800001

    move-wide v12, v10

    move-wide v14, v10

    move/from16 v17, v16

    invoke-direct/range {v9 .. v17}, Lc5/t0$e;-><init>(JJJFF)V

    sget-object v10, Lc5/u0;->s:Lc5/u0;

    const-string v6, "com.google.android.exoplayer2.Timeline"

    invoke-direct/range {v5 .. v10}, Lc5/t0;-><init>(Ljava/lang/String;Lc5/t0$c;Lc5/t0$f;Lc5/t0$e;Lc5/u0;)V

    sput-object v5, Lc5/q1$c;->s:Lc5/t0;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v0, Lc5/q1$c;->r:Ljava/lang/Object;

    iput-object v0, p0, Lc5/q1$c;->a:Ljava/lang/Object;

    sget-object v0, Lc5/q1$c;->s:Lc5/t0;

    iput-object v0, p0, Lc5/q1$c;->c:Lc5/t0;

    return-void
.end method


# virtual methods
.method public final a()Z
    .registers 5

    iget-boolean v0, p0, Lc5/q1$c;->j:Z

    iget-object v1, p0, Lc5/q1$c;->k:Lc5/t0$e;

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_a

    const/4 v1, 0x1

    goto :goto_b

    :cond_a
    const/4 v1, 0x0

    :goto_b
    if-ne v0, v1, :cond_f

    const/4 v0, 0x1

    goto :goto_10

    :cond_f
    const/4 v0, 0x0

    :goto_10
    invoke-static {v0}, Ld7/a;->d(Z)V

    iget-object v0, p0, Lc5/q1$c;->k:Lc5/t0$e;

    if-eqz v0, :cond_18

    return v3

    :cond_18
    return v2
.end method

.method public final b(Ljava/lang/Object;Lc5/t0;Ljava/lang/Object;JJJZZLc5/t0$e;JJIIJ)V
    .registers 21

    iput-object p1, p0, Lc5/q1$c;->a:Ljava/lang/Object;

    if-eqz p2, :cond_6

    move-object p1, p2

    goto :goto_8

    :cond_6
    sget-object p1, Lc5/q1$c;->s:Lc5/t0;

    :goto_8
    iput-object p1, p0, Lc5/q1$c;->c:Lc5/t0;

    if-eqz p2, :cond_13

    iget-object p1, p2, Lc5/t0;->b:Lc5/t0$f;

    if-eqz p1, :cond_13

    iget-object p1, p1, Lc5/t0$f;->e:Ljava/lang/Object;

    goto :goto_14

    :cond_13
    const/4 p1, 0x0

    :goto_14
    iput-object p1, p0, Lc5/q1$c;->b:Ljava/lang/Object;

    iput-object p3, p0, Lc5/q1$c;->d:Ljava/lang/Object;

    iput-wide p4, p0, Lc5/q1$c;->e:J

    iput-wide p6, p0, Lc5/q1$c;->f:J

    iput-wide p8, p0, Lc5/q1$c;->g:J

    iput-boolean p10, p0, Lc5/q1$c;->h:Z

    iput-boolean p11, p0, Lc5/q1$c;->i:Z

    const/4 p1, 0x0

    if-eqz p12, :cond_27

    const/4 p2, 0x1

    goto :goto_28

    :cond_27
    const/4 p2, 0x0

    :goto_28
    iput-boolean p2, p0, Lc5/q1$c;->j:Z

    iput-object p12, p0, Lc5/q1$c;->k:Lc5/t0$e;

    iput-wide p13, p0, Lc5/q1$c;->m:J

    move-wide p2, p15

    iput-wide p2, p0, Lc5/q1$c;->n:J

    move/from16 p2, p17

    iput p2, p0, Lc5/q1$c;->o:I

    move/from16 p2, p18

    iput p2, p0, Lc5/q1$c;->p:I

    move-wide/from16 p2, p19

    iput-wide p2, p0, Lc5/q1$c;->q:J

    iput-boolean p1, p0, Lc5/q1$c;->l:Z

    return-void
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 7

    if-ne p0, p1, :cond_4

    goto/16 :goto_8c

    :cond_4
    if-eqz p1, :cond_8e

    const-class v0, Lc5/q1$c;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_14

    goto/16 :goto_8e

    :cond_14
    check-cast p1, Lc5/q1$c;

    iget-object v0, p0, Lc5/q1$c;->a:Ljava/lang/Object;

    iget-object v1, p1, Lc5/q1$c;->a:Ljava/lang/Object;

    invoke-static {v0, v1}, Ld7/j0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8e

    iget-object v0, p0, Lc5/q1$c;->c:Lc5/t0;

    iget-object v1, p1, Lc5/q1$c;->c:Lc5/t0;

    invoke-static {v0, v1}, Ld7/j0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8e

    iget-object v0, p0, Lc5/q1$c;->d:Ljava/lang/Object;

    iget-object v1, p1, Lc5/q1$c;->d:Ljava/lang/Object;

    invoke-static {v0, v1}, Ld7/j0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8e

    iget-object v0, p0, Lc5/q1$c;->k:Lc5/t0$e;

    iget-object v1, p1, Lc5/q1$c;->k:Lc5/t0$e;

    invoke-static {v0, v1}, Ld7/j0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8e

    iget-wide v0, p0, Lc5/q1$c;->e:J

    iget-wide v2, p1, Lc5/q1$c;->e:J

    cmp-long v4, v0, v2

    if-nez v4, :cond_8e

    iget-wide v0, p0, Lc5/q1$c;->f:J

    iget-wide v2, p1, Lc5/q1$c;->f:J

    cmp-long v4, v0, v2

    if-nez v4, :cond_8e

    iget-wide v0, p0, Lc5/q1$c;->g:J

    iget-wide v2, p1, Lc5/q1$c;->g:J

    cmp-long v4, v0, v2

    if-nez v4, :cond_8e

    iget-boolean v0, p0, Lc5/q1$c;->h:Z

    iget-boolean v1, p1, Lc5/q1$c;->h:Z

    if-ne v0, v1, :cond_8e

    iget-boolean v0, p0, Lc5/q1$c;->i:Z

    iget-boolean v1, p1, Lc5/q1$c;->i:Z

    if-ne v0, v1, :cond_8e

    iget-boolean v0, p0, Lc5/q1$c;->l:Z

    iget-boolean v1, p1, Lc5/q1$c;->l:Z

    if-ne v0, v1, :cond_8e

    iget-wide v0, p0, Lc5/q1$c;->m:J

    iget-wide v2, p1, Lc5/q1$c;->m:J

    cmp-long v4, v0, v2

    if-nez v4, :cond_8e

    iget-wide v0, p0, Lc5/q1$c;->n:J

    iget-wide v2, p1, Lc5/q1$c;->n:J

    cmp-long v4, v0, v2

    if-nez v4, :cond_8e

    iget v0, p0, Lc5/q1$c;->o:I

    iget v1, p1, Lc5/q1$c;->o:I

    if-ne v0, v1, :cond_8e

    iget v0, p0, Lc5/q1$c;->p:I

    iget v1, p1, Lc5/q1$c;->p:I

    if-ne v0, v1, :cond_8e

    iget-wide v0, p0, Lc5/q1$c;->q:J

    iget-wide v2, p1, Lc5/q1$c;->q:J

    cmp-long p1, v0, v2

    if-nez p1, :cond_8e

    :goto_8c
    const/4 p1, 0x1

    return p1

    :cond_8e
    :goto_8e
    const/4 p1, 0x0

    return p1
.end method

.method public final hashCode()I
    .registers 7

    iget-object v0, p0, Lc5/q1$c;->a:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    add-int/lit16 v0, v0, 0xd9

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lc5/q1$c;->c:Lc5/t0;

    invoke-virtual {v1}, Lc5/t0;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-object v0, p0, Lc5/q1$c;->d:Ljava/lang/Object;

    const/4 v2, 0x0

    if-nez v0, :cond_1a

    const/4 v0, 0x0

    goto :goto_1e

    :cond_1a
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    :goto_1e
    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-object v0, p0, Lc5/q1$c;->k:Lc5/t0$e;

    if-nez v0, :cond_26

    goto :goto_2a

    :cond_26
    invoke-virtual {v0}, Lc5/t0$e;->hashCode()I

    move-result v2

    :goto_2a
    add-int/2addr v1, v2

    mul-int/lit8 v1, v1, 0x1f

    iget-wide v2, p0, Lc5/q1$c;->e:J

    const/16 v0, 0x20

    ushr-long v4, v2, v0

    xor-long/2addr v2, v4

    long-to-int v3, v2

    add-int/2addr v1, v3

    mul-int/lit8 v1, v1, 0x1f

    iget-wide v2, p0, Lc5/q1$c;->f:J

    ushr-long v4, v2, v0

    xor-long/2addr v2, v4

    long-to-int v3, v2

    add-int/2addr v1, v3

    mul-int/lit8 v1, v1, 0x1f

    iget-wide v2, p0, Lc5/q1$c;->g:J

    ushr-long v4, v2, v0

    xor-long/2addr v2, v4

    long-to-int v3, v2

    add-int/2addr v1, v3

    mul-int/lit8 v1, v1, 0x1f

    iget-boolean v2, p0, Lc5/q1$c;->h:Z

    add-int/2addr v1, v2

    mul-int/lit8 v1, v1, 0x1f

    iget-boolean v2, p0, Lc5/q1$c;->i:Z

    add-int/2addr v1, v2

    mul-int/lit8 v1, v1, 0x1f

    iget-boolean v2, p0, Lc5/q1$c;->l:Z

    add-int/2addr v1, v2

    mul-int/lit8 v1, v1, 0x1f

    iget-wide v2, p0, Lc5/q1$c;->m:J

    ushr-long v4, v2, v0

    xor-long/2addr v2, v4

    long-to-int v3, v2

    add-int/2addr v1, v3

    mul-int/lit8 v1, v1, 0x1f

    iget-wide v2, p0, Lc5/q1$c;->n:J

    ushr-long v4, v2, v0

    xor-long/2addr v2, v4

    long-to-int v3, v2

    add-int/2addr v1, v3

    mul-int/lit8 v1, v1, 0x1f

    iget v2, p0, Lc5/q1$c;->o:I

    add-int/2addr v1, v2

    mul-int/lit8 v1, v1, 0x1f

    iget v2, p0, Lc5/q1$c;->p:I

    add-int/2addr v1, v2

    mul-int/lit8 v1, v1, 0x1f

    iget-wide v2, p0, Lc5/q1$c;->q:J

    ushr-long v4, v2, v0

    xor-long/2addr v2, v4

    long-to-int v0, v2

    add-int/2addr v1, v0

    return v1
.end method
