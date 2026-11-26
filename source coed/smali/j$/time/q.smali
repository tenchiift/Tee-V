###### Class j$.time.q (j$.time.q)
.class public final Lj$/time/q;
.super Ljava/lang/Object;

# interfaces
.implements Lj$/time/temporal/m;
.implements Lj$/time/temporal/o;
.implements Ljava/lang/Comparable;
.implements Ljava/io/Serializable;


# static fields
.field public static final synthetic c:I = 0x0

.field private static final serialVersionUID:J = 0x64d0affdfec1386cL


# instance fields
.field public final a:Lj$/time/j;

.field public final b:Lj$/time/x;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    sget-object v0, Lj$/time/j;->e:Lj$/time/j;

    sget-object v1, Lj$/time/x;->h:Lj$/time/x;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Lj$/time/q;

    invoke-direct {v2, v0, v1}, Lj$/time/q;-><init>(Lj$/time/j;Lj$/time/x;)V

    sget-object v0, Lj$/time/j;->f:Lj$/time/j;

    sget-object v1, Lj$/time/x;->g:Lj$/time/x;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Lj$/time/q;

    invoke-direct {v2, v0, v1}, Lj$/time/q;-><init>(Lj$/time/j;Lj$/time/x;)V

    return-void
.end method

.method public constructor <init>(Lj$/time/j;Lj$/time/x;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "time"

    invoke-static {p1, v0}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lj$/time/j;

    iput-object p1, p0, Lj$/time/q;->a:Lj$/time/j;

    const-string p1, "offset"

    invoke-static {p2, p1}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lj$/time/x;

    iput-object p1, p0, Lj$/time/q;->b:Lj$/time/x;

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

    const/16 v1, 0x9

    invoke-direct {v0, v1, p0}, Lj$/time/s;-><init>(BLjava/lang/Object;)V

    return-object v0
.end method


# virtual methods
.method public final C(JLj$/time/temporal/s;)Lj$/time/q;
    .registers 5

    instance-of v0, p3, Lj$/time/temporal/b;

    if-eqz v0, :cond_11

    iget-object v0, p0, Lj$/time/q;->a:Lj$/time/j;

    invoke-virtual {v0, p1, p2, p3}, Lj$/time/j;->H(JLj$/time/temporal/s;)Lj$/time/j;

    move-result-object p1

    iget-object p2, p0, Lj$/time/q;->b:Lj$/time/x;

    invoke-virtual {p0, p1, p2}, Lj$/time/q;->D(Lj$/time/j;Lj$/time/x;)Lj$/time/q;

    move-result-object p1

    return-object p1

    :cond_11
    invoke-interface {p3, p0, p1, p2}, Lj$/time/temporal/s;->i(Lj$/time/temporal/m;J)Lj$/time/temporal/m;

    move-result-object p1

    check-cast p1, Lj$/time/q;

    return-object p1
.end method

.method public final D(Lj$/time/j;Lj$/time/x;)Lj$/time/q;
    .registers 4

    iget-object v0, p0, Lj$/time/q;->a:Lj$/time/j;

    if-ne v0, p1, :cond_d

    iget-object v0, p0, Lj$/time/q;->b:Lj$/time/x;

    invoke-virtual {v0, p2}, Lj$/time/x;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    return-object p0

    :cond_d
    new-instance v0, Lj$/time/q;

    invoke-direct {v0, p1, p2}, Lj$/time/q;-><init>(Lj$/time/j;Lj$/time/x;)V

    return-object v0
.end method

.method public final c(JLj$/time/temporal/q;)Lj$/time/temporal/m;
    .registers 6

    instance-of v0, p3, Lj$/time/temporal/a;

    if-eqz v0, :cond_28

    sget-object v0, Lj$/time/temporal/a;->OFFSET_SECONDS:Lj$/time/temporal/a;

    if-ne p3, v0, :cond_1b

    check-cast p3, Lj$/time/temporal/a;

    iget-object v0, p0, Lj$/time/q;->a:Lj$/time/j;

    iget-object v1, p3, Lj$/time/temporal/a;->b:Lj$/time/temporal/u;

    invoke-virtual {v1, p1, p2, p3}, Lj$/time/temporal/u;->a(JLj$/time/temporal/q;)I

    move-result p1

    invoke-static {p1}, Lj$/time/x;->J(I)Lj$/time/x;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lj$/time/q;->D(Lj$/time/j;Lj$/time/x;)Lj$/time/q;

    move-result-object p1

    return-object p1

    :cond_1b
    iget-object v0, p0, Lj$/time/q;->a:Lj$/time/j;

    invoke-virtual {v0, p1, p2, p3}, Lj$/time/j;->P(JLj$/time/temporal/q;)Lj$/time/j;

    move-result-object p1

    iget-object p2, p0, Lj$/time/q;->b:Lj$/time/x;

    invoke-virtual {p0, p1, p2}, Lj$/time/q;->D(Lj$/time/j;Lj$/time/x;)Lj$/time/q;

    move-result-object p1

    return-object p1

    :cond_28
    invoke-interface {p3, p0, p1, p2}, Lj$/time/temporal/q;->o(Lj$/time/temporal/m;J)Lj$/time/temporal/m;

    move-result-object p1

    check-cast p1, Lj$/time/q;

    return-object p1
.end method

.method public final compareTo(Ljava/lang/Object;)I
    .registers 10

    check-cast p1, Lj$/time/q;

    iget-object v0, p0, Lj$/time/q;->b:Lj$/time/x;

    iget-object v1, p1, Lj$/time/q;->b:Lj$/time/x;

    invoke-virtual {v0, v1}, Lj$/time/x;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_15

    iget-object v0, p0, Lj$/time/q;->a:Lj$/time/j;

    iget-object p1, p1, Lj$/time/q;->a:Lj$/time/j;

    invoke-virtual {v0, p1}, Lj$/time/j;->C(Lj$/time/j;)I

    move-result p1

    return p1

    :cond_15
    iget-object v0, p0, Lj$/time/q;->a:Lj$/time/j;

    invoke-virtual {v0}, Lj$/time/j;->N()J

    move-result-wide v0

    iget-object v2, p0, Lj$/time/q;->b:Lj$/time/x;

    iget v2, v2, Lj$/time/x;->b:I

    int-to-long v2, v2

    const-wide/32 v4, 0x3b9aca00

    mul-long v2, v2, v4

    sub-long/2addr v0, v2

    iget-object v2, p1, Lj$/time/q;->a:Lj$/time/j;

    invoke-virtual {v2}, Lj$/time/j;->N()J

    move-result-wide v2

    iget-object v6, p1, Lj$/time/q;->b:Lj$/time/x;

    iget v6, v6, Lj$/time/x;->b:I

    int-to-long v6, v6

    mul-long v6, v6, v4

    sub-long/2addr v2, v6

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Long;->compare(JJ)I

    move-result v0

    if-nez v0, :cond_43

    iget-object v0, p0, Lj$/time/q;->a:Lj$/time/j;

    iget-object p1, p1, Lj$/time/q;->a:Lj$/time/j;

    invoke-virtual {v0, p1}, Lj$/time/j;->C(Lj$/time/j;)I

    move-result p1

    return p1

    :cond_43
    return v0
.end method

.method public final bridge synthetic d(JLj$/time/temporal/s;)Lj$/time/temporal/m;
    .registers 4

    invoke-virtual {p0, p1, p2, p3}, Lj$/time/q;->C(JLj$/time/temporal/s;)Lj$/time/q;

    move-result-object p1

    return-object p1
.end method

.method public final e(Lj$/time/temporal/q;)Z
    .registers 3

    instance-of v0, p1, Lj$/time/temporal/a;

    if-eqz v0, :cond_12

    move-object v0, p1

    check-cast v0, Lj$/time/temporal/a;

    invoke-virtual {v0}, Lj$/time/temporal/a;->w()Z

    move-result v0

    if-nez v0, :cond_1a

    sget-object v0, Lj$/time/temporal/a;->OFFSET_SECONDS:Lj$/time/temporal/a;

    if-ne p1, v0, :cond_1c

    goto :goto_1a

    :cond_12
    if-eqz p1, :cond_1c

    invoke-interface {p1, p0}, Lj$/time/temporal/q;->i(Lj$/time/temporal/n;)Z

    move-result p1

    if-eqz p1, :cond_1c

    :cond_1a
    :goto_1a
    const/4 p1, 0x1

    return p1

    :cond_1c
    const/4 p1, 0x0

    return p1
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lj$/time/q;

    const/4 v2, 0x0

    if-eqz v1, :cond_20

    check-cast p1, Lj$/time/q;

    iget-object v1, p0, Lj$/time/q;->a:Lj$/time/j;

    iget-object v3, p1, Lj$/time/q;->a:Lj$/time/j;

    invoke-virtual {v1, v3}, Lj$/time/j;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_20

    iget-object v1, p0, Lj$/time/q;->b:Lj$/time/x;

    iget-object p1, p1, Lj$/time/q;->b:Lj$/time/x;

    invoke-virtual {v1, p1}, Lj$/time/x;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_20

    return v0

    :cond_20
    return v2
.end method

.method public final hashCode()I
    .registers 3

    iget-object v0, p0, Lj$/time/q;->a:Lj$/time/j;

    invoke-virtual {v0}, Lj$/time/j;->hashCode()I

    move-result v0

    iget-object v1, p0, Lj$/time/q;->b:Lj$/time/x;

    iget v1, v1, Lj$/time/x;->b:I

    xor-int/2addr v0, v1

    return v0
.end method

.method public final i(Lj$/time/temporal/q;)I
    .registers 2

    invoke-static {p0, p1}, Lj$/time/temporal/r;->a(Lj$/time/temporal/n;Lj$/time/temporal/q;)I

    move-result p1

    return p1
.end method

.method public final j(Lj$/time/f;)Lj$/time/temporal/m;
    .registers 2

    invoke-static {p1, p0}, Lj$/com/android/tools/r8/a;->a(Lj$/time/chrono/b;Lj$/time/temporal/m;)Lj$/time/temporal/m;

    move-result-object p1

    check-cast p1, Lj$/time/q;

    return-object p1
.end method

.method public final k(Lj$/time/temporal/q;)Lj$/time/temporal/u;
    .registers 3

    instance-of v0, p1, Lj$/time/temporal/a;

    if-eqz v0, :cond_17

    sget-object v0, Lj$/time/temporal/a;->OFFSET_SECONDS:Lj$/time/temporal/a;

    if-ne p1, v0, :cond_d

    check-cast p1, Lj$/time/temporal/a;

    iget-object p1, p1, Lj$/time/temporal/a;->b:Lj$/time/temporal/u;

    return-object p1

    :cond_d
    iget-object v0, p0, Lj$/time/q;->a:Lj$/time/j;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v0, p1}, Lj$/time/temporal/r;->d(Lj$/time/temporal/n;Lj$/time/temporal/q;)Lj$/time/temporal/u;

    move-result-object p1

    return-object p1

    :cond_17
    invoke-interface {p1, p0}, Lj$/time/temporal/q;->j(Lj$/time/temporal/n;)Lj$/time/temporal/u;

    move-result-object p1

    return-object p1
