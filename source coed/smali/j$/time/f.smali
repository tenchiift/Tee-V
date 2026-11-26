###### Class j$.time.f (j$.time.f)
.class public final Lj$/time/f;
.super Ljava/lang/Object;

# interfaces
.implements Lj$/time/temporal/m;
.implements Lj$/time/temporal/o;
.implements Lj$/time/chrono/b;
.implements Ljava/io/Serializable;


# static fields
.field public static final d:Lj$/time/f;

.field public static final e:Lj$/time/f;

.field private static final serialVersionUID:J = 0x28d617b1d8f33f1eL


# instance fields
.field public final a:I

.field public final b:S

.field public final c:S


# direct methods
.method static constructor <clinit>()V
    .registers 4

    const v0, -0x3b9ac9ff

    const/4 v1, 0x1

    invoke-static {v0, v1, v1}, Lj$/time/f;->K(III)Lj$/time/f;

    move-result-object v0

    sput-object v0, Lj$/time/f;->d:Lj$/time/f;

    const/16 v0, 0xc

    const/16 v2, 0x1f

    const v3, 0x3b9ac9ff

    invoke-static {v3, v0, v2}, Lj$/time/f;->K(III)Lj$/time/f;

    move-result-object v0

    sput-object v0, Lj$/time/f;->e:Lj$/time/f;

    const/16 v0, 0x7b2

    invoke-static {v0, v1, v1}, Lj$/time/f;->K(III)Lj$/time/f;

    return-void
.end method

.method public constructor <init>(III)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lj$/time/f;->a:I

    int-to-short p1, p2

    iput-short p1, p0, Lj$/time/f;->b:S

    int-to-short p1, p3

    iput-short p1, p0, Lj$/time/f;->c:S

    return-void
.end method

.method public static D(III)Lj$/time/f;
    .registers 8

    const/16 v0, 0x1c

    if-le p2, v0, :cond_71

    const/4 v1, 0x2

    const/16 v2, 0x1d

    if-eq p1, v1, :cond_1d

    const/4 v0, 0x4

    if-eq p1, v0, :cond_1a

    const/4 v0, 0x6

    if-eq p1, v0, :cond_1a

    const/16 v0, 0x9

    if-eq p1, v0, :cond_1a

    const/16 v0, 0xb

    if-eq p1, v0, :cond_1a

    const/16 v0, 0x1f

    goto :goto_2b

    :cond_1a
    const/16 v0, 0x1e

    goto :goto_2b

    :cond_1d
    sget-object v1, Lj$/time/chrono/t;->c:Lj$/time/chrono/t;

    int-to-long v3, p0

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v3, v4}, Lj$/time/chrono/t;->j(J)Z

    move-result v1

    if-eqz v1, :cond_2b

    const/16 v0, 0x1d

    :cond_2b
    :goto_2b
    if-le p2, v0, :cond_71

    if-ne p2, v2, :cond_48

    new-instance p1, Lj$/time/a;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Invalid date \'February 29\' as \'"

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, "\' is not a leap year"

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_48
    new-instance p0, Lj$/time/a;

    invoke-static {p1}, Lj$/time/l;->F(I)Lj$/time/l;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Invalid date \'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "\'"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_71
    new-instance v0, Lj$/time/f;

    invoke-direct {v0, p0, p1, p2}, Lj$/time/f;-><init>(III)V

    return-object v0
.end method

