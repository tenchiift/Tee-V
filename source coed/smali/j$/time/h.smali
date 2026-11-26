###### Class j$.time.h (j$.time.h)
.class public final Lj$/time/h;
.super Ljava/lang/Object;

# interfaces
.implements Lj$/time/temporal/m;
.implements Lj$/time/temporal/o;
.implements Lj$/time/chrono/e;
.implements Ljava/io/Serializable;


# static fields
.field public static final c:Lj$/time/h;

.field public static final d:Lj$/time/h;

.field private static final serialVersionUID:J = 0x56266aa6a95fff2eL


# instance fields
.field public final a:Lj$/time/f;

.field public final b:Lj$/time/j;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    sget-object v0, Lj$/time/f;->d:Lj$/time/f;

    sget-object v1, Lj$/time/j;->e:Lj$/time/j;

    invoke-static {v0, v1}, Lj$/time/h;->F(Lj$/time/f;Lj$/time/j;)Lj$/time/h;

    move-result-object v0

    sput-object v0, Lj$/time/h;->c:Lj$/time/h;

    sget-object v0, Lj$/time/f;->e:Lj$/time/f;

    sget-object v1, Lj$/time/j;->f:Lj$/time/j;

    invoke-static {v0, v1}, Lj$/time/h;->F(Lj$/time/f;Lj$/time/j;)Lj$/time/h;

    move-result-object v0

    sput-object v0, Lj$/time/h;->d:Lj$/time/h;

    return-void
.end method