.end method

.method public final l(Lj$/time/format/b;)Ljava/lang/Object;
    .registers 6

    sget-object v0, Lj$/time/temporal/r;->d:Lj$/time/format/b;

    if-eq p1, v0, :cond_34

    sget-object v0, Lj$/time/temporal/r;->e:Lj$/time/format/b;

    if-ne p1, v0, :cond_9

    goto :goto_34

    :cond_9
    sget-object v0, Lj$/time/temporal/r;->a:Lj$/time/format/b;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne p1, v0, :cond_11

    const/4 v0, 0x1

    goto :goto_12

    :cond_11
    const/4 v0, 0x0

    :goto_12
    sget-object v3, Lj$/time/temporal/r;->b:Lj$/time/format/b;

    if-ne p1, v3, :cond_17

    const/4 v1, 0x1

    :cond_17
    or-int/2addr v0, v1

    if-nez v0, :cond_32

    sget-object v0, Lj$/time/temporal/r;->f:Lj$/time/format/b;

    if-ne p1, v0, :cond_1f

    goto :goto_32

    :cond_1f
    sget-object v0, Lj$/time/temporal/r;->g:Lj$/time/format/b;

    if-ne p1, v0, :cond_26

    iget-object p1, p0, Lj$/time/q;->a:Lj$/time/j;

    return-object p1

    :cond_26
    sget-object v0, Lj$/time/temporal/r;->c:Lj$/time/format/b;

    if-ne p1, v0, :cond_2d

    sget-object p1, Lj$/time/temporal/b;->NANOS:Lj$/time/temporal/b;

    return-object p1

    :cond_2d
    invoke-virtual {p1, p0}, Lj$/time/format/b;->a(Lj$/time/temporal/n;)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :cond_32
    :goto_32
    const/4 p1, 0x0

    return-object p1

    :cond_34
    :goto_34
    iget-object p1, p0, Lj$/time/q;->b:Lj$/time/x;

    return-object p1