.method public static E(Lj$/time/temporal/n;)Lj$/time/f;
    .registers 5

    const-string v0, "temporal"

    invoke-static {p0, v0}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    sget-object v0, Lj$/time/temporal/r;->f:Lj$/time/format/b;

    invoke-interface {p0, v0}, Lj$/time/temporal/n;->l(Lj$/time/format/b;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lj$/time/f;

    if-eqz v0, :cond_10

    return-object v0

    :cond_10
    new-instance v0, Lj$/time/a;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Unable to obtain LocalDate from TemporalAccessor: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, " of type "

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static K(III)Lj$/time/f;
    .registers 6

    sget-object v0, Lj$/time/temporal/a;->YEAR:Lj$/time/temporal/a;

    int-to-long v1, p0

    invoke-virtual {v0, v1, v2}, Lj$/time/temporal/a;->s(J)V

    sget-object v0, Lj$/time/temporal/a;->MONTH_OF_YEAR:Lj$/time/temporal/a;

    int-to-long v1, p1

    invoke-virtual {v0, v1, v2}, Lj$/time/temporal/a;->s(J)V

    sget-object v0, Lj$/time/temporal/a;->DAY_OF_MONTH:Lj$/time/temporal/a;

    int-to-long v1, p2

    invoke-virtual {v0, v1, v2}, Lj$/time/temporal/a;->s(J)V

    invoke-static {p0, p1, p2}, Lj$/time/f;->D(III)Lj$/time/f;

    move-result-object p0

    return-object p0
.end method

.method public static L(J)Lj$/time/f;
    .registers 24

    move-wide/from16 v0, p0

    sget-object v2, Lj$/time/temporal/a;->EPOCH_DAY:Lj$/time/temporal/a;

    invoke-virtual {v2, v0, v1}, Lj$/time/temporal/a;->s(J)V

    const-wide/32 v2, 0xafa6c

    add-long/2addr v2, v0

    const-wide/16 v4, 0x1

    const-wide/32 v6, 0x23ab1

    const-wide/16 v8, 0x190

    const-wide/16 v10, 0x0

    cmp-long v12, v2, v10

    if-gez v12, :cond_25

    const-wide/32 v12, 0xafa6d

    add-long/2addr v0, v12

    div-long/2addr v0, v6

    sub-long/2addr v0, v4

    mul-long v12, v0, v8

    neg-long v0, v0

    mul-long v0, v0, v6

    add-long/2addr v2, v0

    goto :goto_26

    :cond_25
    move-wide v12, v10

    :goto_26
    mul-long v0, v2, v8

    const-wide/16 v14, 0x24f

    add-long/2addr v0, v14

    div-long/2addr v0, v6

    const-wide/16 v6, 0x16d

    mul-long v14, v0, v6

    const-wide/16 v16, 0x4

    div-long v18, v0, v16

    add-long v18, v18, v14

    const-wide/16 v14, 0x64

    div-long v20, v0, v14

    sub-long v18, v18, v20

    div-long v20, v0, v8

    add-long v20, v20, v18

    sub-long v18, v2, v20

    cmp-long v20, v18, v10

    if-gez v20, :cond_54

    sub-long/2addr v0, v4

    mul-long v6, v6, v0

    div-long v4, v0, v16

    add-long/2addr v4, v6

    div-long v6, v0, v14

    sub-long/2addr v4, v6

    div-long v6, v0, v8

    add-long/2addr v6, v4

    sub-long v18, v2, v6

    :cond_54
    move-wide/from16 v2, v18

    add-long/2addr v0, v12

    long-to-int v3, v2

    mul-int/lit8 v2, v3, 0x5

    add-int/lit8 v2, v2, 0x2

    div-int/lit16 v2, v2, 0x99

    add-int/lit8 v4, v2, 0x2

    rem-int/lit8 v4, v4, 0xc

    add-int/lit8 v4, v4, 0x1

    mul-int/lit16 v5, v2, 0x132

    add-int/lit8 v5, v5, 0x5

    div-int/lit8 v5, v5, 0xa

    sub-int/2addr v3, v5

    add-int/lit8 v3, v3, 0x1

    div-int/lit8 v2, v2, 0xa

    int-to-long v5, v2

    add-long/2addr v0, v5

    sget-object v2, Lj$/time/temporal/a;->YEAR:Lj$/time/temporal/a;

    iget-object v5, v2, Lj$/time/temporal/a;->b:Lj$/time/temporal/u;

    invoke-virtual {v5, v0, v1, v2}, Lj$/time/temporal/u;->a(JLj$/time/temporal/q;)I

    move-result v0

    new-instance v1, Lj$/time/f;

    invoke-direct {v1, v0, v4, v3}, Lj$/time/f;-><init>(III)V

    return-object v1
.end method

.method public static Q(III)Lj$/time/f;
    .registers 6

    const/4 v0, 0x2

    if-eq p1, v0, :cond_19

    const/4 v0, 0x4

    if-eq p1, v0, :cond_12

    const/4 v0, 0x6

    if-eq p1, v0, :cond_12

    const/16 v0, 0x9

    if-eq p1, v0, :cond_12

    const/16 v0, 0xb

    if-eq p1, v0, :cond_12

    goto :goto_2e

    :cond_12
    const/16 v0, 0x1e

    invoke-static {p2, v0}, Ljava/lang/Math;->min(II)I

    move-result p2

    goto :goto_2e

    :cond_19
    sget-object v0, Lj$/time/chrono/t;->c:Lj$/time/chrono/t;

    int-to-long v1, p0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1, v2}, Lj$/time/chrono/t;->j(J)Z

    move-result v0

    if-eqz v0, :cond_28

    const/16 v0, 0x1d

    goto :goto_2a

    :cond_28
    const/16 v0, 0x1c

    :goto_2a
    invoke-static {p2, v0}, Ljava/lang/Math;->min(II)I

    move-result p2

    :goto_2e
    new-instance v0, Lj$/time/f;

    invoke-direct {v0, p0, p1, p2}, Lj$/time/f;-><init>(III)V

    return-object v0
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

    const/4 v1, 0x3

    invoke-direct {v0, v1, p0}, Lj$/time/s;-><init>(BLjava/lang/Object;)V

    return-object v0
.end method


# virtual methods
.method public final A(Lj$/time/chrono/b;)I
    .registers 3

    instance-of v0, p1, Lj$/time/f;

    if-eqz v0, :cond_b

    check-cast p1, Lj$/time/f;

    invoke-virtual {p0, p1}, Lj$/time/f;->C(Lj$/time/f;)I

    move-result p1

    return p1

    :cond_b
    invoke-static {p0, p1}, Lj$/com/android/tools/r8/a;->f(Lj$/time/chrono/b;Lj$/time/chrono/b;)I

    move-result p1

    return p1
.end method

.method public final C(Lj$/time/f;)I
    .registers 4

    iget v0, p0, Lj$/time/f;->a:I

    iget v1, p1, Lj$/time/f;->a:I

    sub-int/2addr v0, v1

    if-nez v0, :cond_13

    iget-short v0, p0, Lj$/time/f;->b:S

    iget-short v1, p1, Lj$/time/f;->b:S

    sub-int/2addr v0, v1

    if-nez v0, :cond_13

    iget-short v0, p0, Lj$/time/f;->c:S

    iget-short p1, p1, Lj$/time/f;->c:S

    sub-int/2addr v0, p1

    :cond_13
    return v0
.end method

