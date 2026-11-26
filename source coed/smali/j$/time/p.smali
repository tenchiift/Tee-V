###### Class j$.time.p (j$.time.p)
.class public final Lj$/time/p;
.super Ljava/lang/Object;

# interfaces
.implements Lj$/time/temporal/m;
.implements Lj$/time/temporal/o;
.implements Ljava/lang/Comparable;
.implements Ljava/io/Serializable;


# static fields
.field public static final synthetic c:I = 0x0

.field private static final serialVersionUID:J = 0x1fbfbc5d57d80062L


# instance fields
.field public final a:Lj$/time/h;

.field public final b:Lj$/time/x;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    sget-object v0, Lj$/time/h;->c:Lj$/time/h;

    sget-object v1, Lj$/time/x;->h:Lj$/time/x;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Lj$/time/p;

    invoke-direct {v2, v0, v1}, Lj$/time/p;-><init>(Lj$/time/h;Lj$/time/x;)V

    sget-object v0, Lj$/time/h;->d:Lj$/time/h;

    sget-object v1, Lj$/time/x;->g:Lj$/time/x;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Lj$/time/p;

    invoke-direct {v2, v0, v1}, Lj$/time/p;-><init>(Lj$/time/h;Lj$/time/x;)V

    return-void
.end method

.method public constructor <init>(Lj$/time/h;Lj$/time/x;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "dateTime"

    invoke-static {p1, v0}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lj$/time/h;

    iput-object p1, p0, Lj$/time/p;->a:Lj$/time/h;

    const-string p1, "offset"

    invoke-static {p2, p1}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lj$/time/x;

    iput-object p1, p0, Lj$/time/p;->b:Lj$/time/x;

    return-void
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

    const/16 v1, 0xa

    invoke-direct {v0, v1, p0}, Lj$/time/s;-><init>(BLjava/lang/Object;)V

    return-object v0
.end method


# virtual methods
.method public final C(JLj$/time/temporal/s;)Lj$/time/p;
    .registers 5

    instance-of v0, p3, Lj$/time/temporal/b;

    if-eqz v0, :cond_11

    iget-object v0, p0, Lj$/time/p;->a:Lj$/time/h;

    invoke-virtual {v0, p1, p2, p3}, Lj$/time/h;->H(JLj$/time/temporal/s;)Lj$/time/h;

    move-result-object p1

    iget-object p2, p0, Lj$/time/p;->b:Lj$/time/x;

    invoke-virtual {p0, p1, p2}, Lj$/time/p;->D(Lj$/time/h;Lj$/time/x;)Lj$/time/p;

    move-result-object p1

    return-object p1

    :cond_11
    invoke-interface {p3, p0, p1, p2}, Lj$/time/temporal/s;->i(Lj$/time/temporal/m;J)Lj$/time/temporal/m;

    move-result-object p1

    check-cast p1, Lj$/time/p;

    return-object p1
.end method

.method public final D(Lj$/time/h;Lj$/time/x;)Lj$/time/p;
    .registers 4

    iget-object v0, p0, Lj$/time/p;->a:Lj$/time/h;

    if-ne v0, p1, :cond_d

    iget-object v0, p0, Lj$/time/p;->b:Lj$/time/x;

    invoke-virtual {v0, p2}, Lj$/time/x;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    return-object p0

    :cond_d
    new-instance v0, Lj$/time/p;

    invoke-direct {v0, p1, p2}, Lj$/time/p;-><init>(Lj$/time/h;Lj$/time/x;)V

    return-object v0
.end method

.method public final c(JLj$/time/temporal/q;)Lj$/time/temporal/m;
    .registers 7

    instance-of v0, p3, Lj$/time/temporal/a;

    if-eqz v0, :cond_60

    move-object v0, p3

    check-cast v0, Lj$/time/temporal/a;

    sget-object v1, Lj$/time/o;->a:[I

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v2

    aget v1, v1, v2

    const/4 v2, 0x1

    if-eq v1, v2, :cond_33

    const/4 v2, 0x2

    if-eq v1, v2, :cond_22

    iget-object v0, p0, Lj$/time/p;->a:Lj$/time/h;

    invoke-virtual {v0, p1, p2, p3}, Lj$/time/h;->K(JLj$/time/temporal/q;)Lj$/time/h;

    move-result-object p1

    iget-object p2, p0, Lj$/time/p;->b:Lj$/time/x;

    invoke-virtual {p0, p1, p2}, Lj$/time/p;->D(Lj$/time/h;Lj$/time/x;)Lj$/time/p;

    move-result-object p1

    return-object p1

    :cond_22
    iget-object p3, p0, Lj$/time/p;->a:Lj$/time/h;

    iget-object v1, v0, Lj$/time/temporal/a;->b:Lj$/time/temporal/u;

    invoke-virtual {v1, p1, p2, v0}, Lj$/time/temporal/u;->a(JLj$/time/temporal/q;)I

    move-result p1

    invoke-static {p1}, Lj$/time/x;->J(I)Lj$/time/x;

    move-result-object p1

    invoke-virtual {p0, p3, p1}, Lj$/time/p;->D(Lj$/time/h;Lj$/time/x;)Lj$/time/p;

    move-result-object p1

    return-object p1

    :cond_33
    iget-object p3, p0, Lj$/time/p;->a:Lj$/time/h;

    iget-object p3, p3, Lj$/time/h;->b:Lj$/time/j;

    iget p3, p3, Lj$/time/j;->d:I

    int-to-long v0, p3

    invoke-static {p1, p2, v0, v1}, Lj$/time/Instant;->D(JJ)Lj$/time/Instant;

    move-result-object p1

    iget-object p2, p0, Lj$/time/p;->b:Lj$/time/x;

    const-string p3, "instant"

    invoke-static {p1, p3}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    const-string p3, "zone"

    invoke-static {p2, p3}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    invoke-virtual {p2}, Lj$/time/ZoneId;->C()Lj$/time/zone/f;

    move-result-object p2

    invoke-virtual {p2, p1}, Lj$/time/zone/f;->d(Lj$/time/Instant;)Lj$/time/x;

    move-result-object p2

    iget-wide v0, p1, Lj$/time/Instant;->a:J

    iget p1, p1, Lj$/time/Instant;->b:I

    invoke-static {v0, v1, p1, p2}, Lj$/time/h;->G(JILj$/time/x;)Lj$/time/h;

    move-result-object p1

    new-instance p3, Lj$/time/p;

    invoke-direct {p3, p1, p2}, Lj$/time/p;-><init>(Lj$/time/h;Lj$/time/x;)V

    return-object p3

    :cond_60
    invoke-interface {p3, p0, p1, p2}, Lj$/time/temporal/q;->o(Lj$/time/temporal/m;J)Lj$/time/temporal/m;

    move-result-object p1

    check-cast p1, Lj$/time/p;

    return-object p1
.end method

.method public final compareTo(Ljava/lang/Object;)I
    .registers 6

    check-cast p1, Lj$/time/p;

    iget-object v0, p0, Lj$/time/p;->b:Lj$/time/x;

    iget-object v1, p1, Lj$/time/p;->b:Lj$/time/x;

    invoke-virtual {v0, v1}, Lj$/time/x;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_15

    iget-object v0, p0, Lj$/time/p;->a:Lj$/time/h;

    iget-object v1, p1, Lj$/time/p;->a:Lj$/time/h;

    invoke-virtual {v0, v1}, Lj$/time/h;->z(Lj$/time/chrono/e;)I

    move-result v0

    goto :goto_3e

    :cond_15
    iget-object v0, p0, Lj$/time/p;->a:Lj$/time/h;

    iget-object v1, p0, Lj$/time/p;->b:Lj$/time/x;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v0, v1}, Lj$/com/android/tools/r8/a;->s(Lj$/time/chrono/e;Lj$/time/x;)J

    move-result-wide v0

    iget-object v2, p1, Lj$/time/p;->a:Lj$/time/h;

    iget-object v3, p1, Lj$/time/p;->b:Lj$/time/x;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v2, v3}, Lj$/com/android/tools/r8/a;->s(Lj$/time/chrono/e;Lj$/time/x;)J

    move-result-wide v2

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Long;->compare(JJ)I

    move-result v0

    if-nez v0, :cond_3e

    iget-object v0, p0, Lj$/time/p;->a:Lj$/time/h;

    iget-object v0, v0, Lj$/time/h;->b:Lj$/time/j;

    iget v0, v0, Lj$/time/j;->d:I

    iget-object v1, p1, Lj$/time/p;->a:Lj$/time/h;

    iget-object v1, v1, Lj$/time/h;->b:Lj$/time/j;

    iget v1, v1, Lj$/time/j;->d:I

    sub-int/2addr v0, v1

    :cond_3e
    :goto_3e
    if-nez v0, :cond_49

    iget-object v0, p0, Lj$/time/p;->a:Lj$/time/h;

    iget-object p1, p1, Lj$/time/p;->a:Lj$/time/h;

    invoke-virtual {v0, p1}, Lj$/time/h;->z(Lj$/time/chrono/e;)I

    move-result p1

    return p1

    :cond_49
    return v0
