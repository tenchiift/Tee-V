###### Class j$.time.j (j$.time.j)
.class public final Lj$/time/j;
.super Ljava/lang/Object;

# interfaces
.implements Lj$/time/temporal/m;
.implements Lj$/time/temporal/o;
.implements Ljava/lang/Comparable;
.implements Ljava/io/Serializable;


# static fields
.field public static final e:Lj$/time/j;

.field public static final f:Lj$/time/j;

.field public static final g:Lj$/time/j;

.field public static final h:[Lj$/time/j;

.field private static final serialVersionUID:J = 0x5904a8b626e1a4f1L


# instance fields
.field public final a:B

.field public final b:B

.field public final c:B

.field public final d:I


# direct methods
.method static constructor <clinit>()V
    .registers 4

    const/16 v0, 0x18

    new-array v0, v0, [Lj$/time/j;

    sput-object v0, Lj$/time/j;->h:[Lj$/time/j;

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_8
    sget-object v2, Lj$/time/j;->h:[Lj$/time/j;

    array-length v3, v2

    if-ge v1, v3, :cond_17

    new-instance v3, Lj$/time/j;

    invoke-direct {v3, v1, v0, v0, v0}, Lj$/time/j;-><init>(IIII)V

    aput-object v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    :cond_17
    aget-object v0, v2, v0

    sput-object v0, Lj$/time/j;->g:Lj$/time/j;

    const/16 v1, 0xc

    aget-object v1, v2, v1

    sput-object v0, Lj$/time/j;->e:Lj$/time/j;

    new-instance v0, Lj$/time/j;

    const/16 v1, 0x17

    const v2, 0x3b9ac9ff

    const/16 v3, 0x3b

    invoke-direct {v0, v1, v3, v3, v2}, Lj$/time/j;-><init>(IIII)V

    sput-object v0, Lj$/time/j;->f:Lj$/time/j;

    return-void
.end method

.method public constructor <init>(IIII)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    int-to-byte p1, p1

    iput-byte p1, p0, Lj$/time/j;->a:B

    int-to-byte p1, p2

    iput-byte p1, p0, Lj$/time/j;->b:B

    int-to-byte p1, p3

    iput-byte p1, p0, Lj$/time/j;->c:B

    iput p4, p0, Lj$/time/j;->d:I

    return-void
.end method

.method public static D(IIII)Lj$/time/j;
    .registers 5

    or-int v0, p1, p2

    or-int/2addr v0, p3

    if-nez v0, :cond_a

    sget-object p1, Lj$/time/j;->h:[Lj$/time/j;

    aget-object p0, p1, p0

    return-object p0

    :cond_a
    new-instance v0, Lj$/time/j;

    invoke-direct {v0, p0, p1, p2, p3}, Lj$/time/j;-><init>(IIII)V

    return-object v0
.end method

.method public static E(Lj$/time/temporal/n;)Lj$/time/j;
    .registers 5

    const-string v0, "temporal"

    invoke-static {p0, v0}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    sget-object v0, Lj$/time/temporal/r;->g:Lj$/time/format/b;

    invoke-interface {p0, v0}, Lj$/time/temporal/n;->l(Lj$/time/format/b;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lj$/time/j;

    if-eqz v0, :cond_10

    return-object v0

    :cond_10
    new-instance v0, Lj$/time/a;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Unable to obtain LocalTime from TemporalAccessor: "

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

.method public static G(J)Lj$/time/j;
    .registers 10

    sget-object v0, Lj$/time/temporal/a;->NANO_OF_DAY:Lj$/time/temporal/a;

    invoke-virtual {v0, p0, p1}, Lj$/time/temporal/a;->s(J)V

    const-wide v0, 0x34630b8a000L

    div-long v2, p0, v0

    long-to-int v3, v2

    int-to-long v4, v3

    mul-long v4, v4, v0

    sub-long/2addr p0, v4

    const-wide v0, 0xdf8475800L

    div-long v4, p0, v0

    long-to-int v2, v4

    int-to-long v4, v2

    mul-long v4, v4, v0

    sub-long/2addr p0, v4

    const-wide/32 v0, 0x3b9aca00

    div-long v4, p0, v0

    long-to-int v5, v4

    int-to-long v6, v5

    mul-long v6, v6, v0

    sub-long/2addr p0, v6

    long-to-int p1, p0

    invoke-static {v3, v2, v5, p1}, Lj$/time/j;->D(IIII)Lj$/time/j;

    move-result-object p0

    return-object p0
.end method

.method public static M(Ljava/io/DataInput;)Lj$/time/j;
    .registers 7

    invoke-interface {p0}, Ljava/io/DataInput;->readByte()B

    move-result v0

    const/4 v1, 0x0

    if-gez v0, :cond_b

    not-int v0, v0

    const/4 p0, 0x0

    :goto_9
    const/4 v2, 0x0

    goto :goto_27

    :cond_b
    invoke-interface {p0}, Ljava/io/DataInput;->readByte()B

    move-result v2

    if-gez v2, :cond_16

    not-int p0, v2

    const/4 v2, 0x0

    move v1, p0

    const/4 p0, 0x0

    goto :goto_27

    :cond_16
    invoke-interface {p0}, Ljava/io/DataInput;->readByte()B

    move-result v3

    if-gez v3, :cond_1f

    not-int p0, v3

    move v1, v2

    goto :goto_9

    :cond_1f
    invoke-interface {p0}, Ljava/io/DataInput;->readInt()I

    move-result v1

    move p0, v2

    move v2, v1

    move v1, p0

    move p0, v3

    :goto_27
    sget-object v3, Lj$/time/temporal/a;->HOUR_OF_DAY:Lj$/time/temporal/a;

    int-to-long v4, v0

    invoke-virtual {v3, v4, v5}, Lj$/time/temporal/a;->s(J)V

    sget-object v3, Lj$/time/temporal/a;->MINUTE_OF_HOUR:Lj$/time/temporal/a;

    int-to-long v4, v1

    invoke-virtual {v3, v4, v5}, Lj$/time/temporal/a;->s(J)V

    sget-object v3, Lj$/time/temporal/a;->SECOND_OF_MINUTE:Lj$/time/temporal/a;

    int-to-long v4, p0

    invoke-virtual {v3, v4, v5}, Lj$/time/temporal/a;->s(J)V

    sget-object v3, Lj$/time/temporal/a;->NANO_OF_SECOND:Lj$/time/temporal/a;

    int-to-long v4, v2

    invoke-virtual {v3, v4, v5}, Lj$/time/temporal/a;->s(J)V

    invoke-static {v0, v1, p0, v2}, Lj$/time/j;->D(IIII)Lj$/time/j;

    move-result-object p0

    return-object p0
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

    const/4 v1, 0x4

    invoke-direct {v0, v1, p0}, Lj$/time/s;-><init>(BLjava/lang/Object;)V

    return-object v0
.end method


# virtual methods
.method public final C(Lj$/time/j;)I
    .registers 4

    iget-byte v0, p0, Lj$/time/j;->a:B

    iget-byte v1, p1, Lj$/time/j;->a:B

    invoke-static {v0, v1}, Ljava/lang/Integer;->compare(II)I

    move-result v0

    if-nez v0, :cond_27

    iget-byte v0, p0, Lj$/time/j;->b:B

    iget-byte v1, p1, Lj$/time/j;->b:B

    invoke-static {v0, v1}, Ljava/lang/Integer;->compare(II)I

    move-result v0

    if-nez v0, :cond_27

    iget-byte v0, p0, Lj$/time/j;->c:B

    iget-byte v1, p1, Lj$/time/j;->c:B

    invoke-static {v0, v1}, Ljava/lang/Integer;->compare(II)I

    move-result v0

    if-nez v0, :cond_27

    iget v0, p0, Lj$/time/j;->d:I

    iget p1, p1, Lj$/time/j;->d:I

    invoke-static {v0, p1}, Ljava/lang/Integer;->compare(II)I

    move-result p1

    return p1

    :cond_27
    return v0
.end method

.method public final F(Lj$/time/temporal/q;)I
    .registers 6

    sget-object v0, Lj$/time/i;->a:[I

    move-object v1, p1

    check-cast v1, Lj$/time/temporal/a;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/16 v1, 0xc

    packed-switch v0, :pswitch_data_74

    new-instance v0, Lj$/time/temporal/t;

    const-string v1, "Unsupported field: "

    invoke-static {v1, p1}, Lj$/time/b;->a(Ljava/lang/String;Lj$/time/temporal/q;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_1c
    iget-byte p1, p0, Lj$/time/j;->a:B

    div-int/2addr p1, v1

    return p1

    :pswitch_20
    iget-byte p1, p0, Lj$/time/j;->a:B

    if-nez p1, :cond_26

    const/16 p1, 0x18

    :cond_26
    return p1

    :pswitch_27
    iget-byte p1, p0, Lj$/time/j;->a:B

    return p1

    :pswitch_2a
    iget-byte p1, p0, Lj$/time/j;->a:B

    rem-int/2addr p1, v1

    rem-int/lit8 v0, p1, 0xc

    if-nez v0, :cond_32

    return v1

    :cond_32
    return p1

    :pswitch_33
    iget-byte p1, p0, Lj$/time/j;->a:B

    rem-int/2addr p1, v1

    return p1

    :pswitch_37
    iget-byte p1, p0, Lj$/time/j;->a:B

    mul-int/lit8 p1, p1, 0x3c

    iget-byte v0, p0, Lj$/time/j;->b:B

    add-int/2addr p1, v0

    return p1

    :pswitch_3f
    iget-byte p1, p0, Lj$/time/j;->b:B

    return p1

    :pswitch_42
    invoke-virtual {p0}, Lj$/time/j;->O()I

    move-result p1

    return p1

    :pswitch_47
    iget-byte p1, p0, Lj$/time/j;->c:B

    return p1

    :pswitch_4a
    invoke-virtual {p0}, Lj$/time/j;->N()J

    move-result-wide v0

    const-wide/32 v2, 0xf4240

    div-long/2addr v0, v2

    long-to-int p1, v0

    return p1

    :pswitch_54
    iget p1, p0, Lj$/time/j;->d:I

    const v0, 0xf4240

    div-int/2addr p1, v0

    return p1

    :pswitch_5b
    new-instance p1, Lj$/time/temporal/t;

    const-string v0, "Invalid field \'MicroOfDay\' for get() method, use getLong() instead"

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_63
    iget p1, p0, Lj$/time/j;->d:I

    div-int/lit16 p1, p1, 0x3e8

    return p1

    :pswitch_68
    new-instance p1, Lj$/time/temporal/t;

    const-string v0, "Invalid field \'NanoOfDay\' for get() method, use getLong() instead"

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_70
    iget p1, p0, Lj$/time/j;->d:I

    return p1

    nop

    :pswitch_data_74
    .packed-switch 0x1
        :pswitch_70
        :pswitch_68
        :pswitch_63
        :pswitch_5b
        :pswitch_54
        :pswitch_4a
        :pswitch_47
        :pswitch_42
        :pswitch_3f
        :pswitch_37
        :pswitch_33
        :pswitch_2a
        :pswitch_27
        :pswitch_20
        :pswitch_1c
    .end packed-switch
.end method

.method public final H(JLj$/time/temporal/s;)Lj$/time/j;
    .registers 6

    instance-of v0, p3, Lj$/time/temporal/b;

    if-eqz v0, :cond_63

    sget-object v0, Lj$/time/i;->b:[I

    move-object v1, p3

    check-cast v1, Lj$/time/temporal/b;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_6a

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
    const-wide/16 v0, 0x2

    rem-long/2addr p1, v0

    const-wide/16 v0, 0xc

    mul-long p1, p1, v0

    invoke-virtual {p0, p1, p2}, Lj$/time/j;->I(J)Lj$/time/j;

    move-result-object p1

    return-object p1

    :pswitch_32
    invoke-virtual {p0, p1, p2}, Lj$/time/j;->I(J)Lj$/time/j;

    move-result-object p1

    return-object p1

    :pswitch_37
    invoke-virtual {p0, p1, p2}, Lj$/time/j;->J(J)Lj$/time/j;

    move-result-object p1

    return-object p1

    :pswitch_3c
    invoke-virtual {p0, p1, p2}, Lj$/time/j;->L(J)Lj$/time/j;

    move-result-object p1

    return-object p1

    :pswitch_41
    const-wide/32 v0, 0x5265c00

    rem-long/2addr p1, v0

    const-wide/32 v0, 0xf4240

    mul-long p1, p1, v0

    invoke-virtual {p0, p1, p2}, Lj$/time/j;->K(J)Lj$/time/j;

    move-result-object p1

    return-object p1

    :pswitch_4f
    const-wide v0, 0x141dd76000L

    rem-long/2addr p1, v0

    const-wide/16 v0, 0x3e8

    mul-long p1, p1, v0

    invoke-virtual {p0, p1, p2}, Lj$/time/j;->K(J)Lj$/time/j;

    move-result-object p1

    return-object p1

    :pswitch_5e
    invoke-virtual {p0, p1, p2}, Lj$/time/j;->K(J)Lj$/time/j;

    move-result-object p1

    return-object p1

    :cond_63
    invoke-interface {p3, p0, p1, p2}, Lj$/time/temporal/s;->i(Lj$/time/temporal/m;J)Lj$/time/temporal/m;

    move-result-object p1

    check-cast p1, Lj$/time/j;

    return-object p1

    :pswitch_data_6a
    .packed-switch 0x1
        :pswitch_5e
        :pswitch_4f
        :pswitch_41
        :pswitch_3c
        :pswitch_37
        :pswitch_32
        :pswitch_26
    .end packed-switch
.end method

.method public final I(J)Lj$/time/j;
    .registers 6

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-nez v2, :cond_7

    return-object p0

    :cond_7
    const-wide/16 v0, 0x18

    rem-long/2addr p1, v0

    long-to-int p2, p1

    iget-byte p1, p0, Lj$/time/j;->a:B

    add-int/2addr p2, p1

    add-int/lit8 p2, p2, 0x18

    rem-int/lit8 p2, p2, 0x18

    iget-byte p1, p0, Lj$/time/j;->b:B

    iget-byte v0, p0, Lj$/time/j;->c:B

    iget v1, p0, Lj$/time/j;->d:I

    invoke-static {p2, p1, v0, v1}, Lj$/time/j;->D(IIII)Lj$/time/j;

    move-result-object p1

    return-object p1
.end method

.method public final J(J)Lj$/time/j;
    .registers 6

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-nez v2, :cond_7

    goto :goto_19

    :cond_7
    iget-byte v0, p0, Lj$/time/j;->a:B

    mul-int/lit8 v0, v0, 0x3c

    iget-byte v1, p0, Lj$/time/j;->b:B

    add-int/2addr v0, v1

    const-wide/16 v1, 0x5a0

    rem-long/2addr p1, v1

    long-to-int p2, p1

    add-int/2addr p2, v0

    add-int/lit16 p2, p2, 0x5a0

    rem-int/lit16 p2, p2, 0x5a0

    if-ne v0, p2, :cond_1a

    :goto_19
    return-object p0

    :cond_1a
    div-int/lit8 p1, p2, 0x3c

    rem-int/lit8 p2, p2, 0x3c

    iget-byte v0, p0, Lj$/time/j;->c:B

    iget v1, p0, Lj$/time/j;->d:I

    invoke-static {p1, p2, v0, v1}, Lj$/time/j;->D(IIII)Lj$/time/j;

    move-result-object p1

    return-object p1
.end method

.method public final K(J)Lj$/time/j;
    .registers 11

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-nez v2, :cond_7

    goto :goto_18

    :cond_7
    invoke-virtual {p0}, Lj$/time/j;->N()J

    move-result-wide v0

    const-wide v2, 0x4e94914f0000L

    rem-long/2addr p1, v2

    add-long/2addr p1, v0

    add-long/2addr p1, v2

    rem-long/2addr p1, v2

    cmp-long v2, v0, p1

    if-nez v2, :cond_19

    :goto_18
    return-object p0

    :cond_19
    const-wide v0, 0x34630b8a000L

    div-long v0, p1, v0

    long-to-int v1, v0

    const-wide v2, 0xdf8475800L

    div-long v2, p1, v2

    const-wide/16 v4, 0x3c

    rem-long/2addr v2, v4

    long-to-int v0, v2

    const-wide/32 v2, 0x3b9aca00

    div-long v6, p1, v2

    rem-long/2addr v6, v4

    long-to-int v4, v6

    rem-long/2addr p1, v2

    long-to-int p2, p1

    invoke-static {v1, v0, v4, p2}, Lj$/time/j;->D(IIII)Lj$/time/j;

    move-result-object p1

    return-object p1
.end method

.method public final L(J)Lj$/time/j;
    .registers 7

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-nez v2, :cond_7

    goto :goto_20

    :cond_7
    iget-byte v0, p0, Lj$/time/j;->a:B

    mul-int/lit16 v0, v0, 0xe10

    iget-byte v1, p0, Lj$/time/j;->b:B

    mul-int/lit8 v1, v1, 0x3c

    add-int/2addr v1, v0

    iget-byte v0, p0, Lj$/time/j;->c:B

    add-int/2addr v1, v0

    const-wide/32 v2, 0x15180

    rem-long/2addr p1, v2

    long-to-int p2, p1

    add-int/2addr p2, v1

    const p1, 0x15180

    add-int/2addr p2, p1

    rem-int/2addr p2, p1

    if-ne v1, p2, :cond_21

    :goto_20
    return-object p0

    :cond_21
    div-int/lit16 p1, p2, 0xe10

    div-int/lit8 v0, p2, 0x3c

    rem-int/lit8 v0, v0, 0x3c

    rem-int/lit8 p2, p2, 0x3c

    iget v1, p0, Lj$/time/j;->d:I

    invoke-static {p1, v0, p2, v1}, Lj$/time/j;->D(IIII)Lj$/time/j;

    move-result-object p1

    return-object p1
.end method

.method public final N()J
    .registers 7

    iget-byte v0, p0, Lj$/time/j;->a:B

    int-to-long v0, v0

    const-wide v2, 0x34630b8a000L

    mul-long v0, v0, v2

    iget-byte v2, p0, Lj$/time/j;->b:B

    int-to-long v2, v2

    const-wide v4, 0xdf8475800L

    mul-long v2, v2, v4

    add-long/2addr v2, v0

    iget-byte v0, p0, Lj$/time/j;->c:B

    int-to-long v0, v0

    const-wide/32 v4, 0x3b9aca00

    mul-long v0, v0, v4

    add-long/2addr v0, v2

    iget v2, p0, Lj$/time/j;->d:I

    int-to-long v2, v2

    add-long/2addr v0, v2

    return-wide v0
.end method

.method public final O()I
    .registers 3

    iget-byte v0, p0, Lj$/time/j;->a:B

    mul-int/lit16 v0, v0, 0xe10

    iget-byte v1, p0, Lj$/time/j;->b:B

    mul-int/lit8 v1, v1, 0x3c

    add-int/2addr v1, v0

    iget-byte v0, p0, Lj$/time/j;->c:B

    add-int/2addr v1, v0

    return v1
.end method

.method public final P(JLj$/time/temporal/q;)Lj$/time/j;
    .registers 9

    instance-of v0, p3, Lj$/time/temporal/a;

    if-eqz v0, :cond_fb

    move-object v0, p3

    check-cast v0, Lj$/time/temporal/a;

    invoke-virtual {v0, p1, p2}, Lj$/time/temporal/a;->s(J)V

    sget-object v1, Lj$/time/i;->a:[I

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    aget v0, v1, v0

    const-wide/16 v1, 0x0

    const-wide/16 v3, 0xc

    packed-switch v0, :pswitch_data_102

    new-instance p1, Lj$/time/temporal/t;

    const-string p2, "Unsupported field: "

    invoke-static {p2, p3}, Lj$/time/b;->a(Ljava/lang/String;Lj$/time/temporal/q;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_25
    iget-byte p3, p0, Lj$/time/j;->a:B

    div-int/lit8 p3, p3, 0xc

    int-to-long v0, p3

    sub-long/2addr p1, v0

    mul-long p1, p1, v3

    invoke-virtual {p0, p1, p2}, Lj$/time/j;->I(J)Lj$/time/j;

    move-result-object p1

    return-object p1

    :pswitch_32
    const-wide/16 v3, 0x18

    cmp-long p3, p1, v3

    if-nez p3, :cond_39

    move-wide p1, v1

    :cond_39
    long-to-int p2, p1

    iget-byte p1, p0, Lj$/time/j;->a:B

    if-ne p1, p2, :cond_40

    goto/16 :goto_b8

    :cond_40
    sget-object p1, Lj$/time/temporal/a;->HOUR_OF_DAY:Lj$/time/temporal/a;

    int-to-long v0, p2

    invoke-virtual {p1, v0, v1}, Lj$/time/temporal/a;->s(J)V

    iget-byte p1, p0, Lj$/time/j;->b:B

    iget-byte p3, p0, Lj$/time/j;->c:B

    iget v0, p0, Lj$/time/j;->d:I

    invoke-static {p2, p1, p3, v0}, Lj$/time/j;->D(IIII)Lj$/time/j;

    move-result-object p1

    return-object p1

    :pswitch_51
    long-to-int p2, p1

    iget-byte p1, p0, Lj$/time/j;->a:B

    if-ne p1, p2, :cond_57

    goto :goto_b8

    :cond_57
    sget-object p1, Lj$/time/temporal/a;->HOUR_OF_DAY:Lj$/time/temporal/a;

    int-to-long v0, p2

    invoke-virtual {p1, v0, v1}, Lj$/time/temporal/a;->s(J)V

    iget-byte p1, p0, Lj$/time/j;->b:B

    iget-byte p3, p0, Lj$/time/j;->c:B

    iget v0, p0, Lj$/time/j;->d:I

    invoke-static {p2, p1, p3, v0}, Lj$/time/j;->D(IIII)Lj$/time/j;

    move-result-object p1

    return-object p1

    :pswitch_68
    cmp-long p3, p1, v3

    if-nez p3, :cond_6d

    move-wide p1, v1

    :cond_6d
    iget-byte p3, p0, Lj$/time/j;->a:B

    rem-int/lit8 p3, p3, 0xc

    int-to-long v0, p3

    sub-long/2addr p1, v0

    invoke-virtual {p0, p1, p2}, Lj$/time/j;->I(J)Lj$/time/j;

    move-result-object p1

    return-object p1

    :pswitch_78
    iget-byte p3, p0, Lj$/time/j;->a:B

    rem-int/lit8 p3, p3, 0xc

    int-to-long v0, p3

    sub-long/2addr p1, v0

    invoke-virtual {p0, p1, p2}, Lj$/time/j;->I(J)Lj$/time/j;

    move-result-object p1

    return-object p1

    :pswitch_83
    iget-byte p3, p0, Lj$/time/j;->a:B

    mul-int/lit8 p3, p3, 0x3c

    iget-byte v0, p0, Lj$/time/j;->b:B

    add-int/2addr p3, v0

    int-to-long v0, p3

    sub-long/2addr p1, v0

    invoke-virtual {p0, p1, p2}, Lj$/time/j;->J(J)Lj$/time/j;

    move-result-object p1

    return-object p1

    :pswitch_91
    long-to-int p2, p1

    iget-byte p1, p0, Lj$/time/j;->b:B

    if-ne p1, p2, :cond_97

    goto :goto_b8

    :cond_97
    sget-object p1, Lj$/time/temporal/a;->MINUTE_OF_HOUR:Lj$/time/temporal/a;

    int-to-long v0, p2

    invoke-virtual {p1, v0, v1}, Lj$/time/temporal/a;->s(J)V

    iget-byte p1, p0, Lj$/time/j;->a:B

    iget-byte p3, p0, Lj$/time/j;->c:B

    iget v0, p0, Lj$/time/j;->d:I

    invoke-static {p1, p2, p3, v0}, Lj$/time/j;->D(IIII)Lj$/time/j;

    move-result-object p1

    return-object p1

    :pswitch_a8
    invoke-virtual {p0}, Lj$/time/j;->O()I

    move-result p3

    int-to-long v0, p3

    sub-long/2addr p1, v0

    invoke-virtual {p0, p1, p2}, Lj$/time/j;->L(J)Lj$/time/j;

    move-result-object p1

    return-object p1

    :pswitch_b3
    long-to-int p2, p1

    iget-byte p1, p0, Lj$/time/j;->c:B

    if-ne p1, p2, :cond_b9

    :goto_b8
    return-object p0

    :cond_b9
    sget-object p1, Lj$/time/temporal/a;->SECOND_OF_MINUTE:Lj$/time/temporal/a;

    int-to-long v0, p2

    invoke-virtual {p1, v0, v1}, Lj$/time/temporal/a;->s(J)V

    iget-byte p1, p0, Lj$/time/j;->a:B

    iget-byte p3, p0, Lj$/time/j;->b:B

    iget v0, p0, Lj$/time/j;->d:I

    invoke-static {p1, p3, p2, v0}, Lj$/time/j;->D(IIII)Lj$/time/j;

    move-result-object p1

    return-object p1

    :pswitch_ca
    const-wide/32 v0, 0xf4240

    mul-long p1, p1, v0

    invoke-static {p1, p2}, Lj$/time/j;->G(J)Lj$/time/j;

    move-result-object p1

    return-object p1

    :pswitch_d4
    long-to-int p2, p1

    const p1, 0xf4240

    mul-int p2, p2, p1

    invoke-virtual {p0, p2}, Lj$/time/j;->Q(I)Lj$/time/j;

    move-result-object p1

    return-object p1

    :pswitch_df
    const-wide/16 v0, 0x3e8

    mul-long p1, p1, v0

    invoke-static {p1, p2}, Lj$/time/j;->G(J)Lj$/time/j;

    move-result-object p1

    return-object p1

    :pswitch_e8
    long-to-int p2, p1

    mul-int/lit16 p2, p2, 0x3e8

    invoke-virtual {p0, p2}, Lj$/time/j;->Q(I)Lj$/time/j;

    move-result-object p1

    return-object p1

    :pswitch_f0
    invoke-static {p1, p2}, Lj$/time/j;->G(J)Lj$/time/j;

    move-result-object p1

    return-object p1

    :pswitch_f5
    long-to-int p2, p1

    invoke-virtual {p0, p2}, Lj$/time/j;->Q(I)Lj$/time/j;

    move-result-object p1

    return-object p1

    :cond_fb
    invoke-interface {p3, p0, p1, p2}, Lj$/time/temporal/q;->o(Lj$/time/temporal/m;J)Lj$/time/temporal/m;

    move-result-object p1

    check-cast p1, Lj$/time/j;

    return-object p1

    :pswitch_data_102
    .packed-switch 0x1
        :pswitch_f5
        :pswitch_f0
        :pswitch_e8
        :pswitch_df
        :pswitch_d4
        :pswitch_ca
        :pswitch_b3
        :pswitch_a8
        :pswitch_91
        :pswitch_83
        :pswitch_78
        :pswitch_68
        :pswitch_51
        :pswitch_32
        :pswitch_25
    .end packed-switch
.end method

.method public final Q(I)Lj$/time/j;
    .registers 5

    iget v0, p0, Lj$/time/j;->d:I

    if-ne v0, p1, :cond_5

    return-object p0

    :cond_5
    sget-object v0, Lj$/time/temporal/a;->NANO_OF_SECOND:Lj$/time/temporal/a;

    int-to-long v1, p1

    invoke-virtual {v0, v1, v2}, Lj$/time/temporal/a;->s(J)V

    iget-byte v0, p0, Lj$/time/j;->a:B

    iget-byte v1, p0, Lj$/time/j;->b:B

    iget-byte v2, p0, Lj$/time/j;->c:B

    invoke-static {v0, v1, v2, p1}, Lj$/time/j;->D(IIII)Lj$/time/j;

    move-result-object p1

    return-object p1
.end method

.method public final R(Ljava/io/DataOutput;)V
    .registers 3

    iget v0, p0, Lj$/time/j;->d:I

    if-nez v0, :cond_30

    iget-byte v0, p0, Lj$/time/j;->c:B

    if-nez v0, :cond_1f

    iget-byte v0, p0, Lj$/time/j;->b:B

    if-nez v0, :cond_13

    iget-byte v0, p0, Lj$/time/j;->a:B

    not-int v0, v0

    invoke-interface {p1, v0}, Ljava/io/DataOutput;->writeByte(I)V

    return-void

    :cond_13
    iget-byte v0, p0, Lj$/time/j;->a:B

    invoke-interface {p1, v0}, Ljava/io/DataOutput;->writeByte(I)V

    iget-byte v0, p0, Lj$/time/j;->b:B

    not-int v0, v0

    invoke-interface {p1, v0}, Ljava/io/DataOutput;->writeByte(I)V

    return-void

    :cond_1f
    iget-byte v0, p0, Lj$/time/j;->a:B

    invoke-interface {p1, v0}, Ljava/io/DataOutput;->writeByte(I)V

    iget-byte v0, p0, Lj$/time/j;->b:B

    invoke-interface {p1, v0}, Ljava/io/DataOutput;->writeByte(I)V

    iget-byte v0, p0, Lj$/time/j;->c:B

    not-int v0, v0

    invoke-interface {p1, v0}, Ljava/io/DataOutput;->writeByte(I)V

    return-void

    :cond_30
    iget-byte v0, p0, Lj$/time/j;->a:B

    invoke-interface {p1, v0}, Ljava/io/DataOutput;->writeByte(I)V

    iget-byte v0, p0, Lj$/time/j;->b:B

    invoke-interface {p1, v0}, Ljava/io/DataOutput;->writeByte(I)V

    iget-byte v0, p0, Lj$/time/j;->c:B

    invoke-interface {p1, v0}, Ljava/io/DataOutput;->writeByte(I)V

    iget v0, p0, Lj$/time/j;->d:I

    invoke-interface {p1, v0}, Ljava/io/DataOutput;->writeInt(I)V

    return-void
.end method

.method public final bridge synthetic c(JLj$/time/temporal/q;)Lj$/time/temporal/m;
    .registers 4

    invoke-virtual {p0, p1, p2, p3}, Lj$/time/j;->P(JLj$/time/temporal/q;)Lj$/time/j;

    move-result-object p1

    return-object p1
.end method

.method public final bridge synthetic compareTo(Ljava/lang/Object;)I
    .registers 2

    check-cast p1, Lj$/time/j;

    invoke-virtual {p0, p1}, Lj$/time/j;->C(Lj$/time/j;)I

    move-result p1

    return p1
.end method

.method public final bridge synthetic d(JLj$/time/temporal/s;)Lj$/time/temporal/m;
    .registers 4

    invoke-virtual {p0, p1, p2, p3}, Lj$/time/j;->H(JLj$/time/temporal/s;)Lj$/time/j;

    move-result-object p1

    return-object p1
.end method

.method public final e(Lj$/time/temporal/q;)Z
    .registers 3

    instance-of v0, p1, Lj$/time/temporal/a;

    if-eqz v0, :cond_b

    check-cast p1, Lj$/time/temporal/a;

    invoke-virtual {p1}, Lj$/time/temporal/a;->w()Z

    move-result p1

    return p1

    :cond_b
    if-eqz p1, :cond_15

    invoke-interface {p1, p0}, Lj$/time/temporal/q;->i(Lj$/time/temporal/n;)Z

    move-result p1

    if-eqz p1, :cond_15

    const/4 p1, 0x1

    return p1

    :cond_15
    const/4 p1, 0x0

    return p1
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lj$/time/j;

    const/4 v2, 0x0

    if-eqz v1, :cond_24

    check-cast p1, Lj$/time/j;

    iget-byte v1, p0, Lj$/time/j;->a:B

    iget-byte v3, p1, Lj$/time/j;->a:B

    if-ne v1, v3, :cond_24

    iget-byte v1, p0, Lj$/time/j;->b:B

    iget-byte v3, p1, Lj$/time/j;->b:B

    if-ne v1, v3, :cond_24

    iget-byte v1, p0, Lj$/time/j;->c:B

    iget-byte v3, p1, Lj$/time/j;->c:B

    if-ne v1, v3, :cond_24

    iget v1, p0, Lj$/time/j;->d:I

    iget p1, p1, Lj$/time/j;->d:I

    if-ne v1, p1, :cond_24

    return v0

    :cond_24
    return v2
.end method

.method public final hashCode()I
    .registers 5

    invoke-virtual {p0}, Lj$/time/j;->N()J

    move-result-wide v0

    const/16 v2, 0x20

    ushr-long v2, v0, v2

    xor-long/2addr v0, v2

    long-to-int v1, v0

    return v1
.end method

.method public final i(Lj$/time/temporal/q;)I
    .registers 3

    instance-of v0, p1, Lj$/time/temporal/a;

    if-eqz v0, :cond_9

    invoke-virtual {p0, p1}, Lj$/time/j;->F(Lj$/time/temporal/q;)I

    move-result p1

    return p1

    :cond_9
    invoke-static {p0, p1}, Lj$/time/temporal/r;->a(Lj$/time/temporal/n;Lj$/time/temporal/q;)I

    move-result p1

    return p1
.end method

.method public final j(Lj$/time/f;)Lj$/time/temporal/m;
    .registers 2

    invoke-static {p1, p0}, Lj$/com/android/tools/r8/a;->a(Lj$/time/chrono/b;Lj$/time/temporal/m;)Lj$/time/temporal/m;

    move-result-object p1

    check-cast p1, Lj$/time/j;

    return-object p1
.end method

.method public final k(Lj$/time/temporal/q;)Lj$/time/temporal/u;
    .registers 2

    invoke-static {p0, p1}, Lj$/time/temporal/r;->d(Lj$/time/temporal/n;Lj$/time/temporal/q;)Lj$/time/temporal/u;

    move-result-object p1

    return-object p1
.end method

.method public final l(Lj$/time/format/b;)Ljava/lang/Object;
    .registers 3

    sget-object v0, Lj$/time/temporal/r;->b:Lj$/time/format/b;

    if-eq p1, v0, :cond_27

    sget-object v0, Lj$/time/temporal/r;->a:Lj$/time/format/b;

    if-eq p1, v0, :cond_27

    sget-object v0, Lj$/time/temporal/r;->e:Lj$/time/format/b;

    if-eq p1, v0, :cond_27

    sget-object v0, Lj$/time/temporal/r;->d:Lj$/time/format/b;

    if-ne p1, v0, :cond_11

    goto :goto_27

    :cond_11
    sget-object v0, Lj$/time/temporal/r;->g:Lj$/time/format/b;

    if-ne p1, v0, :cond_16

    return-object p0

    :cond_16
    sget-object v0, Lj$/time/temporal/r;->f:Lj$/time/format/b;

    if-ne p1, v0, :cond_1b

    goto :goto_27

    :cond_1b
    sget-object v0, Lj$/time/temporal/r;->c:Lj$/time/format/b;

    if-ne p1, v0, :cond_22

    sget-object p1, Lj$/time/temporal/b;->NANOS:Lj$/time/temporal/b;

    return-object p1

    :cond_22
    invoke-virtual {p1, p0}, Lj$/time/format/b;->a(Lj$/time/temporal/n;)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :cond_27
    :goto_27
    const/4 p1, 0x0

    return-object p1
.end method

.method public final o(Lj$/time/temporal/m;)Lj$/time/temporal/m;
    .registers 5

    sget-object v0, Lj$/time/temporal/a;->NANO_OF_DAY:Lj$/time/temporal/a;

    invoke-virtual {p0}, Lj$/time/j;->N()J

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

    invoke-virtual {p0, p1, p2, p3}, Lj$/time/j;->H(JLj$/time/temporal/s;)Lj$/time/j;

    move-result-object p1

    const-wide/16 v0, 0x1

    invoke-virtual {p1, v0, v1, p3}, Lj$/time/j;->H(JLj$/time/temporal/s;)Lj$/time/j;

    move-result-object p1

    return-object p1

    :cond_16
    neg-long p1, p1

    invoke-virtual {p0, p1, p2, p3}, Lj$/time/j;->H(JLj$/time/temporal/s;)Lj$/time/j;

    move-result-object p1

    return-object p1
.end method

.method public final toString()Ljava/lang/String;
    .registers 9

    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x12

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    iget-byte v1, p0, Lj$/time/j;->a:B

    iget-byte v2, p0, Lj$/time/j;->b:B

    iget-byte v3, p0, Lj$/time/j;->c:B

    iget v4, p0, Lj$/time/j;->d:I

    const/16 v5, 0xa

    if-ge v1, v5, :cond_16

    const-string v6, "0"

    goto :goto_18

    :cond_16
    const-string v6, ""

    :goto_18
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ":"

    const-string v6, ":0"

    if-ge v2, v5, :cond_26

    move-object v7, v6

    goto :goto_27

    :cond_26
    move-object v7, v1

    :goto_27
    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    if-gtz v3, :cond_31

    if-lez v4, :cond_7a

    :cond_31
    if-ge v3, v5, :cond_34

    move-object v1, v6

    :cond_34
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    if-lez v4, :cond_7a

    const/16 v1, 0x2e

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const v1, 0xf4240

    rem-int v2, v4, v1

    const/4 v3, 0x1

    if-nez v2, :cond_58

    div-int/2addr v4, v1

    add-int/lit16 v4, v4, 0x3e8

    invoke-static {v4}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_7a

    :cond_58
    rem-int/lit16 v2, v4, 0x3e8

    if-nez v2, :cond_6b

    div-int/lit16 v4, v4, 0x3e8

    add-int/2addr v4, v1

    invoke-static {v4}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_7a

    :cond_6b
    const v1, 0x3b9aca00

    add-int/2addr v4, v1

    invoke-static {v4}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_7a
    :goto_7a
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final w(Lj$/time/temporal/q;)J
    .registers 6

    instance-of v0, p1, Lj$/time/temporal/a;

    if-eqz v0, :cond_1f

    sget-object v0, Lj$/time/temporal/a;->NANO_OF_DAY:Lj$/time/temporal/a;

    if-ne p1, v0, :cond_d

    invoke-virtual {p0}, Lj$/time/j;->N()J

    move-result-wide v0

    return-wide v0

    :cond_d
    sget-object v0, Lj$/time/temporal/a;->MICRO_OF_DAY:Lj$/time/temporal/a;

    if-ne p1, v0, :cond_19

    invoke-virtual {p0}, Lj$/time/j;->N()J

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2

    return-wide v0

    :cond_19
    invoke-virtual {p0, p1}, Lj$/time/j;->F(Lj$/time/temporal/q;)I

    move-result p1

    int-to-long v0, p1

    return-wide v0

    :cond_1f
    invoke-interface {p1, p0}, Lj$/time/temporal/q;->l(Lj$/time/temporal/n;)J

    move-result-wide v0

    return-wide v0
.end method