.method public constructor <init>(Lj$/time/f;Lj$/time/j;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lj$/time/h;->a:Lj$/time/f;

    iput-object p2, p0, Lj$/time/h;->b:Lj$/time/j;

    return-void
.end method

.method public static D(Lj$/time/temporal/n;)Lj$/time/h;
    .registers 6

    instance-of v0, p0, Lj$/time/h;

    if-eqz v0, :cond_7

    check-cast p0, Lj$/time/h;

    return-object p0

    :cond_7
    instance-of v0, p0, Lj$/time/a0;

    if-eqz v0, :cond_10

    check-cast p0, Lj$/time/a0;

    iget-object p0, p0, Lj$/time/a0;->a:Lj$/time/h;

    return-object p0

    :cond_10
    instance-of v0, p0, Lj$/time/p;

    if-eqz v0, :cond_19

    check-cast p0, Lj$/time/p;

    iget-object p0, p0, Lj$/time/p;->a:Lj$/time/h;

    return-object p0

    :cond_19
    :try_start_19
    invoke-static {p0}, Lj$/time/f;->E(Lj$/time/temporal/n;)Lj$/time/f;

    move-result-object v0

    invoke-static {p0}, Lj$/time/j;->E(Lj$/time/temporal/n;)Lj$/time/j;

    move-result-object v1

    new-instance v2, Lj$/time/h;

    invoke-direct {v2, v0, v1}, Lj$/time/h;-><init>(Lj$/time/f;Lj$/time/j;)V
    :try_end_26
    .catch Lj$/time/a; {:try_start_19 .. :try_end_26} :catch_27

    return-object v2

    :catch_27
    move-exception v0

    new-instance v1, Lj$/time/a;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Unable to obtain LocalDateTime from TemporalAccessor: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, " of type "

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method public static F(Lj$/time/f;Lj$/time/j;)Lj$/time/h;
    .registers 3

    const-string v0, "date"

    invoke-static {p0, v0}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    const-string v0, "time"

    invoke-static {p1, v0}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    new-instance v0, Lj$/time/h;

    invoke-direct {v0, p0, p1}, Lj$/time/h;-><init>(Lj$/time/f;Lj$/time/j;)V

    return-object v0
.end method

.method public static G(JILj$/time/x;)Lj$/time/h;
    .registers 9

    const-string v0, "offset"

    invoke-static {p3, v0}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    sget-object v0, Lj$/time/temporal/a;->NANO_OF_SECOND:Lj$/time/temporal/a;

    int-to-long v1, p2

    invoke-virtual {v0, v1, v2}, Lj$/time/temporal/a;->s(J)V

    iget p2, p3, Lj$/time/x;->b:I

    int-to-long p2, p2

    add-long/2addr p0, p2

    const p2, 0x15180

    int-to-long p2, p2

    invoke-static {p0, p1, p2, p3}, Lj$/com/android/tools/r8/a;->A(JJ)J

    move-result-wide v3

    invoke-static {p0, p1, p2, p3}, Lj$/com/android/tools/r8/a;->z(JJ)J

    move-result-wide p0

    long-to-int p1, p0

    invoke-static {v3, v4}, Lj$/time/f;->L(J)Lj$/time/f;

    move-result-object p0

    int-to-long p1, p1

    const-wide/32 v3, 0x3b9aca00

    mul-long p1, p1, v3

    add-long/2addr p1, v1

    invoke-static {p1, p2}, Lj$/time/j;->G(J)Lj$/time/j;

    move-result-object p1

    new-instance p2, Lj$/time/h;

    invoke-direct {p2, p0, p1}, Lj$/time/h;-><init>(Lj$/time/f;Lj$/time/j;)V

    return-object p2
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

    const/4 v1, 0x5

    invoke-direct {v0, v1, p0}, Lj$/time/s;-><init>(BLjava/lang/Object;)V

    return-object v0
.end method


# virtual methods
.method public final C(Lj$/time/h;)I
    .registers 4

    iget-object v0, p0, Lj$/time/h;->a:Lj$/time/f;

    iget-object v1, p1, Lj$/time/h;->a:Lj$/time/f;

    invoke-virtual {v0, v1}, Lj$/time/f;->C(Lj$/time/f;)I

    move-result v0

    if-nez v0, :cond_13

    iget-object v0, p0, Lj$/time/h;->b:Lj$/time/j;

    iget-object p1, p1, Lj$/time/h;->b:Lj$/time/j;

    invoke-virtual {v0, p1}, Lj$/time/j;->C(Lj$/time/j;)I

    move-result p1

    return p1

    :cond_13
    return v0
.end method

.method public final E(Lj$/time/chrono/e;)Z
    .registers 7

    instance-of v0, p1, Lj$/time/h;

    if-eqz v0, :cond_d

    check-cast p1, Lj$/time/h;

    invoke-virtual {p0, p1}, Lj$/time/h;->C(Lj$/time/h;)I

    move-result p1

    if-gez p1, :cond_34

    goto :goto_36

    :cond_d
    iget-object v0, p0, Lj$/time/h;->a:Lj$/time/f;

    invoke-virtual {v0}, Lj$/time/f;->x()J

    move-result-wide v0

    invoke-interface {p1}, Lj$/time/chrono/e;->f()Lj$/time/chrono/b;

    move-result-object v2

    invoke-interface {v2}, Lj$/time/chrono/b;->x()J

    move-result-wide v2

    cmp-long v4, v0, v2

    if-ltz v4, :cond_36

    if-nez v4, :cond_34

    iget-object v0, p0, Lj$/time/h;->b:Lj$/time/j;

    invoke-virtual {v0}, Lj$/time/j;->N()J

    move-result-wide v0

    invoke-interface {p1}, Lj$/time/chrono/e;->b()Lj$/time/j;

    move-result-object p1

    invoke-virtual {p1}, Lj$/time/j;->N()J

    move-result-wide v2

    cmp-long p1, v0, v2

    if-gez p1, :cond_34

    goto :goto_36

    :cond_34
    const/4 p1, 0x0

    return p1

    :cond_36
    :goto_36
    const/4 p1, 0x1

    return p1
.end method

.method public final H(JLj$/time/temporal/s;)Lj$/time/h;
    .registers 21

    move-object/from16 v0, p0

    move-wide/from16 v2, p1

    move-object/from16 v1, p3

    instance-of v4, v1, Lj$/time/temporal/b;

    if-eqz v4, :cond_c3

    move-object v4, v1

    check-cast v4, Lj$/time/temporal/b;

    sget-object v5, Lj$/time/g;->a:[I

    invoke-virtual {v4}, Ljava/lang/Enum;->ordinal()I

    move-result v4

    aget v4, v5, v4

    packed-switch v4, :pswitch_data_ca

    iget-object v4, v0, Lj$/time/h;->a:Lj$/time/f;

    invoke-virtual {v4, v2, v3, v1}, Lj$/time/f;->M(JLj$/time/temporal/s;)Lj$/time/f;

    move-result-object v1

    iget-object v2, v0, Lj$/time/h;->b:Lj$/time/j;

    invoke-virtual {v0, v1, v2}, Lj$/time/h;->L(Lj$/time/f;Lj$/time/j;)Lj$/time/h;

    move-result-object v1

    return-object v1

    :pswitch_25
    const-wide/16 v4, 0x100

    div-long v6, v2, v4

    iget-object v1, v0, Lj$/time/h;->a:Lj$/time/f;

    invoke-virtual {v1, v6, v7}, Lj$/time/f;->N(J)Lj$/time/f;

    move-result-object v1

    iget-object v6, v0, Lj$/time/h;->b:Lj$/time/j;

    invoke-virtual {v0, v1, v6}, Lj$/time/h;->L(Lj$/time/f;Lj$/time/j;)Lj$/time/h;

    move-result-object v7

    rem-long v1, v2, v4

    const-wide/16 v3, 0xc

    mul-long v9, v1, v3

    iget-object v8, v7, Lj$/time/h;->a:Lj$/time/f;

    const-wide/16 v13, 0x0

    const-wide/16 v15, 0x0

    const-wide/16 v11, 0x0

    invoke-virtual/range {v7 .. v16}, Lj$/time/h;->J(Lj$/time/f;JJJJ)Lj$/time/h;

    move-result-object v1

    return-object v1

    :pswitch_48
    iget-object v1, v0, Lj$/time/h;->a:Lj$/time/f;

    const-wide/16 v6, 0x0

    const-wide/16 v8, 0x0

    const-wide/16 v4, 0x0

    invoke-virtual/range {v0 .. v9}, Lj$/time/h;->J(Lj$/time/f;JJJJ)Lj$/time/h;

    move-result-object v1

    return-object v1

    :pswitch_55
    iget-object v1, v0, Lj$/time/h;->a:Lj$/time/f;

    const-wide/16 v6, 0x0

    const-wide/16 v8, 0x0

    const-wide/16 v2, 0x0

    move-wide/from16 v4, p1

    invoke-virtual/range {v0 .. v9}, Lj$/time/h;->J(Lj$/time/f;JJJJ)Lj$/time/h;

    move-result-object v1

    return-object v1

    :pswitch_64
    invoke-virtual/range {p0 .. p2}, Lj$/time/h;->I(J)Lj$/time/h;

    move-result-object v1

    return-object v1

    :pswitch_69
    const-wide/32 v1, 0x5265c00

    div-long v3, p1, v1

    iget-object v5, v0, Lj$/time/h;->a:Lj$/time/f;

    invoke-virtual {v5, v3, v4}, Lj$/time/f;->N(J)Lj$/time/f;

    move-result-object v3

    iget-object v4, v0, Lj$/time/h;->b:Lj$/time/j;

    invoke-virtual {v0, v3, v4}, Lj$/time/h;->L(Lj$/time/f;Lj$/time/j;)Lj$/time/h;

    move-result-object v5

    rem-long v1, p1, v1

    const-wide/32 v3, 0xf4240

    mul-long v13, v1, v3

    iget-object v6, v5, Lj$/time/h;->a:Lj$/time/f;

    const-wide/16 v9, 0x0

    const-wide/16 v11, 0x0

    const-wide/16 v7, 0x0

    invoke-virtual/range {v5 .. v14}, Lj$/time/h;->J(Lj$/time/f;JJJJ)Lj$/time/h;

    move-result-object v1

    return-object v1

    :pswitch_8e
    const-wide v1, 0x141dd76000L

    div-long v3, p1, v1

    iget-object v5, v0, Lj$/time/h;->a:Lj$/time/f;

    invoke-virtual {v5, v3, v4}, Lj$/time/f;->N(J)Lj$/time/f;

    move-result-object v3

    iget-object v4, v0, Lj$/time/h;->b:Lj$/time/j;

    invoke-virtual {v0, v3, v4}, Lj$/time/h;->L(Lj$/time/f;Lj$/time/j;)Lj$/time/h;

    move-result-object v5

    rem-long v1, p1, v1

    const-wide/16 v3, 0x3e8

    mul-long v13, v1, v3

    iget-object v6, v5, Lj$/time/h;->a:Lj$/time/f;

    const-wide/16 v9, 0x0

    const-wide/16 v11, 0x0

    const-wide/16 v7, 0x0

    invoke-virtual/range {v5 .. v14}, Lj$/time/h;->J(Lj$/time/f;JJJJ)Lj$/time/h;

    move-result-object v1

    return-object v1

    :pswitch_b4
    iget-object v1, v0, Lj$/time/h;->a:Lj$/time/f;

    const-wide/16 v4, 0x0

    const-wide/16 v6, 0x0

    const-wide/16 v2, 0x0

    move-wide/from16 v8, p1

    invoke-virtual/range {v0 .. v9}, Lj$/time/h;->J(Lj$/time/f;JJJJ)Lj$/time/h;

    move-result-object v1

    return-object v1

    :cond_c3
    invoke-interface {v1, v0, v2, v3}, Lj$/time/temporal/s;->i(Lj$/time/temporal/m;J)Lj$/time/temporal/m;

    move-result-object v1

    check-cast v1, Lj$/time/h;

    return-object v1

    :pswitch_data_ca
    .packed-switch 0x1
        :pswitch_b4
        :pswitch_8e
        :pswitch_69
        :pswitch_64
        :pswitch_55
        :pswitch_48
        :pswitch_25
    .end packed-switch
.end method

.method public final I(J)Lj$/time/h;
    .registers 13

    iget-object v1, p0, Lj$/time/h;->a:Lj$/time/f;

    const-wide/16 v4, 0x0

    const-wide/16 v8, 0x0

    const-wide/16 v2, 0x0

    move-object v0, p0

    move-wide v6, p1

    invoke-virtual/range {v0 .. v9}, Lj$/time/h;->J(Lj$/time/f;JJJJ)Lj$/time/h;

    move-result-object p1

    return-object p1
.end method

.method public final J(Lj$/time/f;JJJJ)Lj$/time/h;
    .registers 28

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    or-long v2, p2, p4

    or-long v2, v2, p6

    or-long v2, v2, p8

    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-nez v6, :cond_17

    iget-object v2, v0, Lj$/time/h;->b:Lj$/time/j;

    invoke-virtual {v0, v1, v2}, Lj$/time/h;->L(Lj$/time/f;Lj$/time/j;)Lj$/time/h;

    move-result-object v1

    return-object v1

    :cond_17
    const-wide v2, 0x4e94914f0000L

    div-long v4, p8, v2

    const-wide/32 v6, 0x15180

    div-long v8, p6, v6

    add-long/2addr v8, v4

    const-wide/16 v4, 0x5a0

    div-long v10, p4, v4

    add-long/2addr v10, v8

    const-wide/16 v8, 0x18

    div-long v12, p2, v8

    add-long/2addr v12, v10

    const/4 v10, 0x1

    int-to-long v10, v10

    mul-long v12, v12, v10

    rem-long v14, p8, v2

    rem-long v6, p6, v6

    const-wide/32 v16, 0x3b9aca00

    mul-long v6, v6, v16

    add-long/2addr v6, v14

    rem-long v4, p4, v4

    const-wide v14, 0xdf8475800L

    mul-long v4, v4, v14

    add-long/2addr v4, v6

    rem-long v6, p2, v8

    const-wide v8, 0x34630b8a000L

    mul-long v6, v6, v8

    add-long/2addr v6, v4

    iget-object v4, v0, Lj$/time/h;->b:Lj$/time/j;

    invoke-virtual {v4}, Lj$/time/j;->N()J

    move-result-wide v4

    mul-long v6, v6, v10

    add-long/2addr v6, v4

    invoke-static {v6, v7, v2, v3}, Lj$/com/android/tools/r8/a;->A(JJ)J

    move-result-wide v8

    add-long/2addr v8, v12

    invoke-static {v6, v7, v2, v3}, Lj$/com/android/tools/r8/a;->z(JJ)J

    move-result-wide v2

    cmp-long v6, v2, v4

    if-nez v6, :cond_69

    iget-object v2, v0, Lj$/time/h;->b:Lj$/time/j;

    goto :goto_6d

    :cond_69
    invoke-static {v2, v3}, Lj$/time/j;->G(J)Lj$/time/j;

    move-result-object v2

    :goto_6d
    invoke-virtual {v1, v8, v9}, Lj$/time/f;->N(J)Lj$/time/f;

    move-result-object v1

    invoke-virtual {v0, v1, v2}, Lj$/time/h;->L(Lj$/time/f;Lj$/time/j;)Lj$/time/h;

    move-result-object v1

    return-object v1
.end method

.method public final K(JLj$/time/temporal/q;)Lj$/time/h;
    .registers 6

    instance-of v0, p3, Lj$/time/temporal/a;

    if-eqz v0, :cond_27

    move-object v0, p3

    check-cast v0, Lj$/time/temporal/a;

    invoke-virtual {v0}, Lj$/time/temporal/a;->w()Z

    move-result v0

    if-eqz v0, :cond_1a

    iget-object v0, p0, Lj$/time/h;->a:Lj$/time/f;

    iget-object v1, p0, Lj$/time/h;->b:Lj$/time/j;

    invoke-virtual {v1, p1, p2, p3}, Lj$/time/j;->P(JLj$/time/temporal/q;)Lj$/time/j;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lj$/time/h;->L(Lj$/time/f;Lj$/time/j;)Lj$/time/h;

    move-result-object p1

    return-object p1

    :cond_1a
    iget-object v0, p0, Lj$/time/h;->a:Lj$/time/f;

    invoke-virtual {v0, p1, p2, p3}, Lj$/time/f;->R(JLj$/time/temporal/q;)Lj$/time/f;

    move-result-object p1

    iget-object p2, p0, Lj$/time/h;->b:Lj$/time/j;

    invoke-virtual {p0, p1, p2}, Lj$/time/h;->L(Lj$/time/f;Lj$/time/j;)Lj$/time/h;

    move-result-object p1

    return-object p1

    :cond_27
    invoke-interface {p3, p0, p1, p2}, Lj$/time/temporal/q;->o(Lj$/time/temporal/m;J)Lj$/time/temporal/m;

    move-result-object p1

    check-cast p1, Lj$/time/h;

    return-object p1
.end method

.method public final L(Lj$/time/f;Lj$/time/j;)Lj$/time/h;
    .registers 4

    iget-object v0, p0, Lj$/time/h;->a:Lj$/time/f;

    if-ne v0, p1, :cond_9

    iget-object v0, p0, Lj$/time/h;->b:Lj$/time/j;

    if-ne v0, p2, :cond_9

    return-object p0

    :cond_9
    new-instance v0, Lj$/time/h;

    invoke-direct {v0, p1, p2}, Lj$/time/h;-><init>(Lj$/time/f;Lj$/time/j;)V

    return-object v0
.end method

.method public final a()Lj$/time/chrono/m;
    .registers 2

    invoke-virtual {p0}, Lj$/time/h;->f()Lj$/time/chrono/b;

    move-result-object v0

    check-cast v0, Lj$/time/f;

    invoke-virtual {v0}, Lj$/time/f;->a()Lj$/time/chrono/m;

    move-result-object v0

    return-object v0
.end method

.method public final b()Lj$/time/j;
    .registers 2

    iget-object v0, p0, Lj$/time/h;->b:Lj$/time/j;

    return-object v0
.end method

.method public final bridge synthetic c(JLj$/time/temporal/q;)Lj$/time/temporal/m;
    .registers 4

    invoke-virtual {p0, p1, p2, p3}, Lj$/time/h;->K(JLj$/time/temporal/q;)Lj$/time/h;

    move-result-object p1

    return-object p1
.end method

.method public final bridge synthetic compareTo(Ljava/lang/Object;)I
    .registers 2

    check-cast p1, Lj$/time/chrono/e;

    invoke-virtual {p0, p1}, Lj$/time/h;->z(Lj$/time/chrono/e;)I

    move-result p1

    return p1
.end method

.method public final bridge synthetic d(JLj$/time/temporal/s;)Lj$/time/temporal/m;
    .registers 4

    invoke-virtual {p0, p1, p2, p3}, Lj$/time/h;->H(JLj$/time/temporal/s;)Lj$/time/h;

    move-result-object p1

    return-object p1
.end method

.method public final e(Lj$/time/temporal/q;)Z
    .registers 3

    instance-of v0, p1, Lj$/time/temporal/a;

    if-eqz v0, :cond_13

    check-cast p1, Lj$/time/temporal/a;

    invoke-virtual {p1}, Lj$/time/temporal/a;->isDateBased()Z

    move-result v0

    if-nez v0, :cond_1b

    invoke-virtual {p1}, Lj$/time/temporal/a;->w()Z

    move-result p1

    if-eqz p1, :cond_1d

    goto :goto_1b

    :cond_13
    if-eqz p1, :cond_1d

    invoke-interface {p1, p0}, Lj$/time/temporal/q;->i(Lj$/time/temporal/n;)Z

    move-result p1

    if-eqz p1, :cond_1d

    :cond_1b
    :goto_1b
    const/4 p1, 0x1

    return p1

    :cond_1d
    const/4 p1, 0x0

    return p1
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lj$/time/h;

    const/4 v2, 0x0

    if-eqz v1, :cond_20

    check-cast p1, Lj$/time/h;

    iget-object v1, p0, Lj$/time/h;->a:Lj$/time/f;

    iget-object v3, p1, Lj$/time/h;->a:Lj$/time/f;

    invoke-virtual {v1, v3}, Lj$/time/f;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_20

    iget-object v1, p0, Lj$/time/h;->b:Lj$/time/j;

    iget-object p1, p1, Lj$/time/h;->b:Lj$/time/j;

    invoke-virtual {v1, p1}, Lj$/time/j;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_20

    return v0

    :cond_20
    return v2
.end method

.method public final f()Lj$/time/chrono/b;
    .registers 2

    iget-object v0, p0, Lj$/time/h;->a:Lj$/time/f;

    return-object v0
.end method

.method public final hashCode()I
    .registers 3

    iget-object v0, p0, Lj$/time/h;->a:Lj$/time/f;

    invoke-virtual {v0}, Lj$/time/f;->hashCode()I

    move-result v0

    iget-object v1, p0, Lj$/time/h;->b:Lj$/time/j;

    invoke-virtual {v1}, Lj$/time/j;->hashCode()I

    move-result v1

    xor-int/2addr v0, v1

    return v0
.end method

.method public final i(Lj$/time/temporal/q;)I
    .registers 3

    instance-of v0, p1, Lj$/time/temporal/a;

    if-eqz v0, :cond_1b

    move-object v0, p1

    check-cast v0, Lj$/time/temporal/a;

    invoke-virtual {v0}, Lj$/time/temporal/a;->w()Z

    move-result v0

    if-eqz v0, :cond_14

    iget-object v0, p0, Lj$/time/h;->b:Lj$/time/j;

    invoke-virtual {v0, p1}, Lj$/time/j;->i(Lj$/time/temporal/q;)I

    move-result p1

    return p1

    :cond_14
    iget-object v0, p0, Lj$/time/h;->a:Lj$/time/f;

    invoke-virtual {v0, p1}, Lj$/time/f;->i(Lj$/time/temporal/q;)I

    move-result p1

    return p1

    :cond_1b
    invoke-static {p0, p1}, Lj$/time/temporal/r;->a(Lj$/time/temporal/n;Lj$/time/temporal/q;)I

    move-result p1

    return p1
.end method

.method public final j(Lj$/time/f;)Lj$/time/temporal/m;
    .registers 3

    iget-object v0, p0, Lj$/time/h;->b:Lj$/time/j;

    invoke-virtual {p0, p1, v0}, Lj$/time/h;->L(Lj$/time/f;Lj$/time/j;)Lj$/time/h;

    move-result-object p1

    return-object p1
.end method

.method public final k(Lj$/time/temporal/q;)Lj$/time/temporal/u;
    .registers 3

    instance-of v0, p1, Lj$/time/temporal/a;

    if-eqz v0, :cond_1e

    move-object v0, p1

    check-cast v0, Lj$/time/temporal/a;

    invoke-virtual {v0}, Lj$/time/temporal/a;->w()Z

    move-result v0

    if-eqz v0, :cond_17

    iget-object v0, p0, Lj$/time/h;->b:Lj$/time/j;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v0, p1}, Lj$/time/temporal/r;->d(Lj$/time/temporal/n;Lj$/time/temporal/q;)Lj$/time/temporal/u;

    move-result-object p1

    return-object p1

    :cond_17
    iget-object v0, p0, Lj$/time/h;->a:Lj$/time/f;

    invoke-virtual {v0, p1}, Lj$/time/f;->k(Lj$/time/temporal/q;)Lj$/time/temporal/u;

    move-result-object p1

    return-object p1

    :cond_1e
    invoke-interface {p1, p0}, Lj$/time/temporal/q;->j(Lj$/time/temporal/n;)Lj$/time/temporal/u;

    move-result-object p1

    return-object p1
.end method

.method public final l(Lj$/time/format/b;)Ljava/lang/Object;
    .registers 3

    sget-object v0, Lj$/time/temporal/r;->f:Lj$/time/format/b;

    if-ne p1, v0, :cond_7

    iget-object p1, p0, Lj$/time/h;->a:Lj$/time/f;

    return-object p1

    :cond_7
    invoke-static {p0, p1}, Lj$/com/android/tools/r8/a;->p(Lj$/time/chrono/e;Lj$/time/format/b;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final m(Lj$/time/x;)Lj$/time/chrono/j;
    .registers 3

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Lj$/time/a0;->C(Lj$/time/h;Lj$/time/ZoneId;Lj$/time/x;)Lj$/time/a0;

    move-result-object p1

    return-object p1
.end method

.method public final o(Lj$/time/temporal/m;)Lj$/time/temporal/m;
    .registers 5

    sget-object v0, Lj$/time/temporal/a;->EPOCH_DAY:Lj$/time/temporal/a;

    invoke-virtual {p0}, Lj$/time/h;->f()Lj$/time/chrono/b;

    move-result-object v1

    check-cast v1, Lj$/time/f;

    invoke-virtual {v1}, Lj$/time/f;->x()J

    move-result-wide v1

    invoke-interface {p1, v1, v2, v0}, Lj$/time/temporal/m;->c(JLj$/time/temporal/q;)Lj$/time/temporal/m;

    move-result-object p1

    sget-object v0, Lj$/time/temporal/a;->NANO_OF_DAY:Lj$/time/temporal/a;

    invoke-virtual {p0}, Lj$/time/h;->b()Lj$/time/j;

    move-result-object v1

    invoke-virtual {v1}, Lj$/time/j;->N()J

    move-result-wide v1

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

    invoke-virtual {p0, p1, p2, p3}, Lj$/time/h;->H(JLj$/time/temporal/s;)Lj$/time/h;

    move-result-object p1

    const-wide/16 v0, 0x1

    invoke-virtual {p1, v0, v1, p3}, Lj$/time/h;->H(JLj$/time/temporal/s;)Lj$/time/h;

    move-result-object p1

    return-object p1

    :cond_16
    neg-long p1, p1

    invoke-virtual {p0, p1, p2, p3}, Lj$/time/h;->H(JLj$/time/temporal/s;)Lj$/time/h;

    move-result-object p1

    return-object p1
.end method

.method public final toString()Ljava/lang/String;
    .registers 4

    iget-object v0, p0, Lj$/time/h;->a:Lj$/time/f;

    invoke-virtual {v0}, Lj$/time/f;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lj$/time/h;->b:Lj$/time/j;

    invoke-virtual {v1}, Lj$/time/j;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "T"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final w(Lj$/time/temporal/q;)J
    .registers 4

    instance-of v0, p1, Lj$/time/temporal/a;

    if-eqz v0, :cond_1b

    move-object v0, p1

    check-cast v0, Lj$/time/temporal/a;

    invoke-virtual {v0}, Lj$/time/temporal/a;->w()Z

    move-result v0

    if-eqz v0, :cond_14

    iget-object v0, p0, Lj$/time/h;->b:Lj$/time/j;

    invoke-virtual {v0, p1}, Lj$/time/j;->w(Lj$/time/temporal/q;)J

    move-result-wide v0

    return-wide v0

    :cond_14
    iget-object v0, p0, Lj$/time/h;->a:Lj$/time/f;

    invoke-virtual {v0, p1}, Lj$/time/f;->w(Lj$/time/temporal/q;)J

    move-result-wide v0

    return-wide v0

    :cond_1b
    invoke-interface {p1, p0}, Lj$/time/temporal/q;->l(Lj$/time/temporal/n;)J

    move-result-wide v0

    return-wide v0
.end method

.method public final z(Lj$/time/chrono/e;)I
    .registers 3

    instance-of v0, p1, Lj$/time/h;

    if-eqz v0, :cond_b

    check-cast p1, Lj$/time/h;

    invoke-virtual {p0, p1}, Lj$/time/h;->C(Lj$/time/h;)I

    move-result p1

    return p1

    :cond_b
    invoke-static {p0, p1}, Lj$/com/android/tools/r8/a;->g(Lj$/time/chrono/e;Lj$/time/chrono/e;)I

    move-result p1

    return p1
.end method