.end method

.method public final bridge synthetic d(JLj$/time/temporal/s;)Lj$/time/temporal/m;
    .registers 4

    invoke-virtual {p0, p1, p2, p3}, Lj$/time/p;->C(JLj$/time/temporal/s;)Lj$/time/p;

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
    instance-of v1, p1, Lj$/time/p;

    const/4 v2, 0x0

    if-eqz v1, :cond_20

    check-cast p1, Lj$/time/p;

    iget-object v1, p0, Lj$/time/p;->a:Lj$/time/h;

    iget-object v3, p1, Lj$/time/p;->a:Lj$/time/h;

    invoke-virtual {v1, v3}, Lj$/time/h;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_20

    iget-object v1, p0, Lj$/time/p;->b:Lj$/time/x;

    iget-object p1, p1, Lj$/time/p;->b:Lj$/time/x;

    invoke-virtual {v1, p1}, Lj$/time/x;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_20

    return v0

    :cond_20
    return v2
.end method

.method public final hashCode()I
    .registers 3

    iget-object v0, p0, Lj$/time/p;->a:Lj$/time/h;

    invoke-virtual {v0}, Lj$/time/h;->hashCode()I

    move-result v0

    iget-object v1, p0, Lj$/time/p;->b:Lj$/time/x;

    iget v1, v1, Lj$/time/x;->b:I

    xor-int/2addr v0, v1

    return v0
