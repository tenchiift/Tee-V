###### Class j$.time.chrono.y (j$.time.chrono.y)
.class public final Lj$/time/chrono/y;
.super Lj$/time/chrono/d;


# static fields
.field public static final d:Lj$/time/f;

.field private static final serialVersionUID:J = -0x43cbddbf9310f03L


# instance fields
.field public final transient a:Lj$/time/f;

.field public final transient b:Lj$/time/chrono/z;

.field public final transient c:I


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const/16 v0, 0x751

    const/4 v1, 0x1

    invoke-static {v0, v1, v1}, Lj$/time/f;->K(III)Lj$/time/f;

    move-result-object v0

    sput-object v0, Lj$/time/chrono/y;->d:Lj$/time/f;

    return-void
.end method

.method public constructor <init>(Lj$/time/f;)V
    .registers 8

    invoke-direct {p0}, Lj$/time/chrono/d;-><init>()V

    sget-object v0, Lj$/time/chrono/y;->d:Lj$/time/f;

    invoke-static {v0}, Lj$/time/b;->b(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_16

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p1, v0}, Lj$/time/f;->C(Lj$/time/f;)I

    move-result v0

    if-gez v0, :cond_24

    goto :goto_22

    :cond_16
    invoke-virtual {p1}, Lj$/time/f;->x()J

    move-result-wide v3

    invoke-virtual {v0}, Lj$/time/f;->x()J

    move-result-wide v0

    cmp-long v5, v3, v0

    if-gez v5, :cond_24

    :goto_22
    const/4 v0, 0x1

    goto :goto_25

    :cond_24
    const/4 v0, 0x0

    :goto_25
    if-nez v0, :cond_3a

    invoke-static {p1}, Lj$/time/chrono/z;->h(Lj$/time/f;)Lj$/time/chrono/z;

    move-result-object v0

    iput-object v0, p0, Lj$/time/chrono/y;->b:Lj$/time/chrono/z;

    iget v1, p1, Lj$/time/f;->a:I

    iget-object v0, v0, Lj$/time/chrono/z;->b:Lj$/time/f;

    iget v0, v0, Lj$/time/f;->a:I

    sub-int/2addr v1, v0

    add-int/2addr v1, v2

    iput v1, p0, Lj$/time/chrono/y;->c:I

    iput-object p1, p0, Lj$/time/chrono/y;->a:Lj$/time/f;

    return-void

    :cond_3a
    new-instance p1, Lj$/time/a;

    const-string v0, "JapaneseDate before Meiji 6 is not supported"

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private readObject(Ljava/io/ObjectInputStream;)V
    .registers 3

    new-instance p1, Ljava/io/InvalidObjectException;

    const-string v0, "Deserialization via serialization delegate"

    invoke-direct {p1, v0}, Ljava/io/InvalidObjectException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private writeReplace()Ljava/lang/Object;
    .registers 3

    new-instance v0, Lj$/time/chrono/f0;

    const/4 v1, 0x4

    invoke-direct {v0, v1, p0}, Lj$/time/chrono/f0;-><init>(BLjava/lang/Object;)V

    return-object v0
.end method


# virtual methods
.method public final D()Lj$/time/chrono/n;
    .registers 2

    iget-object v0, p0, Lj$/time/chrono/y;->b:Lj$/time/chrono/z;

    return-object v0
.end method

.method public final E(JLj$/time/temporal/s;)Lj$/time/chrono/b;
    .registers 4

    invoke-super {p0, p1, p2, p3}, Lj$/time/chrono/d;->E(JLj$/time/temporal/s;)Lj$/time/chrono/b;

    move-result-object p1

    check-cast p1, Lj$/time/chrono/y;

    return-object p1
.end method

.method public final F(J)Lj$/time/chrono/b;
    .registers 4

    iget-object v0, p0, Lj$/time/chrono/y;->a:Lj$/time/f;

    invoke-virtual {v0, p1, p2}, Lj$/time/f;->N(J)Lj$/time/f;

    move-result-object p1

    invoke-virtual {p0, p1}, Lj$/time/chrono/y;->K(Lj$/time/f;)Lj$/time/chrono/y;

    move-result-object p1

    return-object p1