.end method

.method public final o(Lj$/time/temporal/m;)Lj$/time/temporal/m;
    .registers 5

    sget-object v0, Lj$/time/temporal/a;->NANO_OF_DAY:Lj$/time/temporal/a;

    iget-object v1, p0, Lj$/time/q;->a:Lj$/time/j;

    invoke-virtual {v1}, Lj$/time/j;->N()J

    move-result-wide v1

    invoke-interface {p1, v1, v2, v0}, Lj$/time/temporal/m;->c(JLj$/time/temporal/q;)Lj$/time/temporal/m;

    move-result-object p1

    sget-object v0, Lj$/time/temporal/a;->OFFSET_SECONDS:Lj$/time/temporal/a;

    iget-object v1, p0, Lj$/time/q;->b:Lj$/time/x;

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

    invoke-virtual {p0, p1, p2, p3}, Lj$/time/q;->C(JLj$/time/temporal/s;)Lj$/time/q;

    move-result-object p1

    const-wide/16 v0, 0x1

    invoke-virtual {p1, v0, v1, p3}, Lj$/time/q;->C(JLj$/time/temporal/s;)Lj$/time/q;

    move-result-object p1

    return-object p1

    :cond_16
    neg-long p1, p1

    invoke-virtual {p0, p1, p2, p3}, Lj$/time/q;->C(JLj$/time/temporal/s;)Lj$/time/q;

    move-result-object p1

    return-object p1
.end method

.method public final toString()Ljava/lang/String;
    .registers 4

    iget-object v0, p0, Lj$/time/q;->a:Lj$/time/j;

    invoke-virtual {v0}, Lj$/time/j;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lj$/time/q;->b:Lj$/time/x;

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

    if-eqz v0, :cond_15

    sget-object v0, Lj$/time/temporal/a;->OFFSET_SECONDS:Lj$/time/temporal/a;

    if-ne p1, v0, :cond_e

    iget-object p1, p0, Lj$/time/q;->b:Lj$/time/x;

    iget p1, p1, Lj$/time/x;->b:I

    int-to-long v0, p1

    return-wide v0

    :cond_e
    iget-object v0, p0, Lj$/time/q;->a:Lj$/time/j;

    invoke-virtual {v0, p1}, Lj$/time/j;->w(Lj$/time/temporal/q;)J

    move-result-wide v0

    return-wide v0

    :cond_15
    invoke-interface {p1, p0}, Lj$/time/temporal/q;->l(Lj$/time/temporal/n;)J

    move-result-wide v0

    return-wide v0
.end method