.end method

.method public final i(Lj$/time/temporal/q;)I
    .registers 4

    instance-of v0, p1, Lj$/time/temporal/a;

    if-eqz v0, :cond_29

    sget-object v0, Lj$/time/o;->a:[I

    move-object v1, p1

    check-cast v1, Lj$/time/temporal/a;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_21

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1c

    iget-object v0, p0, Lj$/time/p;->a:Lj$/time/h;

    invoke-virtual {v0, p1}, Lj$/time/h;->i(Lj$/time/temporal/q;)I

    move-result p1

    return p1

    :cond_1c
    iget-object p1, p0, Lj$/time/p;->b:Lj$/time/x;

    iget p1, p1, Lj$/time/x;->b:I

    return p1

    :cond_21
    new-instance p1, Lj$/time/temporal/t;

    const-string v0, "Invalid field \'InstantSeconds\' for get() method, use getLong() instead"

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_29
    invoke-static {p0, p1}, Lj$/time/temporal/r;->a(Lj$/time/temporal/n;Lj$/time/temporal/q;)I

    move-result p1

    return p1
.end method

.method public final j(Lj$/time/f;)Lj$/time/temporal/m;
    .registers 4

    iget-object v0, p0, Lj$/time/p;->a:Lj$/time/h;

    iget-object v1, v0, Lj$/time/h;->b:Lj$/time/j;

    invoke-virtual {v0, p1, v1}, Lj$/time/h;->L(Lj$/time/f;Lj$/time/j;)Lj$/time/h;

    move-result-object p1

    iget-object v0, p0, Lj$/time/p;->b:Lj$/time/x;

    invoke-virtual {p0, p1, v0}, Lj$/time/p;->D(Lj$/time/h;Lj$/time/x;)Lj$/time/p;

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
    iget-object v0, p0, Lj$/time/p;->a:Lj$/time/h;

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

    sget-object v0, Lj$/time/temporal/r;->d:Lj$/time/format/b;

    if-eq p1, v0, :cond_34

    sget-object v0, Lj$/time/temporal/r;->e:Lj$/time/format/b;

    if-ne p1, v0, :cond_9

    goto :goto_34

    :cond_9
    sget-object v0, Lj$/time/temporal/r;->a:Lj$/time/format/b;

    if-ne p1, v0, :cond_f

    const/4 p1, 0x0

    return-object p1

    :cond_f
    sget-object v0, Lj$/time/temporal/r;->f:Lj$/time/format/b;

    if-ne p1, v0, :cond_18

    iget-object p1, p0, Lj$/time/p;->a:Lj$/time/h;

    iget-object p1, p1, Lj$/time/h;->a:Lj$/time/f;

    return-object p1

    :cond_18
    sget-object v0, Lj$/time/temporal/r;->g:Lj$/time/format/b;

    if-ne p1, v0, :cond_21

    iget-object p1, p0, Lj$/time/p;->a:Lj$/time/h;

    iget-object p1, p1, Lj$/time/h;->b:Lj$/time/j;

    return-object p1

    :cond_21
    sget-object v0, Lj$/time/temporal/r;->b:Lj$/time/format/b;

    if-ne p1, v0, :cond_28

    sget-object p1, Lj$/time/chrono/t;->c:Lj$/time/chrono/t;

    return-object p1

    :cond_28
    sget-object v0, Lj$/time/temporal/r;->c:Lj$/time/format/b;

    if-ne p1, v0, :cond_2f

    sget-object p1, Lj$/time/temporal/b;->NANOS:Lj$/time/temporal/b;

    return-object p1

    :cond_2f
    invoke-virtual {p1, p0}, Lj$/time/format/b;->a(Lj$/time/temporal/n;)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :cond_34
    :goto_34
    iget-object p1, p0, Lj$/time/p;->b:Lj$/time/x;

    return-object p1
.end method

.method public final o(Lj$/time/temporal/m;)Lj$/time/temporal/m;
    .registers 5

    sget-object v0, Lj$/time/temporal/a;->EPOCH_DAY:Lj$/time/temporal/a;

    iget-object v1, p0, Lj$/time/p;->a:Lj$/time/h;

    iget-object v1, v1, Lj$/time/h;->a:Lj$/time/f;

    invoke-virtual {v1}, Lj$/time/f;->x()J

    move-result-wide v1

    invoke-interface {p1, v1, v2, v0}, Lj$/time/temporal/m;->c(JLj$/time/temporal/q;)Lj$/time/temporal/m;

    move-result-object p1

    sget-object v0, Lj$/time/temporal/a;->NANO_OF_DAY:Lj$/time/temporal/a;

    iget-object v1, p0, Lj$/time/p;->a:Lj$/time/h;

    iget-object v1, v1, Lj$/time/h;->b:Lj$/time/j;

    invoke-virtual {v1}, Lj$/time/j;->N()J

    move-result-wide v1

    invoke-interface {p1, v1, v2, v0}, Lj$/time/temporal/m;->c(JLj$/time/temporal/q;)Lj$/time/temporal/m;

    move-result-object p1

    sget-object v0, Lj$/time/temporal/a;->OFFSET_SECONDS:Lj$/time/temporal/a;

    iget-object v1, p0, Lj$/time/p;->b:Lj$/time/x;

    iget v1, v1, Lj$/time/x;->b:I

    int-to-long v1, v1

    invoke-interface {p1, v1, v2, v0}, Lj$/time/temporal/m;->c(JLj$/time/temporal/q;)Lj$/time/temporal/m;

    move-result-object p1

    return-object p1
.end method

.method public final s(JLj$/time/temporal/b;)Lj$/time/temporal/m;
    .registers 7

    const-wide/high16 v0, -0x8000000000000000L

    cmp-long v2, p1, v0

    if-nez v2, :cond_16

    const-wide p1, 0x7fffffffffffffffL

    invoke-virtual {p0, p1, p2, p3}, Lj$/time/p;->C(JLj$/time/temporal/s;)Lj$/time/p;

    move-result-object p1

    const-wide/16 v0, 0x1

    invoke-virtual {p1, v0, v1, p3}, Lj$/time/p;->C(JLj$/time/temporal/s;)Lj$/time/p;

    move-result-object p1

    return-object p1

    :cond_16
    neg-long p1, p1

    invoke-virtual {p0, p1, p2, p3}, Lj$/time/p;->C(JLj$/time/temporal/s;)Lj$/time/p;

    move-result-object p1

    return-object p1
.end method

.method public final toString()Ljava/lang/String;
    .registers 4

    iget-object v0, p0, Lj$/time/p;->a:Lj$/time/h;

    invoke-virtual {v0}, Lj$/time/h;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lj$/time/p;->b:Lj$/time/x;

    iget-object v1, v1, Lj$/time/x;->c:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final w(Lj$/time/temporal/q;)J
    .registers 4

    instance-of v0, p1, Lj$/time/temporal/a;

    if-eqz v0, :cond_2e

    sget-object v0, Lj$/time/o;->a:[I

    move-object v1, p1

    check-cast v1, Lj$/time/temporal/a;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_22

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1c

    iget-object v0, p0, Lj$/time/p;->a:Lj$/time/h;

    invoke-virtual {v0, p1}, Lj$/time/h;->w(Lj$/time/temporal/q;)J

    move-result-wide v0

    return-wide v0

    :cond_1c
    iget-object p1, p0, Lj$/time/p;->b:Lj$/time/x;

    iget p1, p1, Lj$/time/x;->b:I

    int-to-long v0, p1

    return-wide v0

    :cond_22
    iget-object p1, p0, Lj$/time/p;->a:Lj$/time/h;

    iget-object v0, p0, Lj$/time/p;->b:Lj$/time/x;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1, v0}, Lj$/com/android/tools/r8/a;->s(Lj$/time/chrono/e;Lj$/time/x;)J

    move-result-wide v0

    return-wide v0

    :cond_2e
    invoke-interface {p1, p0}, Lj$/time/temporal/q;->l(Lj$/time/temporal/n;)J

    move-result-wide v0

    return-wide v0
.end method