.end method

.method public final G(J)Lj$/time/chrono/b;
    .registers 4

    iget-object v0, p0, Lj$/time/chrono/y;->a:Lj$/time/f;

    invoke-virtual {v0, p1, p2}, Lj$/time/f;->O(J)Lj$/time/f;

    move-result-object p1

    invoke-virtual {p0, p1}, Lj$/time/chrono/y;->K(Lj$/time/f;)Lj$/time/chrono/y;

    move-result-object p1

    return-object p1
.end method

.method public final H(J)Lj$/time/chrono/b;
    .registers 4

    iget-object v0, p0, Lj$/time/chrono/y;->a:Lj$/time/f;

    invoke-virtual {v0, p1, p2}, Lj$/time/f;->P(J)Lj$/time/f;

    move-result-object p1

    invoke-virtual {p0, p1}, Lj$/time/chrono/y;->K(Lj$/time/f;)Lj$/time/chrono/y;

    move-result-object p1

    return-object p1
.end method

.method public final I(Lj$/time/temporal/o;)Lj$/time/chrono/b;
    .registers 2

    invoke-super {p0, p1}, Lj$/time/chrono/d;->I(Lj$/time/temporal/o;)Lj$/time/chrono/b;

    move-result-object p1

    check-cast p1, Lj$/time/chrono/y;

    return-object p1
.end method

