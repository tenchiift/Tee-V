###### Class j$.time.a0 (j$.time.a0)
.class public final Lj$/time/a0;
.super Ljava/lang/Object;

# interfaces
.implements Lj$/time/temporal/m;
.implements Lj$/time/chrono/j;
.implements Ljava/io/Serializable;


# static fields
.field private static final serialVersionUID:J = -0x56e37a54888537c2L


# instance fields
.field public final a:Lj$/time/h;

.field public final b:Lj$/time/x;

.field public final c:Lj$/time/ZoneId;


# direct methods
.method public constructor <init>(Lj$/time/h;Lj$/time/ZoneId;Lj$/time/x;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lj$/time/a0;->a:Lj$/time/h;

    iput-object p3, p0, Lj$/time/a0;->b:Lj$/time/x;

    iput-object p2, p0, Lj$/time/a0;->c:Lj$/time/ZoneId;

    return-void
.end method

.method public static C(Lj$/time/h;Lj$/time/ZoneId;Lj$/time/x;)Lj$/time/a0;
    .registers 8

    const-string v0, "localDateTime"

    invoke-static {p0, v0}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    const-string v0, "zone"

    invoke-static {p1, v0}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    instance-of v0, p1, Lj$/time/x;

    if-eqz v0, :cond_17

    new-instance p2, Lj$/time/a0;

    move-object v0, p1

    check-cast v0, Lj$/time/x;

    invoke-direct {p2, p0, p1, v0}, Lj$/time/a0;-><init>(Lj$/time/h;Lj$/time/ZoneId;Lj$/time/x;)V

    return-object p2

    :cond_17
    invoke-virtual {p1}, Lj$/time/ZoneId;->C()Lj$/time/zone/f;

    move-result-object v0

    invoke-virtual {v0, p0}, Lj$/time/zone/f;->f(Lj$/time/h;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-ne v2, v3, :cond_2e

    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lj$/time/x;

    goto :goto_6e

    :cond_2e
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    if-nez v2, :cond_57

    invoke-virtual {v0, p0}, Lj$/time/zone/f;->e(Lj$/time/h;)Ljava/lang/Object;

    move-result-object p2

    instance-of v0, p2, Lj$/time/zone/b;

    if-eqz v0, :cond_3f

    check-cast p2, Lj$/time/zone/b;

    goto :goto_40

    :cond_3f
    const/4 p2, 0x0

    :goto_40
    iget-object v0, p2, Lj$/time/zone/b;->d:Lj$/time/x;

    iget v0, v0, Lj$/time/x;->b:I

    iget-object v1, p2, Lj$/time/zone/b;->c:Lj$/time/x;

    iget v1, v1, Lj$/time/x;->b:I

    sub-int/2addr v0, v1

    int-to-long v0, v0

    invoke-static {v0, v1, v4}, Lj$/time/Duration;->i(JI)Lj$/time/Duration;

    move-result-object v0

    iget-wide v0, v0, Lj$/time/Duration;->a:J

    invoke-virtual {p0, v0, v1}, Lj$/time/h;->I(J)Lj$/time/h;

    move-result-object p0

    iget-object p2, p2, Lj$/time/zone/b;->d:Lj$/time/x;

    goto :goto_6e

    :cond_57
    if-eqz p2, :cond_60

    invoke-interface {v1, p2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_60

    goto :goto_6e

    :cond_60
    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lj$/time/x;

    const-string v0, "offset"

    invoke-static {p2, v0}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lj$/time/x;

    :goto_6e
    new-instance v0, Lj$/time/a0;

    invoke-direct {v0, p0, p1, p2}, Lj$/time/a0;-><init>(Lj$/time/h;Lj$/time/ZoneId;Lj$/time/x;)V

    return-object v0
.end method

.method public static o(JILj$/time/ZoneId;)Lj$/time/a0;
    .registers 7

    invoke-virtual {p3}, Lj$/time/ZoneId;->C()Lj$/time/zone/f;

    move-result-object v0

    int-to-long v1, p2

    invoke-static {p0, p1, v1, v2}, Lj$/time/Instant;->D(JJ)Lj$/time/Instant;

    move-result-object v1

    invoke-virtual {v0, v1}, Lj$/time/zone/f;->d(Lj$/time/Instant;)Lj$/time/x;

    move-result-object v0

    invoke-static {p0, p1, p2, v0}, Lj$/time/h;->G(JILj$/time/x;)Lj$/time/h;

    move-result-object p0

    new-instance p1, Lj$/time/a0;

    invoke-direct {p1, p0, p3, v0}, Lj$/time/a0;-><init>(Lj$/time/h;Lj$/time/ZoneId;Lj$/time/x;)V

    return-object p1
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

    new-instance v0, Lj$/time/s;

    const/4 v1, 0x6

    invoke-direct {v0, v1, p0}, Lj$/time/s;-><init>(BLjava/lang/Object;)V

    return-object v0
.end method


# virtual methods
.method public final synthetic B()J
    .registers 3

    invoke-static {p0}, Lj$/com/android/tools/r8/a;->t(Lj$/time/chrono/j;)J

    move-result-wide v0

    return-wide v0
.end method

.method public final D(JLj$/time/temporal/s;)Lj$/time/a0;
    .registers 6

    instance-of v0, p3, Lj$/time/temporal/b;

    if-eqz v0, :cond_5f

    move-object v0, p3

    check-cast v0, Lj$/time/temporal/b;

    sget-object v1, Lj$/time/temporal/b;->DAYS:Lj$/time/temporal/b;

    invoke-virtual {v0, v1}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    move-result v1

    if-ltz v1, :cond_22

    sget-object v1, Lj$/time/temporal/b;->FOREVER:Lj$/time/temporal/b;

    if-eq v0, v1, :cond_22

    iget-object v0, p0, Lj$/time/a0;->a:Lj$/time/h;

    invoke-virtual {v0, p1, p2, p3}, Lj$/time/h;->H(JLj$/time/temporal/s;)Lj$/time/h;

    move-result-object p1

    iget-object p2, p0, Lj$/time/a0;->c:Lj$/time/ZoneId;

    iget-object p3, p0, Lj$/time/a0;->b:Lj$/time/x;

    invoke-static {p1, p2, p3}, Lj$/time/a0;->C(Lj$/time/h;Lj$/time/ZoneId;Lj$/time/x;)Lj$/time/a0;

    move-result-object p1

    return-object p1

    :cond_22
    iget-object v0, p0, Lj$/time/a0;->a:Lj$/time/h;

    invoke-virtual {v0, p1, p2, p3}, Lj$/time/h;->H(JLj$/time/temporal/s;)Lj$/time/h;

    move-result-object p1

    iget-object p2, p0, Lj$/time/a0;->b:Lj$/time/x;

    iget-object p3, p0, Lj$/time/a0;->c:Lj$/time/ZoneId;

    const-string v0, "localDateTime"

    invoke-static {p1, v0}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    const-string v0, "offset"

    invoke-static {p2, v0}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    const-string v0, "zone"

    invoke-static {p3, v0}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    invoke-virtual {p3}, Lj$/time/ZoneId;->C()Lj$/time/zone/f;

    move-result-object v0

    invoke-virtual {v0, p1}, Lj$/time/zone/f;->f(Lj$/time/h;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4f

    new-instance v0, Lj$/time/a0;

    invoke-direct {v0, p1, p3, p2}, Lj$/time/a0;-><init>(Lj$/time/h;Lj$/time/ZoneId;Lj$/time/x;)V

    return-object v0

    :cond_4f
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1, p2}, Lj$/com/android/tools/r8/a;->s(Lj$/time/chrono/e;Lj$/time/x;)J

    move-result-wide v0

    iget-object p1, p1, Lj$/time/h;->b:Lj$/time/j;

    iget p1, p1, Lj$/time/j;->d:I

    invoke-static {v0, v1, p1, p3}, Lj$/time/a0;->o(JILj$/time/ZoneId;)Lj$/time/a0;

    move-result-object p1

    return-object p1

    :cond_5f
    invoke-interface {p3, p0, p1, p2}, Lj$/time/temporal/s;->i(Lj$/time/temporal/m;J)Lj$/time/temporal/m;

    move-result-object p1

    check-cast p1, Lj$/time/a0;

    return-object p1
.end method

.method public final a()Lj$/time/chrono/m;
    .registers 2

    invoke-virtual {p0}, Lj$/time/a0;->f()Lj$/time/chrono/b;

    move-result-object v0

    check-cast v0, Lj$/time/f;

    invoke-virtual {v0}, Lj$/time/f;->a()Lj$/time/chrono/m;

    move-result-object v0

    return-object v0
.end method

.method public final b()Lj$/time/j;
    .registers 2

    iget-object v0, p0, Lj$/time/a0;->a:Lj$/time/h;

    iget-object v0, v0, Lj$/time/h;->b:Lj$/time/j;

    return-object v0
.end method

.method public final c(JLj$/time/temporal/q;)Lj$/time/temporal/m;
    .registers 7

    instance-of v0, p3, Lj$/time/temporal/a;

    if-eqz v0, :cond_61

    move-object v0, p3

    check-cast v0, Lj$/time/temporal/a;

    sget-object v1, Lj$/time/z;->a:[I

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v2

    aget v1, v1, v2

    const/4 v2, 0x1

    if-eq v1, v2, :cond_54

    const/4 v2, 0x2

    if-eq v1, v2, :cond_24

    iget-object v0, p0, Lj$/time/a0;->a:Lj$/time/h;

    invoke-virtual {v0, p1, p2, p3}, Lj$/time/h;->K(JLj$/time/temporal/q;)Lj$/time/h;

    move-result-object p1

    iget-object p2, p0, Lj$/time/a0;->c:Lj$/time/ZoneId;

    iget-object p3, p0, Lj$/time/a0;->b:Lj$/time/x;

    invoke-static {p1, p2, p3}, Lj$/time/a0;->C(Lj$/time/h;Lj$/time/ZoneId;Lj$/time/x;)Lj$/time/a0;

    move-result-object p1

    return-object p1

    :cond_24
    iget-object p3, v0, Lj$/time/temporal/a;->b:Lj$/time/temporal/u;

    invoke-virtual {p3, p1, p2, v0}, Lj$/time/temporal/u;->a(JLj$/time/temporal/q;)I

    move-result p1

    invoke-static {p1}, Lj$/time/x;->J(I)Lj$/time/x;

    move-result-object p1

    iget-object p2, p0, Lj$/time/a0;->b:Lj$/time/x;

    invoke-virtual {p1, p2}, Lj$/time/x;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_52

    iget-object p2, p0, Lj$/time/a0;->c:Lj$/time/ZoneId;

    invoke-virtual {p2}, Lj$/time/ZoneId;->C()Lj$/time/zone/f;

    move-result-object p2

    iget-object p3, p0, Lj$/time/a0;->a:Lj$/time/h;

    invoke-virtual {p2, p3}, Lj$/time/zone/f;->f(Lj$/time/h;)Ljava/util/List;

    move-result-object p2

    invoke-interface {p2, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_52

    new-instance p2, Lj$/time/a0;

    iget-object p3, p0, Lj$/time/a0;->a:Lj$/time/h;

    iget-object v0, p0, Lj$/time/a0;->c:Lj$/time/ZoneId;

    invoke-direct {p2, p3, v0, p1}, Lj$/time/a0;-><init>(Lj$/time/h;Lj$/time/ZoneId;Lj$/time/x;)V

    goto :goto_53

    :cond_52
    move-object p2, p0

    :goto_53
    return-object p2

    :cond_54
    iget-object p3, p0, Lj$/time/a0;->a:Lj$/time/h;

    iget-object p3, p3, Lj$/time/h;->b:Lj$/time/j;

    iget p3, p3, Lj$/time/j;->d:I

    iget-object v0, p0, Lj$/time/a0;->c:Lj$/time/ZoneId;

    invoke-static {p1, p2, p3, v0}, Lj$/time/a0;->o(JILj$/time/ZoneId;)Lj$/time/a0;

    move-result-object p1

    return-object p1

    :cond_61
    invoke-interface {p3, p0, p1, p2}, Lj$/time/temporal/q;->o(Lj$/time/temporal/m;J)Lj$/time/temporal/m;

    move-result-object p1

    check-cast p1, Lj$/time/a0;

    return-object p1
.end method

.method public final synthetic compareTo(Ljava/lang/Object;)I
    .registers 2

    check-cast p1, Lj$/time/chrono/j;

    invoke-static {p0, p1}, Lj$/com/android/tools/r8/a;->h(Lj$/time/chrono/j;Lj$/time/chrono/j;)I

    move-result p1

    return p1
.end method

.method public final bridge synthetic d(JLj$/time/temporal/s;)Lj$/time/temporal/m;
    .registers 4

    invoke-virtual {p0, p1, p2, p3}, Lj$/time/a0;->D(JLj$/time/temporal/s;)Lj$/time/a0;

    move-result-object p1

    return-object p1
.end method

.method public final e(Lj$/time/temporal/q;)Z
    .registers 3

    instance-of v0, p1, Lj$/time/temporal/a;

    if-nez v0, :cond_f

    if-eqz p1, :cond_d

    invoke-interface {p1, p0}, Lj$/time/temporal/q;->i(Lj$/time/temporal/n;)Z

    move-result p1

    if-eqz p1, :cond_d

    goto :goto_f

    :cond_d
    const/4 p1, 0x0

    return p1

    :cond_f
    :goto_f
    const/4 p1, 0x1

    return p1
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lj$/time/a0;

    const/4 v2, 0x0

    if-eqz v1, :cond_2a

    check-cast p1, Lj$/time/a0;

    iget-object v1, p0, Lj$/time/a0;->a:Lj$/time/h;

    iget-object v3, p1, Lj$/time/a0;->a:Lj$/time/h;

    invoke-virtual {v1, v3}, Lj$/time/h;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2a

    iget-object v1, p0, Lj$/time/a0;->b:Lj$/time/x;

    iget-object v3, p1, Lj$/time/a0;->b:Lj$/time/x;

    invoke-virtual {v1, v3}, Lj$/time/x;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2a

    iget-object v1, p0, Lj$/time/a0;->c:Lj$/time/ZoneId;

    iget-object p1, p1, Lj$/time/a0;->c:Lj$/time/ZoneId;

    invoke-virtual {v1, p1}, Lj$/time/ZoneId;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2a

    return v0

    :cond_2a
    return v2
.end method

.method public final f()Lj$/time/chrono/b;
    .registers 2

    iget-object v0, p0, Lj$/time/a0;->a:Lj$/time/h;

    iget-object v0, v0, Lj$/time/h;->a:Lj$/time/f;

    return-object v0
.end method

.method public final g()Lj$/time/x;
    .registers 2

    iget-object v0, p0, Lj$/time/a0;->b:Lj$/time/x;

    return-object v0
.end method

.method public final hashCode()I
    .registers 4

    iget-object v0, p0, Lj$/time/a0;->a:Lj$/time/h;

    invoke-virtual {v0}, Lj$/time/h;->hashCode()I

    move-result v0

    iget-object v1, p0, Lj$/time/a0;->b:Lj$/time/x;

    iget v1, v1, Lj$/time/x;->b:I

    xor-int/2addr v0, v1

    iget-object v1, p0, Lj$/time/a0;->c:Lj$/time/ZoneId;

    invoke-virtual {v1}, Lj$/time/ZoneId;->hashCode()I

    move-result v1

    const/4 v2, 0x3

    invoke-static {v1, v2}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v1

    xor-int/2addr v0, v1

    return v0
.end method

.method public final i(Lj$/time/temporal/q;)I
    .registers 4

    instance-of v0, p1, Lj$/time/temporal/a;

    if-eqz v0, :cond_29

    sget-object v0, Lj$/time/z;->a:[I

    move-object v1, p1

    check-cast v1, Lj$/time/temporal/a;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_21

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1c

    iget-object v0, p0, Lj$/time/a0;->a:Lj$/time/h;

    invoke-virtual {v0, p1}, Lj$/time/h;->i(Lj$/time/temporal/q;)I

    move-result p1

    return p1

    :cond_1c
    iget-object p1, p0, Lj$/time/a0;->b:Lj$/time/x;

    iget p1, p1, Lj$/time/x;->b:I

    return p1

    :cond_21
    new-instance p1, Lj$/time/temporal/t;

    const-string v0, "Invalid field \'InstantSeconds\' for get() method, use getLong() instead"

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_29
    invoke-static {p0, p1}, Lj$/com/android/tools/r8/a;->j(Lj$/time/chrono/j;Lj$/time/temporal/q;)I

    move-result p1

    return p1
.end method

.method public final j(Lj$/time/f;)Lj$/time/temporal/m;
    .registers 4

    iget-object v0, p0, Lj$/time/a0;->a:Lj$/time/h;

    iget-object v0, v0, Lj$/time/h;->b:Lj$/time/j;

    invoke-static {p1, v0}, Lj$/time/h;->F(Lj$/time/f;Lj$/time/j;)Lj$/time/h;

    move-result-object p1

    iget-object v0, p0, Lj$/time/a0;->c:Lj$/time/ZoneId;

    iget-object v1, p0, Lj$/time/a0;->b:Lj$/time/x;

    invoke-static {p1, v0, v1}, Lj$/time/a0;->C(Lj$/time/h;Lj$/time/ZoneId;Lj$/time/x;)Lj$/time/a0;

    move-result-object p1

    return-object p1
.end method

.method public final k(Lj$/time/temporal/q;)Lj$/time/temporal/u;
    .registers 3

    instance-of v0, p1, Lj$/time/temporal/a;

    if-eqz v0, :cond_19

    sget-object v0, Lj$/time/temporal/a;->INSTANT_SECONDS:Lj$/time/temporal/a;

    if-eq p1, v0, :cond_14

    sget-object v0, Lj$/time/temporal/a;->OFFSET_SECONDS:Lj$/time/temporal/a;

    if-ne p1, v0, :cond_d

    goto :goto_14

    :cond_d
    iget-object v0, p0, Lj$/time/a0;->a:Lj$/time/h;

    invoke-virtual {v0, p1}, Lj$/time/h;->k(Lj$/time/temporal/q;)Lj$/time/temporal/u;

    move-result-object p1

    return-object p1

    :cond_14
    :goto_14
    check-cast p1, Lj$/time/temporal/a;

    iget-object p1, p1, Lj$/time/temporal/a;->b:Lj$/time/temporal/u;

    return-object p1

    :cond_19
    invoke-interface {p1, p0}, Lj$/time/temporal/q;->j(Lj$/time/temporal/n;)Lj$/time/temporal/u;

    move-result-object p1

    return-object p1
.end method

.method public final l(Lj$/time/format/b;)Ljava/lang/Object;
    .registers 3

    sget-object v0, Lj$/time/temporal/r;->f:Lj$/time/format/b;

    if-ne p1, v0, :cond_9

    iget-object p1, p0, Lj$/time/a0;->a:Lj$/time/h;

    iget-object p1, p1, Lj$/time/h;->a:Lj$/time/f;

    return-object p1

    :cond_9
    invoke-static {p0, p1}, Lj$/com/android/tools/r8/a;->q(Lj$/time/chrono/j;Lj$/time/format/b;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final p()Lj$/time/chrono/e;
    .registers 2

    iget-object v0, p0, Lj$/time/a0;->a:Lj$/time/h;

    return-object v0
.end method

.method public final r(Lj$/time/ZoneId;)Lj$/time/chrono/j;
    .registers 4

    const-string v0, "zone"

    invoke-static {p1, v0}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    iget-object v0, p0, Lj$/time/a0;->c:Lj$/time/ZoneId;

    invoke-virtual {v0, p1}, Lj$/time/ZoneId;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    return-object p0

    :cond_e
    iget-object v0, p0, Lj$/time/a0;->a:Lj$/time/h;

    iget-object v1, p0, Lj$/time/a0;->b:Lj$/time/x;

    invoke-static {v0, p1, v1}, Lj$/time/a0;->C(Lj$/time/h;Lj$/time/ZoneId;Lj$/time/x;)Lj$/time/a0;

    move-result-object p1

    return-object p1
.end method

.method public final s(JLj$/time/temporal/b;)Lj$/time/temporal/m;
    .registers 7

    const-wide/high16 v0, -0x8000000000000000L

    cmp-long v2, p1, v0

    if-nez v2, :cond_16

    const-wide p1, 0x7fffffffffffffffL

    invoke-virtual {p0, p1, p2, p3}, Lj$/time/a0;->D(JLj$/time/temporal/s;)Lj$/time/a0;

    move-result-object p1

    const-wide/16 v0, 0x1

    invoke-virtual {p1, v0, v1, p3}, Lj$/time/a0;->D(JLj$/time/temporal/s;)Lj$/time/a0;

    move-result-object p1

    return-object p1

    :cond_16
    neg-long p1, p1

    invoke-virtual {p0, p1, p2, p3}, Lj$/time/a0;->D(JLj$/time/temporal/s;)Lj$/time/a0;

    move-result-object p1

    return-object p1
.end method

.method public final toString()Ljava/lang/String;
    .registers 4

    iget-object v0, p0, Lj$/time/a0;->a:Lj$/time/h;

    invoke-virtual {v0}, Lj$/time/h;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lj$/time/a0;->b:Lj$/time/x;

    iget-object v1, v1, Lj$/time/x;->c:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lj$/time/a0;->b:Lj$/time/x;

    iget-object v2, p0, Lj$/time/a0;->c:Lj$/time/ZoneId;

    if-eq v1, v2, :cond_3c

    invoke-virtual {v2}, Lj$/time/ZoneId;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "["

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "]"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_3c
    return-object v0
.end method

.method public final v()Lj$/time/ZoneId;
    .registers 2

    iget-object v0, p0, Lj$/time/a0;->c:Lj$/time/ZoneId;

    return-object v0
.end method

.method public final w(Lj$/time/temporal/q;)J
    .registers 4

    instance-of v0, p1, Lj$/time/temporal/a;

    if-eqz v0, :cond_27

    sget-object v0, Lj$/time/z;->a:[I

    move-object v1, p1

    check-cast v1, Lj$/time/temporal/a;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_22

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1c

    iget-object v0, p0, Lj$/time/a0;->a:Lj$/time/h;

    invoke-virtual {v0, p1}, Lj$/time/h;->w(Lj$/time/temporal/q;)J

    move-result-wide v0

    return-wide v0

    :cond_1c
    iget-object p1, p0, Lj$/time/a0;->b:Lj$/time/x;

    iget p1, p1, Lj$/time/x;->b:I

    int-to-long v0, p1

    return-wide v0

    :cond_22
    invoke-static {p0}, Lj$/com/android/tools/r8/a;->t(Lj$/time/chrono/j;)J

    move-result-wide v0

    return-wide v0

    :cond_27
    invoke-interface {p1, p0}, Lj$/time/temporal/q;->l(Lj$/time/temporal/n;)J

    move-result-wide v0

    return-wide v0
.end method
