###### Class sc.d (sc.d)
.class public abstract Lsc/d;
.super Ljava/lang/Object;


# static fields
.field public static final a:Lsc/d$a;

.field public static final b:Lsc/a;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lsc/d$a;

    invoke-direct {v0}, Lsc/d;-><init>()V

    sput-object v0, Lsc/d;->a:Lsc/d$a;

    sget-object v0, Lkc/b;->a:Lmc/a;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lmc/a$a;->a:Ljava/lang/Integer;

    if-eqz v0, :cond_1f

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/16 v1, 0x22

    if-lt v0, v1, :cond_19

    goto :goto_1f

    :cond_19
    new-instance v0, Lsc/b;

    invoke-direct {v0}, Lsc/b;-><init>()V

    goto :goto_24

    :cond_1f
    :goto_1f
    new-instance v0, Ltc/a;

    invoke-direct {v0}, Lsc/a;-><init>()V

    :goto_24
    sput-object v0, Lsc/d;->b:Lsc/a;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract a(I)I
.end method

.method public k()Z
    .registers 3

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lsc/d;->a(I)I

    move-result v1

    if-eqz v1, :cond_8

    return v0

    :cond_8
    const/4 v0, 0x0

    return v0
.end method

.method public l([B)V
    .registers 3

    array-length v0, p1

    invoke-virtual {p0, v0, p1}, Lsc/d;->m(I[B)[B

    return-void
.end method

.method public m(I[B)[B
    .registers 10

    array-length v0, p2

    if-ltz v0, :cond_5a

    if-ltz p1, :cond_5a

    array-length v0, p2

    if-gt p1, v0, :cond_5a

    if-ltz p1, :cond_48

    div-int/lit8 v0, p1, 0x4

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_f
    if-ge v2, v0, :cond_32

    invoke-virtual {p0}, Lsc/d;->r()I

    move-result v4

    int-to-byte v5, v4

    aput-byte v5, p2, v3

    add-int/lit8 v5, v3, 0x1

    ushr-int/lit8 v6, v4, 0x8

    int-to-byte v6, v6

    aput-byte v6, p2, v5

    add-int/lit8 v5, v3, 0x2

    ushr-int/lit8 v6, v4, 0x10

    int-to-byte v6, v6

    aput-byte v6, p2, v5

    add-int/lit8 v5, v3, 0x3

    ushr-int/lit8 v4, v4, 0x18

    int-to-byte v4, v4

    aput-byte v4, p2, v5

    add-int/lit8 v3, v3, 0x4

    add-int/lit8 v2, v2, 0x1

    goto :goto_f

    :cond_32
    sub-int/2addr p1, v3

    mul-int/lit8 v0, p1, 0x8

    invoke-virtual {p0, v0}, Lsc/d;->a(I)I

    move-result v0

    :goto_39
    if-ge v1, p1, :cond_47

    add-int v2, v3, v1

    mul-int/lit8 v4, v1, 0x8

    ushr-int v4, v0, v4

    int-to-byte v4, v4

    aput-byte v4, p2, v2

    add-int/lit8 v1, v1, 0x1

    goto :goto_39

    :cond_47
    return-object p2

    :cond_48
    const-string p2, "fromIndex (0) must be not greater than toIndex ("

    const-string v0, ")."

    invoke-static {p1, p2, v0}, Landroidx/appcompat/widget/q;->d(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2

    :cond_5a
    const-string v0, "fromIndex (0) or toIndex ("

    const-string v1, ") are out of range: 0.."

    invoke-static {p1, v0, v1}, Landroidx/appcompat/widget/p;->b(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    array-length p2, p2

    const/16 v0, 0x2e

    invoke-static {p1, p2, v0}, Landroidx/appcompat/widget/y;->f(Ljava/lang/StringBuilder;IC)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public p()D
    .registers 6

    const/16 v0, 0x1a

    invoke-virtual {p0, v0}, Lsc/d;->a(I)I

    move-result v0

    const/16 v1, 0x1b

    invoke-virtual {p0, v1}, Lsc/d;->a(I)I

    move-result v2

    int-to-long v3, v0

    shl-long v0, v3, v1

    int-to-long v2, v2

    add-long/2addr v0, v2

    long-to-double v0, v0

    const-wide/high16 v2, 0x4340000000000000L    # 9.007199254740992E15

    div-double/2addr v0, v2

    return-wide v0
.end method

.method public q()F
    .registers 3

    const/16 v0, 0x18

    invoke-virtual {p0, v0}, Lsc/d;->a(I)I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x4b800000    # 1.6777216E7f

    div-float/2addr v0, v1

    return v0
.end method

.method public abstract r()I
.end method

.method public s(I)I
    .registers 3

    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1}, Lsc/d;->t(II)I

    move-result p1

    return p1
.end method

.method public t(II)I
    .registers 6

    if-le p2, p1, :cond_34

    sub-int v0, p2, p1

    if-gtz v0, :cond_14

    const/high16 v1, -0x80000000

    if-ne v0, v1, :cond_b

    goto :goto_14

    :cond_b
    invoke-virtual {p0}, Lsc/d;->r()I

    move-result v0

    if-gt p1, v0, :cond_b

    if-ge v0, p2, :cond_b

    return v0

    :cond_14
    :goto_14
    neg-int p2, v0

    and-int/2addr p2, v0

    if-ne p2, v0, :cond_23

    invoke-static {v0}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result p2

    rsub-int/lit8 p2, p2, 0x1f

    invoke-virtual {p0, p2}, Lsc/d;->a(I)I

    move-result p2

    goto :goto_32

    :cond_23
    invoke-virtual {p0}, Lsc/d;->r()I

    move-result p2

    ushr-int/lit8 p2, p2, 0x1

    rem-int v1, p2, v0

    sub-int/2addr p2, v1

    add-int/lit8 v2, v0, -0x1

    add-int/2addr v2, p2

    if-ltz v2, :cond_23

    move p2, v1

    :goto_32
    add-int/2addr p1, p2

    return p1

    :cond_34
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Random range is empty: ["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ", "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ")."

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public u()J
    .registers 5

    invoke-virtual {p0}, Lsc/d;->r()I

    move-result v0

    int-to-long v0, v0

    const/16 v2, 0x20

    shl-long/2addr v0, v2

    invoke-virtual {p0}, Lsc/d;->r()I

    move-result v2

    int-to-long v2, v2

    add-long/2addr v0, v2

    return-wide v0
.end method

.method public v(J)J
    .registers 5

    const-wide/16 v0, 0x0

    invoke-virtual {p0, v0, v1, p1, p2}, Lsc/d;->w(JJ)J

    move-result-wide p1

    return-wide p1
.end method

.method public w(JJ)J
    .registers 14

    cmp-long v0, p3, p1

    if-lez v0, :cond_69

    sub-long v0, p3, p1

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :cond_5c

    neg-long p3, v0

    and-long/2addr p3, v0

    const/4 v4, 0x1

    cmp-long v5, p3, v0

    if-nez v5, :cond_48

    long-to-int p3, v0

    const/16 p4, 0x20

    ushr-long/2addr v0, p4

    long-to-int v1, v0

    const-wide v2, 0xffffffffL

    if-eqz p3, :cond_2c

    invoke-static {p3}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result p3

    rsub-int/lit8 p3, p3, 0x1f

    invoke-virtual {p0, p3}, Lsc/d;->a(I)I

    move-result p3

    :goto_29
    int-to-long p3, p3

    and-long/2addr p3, v2

    goto :goto_5a

    :cond_2c
    if-ne v1, v4, :cond_33

    invoke-virtual {p0}, Lsc/d;->r()I

    move-result p3

    goto :goto_29

    :cond_33
    invoke-static {v1}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result p3

    rsub-int/lit8 p3, p3, 0x1f

    invoke-virtual {p0, p3}, Lsc/d;->a(I)I

    move-result p3

    int-to-long v0, p3

    shl-long p3, v0, p4

    invoke-virtual {p0}, Lsc/d;->r()I

    move-result v0

    int-to-long v0, v0

    and-long/2addr v0, v2

    add-long/2addr p3, v0

    goto :goto_5a

    :cond_48
    invoke-virtual {p0}, Lsc/d;->u()J

    move-result-wide p3

    ushr-long/2addr p3, v4

    rem-long v5, p3, v0

    sub-long/2addr p3, v5

    const-wide/16 v7, 0x1

    sub-long v7, v0, v7

    add-long/2addr v7, p3

    cmp-long p3, v7, v2

    if-ltz p3, :cond_48

    move-wide p3, v5

    :goto_5a
    add-long/2addr p1, p3

    return-wide p1

    :cond_5c
    invoke-virtual {p0}, Lsc/d;->u()J

    move-result-wide v0

    cmp-long v2, p1, v0

    if-gtz v2, :cond_5c

    cmp-long v2, v0, p3

    if-gez v2, :cond_5c

    return-wide v0

    :cond_69
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    new-instance p3, Ljava/lang/StringBuilder;

    const-string p4, "Random range is empty: ["

    invoke-direct {p3, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ", "

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ")."

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

###### Class sc.d.a (sc.d$a)
.class public final Lsc/d$a;
.super Lsc/d;

# interfaces
.implements Ljava/io/Serializable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# virtual methods
.method public final a(I)I
    .registers 3

    sget-object v0, Lsc/d;->b:Lsc/a;

    invoke-virtual {v0, p1}, Lsc/a;->a(I)I

    move-result p1

    return p1
.end method

.method public final k()Z
    .registers 2

    sget-object v0, Lsc/d;->b:Lsc/a;

    invoke-virtual {v0}, Lsc/a;->k()Z

    move-result v0

    return v0
.end method

.method public final l([B)V
    .registers 3

    sget-object v0, Lsc/d;->b:Lsc/a;

    invoke-virtual {v0, p1}, Lsc/a;->l([B)V

    return-void
.end method

.method public final m(I[B)[B
    .registers 4

    sget-object v0, Lsc/d;->b:Lsc/a;

    invoke-virtual {v0, p1, p2}, Lsc/d;->m(I[B)[B

    return-object p2
.end method

.method public final p()D
    .registers 3

    sget-object v0, Lsc/d;->b:Lsc/a;

    invoke-virtual {v0}, Lsc/a;->p()D

    move-result-wide v0

    return-wide v0
.end method

.method public final q()F
    .registers 2

    sget-object v0, Lsc/d;->b:Lsc/a;

    invoke-virtual {v0}, Lsc/a;->q()F

    move-result v0

    return v0
.end method

.method public final r()I
    .registers 2

    sget-object v0, Lsc/d;->b:Lsc/a;

    invoke-virtual {v0}, Lsc/a;->r()I

    move-result v0

    return v0
.end method

.method public final s(I)I
    .registers 3

    sget-object v0, Lsc/d;->b:Lsc/a;

    invoke-virtual {v0, p1}, Lsc/a;->s(I)I

    move-result p1

    return p1
.end method

.method public final t(II)I
    .registers 4

    sget-object v0, Lsc/d;->b:Lsc/a;

    invoke-virtual {v0, p1, p2}, Lsc/d;->t(II)I

    move-result p1

    return p1
.end method

.method public final u()J
    .registers 3

    sget-object v0, Lsc/d;->b:Lsc/a;

    invoke-virtual {v0}, Lsc/a;->u()J

    move-result-wide v0

    return-wide v0
.end method

.method public final v(J)J
    .registers 3

    const/4 p0, 0x0

    throw p0
.end method

.method public final w(JJ)J
    .registers 6

    sget-object v0, Lsc/d;->b:Lsc/a;

    invoke-virtual {v0, p1, p2, p3, p4}, Lsc/d;->w(JJ)J

    move-result-wide p1

    return-wide p1
.end method