.method public final F(Lj$/time/temporal/q;)I
    .registers 4

    sget-object v0, Lj$/time/e;->a:[I

    move-object v1, p1

    check-cast v1, Lj$/time/temporal/a;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    packed-switch v0, :pswitch_data_70

    new-instance v0, Lj$/time/temporal/t;

    const-string v1, "Unsupported field: "

    invoke-static {v1, p1}, Lj$/time/b;->a(Ljava/lang/String;Lj$/time/temporal/q;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_1b
    iget p1, p0, Lj$/time/f;->a:I

    if-lt p1, v1, :cond_20

    return v1

    :cond_20
    const/4 p1, 0x0

    return p1

    :pswitch_22
    iget p1, p0, Lj$/time/f;->a:I

    return p1

    :pswitch_25
    new-instance p1, Lj$/time/temporal/t;

    const-string v0, "Invalid field \'ProlepticMonth\' for get() method, use getLong() instead"

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_2d
    iget-short p1, p0, Lj$/time/f;->b:S

    return p1

    :pswitch_30
    invoke-virtual {p0}, Lj$/time/f;->H()I

    move-result p1

    sub-int/2addr p1, v1

    div-int/lit8 p1, p1, 0x7

    add-int/2addr p1, v1

    return p1

    :pswitch_39
    new-instance p1, Lj$/time/temporal/t;

    const-string v0, "Invalid field \'EpochDay\' for get() method, use getLong() instead"

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_41
    invoke-virtual {p0}, Lj$/time/f;->H()I

    move-result p1

    sub-int/2addr p1, v1

    rem-int/lit8 p1, p1, 0x7

    add-int/2addr p1, v1

    return p1

    :pswitch_4a
    iget-short p1, p0, Lj$/time/f;->c:S

    sub-int/2addr p1, v1

    rem-int/lit8 p1, p1, 0x7

    add-int/2addr p1, v1

    return p1

    :pswitch_51
    invoke-virtual {p0}, Lj$/time/f;->G()Lj$/time/c;

    move-result-object p1

    invoke-virtual {p1}, Lj$/time/c;->getValue()I

    move-result p1

    return p1

    :pswitch_5a
    iget p1, p0, Lj$/time/f;->a:I

    if-lt p1, v1, :cond_5f

    return p1

    :cond_5f
    sub-int/2addr v1, p1

    return v1

    :pswitch_61
    iget-short p1, p0, Lj$/time/f;->c:S

    sub-int/2addr p1, v1

    div-int/lit8 p1, p1, 0x7

    add-int/2addr p1, v1

    return p1

    :pswitch_68
    invoke-virtual {p0}, Lj$/time/f;->H()I

    move-result p1

    return p1

    :pswitch_6d
    iget-short p1, p0, Lj$/time/f;->c:S

    return p1

    :pswitch_data_70
    .packed-switch 0x1
        :pswitch_6d
        :pswitch_68
        :pswitch_61
        :pswitch_5a
        :pswitch_51
        :pswitch_4a
        :pswitch_41
        :pswitch_39
        :pswitch_30
        :pswitch_2d
        :pswitch_25
        :pswitch_22
        :pswitch_1b
    .end packed-switch
.end method

.method public final G()Lj$/time/c;
    .registers 5

    invoke-virtual {p0}, Lj$/time/f;->x()J

    move-result-wide v0

    const-wide/16 v2, 0x3

    add-long/2addr v0, v2

    const/4 v2, 0x7

    int-to-long v2, v2

    invoke-static {v0, v1, v2, v3}, Lj$/com/android/tools/r8/a;->z(JJ)J

    move-result-wide v0

    long-to-int v1, v0

    add-int/lit8 v1, v1, 0x1

    invoke-static {v1}, Lj$/time/c;->C(I)Lj$/time/c;

    move-result-object v0

    return-object v0
.end method

.method public final H()I
    .registers 3

    iget-short v0, p0, Lj$/time/f;->b:S

    invoke-static {v0}, Lj$/time/l;->F(I)Lj$/time/l;

    move-result-object v0

    invoke-virtual {p0}, Lj$/time/f;->I()Z

    move-result v1

    invoke-virtual {v0, v1}, Lj$/time/l;->C(Z)I

    move-result v0

    iget-short v1, p0, Lj$/time/f;->c:S

    add-int/2addr v0, v1

    add-int/lit8 v0, v0, -0x1

    return v0
.end method

.method public final I()Z
    .registers 4

    sget-object v0, Lj$/time/chrono/t;->c:Lj$/time/chrono/t;

    iget v1, p0, Lj$/time/f;->a:I

    int-to-long v1, v1

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1, v2}, Lj$/time/chrono/t;->j(J)Z

    move-result v0

    return v0
.end method

.method public final J()I
    .registers 3

    iget-short v0, p0, Lj$/time/f;->b:S

    const/4 v1, 0x2

    if-eq v0, v1, :cond_19

    const/4 v1, 0x4

    if-eq v0, v1, :cond_16

    const/4 v1, 0x6

    if-eq v0, v1, :cond_16

    const/16 v1, 0x9

    if-eq v0, v1, :cond_16

    const/16 v1, 0xb

    if-eq v0, v1, :cond_16

    const/16 v0, 0x1f

    return v0

    :cond_16
    const/16 v0, 0x1e

    return v0

    :cond_19
    invoke-virtual {p0}, Lj$/time/f;->I()Z

    move-result v0

    if-eqz v0, :cond_22

    const/16 v0, 0x1d

    return v0

    :cond_22
    const/16 v0, 0x1c

    return v0
.end method

.method public final M(JLj$/time/temporal/s;)Lj$/time/f;
    .registers 6

    instance-of v0, p3, Lj$/time/temporal/b;

    if-eqz v0, :cond_6f

    move-object v0, p3

    check-cast v0, Lj$/time/temporal/b;

    sget-object v1, Lj$/time/e;->b:[I

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    aget v0, v1, v0

    packed-switch v0, :pswitch_data_76

    new-instance p1, Lj$/time/temporal/t;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Unsupported unit: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_26
    sget-object p3, Lj$/time/temporal/a;->ERA:Lj$/time/temporal/a;

    invoke-virtual {p0, p3}, Lj$/time/f;->w(Lj$/time/temporal/q;)J

    move-result-wide v0

    invoke-static {v0, v1, p1, p2}, Lj$/com/android/tools/r8/a;->w(JJ)J

    move-result-wide p1

    invoke-virtual {p0, p1, p2, p3}, Lj$/time/f;->R(JLj$/time/temporal/q;)Lj$/time/f;

    move-result-object p1

    return-object p1

    :pswitch_35
    const/16 p3, 0x3e8

    invoke-static {p1, p2, p3}, Lj$/com/android/tools/r8/a;->v(JI)J

    move-result-wide p1

    invoke-virtual {p0, p1, p2}, Lj$/time/f;->P(J)Lj$/time/f;

    move-result-object p1

    return-object p1

    :pswitch_40
    const/16 p3, 0x64

    invoke-static {p1, p2, p3}, Lj$/com/android/tools/r8/a;->v(JI)J

    move-result-wide p1

    invoke-virtual {p0, p1, p2}, Lj$/time/f;->P(J)Lj$/time/f;

    move-result-object p1

    return-object p1

    :pswitch_4b
    const/16 p3, 0xa

    invoke-static {p1, p2, p3}, Lj$/com/android/tools/r8/a;->v(JI)J

    move-result-wide p1

    invoke-virtual {p0, p1, p2}, Lj$/time/f;->P(J)Lj$/time/f;

    move-result-object p1

    return-object p1

    :pswitch_56
    invoke-virtual {p0, p1, p2}, Lj$/time/f;->P(J)Lj$/time/f;

    move-result-object p1

    return-object p1

    :pswitch_5b
    invoke-virtual {p0, p1, p2}, Lj$/time/f;->O(J)Lj$/time/f;

    move-result-object p1

    return-object p1

    :pswitch_60
    const/4 p3, 0x7

    invoke-static {p1, p2, p3}, Lj$/com/android/tools/r8/a;->v(JI)J

    move-result-wide p1

    invoke-virtual {p0, p1, p2}, Lj$/time/f;->N(J)Lj$/time/f;

    move-result-object p1

    return-object p1

    :pswitch_6a
    invoke-virtual {p0, p1, p2}, Lj$/time/f;->N(J)Lj$/time/f;

    move-result-object p1

    return-object p1

    :cond_6f
    invoke-interface {p3, p0, p1, p2}, Lj$/time/temporal/s;->i(Lj$/time/temporal/m;J)Lj$/time/temporal/m;

    move-result-object p1

    check-cast p1, Lj$/time/f;

    return-object p1

    :pswitch_data_76
    .packed-switch 0x1
        :pswitch_6a
        :pswitch_60
        :pswitch_5b
        :pswitch_56
        :pswitch_4b
        :pswitch_40
        :pswitch_35
        :pswitch_26
    .end packed-switch
.end method

.method public final N(J)Lj$/time/f;
    .registers 10

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-nez v2, :cond_7

    return-object p0

    :cond_7
    iget-short v2, p0, Lj$/time/f;->c:S

    int-to-long v2, v2

    add-long/2addr v2, p1

    cmp-long v4, v2, v0

    if-lez v4, :cond_60

    const-wide/16 v0, 0x1c

    cmp-long v4, v2, v0

    if-gtz v4, :cond_20

    new-instance p1, Lj$/time/f;

    iget p2, p0, Lj$/time/f;->a:I

    iget-short v0, p0, Lj$/time/f;->b:S

    long-to-int v1, v2

    invoke-direct {p1, p2, v0, v1}, Lj$/time/f;-><init>(III)V

    return-object p1

    :cond_20
    const-wide/16 v0, 0x3b

    cmp-long v4, v2, v0

    if-gtz v4, :cond_60

    invoke-virtual {p0}, Lj$/time/f;->J()I

    move-result p1

    int-to-long p1, p1

    cmp-long v0, v2, p1

    if-gtz v0, :cond_3a

    new-instance p1, Lj$/time/f;

    iget p2, p0, Lj$/time/f;->a:I

    iget-short v0, p0, Lj$/time/f;->b:S

    long-to-int v1, v2

    invoke-direct {p1, p2, v0, v1}, Lj$/time/f;-><init>(III)V

    return-object p1

    :cond_3a
    iget-short v0, p0, Lj$/time/f;->b:S

    const/16 v1, 0xc

    const/4 v4, 0x1

    if-ge v0, v1, :cond_4c

    new-instance v1, Lj$/time/f;

    iget v5, p0, Lj$/time/f;->a:I

    add-int/2addr v0, v4

    sub-long/2addr v2, p1

    long-to-int p1, v2

    invoke-direct {v1, v5, v0, p1}, Lj$/time/f;-><init>(III)V

    return-object v1

    :cond_4c
    sget-object v0, Lj$/time/temporal/a;->YEAR:Lj$/time/temporal/a;

    iget v1, p0, Lj$/time/f;->a:I

    add-int/2addr v1, v4

    int-to-long v5, v1

    invoke-virtual {v0, v5, v6}, Lj$/time/temporal/a;->s(J)V

    new-instance v0, Lj$/time/f;

    iget v1, p0, Lj$/time/f;->a:I

    add-int/2addr v1, v4

    sub-long/2addr v2, p1

    long-to-int p1, v2

    invoke-direct {v0, v1, v4, p1}, Lj$/time/f;-><init>(III)V

    return-object v0

    :cond_60
    invoke-virtual {p0}, Lj$/time/f;->x()J

    move-result-wide v0

    invoke-static {v0, v1, p1, p2}, Lj$/com/android/tools/r8/a;->w(JJ)J

    move-result-wide p1

    invoke-static {p1, p2}, Lj$/time/f;->L(J)Lj$/time/f;

    move-result-object p1

    return-object p1
.end method

.method public final O(J)Lj$/time/f;
    .registers 9

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-nez v2, :cond_7

    return-object p0

    :cond_7
    iget v0, p0, Lj$/time/f;->a:I

    int-to-long v0, v0

    const-wide/16 v2, 0xc

    mul-long v0, v0, v2

    iget-short v2, p0, Lj$/time/f;->b:S

    add-int/lit8 v2, v2, -0x1

    int-to-long v2, v2

    add-long/2addr v0, v2

    add-long/2addr v0, p1

    sget-object p1, Lj$/time/temporal/a;->YEAR:Lj$/time/temporal/a;

    const/16 p2, 0xc

    int-to-long v2, p2

    invoke-static {v0, v1, v2, v3}, Lj$/com/android/tools/r8/a;->A(JJ)J

    move-result-wide v4

    iget-object p2, p1, Lj$/time/temporal/a;->b:Lj$/time/temporal/u;

    invoke-virtual {p2, v4, v5, p1}, Lj$/time/temporal/u;->a(JLj$/time/temporal/q;)I

    move-result p1

    invoke-static {v0, v1, v2, v3}, Lj$/com/android/tools/r8/a;->z(JJ)J

    move-result-wide v0

    long-to-int p2, v0

    add-int/lit8 p2, p2, 0x1

    iget-short v0, p0, Lj$/time/f;->c:S

    invoke-static {p1, p2, v0}, Lj$/time/f;->Q(III)Lj$/time/f;

    move-result-object p1

    return-object p1
.end method

.method public final P(J)Lj$/time/f;
    .registers 6

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-nez v2, :cond_7

    return-object p0

    :cond_7
    sget-object v0, Lj$/time/temporal/a;->YEAR:Lj$/time/temporal/a;

    iget v1, p0, Lj$/time/f;->a:I

    int-to-long v1, v1

    add-long/2addr v1, p1

    iget-object p1, v0, Lj$/time/temporal/a;->b:Lj$/time/temporal/u;

    invoke-virtual {p1, v1, v2, v0}, Lj$/time/temporal/u;->a(JLj$/time/temporal/q;)I

    move-result p1

    iget-short p2, p0, Lj$/time/f;->b:S

    iget-short v0, p0, Lj$/time/f;->c:S

    invoke-static {p1, p2, v0}, Lj$/time/f;->Q(III)Lj$/time/f;

    move-result-object p1

    return-object p1
.end method

.method public final R(JLj$/time/temporal/q;)Lj$/time/f;
    .registers 10

    instance-of v0, p3, Lj$/time/temporal/a;

    if-eqz v0, :cond_d4

    move-object v0, p3

    check-cast v0, Lj$/time/temporal/a;

    invoke-virtual {v0, p1, p2}, Lj$/time/temporal/a;->s(J)V

    sget-object v1, Lj$/time/e;->a:[I

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    aget v0, v1, v0

    const/4 v1, 0x7

    const-wide/16 v2, 0x1

    const/4 v4, 0x1

    packed-switch v0, :pswitch_data_dc

    new-instance p1, Lj$/time/temporal/t;

    const-string p2, "Unsupported field: "

    invoke-static {p2, p3}, Lj$/time/b;->a(Ljava/lang/String;Lj$/time/temporal/q;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_25
    sget-object p3, Lj$/time/temporal/a;->ERA:Lj$/time/temporal/a;

    invoke-virtual {p0, p3}, Lj$/time/f;->w(Lj$/time/temporal/q;)J

    move-result-wide v0

    cmp-long p3, v0, p1

    if-nez p3, :cond_31

    goto/16 :goto_ca

    :cond_31
    iget p1, p0, Lj$/time/f;->a:I

    sub-int/2addr v4, p1

    invoke-virtual {p0, v4}, Lj$/time/f;->U(I)Lj$/time/f;

    move-result-object p1

    return-object p1

    :pswitch_39
    long-to-int p2, p1

    invoke-virtual {p0, p2}, Lj$/time/f;->U(I)Lj$/time/f;

    move-result-object p1

    return-object p1

    :pswitch_3f
    iget p3, p0, Lj$/time/f;->a:I

    int-to-long v0, p3

    const-wide/16 v4, 0xc

    mul-long v0, v0, v4

    iget-short p3, p0, Lj$/time/f;->b:S

    int-to-long v4, p3

    add-long/2addr v0, v4

    sub-long/2addr v0, v2

    sub-long/2addr p1, v0

    invoke-virtual {p0, p1, p2}, Lj$/time/f;->O(J)Lj$/time/f;

    move-result-object p1

    return-object p1

    :pswitch_51
    long-to-int p2, p1

    iget-short p1, p0, Lj$/time/f;->b:S

    if-ne p1, p2, :cond_57

    goto :goto_ca

    :cond_57
    sget-object p1, Lj$/time/temporal/a;->MONTH_OF_YEAR:Lj$/time/temporal/a;

    int-to-long v0, p2

    invoke-virtual {p1, v0, v1}, Lj$/time/temporal/a;->s(J)V

    iget p1, p0, Lj$/time/f;->a:I

    iget-short p3, p0, Lj$/time/f;->c:S

    invoke-static {p1, p2, p3}, Lj$/time/f;->Q(III)Lj$/time/f;

    move-result-object p1

    return-object p1

    :pswitch_66
    sget-object p3, Lj$/time/temporal/a;->ALIGNED_WEEK_OF_YEAR:Lj$/time/temporal/a;

    invoke-virtual {p0, p3}, Lj$/time/f;->w(Lj$/time/temporal/q;)J

    move-result-wide v2

    sub-long/2addr p1, v2

    invoke-static {p1, p2, v1}, Lj$/com/android/tools/r8/a;->v(JI)J

    move-result-wide p1

    invoke-virtual {p0, p1, p2}, Lj$/time/f;->N(J)Lj$/time/f;

    move-result-object p1

    return-object p1

    :pswitch_76
    invoke-static {p1, p2}, Lj$/time/f;->L(J)Lj$/time/f;

    move-result-object p1

    return-object p1

    :pswitch_7b
    sget-object p3, Lj$/time/temporal/a;->ALIGNED_DAY_OF_WEEK_IN_YEAR:Lj$/time/temporal/a;

    invoke-virtual {p0, p3}, Lj$/time/f;->w(Lj$/time/temporal/q;)J

    move-result-wide v0

    sub-long/2addr p1, v0

    invoke-virtual {p0, p1, p2}, Lj$/time/f;->N(J)Lj$/time/f;

    move-result-object p1

    return-object p1

    :pswitch_87
    sget-object p3, Lj$/time/temporal/a;->ALIGNED_DAY_OF_WEEK_IN_MONTH:Lj$/time/temporal/a;

    invoke-virtual {p0, p3}, Lj$/time/f;->w(Lj$/time/temporal/q;)J

    move-result-wide v0

    sub-long/2addr p1, v0

    invoke-virtual {p0, p1, p2}, Lj$/time/f;->N(J)Lj$/time/f;

    move-result-object p1

    return-object p1

    :pswitch_93
    invoke-virtual {p0}, Lj$/time/f;->G()Lj$/time/c;

    move-result-object p3

    invoke-virtual {p3}, Lj$/time/c;->getValue()I

    move-result p3

    int-to-long v0, p3

    sub-long/2addr p1, v0

    invoke-virtual {p0, p1, p2}, Lj$/time/f;->N(J)Lj$/time/f;

    move-result-object p1

    return-object p1

    :pswitch_a2
    iget p3, p0, Lj$/time/f;->a:I

    if-lt p3, v4, :cond_a7

    goto :goto_a9

    :cond_a7
    sub-long p1, v2, p1

    :goto_a9
    long-to-int p2, p1

    invoke-virtual {p0, p2}, Lj$/time/f;->U(I)Lj$/time/f;

    move-result-object p1

    return-object p1

    :pswitch_af
    sget-object p3, Lj$/time/temporal/a;->ALIGNED_WEEK_OF_MONTH:Lj$/time/temporal/a;

    invoke-virtual {p0, p3}, Lj$/time/f;->w(Lj$/time/temporal/q;)J

    move-result-wide v2

    sub-long/2addr p1, v2

    invoke-static {p1, p2, v1}, Lj$/com/android/tools/r8/a;->v(JI)J

    move-result-wide p1

    invoke-virtual {p0, p1, p2}, Lj$/time/f;->N(J)Lj$/time/f;

    move-result-object p1

    return-object p1

    :pswitch_bf
    long-to-int p2, p1

    invoke-virtual {p0, p2}, Lj$/time/f;->T(I)Lj$/time/f;

    move-result-object p1

    return-object p1

    :pswitch_c5
    long-to-int p2, p1

    iget-short p1, p0, Lj$/time/f;->c:S

    if-ne p1, p2, :cond_cb

    :goto_ca
    return-object p0

    :cond_cb
    iget p1, p0, Lj$/time/f;->a:I

    iget-short p3, p0, Lj$/time/f;->b:S

    invoke-static {p1, p3, p2}, Lj$/time/f;->K(III)Lj$/time/f;

    move-result-object p1

    return-object p1

    :cond_d4
    invoke-interface {p3, p0, p1, p2}, Lj$/time/temporal/q;->o(Lj$/time/temporal/m;J)Lj$/time/temporal/m;

    move-result-object p1

    check-cast p1, Lj$/time/f;

    return-object p1

    nop

    :pswitch_data_dc
    .packed-switch 0x1
        :pswitch_c5
        :pswitch_bf
        :pswitch_af
        :pswitch_a2
        :pswitch_93
        :pswitch_87
        :pswitch_7b
        :pswitch_76
        :pswitch_66
        :pswitch_51
        :pswitch_3f
        :pswitch_39
        :pswitch_25
    .end packed-switch
.end method

.method public final S(Lj$/time/temporal/o;)Lj$/time/f;
    .registers 3

    instance-of v0, p1, Lj$/time/f;

    if-eqz v0, :cond_7

    check-cast p1, Lj$/time/f;

    return-object p1

    :cond_7
    invoke-interface {p1, p0}, Lj$/time/temporal/o;->o(Lj$/time/temporal/m;)Lj$/time/temporal/m;

    move-result-object p1

    check-cast p1, Lj$/time/f;

    return-object p1
.end method

.method public final T(I)Lj$/time/f;
    .registers 8

    invoke-virtual {p0}, Lj$/time/f;->H()I

    move-result v0

    if-ne v0, p1, :cond_7

    return-object p0

    :cond_7
    iget v0, p0, Lj$/time/f;->a:I

    sget-object v1, Lj$/time/temporal/a;->YEAR:Lj$/time/temporal/a;

    int-to-long v2, v0

    invoke-virtual {v1, v2, v3}, Lj$/time/temporal/a;->s(J)V

    sget-object v1, Lj$/time/temporal/a;->DAY_OF_YEAR:Lj$/time/temporal/a;

    int-to-long v4, p1

    invoke-virtual {v1, v4, v5}, Lj$/time/temporal/a;->s(J)V

    sget-object v1, Lj$/time/chrono/t;->c:Lj$/time/chrono/t;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v2, v3}, Lj$/time/chrono/t;->j(J)Z

    move-result v1

    const/16 v2, 0x16e

    if-ne p1, v2, :cond_3e

    if-eqz v1, :cond_25

    goto :goto_3e

    :cond_25
    new-instance p1, Lj$/time/a;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Invalid date \'DayOfYear 366\' as \'"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "\' is not a leap year"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_3e
    :goto_3e
    add-int/lit8 v2, p1, -0x1

    div-int/lit8 v2, v2, 0x1f

    add-int/lit8 v2, v2, 0x1

    invoke-static {v2}, Lj$/time/l;->F(I)Lj$/time/l;

    move-result-object v2

    invoke-virtual {v2, v1}, Lj$/time/l;->C(Z)I

    move-result v3

    invoke-virtual {v2, v1}, Lj$/time/l;->D(Z)I

    move-result v4

    add-int/2addr v4, v3

    add-int/lit8 v4, v4, -0x1

    if-le p1, v4, :cond_65

    const-wide/16 v3, 0x1

    long-to-int v4, v3

    sget-object v3, Lj$/time/l;->a:[Lj$/time/l;

    invoke-virtual {v2}, Ljava/lang/Enum;->ordinal()I

    move-result v2

    add-int/lit8 v4, v4, 0xc

    add-int/2addr v4, v2

    rem-int/lit8 v4, v4, 0xc

    aget-object v2, v3, v4

    :cond_65
    invoke-virtual {v2, v1}, Lj$/time/l;->C(Z)I

    move-result v1

    sub-int/2addr p1, v1

    add-int/lit8 p1, p1, 0x1

    new-instance v1, Lj$/time/f;

    invoke-virtual {v2}, Lj$/time/l;->getValue()I

    move-result v2

    invoke-direct {v1, v0, v2, p1}, Lj$/time/f;-><init>(III)V

    return-object v1
.end method

.method public final U(I)Lj$/time/f;
    .registers 5

    iget v0, p0, Lj$/time/f;->a:I

    if-ne v0, p1, :cond_5

    return-object p0

    :cond_5
    sget-object v0, Lj$/time/temporal/a;->YEAR:Lj$/time/temporal/a;

    int-to-long v1, p1

    invoke-virtual {v0, v1, v2}, Lj$/time/temporal/a;->s(J)V

    iget-short v0, p0, Lj$/time/f;->b:S

    iget-short v1, p0, Lj$/time/f;->c:S

    invoke-static {p1, v0, v1}, Lj$/time/f;->Q(III)Lj$/time/f;

    move-result-object p1

    return-object p1
.end method

.method public final a()Lj$/time/chrono/m;
    .registers 2

    sget-object v0, Lj$/time/chrono/t;->c:Lj$/time/chrono/t;

    return-object v0
.end method

.method public final bridge synthetic c(JLj$/time/temporal/q;)Lj$/time/chrono/b;
    .registers 4

    invoke-virtual {p0, p1, p2, p3}, Lj$/time/f;->R(JLj$/time/temporal/q;)Lj$/time/f;

    move-result-object p1

    return-object p1
.end method

.method public final bridge synthetic c(JLj$/time/temporal/q;)Lj$/time/temporal/m;
    .registers 4

    invoke-virtual {p0, p1, p2, p3}, Lj$/time/f;->R(JLj$/time/temporal/q;)Lj$/time/f;

    move-result-object p1

    return-object p1
.end method

.method public final bridge synthetic compareTo(Ljava/lang/Object;)I
    .registers 2

    check-cast p1, Lj$/time/chrono/b;

    invoke-virtual {p0, p1}, Lj$/time/f;->A(Lj$/time/chrono/b;)I

    move-result p1

    return p1
.end method

.method public final bridge synthetic d(JLj$/time/temporal/s;)Lj$/time/chrono/b;
    .registers 4

    invoke-virtual {p0, p1, p2, p3}, Lj$/time/f;->M(JLj$/time/temporal/s;)Lj$/time/f;

    move-result-object p1

    return-object p1
.end method

.method public final bridge synthetic d(JLj$/time/temporal/s;)Lj$/time/temporal/m;
    .registers 4

    invoke-virtual {p0, p1, p2, p3}, Lj$/time/f;->M(JLj$/time/temporal/s;)Lj$/time/f;

    move-result-object p1

    return-object p1
.end method

.method public final e(Lj$/time/temporal/q;)Z
    .registers 2

    invoke-static {p0, p1}, Lj$/com/android/tools/r8/a;->m(Lj$/time/chrono/b;Lj$/time/temporal/q;)Z

    move-result p1

    return p1
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lj$/time/f;

    const/4 v2, 0x0

    if-eqz v1, :cond_12

    check-cast p1, Lj$/time/f;

    invoke-virtual {p0, p1}, Lj$/time/f;->C(Lj$/time/f;)I

    move-result p1

    if-nez p1, :cond_12

    return v0

    :cond_12
    return v2
.end method

.method public final hashCode()I
    .registers 5

    iget v0, p0, Lj$/time/f;->a:I

    iget-short v1, p0, Lj$/time/f;->b:S

    iget-short v2, p0, Lj$/time/f;->c:S

    and-int/lit16 v3, v0, -0x800

    shl-int/lit8 v0, v0, 0xb

    shl-int/lit8 v1, v1, 0x6

    add-int/2addr v0, v1

    add-int/2addr v0, v2

    xor-int/2addr v0, v3

    return v0
.end method

.method public final i(Lj$/time/temporal/q;)I
    .registers 3

    instance-of v0, p1, Lj$/time/temporal/a;

    if-eqz v0, :cond_9

    invoke-virtual {p0, p1}, Lj$/time/f;->F(Lj$/time/temporal/q;)I

    move-result p1

    return p1

    :cond_9
    invoke-static {p0, p1}, Lj$/time/temporal/r;->a(Lj$/time/temporal/n;Lj$/time/temporal/q;)I

    move-result p1

    return p1
.end method

.method public final bridge synthetic j(Lj$/time/f;)Lj$/time/temporal/m;
    .registers 2

    invoke-virtual {p0, p1}, Lj$/time/f;->S(Lj$/time/temporal/o;)Lj$/time/f;

    move-result-object p1

    return-object p1
.end method

.method public final k(Lj$/time/temporal/q;)Lj$/time/temporal/u;
    .registers 6

    instance-of v0, p1, Lj$/time/temporal/a;

    if-eqz v0, :cond_7b

    move-object v0, p1

    check-cast v0, Lj$/time/temporal/a;

    invoke-virtual {v0}, Lj$/time/temporal/a;->isDateBased()Z

    move-result v1

    if-eqz v1, :cond_6f

    sget-object p1, Lj$/time/e;->a:[I

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    aget p1, p1, v1

    const/4 v1, 0x1

    const-wide/16 v2, 0x1

    if-eq p1, v1, :cond_65

    const/4 v1, 0x2

    if-eq p1, v1, :cond_54

    const/4 v1, 0x3

    if-eq p1, v1, :cond_3a

    const/4 v1, 0x4

    if-eq p1, v1, :cond_26

    iget-object p1, v0, Lj$/time/temporal/a;->b:Lj$/time/temporal/u;

    return-object p1

    :cond_26
    iget p1, p0, Lj$/time/f;->a:I

    if-gtz p1, :cond_32

    const-wide/32 v0, 0x3b9aca00

    invoke-static {v2, v3, v0, v1}, Lj$/time/temporal/u;->e(JJ)Lj$/time/temporal/u;

    move-result-object p1

    return-object p1

    :cond_32
    const-wide/32 v0, 0x3b9ac9ff

    invoke-static {v2, v3, v0, v1}, Lj$/time/temporal/u;->e(JJ)Lj$/time/temporal/u;

    move-result-object p1

    return-object p1

    :cond_3a
    iget-short p1, p0, Lj$/time/f;->b:S

    invoke-static {p1}, Lj$/time/l;->F(I)Lj$/time/l;

    move-result-object p1

    sget-object v0, Lj$/time/l;->FEBRUARY:Lj$/time/l;

    if-ne p1, v0, :cond_4d

    invoke-virtual {p0}, Lj$/time/f;->I()Z

    move-result p1

    if-nez p1, :cond_4d

    const-wide/16 v0, 0x4

    goto :goto_4f

    :cond_4d
    const-wide/16 v0, 0x5

    :goto_4f
    invoke-static {v2, v3, v0, v1}, Lj$/time/temporal/u;->e(JJ)Lj$/time/temporal/u;

    move-result-object p1

    return-object p1

    :cond_54
    invoke-virtual {p0}, Lj$/time/f;->I()Z

    move-result p1

    if-eqz p1, :cond_5d

    const/16 p1, 0x16e

    goto :goto_5f

    :cond_5d
    const/16 p1, 0x16d

    :goto_5f
    int-to-long v0, p1

    invoke-static {v2, v3, v0, v1}, Lj$/time/temporal/u;->e(JJ)Lj$/time/temporal/u;

    move-result-object p1

    return-object p1

    :cond_65
    invoke-virtual {p0}, Lj$/time/f;->J()I

    move-result p1

    int-to-long v0, p1

    invoke-static {v2, v3, v0, v1}, Lj$/time/temporal/u;->e(JJ)Lj$/time/temporal/u;

    move-result-object p1

    return-object p1

    :cond_6f
    new-instance v0, Lj$/time/temporal/t;

    const-string v1, "Unsupported field: "

    invoke-static {v1, p1}, Lj$/time/b;->a(Ljava/lang/String;Lj$/time/temporal/q;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_7b
    invoke-interface {p1, p0}, Lj$/time/temporal/q;->j(Lj$/time/temporal/n;)Lj$/time/temporal/u;

    move-result-object p1

    return-object p1
.end method

.method public final l(Lj$/time/format/b;)Ljava/lang/Object;
    .registers 3

    sget-object v0, Lj$/time/temporal/r;->f:Lj$/time/format/b;

    if-ne p1, v0, :cond_5

    return-object p0

    :cond_5
    invoke-static {p0, p1}, Lj$/com/android/tools/r8/a;->o(Lj$/time/chrono/b;Lj$/time/format/b;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final o(Lj$/time/temporal/m;)Lj$/time/temporal/m;
    .registers 2

    invoke-static {p0, p1}, Lj$/com/android/tools/r8/a;->a(Lj$/time/chrono/b;Lj$/time/temporal/m;)Lj$/time/temporal/m;

    move-result-object p1

    return-object p1
.end method

.method public final s(JLj$/time/temporal/b;)Lj$/time/temporal/m;
    .registers 7

    const-wide/high16 v0, -0x8000000000000000L

    cmp-long v2, p1, v0

    if-nez v2, :cond_16

    const-wide p1, 0x7fffffffffffffffL

    invoke-virtual {p0, p1, p2, p3}, Lj$/time/f;->M(JLj$/time/temporal/s;)Lj$/time/f;

    move-result-object p1

    const-wide/16 v0, 0x1

    invoke-virtual {p1, v0, v1, p3}, Lj$/time/f;->M(JLj$/time/temporal/s;)Lj$/time/f;

    move-result-object p1

    return-object p1

    :cond_16
    neg-long p1, p1

    invoke-virtual {p0, p1, p2, p3}, Lj$/time/f;->M(JLj$/time/temporal/s;)Lj$/time/f;

    move-result-object p1

    return-object p1
.end method

.method public final toString()Ljava/lang/String;
    .registers 8

    iget v0, p0, Lj$/time/f;->a:I

    iget-short v1, p0, Lj$/time/f;->b:S

    iget-short v2, p0, Lj$/time/f;->c:S

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v3

    new-instance v4, Ljava/lang/StringBuilder;

    const/16 v5, 0xa

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(I)V

    const/16 v6, 0x3e8

    if-ge v3, v6, :cond_2b

    if-gez v0, :cond_21

    add-int/lit16 v0, v0, -0x2710

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/4 v0, 0x1

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->deleteCharAt(I)Ljava/lang/StringBuilder;

    goto :goto_37

    :cond_21
    add-int/lit16 v0, v0, 0x2710

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/4 v0, 0x0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->deleteCharAt(I)Ljava/lang/StringBuilder;

    goto :goto_37

    :cond_2b
    const/16 v3, 0x270f

    if-le v0, v3, :cond_34

    const/16 v3, 0x2b

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_34
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    :goto_37
    const-string v0, "-"

    const-string v3, "-0"

    if-ge v1, v5, :cond_3f

    move-object v6, v3

    goto :goto_40

    :cond_3f
    move-object v6, v0

    :goto_40
    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    if-ge v2, v5, :cond_49

    move-object v0, v3

    :cond_49
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final w(Lj$/time/temporal/q;)J
    .registers 6

    instance-of v0, p1, Lj$/time/temporal/a;

    if-eqz v0, :cond_26

    sget-object v0, Lj$/time/temporal/a;->EPOCH_DAY:Lj$/time/temporal/a;

    if-ne p1, v0, :cond_d

    invoke-virtual {p0}, Lj$/time/f;->x()J

    move-result-wide v0

    return-wide v0

    :cond_d
    sget-object v0, Lj$/time/temporal/a;->PROLEPTIC_MONTH:Lj$/time/temporal/a;

    if-ne p1, v0, :cond_20

    iget p1, p0, Lj$/time/f;->a:I

    int-to-long v0, p1

    const-wide/16 v2, 0xc

    mul-long v0, v0, v2

    iget-short p1, p0, Lj$/time/f;->b:S

    int-to-long v2, p1

    add-long/2addr v0, v2

    const-wide/16 v2, 0x1

    sub-long/2addr v0, v2

    return-wide v0

    :cond_20
    invoke-virtual {p0, p1}, Lj$/time/f;->F(Lj$/time/temporal/q;)I

    move-result p1

    int-to-long v0, p1

    return-wide v0

    :cond_26
    invoke-interface {p1, p0}, Lj$/time/temporal/q;->l(Lj$/time/temporal/n;)J

    move-result-wide v0

    return-wide v0
.end method

.method public final x()J
    .registers 13

    iget v0, p0, Lj$/time/f;->a:I

    int-to-long v0, v0

    iget-short v2, p0, Lj$/time/f;->b:S

    int-to-long v2, v2

    const-wide/16 v4, 0x16d

    mul-long v4, v4, v0

    const-wide/16 v6, 0x0

    cmp-long v8, v0, v6

    if-ltz v8, :cond_26

    const-wide/16 v6, 0x3

    add-long/2addr v6, v0

    const-wide/16 v8, 0x4

    div-long/2addr v6, v8

    const-wide/16 v8, 0x63

    add-long/2addr v8, v0

    const-wide/16 v10, 0x64

    div-long/2addr v8, v10

    sub-long/2addr v6, v8

    const-wide/16 v8, 0x18f

    add-long/2addr v0, v8

    const-wide/16 v8, 0x190

    div-long/2addr v0, v8

    add-long/2addr v0, v6

    add-long/2addr v0, v4

    goto :goto_35

    :cond_26
    const-wide/16 v6, -0x4

    div-long v6, v0, v6

    const-wide/16 v8, -0x64

    div-long v8, v0, v8

    sub-long/2addr v6, v8

    const-wide/16 v8, -0x190

    div-long/2addr v0, v8

    add-long/2addr v0, v6

    sub-long v0, v4, v0

    :goto_35
    const-wide/16 v4, 0x16f

    mul-long v4, v4, v2

    const-wide/16 v6, 0x16a

    sub-long/2addr v4, v6

    const-wide/16 v6, 0xc

    div-long/2addr v4, v6

    add-long/2addr v4, v0

    iget-short v0, p0, Lj$/time/f;->c:S

    add-int/lit8 v0, v0, -0x1

    int-to-long v0, v0

    add-long/2addr v4, v0

    const-wide/16 v0, 0x2

    cmp-long v6, v2, v0

    if-lez v6, :cond_59

    const-wide/16 v2, 0x1

    sub-long v2, v4, v2

    invoke-virtual {p0}, Lj$/time/f;->I()Z

    move-result v6

    if-nez v6, :cond_58

    sub-long/2addr v4, v0

    goto :goto_59

    :cond_58
    move-wide v4, v2

    :cond_59
    :goto_59
    const-wide/32 v0, 0xafaa8

    sub-long/2addr v4, v0

    return-wide v4
.end method

.method public final y(Lj$/time/j;)Lj$/time/chrono/e;
    .registers 2

    invoke-static {p0, p1}, Lj$/time/h;->F(Lj$/time/f;Lj$/time/j;)Lj$/time/h;

    move-result-object p1

    return-object p1
.end method