.method public final J(JLj$/time/temporal/q;)Lj$/time/chrono/y;
    .registers 10

    instance-of v0, p3, Lj$/time/temporal/a;

    if-eqz v0, :cond_62

    move-object v0, p3

    check-cast v0, Lj$/time/temporal/a;

    invoke-virtual {p0, v0}, Lj$/time/chrono/y;->w(Lj$/time/temporal/q;)J

    move-result-wide v1

    cmp-long v3, v1, p1

    if-nez v3, :cond_10

    return-object p0

    :cond_10
    sget-object v1, Lj$/time/chrono/x;->a:[I

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v2

    aget v2, v1, v2

    const/16 v3, 0x9

    const/16 v4, 0x8

    const/4 v5, 0x3

    if-eq v2, v5, :cond_24

    if-eq v2, v4, :cond_24

    if-eq v2, v3, :cond_24

    goto :goto_3a

    :cond_24
    sget-object v2, Lj$/time/chrono/w;->c:Lj$/time/chrono/w;

    invoke-virtual {v2, v0}, Lj$/time/chrono/w;->j(Lj$/time/temporal/a;)Lj$/time/temporal/u;

    move-result-object v2

    invoke-virtual {v2, p1, p2, v0}, Lj$/time/temporal/u;->a(JLj$/time/temporal/q;)I

    move-result v2

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    aget v0, v1, v0

    if-eq v0, v5, :cond_5b

    if-eq v0, v4, :cond_50

    if-eq v0, v3, :cond_45

    :goto_3a
    iget-object v0, p0, Lj$/time/chrono/y;->a:Lj$/time/f;

    invoke-virtual {v0, p1, p2, p3}, Lj$/time/f;->R(JLj$/time/temporal/q;)Lj$/time/f;

    move-result-object p1

    invoke-virtual {p0, p1}, Lj$/time/chrono/y;->K(Lj$/time/f;)Lj$/time/chrono/y;

    move-result-object p1

    return-object p1

    :cond_45
    iget-object p1, p0, Lj$/time/chrono/y;->a:Lj$/time/f;

    invoke-virtual {p1, v2}, Lj$/time/f;->U(I)Lj$/time/f;

    move-result-object p1

    invoke-virtual {p0, p1}, Lj$/time/chrono/y;->K(Lj$/time/f;)Lj$/time/chrono/y;

    move-result-object p1

    return-object p1

    :cond_50
    invoke-static {v2}, Lj$/time/chrono/z;->q(I)Lj$/time/chrono/z;

    move-result-object p1

    iget p2, p0, Lj$/time/chrono/y;->c:I

    invoke-virtual {p0, p1, p2}, Lj$/time/chrono/y;->L(Lj$/time/chrono/z;I)Lj$/time/chrono/y;

    move-result-object p1

    return-object p1

    :cond_5b
    iget-object p1, p0, Lj$/time/chrono/y;->b:Lj$/time/chrono/z;

    invoke-virtual {p0, p1, v2}, Lj$/time/chrono/y;->L(Lj$/time/chrono/z;I)Lj$/time/chrono/y;

    move-result-object p1

    return-object p1

    :cond_62
    invoke-super {p0, p1, p2, p3}, Lj$/time/chrono/d;->c(JLj$/time/temporal/q;)Lj$/time/chrono/b;

    move-result-object p1

    check-cast p1, Lj$/time/chrono/y;

    return-object p1
.end method

.method public final K(Lj$/time/f;)Lj$/time/chrono/y;
    .registers 3

    iget-object v0, p0, Lj$/time/chrono/y;->a:Lj$/time/f;

    invoke-virtual {p1, v0}, Lj$/time/f;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    return-object p0

    :cond_9
    new-instance v0, Lj$/time/chrono/y;

    invoke-direct {v0, p1}, Lj$/time/chrono/y;-><init>(Lj$/time/f;)V

    return-object v0
.end method

.method public final L(Lj$/time/chrono/z;I)Lj$/time/chrono/y;
    .registers 6

    sget-object v0, Lj$/time/chrono/w;->c:Lj$/time/chrono/w;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-eqz p1, :cond_3b

    iget-object v0, p1, Lj$/time/chrono/z;->b:Lj$/time/f;

    iget v0, v0, Lj$/time/f;->a:I

    add-int v1, v0, p2

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    if-ne p2, v2, :cond_12

    goto :goto_28

    :cond_12
    const p2, -0x3b9ac9ff

    if-lt v1, p2, :cond_33

    const p2, 0x3b9ac9ff

    if-gt v1, p2, :cond_33

    if-lt v1, v0, :cond_33

    invoke-static {v1, v2, v2}, Lj$/time/f;->K(III)Lj$/time/f;

    move-result-object p2

    invoke-static {p2}, Lj$/time/chrono/z;->h(Lj$/time/f;)Lj$/time/chrono/z;

    move-result-object p2

    if-ne p1, p2, :cond_33

    :goto_28
    iget-object p1, p0, Lj$/time/chrono/y;->a:Lj$/time/f;

    invoke-virtual {p1, v1}, Lj$/time/f;->U(I)Lj$/time/f;

    move-result-object p1

    invoke-virtual {p0, p1}, Lj$/time/chrono/y;->K(Lj$/time/f;)Lj$/time/chrono/y;

    move-result-object p1

    return-object p1

    :cond_33
    new-instance p1, Lj$/time/a;

    const-string p2, "Invalid yearOfEra value"

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_3b
    new-instance p1, Ljava/lang/ClassCastException;

    const-string p2, "Era must be JapaneseEra"

    invoke-direct {p1, p2}, Ljava/lang/ClassCastException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final a()Lj$/time/chrono/m;
    .registers 2

    sget-object v0, Lj$/time/chrono/w;->c:Lj$/time/chrono/w;

    return-object v0
.end method

.method public final bridge synthetic c(JLj$/time/temporal/q;)Lj$/time/chrono/b;
    .registers 4

    invoke-virtual {p0, p1, p2, p3}, Lj$/time/chrono/y;->J(JLj$/time/temporal/q;)Lj$/time/chrono/y;

    move-result-object p1

    return-object p1
.end method

.method public final bridge synthetic c(JLj$/time/temporal/q;)Lj$/time/temporal/m;
    .registers 4

    invoke-virtual {p0, p1, p2, p3}, Lj$/time/chrono/y;->J(JLj$/time/temporal/q;)Lj$/time/chrono/y;

    move-result-object p1

    return-object p1
.end method

.method public final d(JLj$/time/temporal/s;)Lj$/time/chrono/b;
    .registers 4

    invoke-super {p0, p1, p2, p3}, Lj$/time/chrono/d;->d(JLj$/time/temporal/s;)Lj$/time/chrono/b;

    move-result-object p1

    check-cast p1, Lj$/time/chrono/y;

    return-object p1
.end method

.method public final d(JLj$/time/temporal/s;)Lj$/time/temporal/m;
    .registers 4

    invoke-super {p0, p1, p2, p3}, Lj$/time/chrono/d;->d(JLj$/time/temporal/s;)Lj$/time/chrono/b;

    move-result-object p1

    check-cast p1, Lj$/time/chrono/y;

    return-object p1
.end method

.method public final e(Lj$/time/temporal/q;)Z
    .registers 3

    sget-object v0, Lj$/time/temporal/a;->ALIGNED_DAY_OF_WEEK_IN_MONTH:Lj$/time/temporal/a;

    if-eq p1, v0, :cond_26

    sget-object v0, Lj$/time/temporal/a;->ALIGNED_DAY_OF_WEEK_IN_YEAR:Lj$/time/temporal/a;

    if-eq p1, v0, :cond_26

    sget-object v0, Lj$/time/temporal/a;->ALIGNED_WEEK_OF_MONTH:Lj$/time/temporal/a;

    if-eq p1, v0, :cond_26

    sget-object v0, Lj$/time/temporal/a;->ALIGNED_WEEK_OF_YEAR:Lj$/time/temporal/a;

    if-ne p1, v0, :cond_11

    goto :goto_26

    :cond_11
    instance-of v0, p1, Lj$/time/temporal/a;

    if-eqz v0, :cond_1c

    check-cast p1, Lj$/time/temporal/a;

    invoke-virtual {p1}, Lj$/time/temporal/a;->isDateBased()Z

    move-result p1

    return p1

    :cond_1c
    if-eqz p1, :cond_26

    invoke-interface {p1, p0}, Lj$/time/temporal/q;->i(Lj$/time/temporal/n;)Z

    move-result p1

    if-eqz p1, :cond_26

    const/4 p1, 0x1

    return p1

    :cond_26
    :goto_26
    const/4 p1, 0x0

    return p1
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 3

    if-ne p0, p1, :cond_4

    const/4 p1, 0x1

    return p1

    :cond_4
    instance-of v0, p1, Lj$/time/chrono/y;

    if-eqz v0, :cond_13

    check-cast p1, Lj$/time/chrono/y;

    iget-object v0, p0, Lj$/time/chrono/y;->a:Lj$/time/f;

    iget-object p1, p1, Lj$/time/chrono/y;->a:Lj$/time/f;

    invoke-virtual {v0, p1}, Lj$/time/f;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1

    :cond_13
    const/4 p1, 0x0

    return p1
.end method

.method public final hashCode()I
    .registers 3

    sget-object v0, Lj$/time/chrono/w;->c:Lj$/time/chrono/w;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, p0, Lj$/time/chrono/y;->a:Lj$/time/f;

    invoke-virtual {v0}, Lj$/time/f;->hashCode()I

    move-result v0

    const v1, -0x29035c2f

    xor-int/2addr v0, v1

    return v0
.end method

.method public final j(Lj$/time/f;)Lj$/time/temporal/m;
    .registers 2

    invoke-super {p0, p1}, Lj$/time/chrono/d;->I(Lj$/time/temporal/o;)Lj$/time/chrono/b;

    move-result-object p1

    check-cast p1, Lj$/time/chrono/y;

    return-object p1
.end method

.method public final k(Lj$/time/temporal/q;)Lj$/time/temporal/u;
    .registers 7

    instance-of v0, p1, Lj$/time/temporal/a;

    if-eqz v0, :cond_99

    invoke-virtual {p0, p1}, Lj$/time/chrono/y;->e(Lj$/time/temporal/q;)Z

    move-result v0

    if-eqz v0, :cond_8d

    check-cast p1, Lj$/time/temporal/a;

    sget-object v0, Lj$/time/chrono/x;->a:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    const-wide/16 v2, 0x1

    if-eq v0, v1, :cond_81

    const/4 v4, 0x2

    if-eq v0, v4, :cond_48

    const/4 v4, 0x3

    if-eq v0, v4, :cond_26

    sget-object v0, Lj$/time/chrono/w;->c:Lj$/time/chrono/w;

    invoke-virtual {v0, p1}, Lj$/time/chrono/w;->j(Lj$/time/temporal/a;)Lj$/time/temporal/u;

    move-result-object p1

    return-object p1

    :cond_26
    iget-object p1, p0, Lj$/time/chrono/y;->b:Lj$/time/chrono/z;

    iget-object v0, p1, Lj$/time/chrono/z;->b:Lj$/time/f;

    iget v0, v0, Lj$/time/f;->a:I

    invoke-virtual {p1}, Lj$/time/chrono/z;->n()Lj$/time/chrono/z;

    move-result-object p1

    if-eqz p1, :cond_3e

    iget-object p1, p1, Lj$/time/chrono/z;->b:Lj$/time/f;

    iget p1, p1, Lj$/time/f;->a:I

    sub-int/2addr p1, v0

    add-int/2addr p1, v1

    int-to-long v0, p1

    invoke-static {v2, v3, v0, v1}, Lj$/time/temporal/u;->e(JJ)Lj$/time/temporal/u;

    move-result-object p1

    return-object p1

    :cond_3e
    const p1, 0x3b9ac9ff

    sub-int/2addr p1, v0

    int-to-long v0, p1

    invoke-static {v2, v3, v0, v1}, Lj$/time/temporal/u;->e(JJ)Lj$/time/temporal/u;

    move-result-object p1

    return-object p1

    :cond_48
    iget-object p1, p0, Lj$/time/chrono/y;->b:Lj$/time/chrono/z;

    invoke-virtual {p1}, Lj$/time/chrono/z;->n()Lj$/time/chrono/z;

    move-result-object p1

    if-eqz p1, :cond_60

    iget-object p1, p1, Lj$/time/chrono/z;->b:Lj$/time/f;

    iget v0, p1, Lj$/time/f;->a:I

    iget-object v4, p0, Lj$/time/chrono/y;->a:Lj$/time/f;

    iget v4, v4, Lj$/time/f;->a:I

    if-ne v0, v4, :cond_60

    invoke-virtual {p1}, Lj$/time/f;->H()I

    move-result p1

    sub-int/2addr p1, v1

    goto :goto_6d

    :cond_60
    iget-object p1, p0, Lj$/time/chrono/y;->a:Lj$/time/f;

    invoke-virtual {p1}, Lj$/time/f;->I()Z

    move-result p1

    if-eqz p1, :cond_6b

    const/16 p1, 0x16e

    goto :goto_6d

    :cond_6b
    const/16 p1, 0x16d

    :goto_6d
    iget v0, p0, Lj$/time/chrono/y;->c:I

    if-ne v0, v1, :cond_7b

    iget-object v0, p0, Lj$/time/chrono/y;->b:Lj$/time/chrono/z;

    iget-object v0, v0, Lj$/time/chrono/z;->b:Lj$/time/f;

    invoke-virtual {v0}, Lj$/time/f;->H()I

    move-result v0

    sub-int/2addr v0, v1

    sub-int/2addr p1, v0

    :cond_7b
    int-to-long v0, p1

    invoke-static {v2, v3, v0, v1}, Lj$/time/temporal/u;->e(JJ)Lj$/time/temporal/u;

    move-result-object p1

    return-object p1

    :cond_81
    iget-object p1, p0, Lj$/time/chrono/y;->a:Lj$/time/f;

    invoke-virtual {p1}, Lj$/time/f;->J()I

    move-result p1

    int-to-long v0, p1

    invoke-static {v2, v3, v0, v1}, Lj$/time/temporal/u;->e(JJ)Lj$/time/temporal/u;

    move-result-object p1

    return-object p1

    :cond_8d
    new-instance v0, Lj$/time/temporal/t;

    const-string v1, "Unsupported field: "

    invoke-static {v1, p1}, Lj$/time/b;->a(Ljava/lang/String;Lj$/time/temporal/q;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_99
    invoke-interface {p1, p0}, Lj$/time/temporal/q;->j(Lj$/time/temporal/n;)Lj$/time/temporal/u;

    move-result-object p1

    return-object p1
.end method

.method public final s(JLj$/time/temporal/b;)Lj$/time/temporal/m;
    .registers 4

    invoke-super {p0, p1, p2, p3}, Lj$/time/chrono/d;->E(JLj$/time/temporal/s;)Lj$/time/chrono/b;

    move-result-object p1

    check-cast p1, Lj$/time/chrono/y;

    return-object p1
.end method

.method public final w(Lj$/time/temporal/q;)J
    .registers 4

    instance-of v0, p1, Lj$/time/temporal/a;

    if-eqz v0, :cond_4e

    sget-object v0, Lj$/time/chrono/x;->a:[I

    move-object v1, p1

    check-cast v1, Lj$/time/temporal/a;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_54

    iget-object v0, p0, Lj$/time/chrono/y;->a:Lj$/time/f;

    invoke-virtual {v0, p1}, Lj$/time/f;->w(Lj$/time/temporal/q;)J

    move-result-wide v0

    return-wide v0

    :pswitch_19
    iget-object p1, p0, Lj$/time/chrono/y;->b:Lj$/time/chrono/z;

    iget p1, p1, Lj$/time/chrono/z;->a:I

    int-to-long v0, p1

    return-wide v0

    :pswitch_1f
    new-instance v0, Lj$/time/temporal/t;

    const-string v1, "Unsupported field: "

    invoke-static {v1, p1}, Lj$/time/b;->a(Ljava/lang/String;Lj$/time/temporal/q;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_2b
    iget p1, p0, Lj$/time/chrono/y;->c:I

    int-to-long v0, p1

    return-wide v0

    :pswitch_2f
    iget p1, p0, Lj$/time/chrono/y;->c:I

    const/4 v0, 0x1

    if-ne p1, v0, :cond_46

    iget-object p1, p0, Lj$/time/chrono/y;->a:Lj$/time/f;

    invoke-virtual {p1}, Lj$/time/f;->H()I

    move-result p1

    iget-object v1, p0, Lj$/time/chrono/y;->b:Lj$/time/chrono/z;

    iget-object v1, v1, Lj$/time/chrono/z;->b:Lj$/time/f;

    invoke-virtual {v1}, Lj$/time/f;->H()I

    move-result v1

    sub-int/2addr p1, v1

    add-int/2addr p1, v0

    int-to-long v0, p1

    return-wide v0

    :cond_46
    iget-object p1, p0, Lj$/time/chrono/y;->a:Lj$/time/f;

    invoke-virtual {p1}, Lj$/time/f;->H()I

    move-result p1

    int-to-long v0, p1

    return-wide v0

    :cond_4e
    invoke-interface {p1, p0}, Lj$/time/temporal/q;->l(Lj$/time/temporal/n;)J

    move-result-wide v0

    return-wide v0

    nop

    :pswitch_data_54
    .packed-switch 0x2
        :pswitch_2f
        :pswitch_2b
        :pswitch_1f
        :pswitch_1f
        :pswitch_1f
        :pswitch_1f
        :pswitch_19
    .end packed-switch
.end method

.method public final x()J
    .registers 3

    iget-object v0, p0, Lj$/time/chrono/y;->a:Lj$/time/f;

    invoke-virtual {v0}, Lj$/time/f;->x()J

    move-result-wide v0

    return-wide v0
.end method

.method public final y(Lj$/time/j;)Lj$/time/chrono/e;
    .registers 3

    new-instance v0, Lj$/time/chrono/g;

    invoke-direct {v0, p0, p1}, Lj$/time/chrono/g;-><init>(Lj$/time/chrono/b;Lj$/time/j;)V

    return-object v0
.end method
