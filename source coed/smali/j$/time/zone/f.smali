###### Class j$.time.zone.f (j$.time.zone.f)
.class public final Lj$/time/zone/f;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/io/Serializable;


# static fields
.field public static final i:[J

.field public static final j:[Lj$/time/zone/e;

.field public static final k:[Lj$/time/h;

.field public static final l:[Lj$/time/zone/b;

.field private static final serialVersionUID:J = 0x2a3f985312278703L


# instance fields
.field public final a:[J

.field public final b:[Lj$/time/x;

.field public final c:[J

.field public final d:[Lj$/time/h;

.field public final e:[Lj$/time/x;

.field public final f:[Lj$/time/zone/e;

.field public final g:Ljava/util/TimeZone;

.field public final transient h:Lj$/util/concurrent/ConcurrentHashMap;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const/4 v0, 0x0

    new-array v1, v0, [J

    sput-object v1, Lj$/time/zone/f;->i:[J

    new-array v1, v0, [Lj$/time/zone/e;

    sput-object v1, Lj$/time/zone/f;->j:[Lj$/time/zone/e;

    new-array v1, v0, [Lj$/time/h;

    sput-object v1, Lj$/time/zone/f;->k:[Lj$/time/h;

    new-array v0, v0, [Lj$/time/zone/b;

    sput-object v0, Lj$/time/zone/f;->l:[Lj$/time/zone/b;

    return-void
.end method

.method public constructor <init>(Lj$/time/x;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lj$/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Lj$/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lj$/time/zone/f;->h:Lj$/util/concurrent/ConcurrentHashMap;

    const/4 v0, 0x1

    new-array v0, v0, [Lj$/time/x;

    iput-object v0, p0, Lj$/time/zone/f;->b:[Lj$/time/x;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    sget-object p1, Lj$/time/zone/f;->i:[J

    iput-object p1, p0, Lj$/time/zone/f;->a:[J

    iput-object p1, p0, Lj$/time/zone/f;->c:[J

    sget-object p1, Lj$/time/zone/f;->k:[Lj$/time/h;

    iput-object p1, p0, Lj$/time/zone/f;->d:[Lj$/time/h;

    iput-object v0, p0, Lj$/time/zone/f;->e:[Lj$/time/x;

    sget-object p1, Lj$/time/zone/f;->j:[Lj$/time/zone/e;

    iput-object p1, p0, Lj$/time/zone/f;->f:[Lj$/time/zone/e;

    const/4 p1, 0x0

    iput-object p1, p0, Lj$/time/zone/f;->g:Ljava/util/TimeZone;

    return-void
.end method

.method public constructor <init>(Ljava/util/TimeZone;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lj$/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Lj$/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lj$/time/zone/f;->h:Lj$/util/concurrent/ConcurrentHashMap;

    const/4 v0, 0x1

    new-array v0, v0, [Lj$/time/x;

    iput-object v0, p0, Lj$/time/zone/f;->b:[Lj$/time/x;

    invoke-virtual {p1}, Ljava/util/TimeZone;->getRawOffset()I

    move-result v1

    invoke-static {v1}, Lj$/time/zone/f;->g(I)Lj$/time/x;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget-object v1, Lj$/time/zone/f;->i:[J

    iput-object v1, p0, Lj$/time/zone/f;->a:[J

    iput-object v1, p0, Lj$/time/zone/f;->c:[J

    sget-object v1, Lj$/time/zone/f;->k:[Lj$/time/h;

    iput-object v1, p0, Lj$/time/zone/f;->d:[Lj$/time/h;

    iput-object v0, p0, Lj$/time/zone/f;->e:[Lj$/time/x;

    sget-object v0, Lj$/time/zone/f;->j:[Lj$/time/zone/e;

    iput-object v0, p0, Lj$/time/zone/f;->f:[Lj$/time/zone/e;

    iput-object p1, p0, Lj$/time/zone/f;->g:Ljava/util/TimeZone;

    return-void
.end method

.method public constructor <init>([J[Lj$/time/x;[J[Lj$/time/x;[Lj$/time/zone/e;)V
    .registers 11

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lj$/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Lj$/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lj$/time/zone/f;->h:Lj$/util/concurrent/ConcurrentHashMap;

    iput-object p1, p0, Lj$/time/zone/f;->a:[J

    iput-object p2, p0, Lj$/time/zone/f;->b:[Lj$/time/x;

    iput-object p3, p0, Lj$/time/zone/f;->c:[J

    iput-object p4, p0, Lj$/time/zone/f;->e:[Lj$/time/x;

    iput-object p5, p0, Lj$/time/zone/f;->f:[Lj$/time/zone/e;

    array-length p1, p3

    if-nez p1, :cond_1c

    sget-object p1, Lj$/time/zone/f;->k:[Lj$/time/h;

    iput-object p1, p0, Lj$/time/zone/f;->d:[Lj$/time/h;

    goto :goto_79

    :cond_1c
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    const/4 p2, 0x0

    :goto_22
    array-length p5, p3

    if-ge p2, p5, :cond_6b

    aget-object p5, p4, p2

    add-int/lit8 v0, p2, 0x1

    aget-object v1, p4, v0

    new-instance v2, Lj$/time/zone/b;

    aget-wide v3, p3, p2

    invoke-direct {v2, v3, v4, p5, v1}, Lj$/time/zone/b;-><init>(JLj$/time/x;Lj$/time/x;)V

    invoke-virtual {v2}, Lj$/time/zone/b;->i()Z

    move-result p2

    if-eqz p2, :cond_51

    iget-object p2, v2, Lj$/time/zone/b;->b:Lj$/time/h;

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object p2, v2, Lj$/time/zone/b;->b:Lj$/time/h;

    iget-object p5, v2, Lj$/time/zone/b;->d:Lj$/time/x;

    iget p5, p5, Lj$/time/x;->b:I

    iget-object v1, v2, Lj$/time/zone/b;->c:Lj$/time/x;

    iget v1, v1, Lj$/time/x;->b:I

    sub-int/2addr p5, v1

    int-to-long v1, p5

    invoke-virtual {p2, v1, v2}, Lj$/time/h;->I(J)Lj$/time/h;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_69

    :cond_51
    iget-object p2, v2, Lj$/time/zone/b;->b:Lj$/time/h;

    iget-object p5, v2, Lj$/time/zone/b;->d:Lj$/time/x;

    iget p5, p5, Lj$/time/x;->b:I

    iget-object v1, v2, Lj$/time/zone/b;->c:Lj$/time/x;

    iget v1, v1, Lj$/time/x;->b:I

    sub-int/2addr p5, v1

    int-to-long v3, p5

    invoke-virtual {p2, v3, v4}, Lj$/time/h;->I(J)Lj$/time/h;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object p2, v2, Lj$/time/zone/b;->b:Lj$/time/h;

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_69
    move p2, v0

    goto :goto_22

    :cond_6b
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p2

    new-array p2, p2, [Lj$/time/h;

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Lj$/time/h;

    iput-object p1, p0, Lj$/time/zone/f;->d:[Lj$/time/h;

    :goto_79
    const/4 p1, 0x0

    iput-object p1, p0, Lj$/time/zone/f;->g:Ljava/util/TimeZone;

    return-void
.end method

.method public static a(Lj$/time/h;Lj$/time/zone/b;)Ljava/lang/Object;
    .registers 5

    iget-object v0, p1, Lj$/time/zone/b;->b:Lj$/time/h;

    invoke-virtual {p1}, Lj$/time/zone/b;->i()Z

    move-result v1

    if-eqz v1, :cond_2b

    invoke-virtual {p0, v0}, Lj$/time/h;->E(Lj$/time/chrono/e;)Z

    move-result v0

    if-eqz v0, :cond_11

    iget-object p0, p1, Lj$/time/zone/b;->c:Lj$/time/x;

    return-object p0

    :cond_11
    iget-object v0, p1, Lj$/time/zone/b;->b:Lj$/time/h;

    iget-object v1, p1, Lj$/time/zone/b;->d:Lj$/time/x;

    iget v1, v1, Lj$/time/x;->b:I

    iget-object v2, p1, Lj$/time/zone/b;->c:Lj$/time/x;

    iget v2, v2, Lj$/time/x;->b:I

    sub-int/2addr v1, v2

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Lj$/time/h;->I(J)Lj$/time/h;

    move-result-object v0

    invoke-virtual {p0, v0}, Lj$/time/h;->E(Lj$/time/chrono/e;)Z

    move-result p0

    if-eqz p0, :cond_28

    goto :goto_4d

    :cond_28
    iget-object p0, p1, Lj$/time/zone/b;->d:Lj$/time/x;

    return-object p0

    :cond_2b
    invoke-virtual {p0, v0}, Lj$/time/h;->E(Lj$/time/chrono/e;)Z

    move-result v0

    if-nez v0, :cond_34

    iget-object p0, p1, Lj$/time/zone/b;->d:Lj$/time/x;

    return-object p0

    :cond_34
    iget-object v0, p1, Lj$/time/zone/b;->b:Lj$/time/h;

    iget-object v1, p1, Lj$/time/zone/b;->d:Lj$/time/x;

    iget v1, v1, Lj$/time/x;->b:I

    iget-object v2, p1, Lj$/time/zone/b;->c:Lj$/time/x;

    iget v2, v2, Lj$/time/x;->b:I

    sub-int/2addr v1, v2

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Lj$/time/h;->I(J)Lj$/time/h;

    move-result-object v0

    invoke-virtual {p0, v0}, Lj$/time/h;->E(Lj$/time/chrono/e;)Z

    move-result p0

    if-eqz p0, :cond_4d

    iget-object p0, p1, Lj$/time/zone/b;->c:Lj$/time/x;

    return-object p0

    :cond_4d
    :goto_4d
    return-object p1
.end method

.method public static c(JLj$/time/x;)I
    .registers 5

    iget p2, p2, Lj$/time/x;->b:I

    int-to-long v0, p2

    add-long/2addr p0, v0

    const p2, 0x15180

    int-to-long v0, p2

    invoke-static {p0, p1, v0, v1}, Lj$/com/android/tools/r8/a;->A(JJ)J

    move-result-wide p0

    invoke-static {p0, p1}, Lj$/time/f;->L(J)Lj$/time/f;

    move-result-object p0

    iget p0, p0, Lj$/time/f;->a:I

    return p0
.end method

.method public static g(I)Lj$/time/x;
    .registers 1

    div-int/lit16 p0, p0, 0x3e8

    invoke-static {p0}, Lj$/time/x;->J(I)Lj$/time/x;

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

    new-instance v0, Lj$/time/zone/a;

    iget-object v1, p0, Lj$/time/zone/f;->g:Ljava/util/TimeZone;

    if-eqz v1, :cond_9

    const/16 v1, 0x64

    goto :goto_a

    :cond_9
    const/4 v1, 0x1

    :goto_a
    invoke-direct {v0, v1, p0}, Lj$/time/zone/a;-><init>(BLjava/lang/Object;)V

    return-object v0
.end method


# virtual methods
.method public final b(I)[Lj$/time/zone/b;
    .registers 22

    move-object/from16 v0, p0

    move/from16 v1, p1

    sget-object v2, Lj$/time/zone/f;->l:[Lj$/time/zone/b;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget-object v4, v0, Lj$/time/zone/f;->h:Lj$/util/concurrent/ConcurrentHashMap;

    invoke-interface {v4, v3}, Ljava/util/concurrent/ConcurrentMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [Lj$/time/zone/b;

    if-eqz v4, :cond_15

    return-object v4

    :cond_15
    iget-object v4, v0, Lj$/time/zone/f;->g:Ljava/util/TimeZone;

    const/16 v5, 0x834

    const-wide/16 v6, 0x1

    const/4 v8, 0x0

    const/4 v9, 0x1

    if-eqz v4, :cond_d2

    const/16 v4, 0x708

    if-ge v1, v4, :cond_24

    return-object v2

    :cond_24
    add-int/lit8 v4, v1, -0x1

    sget-object v10, Lj$/time/h;->c:Lj$/time/h;

    const/16 v10, 0xc

    const/16 v11, 0x1f

    invoke-static {v4, v10, v11}, Lj$/time/f;->K(III)Lj$/time/f;

    move-result-object v4

    sget-object v10, Lj$/time/temporal/a;->HOUR_OF_DAY:Lj$/time/temporal/a;

    int-to-long v11, v8

    invoke-virtual {v10, v11, v12}, Lj$/time/temporal/a;->s(J)V

    sget-object v10, Lj$/time/j;->h:[Lj$/time/j;

    aget-object v10, v10, v8

    new-instance v11, Lj$/time/h;

    invoke-direct {v11, v4, v10}, Lj$/time/h;-><init>(Lj$/time/f;Lj$/time/j;)V

    iget-object v4, v0, Lj$/time/zone/f;->b:[Lj$/time/x;

    aget-object v4, v4, v8

    invoke-static {v11, v4}, Lj$/com/android/tools/r8/a;->s(Lj$/time/chrono/e;Lj$/time/x;)J

    move-result-wide v10

    iget-object v4, v0, Lj$/time/zone/f;->g:Ljava/util/TimeZone;

    const-wide/16 v12, 0x3e8

    mul-long v14, v10, v12

    invoke-virtual {v4, v14, v15}, Ljava/util/TimeZone;->getOffset(J)I

    move-result v4

    const-wide/32 v14, 0x1e7cb00

    add-long/2addr v14, v10

    :goto_55
    cmp-long v8, v10, v14

    if-gez v8, :cond_c6

    const-wide/32 v16, 0x76a700

    add-long v16, v10, v16

    iget-object v8, v0, Lj$/time/zone/f;->g:Ljava/util/TimeZone;

    move-wide/from16 v18, v12

    mul-long v12, v16, v18

    invoke-virtual {v8, v12, v13}, Ljava/util/TimeZone;->getOffset(J)I

    move-result v8

    if-eq v4, v8, :cond_bf

    :goto_6a
    sub-long v12, v16, v10

    cmp-long v8, v12, v6

    if-lez v8, :cond_89

    add-long v12, v16, v10

    const-wide/16 v6, 0x2

    invoke-static {v12, v13, v6, v7}, Lj$/com/android/tools/r8/a;->A(JJ)J

    move-result-wide v6

    iget-object v8, v0, Lj$/time/zone/f;->g:Ljava/util/TimeZone;

    mul-long v12, v6, v18

    invoke-virtual {v8, v12, v13}, Ljava/util/TimeZone;->getOffset(J)I

    move-result v8

    if-ne v8, v4, :cond_84

    move-wide v10, v6

    goto :goto_86

    :cond_84
    move-wide/from16 v16, v6

    :goto_86
    const-wide/16 v6, 0x1

    goto :goto_6a

    :cond_89
    iget-object v6, v0, Lj$/time/zone/f;->g:Ljava/util/TimeZone;

    mul-long v12, v10, v18

    invoke-virtual {v6, v12, v13}, Ljava/util/TimeZone;->getOffset(J)I

    move-result v6

    if-eq v6, v4, :cond_94

    goto :goto_96

    :cond_94
    move-wide/from16 v10, v16

    :goto_96
    invoke-static {v4}, Lj$/time/zone/f;->g(I)Lj$/time/x;

    move-result-object v4

    iget-object v6, v0, Lj$/time/zone/f;->g:Ljava/util/TimeZone;

    mul-long v12, v10, v18

    invoke-virtual {v6, v12, v13}, Ljava/util/TimeZone;->getOffset(J)I

    move-result v6

    invoke-static {v6}, Lj$/time/zone/f;->g(I)Lj$/time/x;

    move-result-object v7

    invoke-static {v10, v11, v7}, Lj$/time/zone/f;->c(JLj$/time/x;)I

    move-result v8

    if-ne v8, v1, :cond_bd

    array-length v8, v2

    add-int/2addr v8, v9

    invoke-static {v2, v8}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Lj$/time/zone/b;

    array-length v8, v2

    sub-int/2addr v8, v9

    new-instance v12, Lj$/time/zone/b;

    invoke-direct {v12, v10, v11, v4, v7}, Lj$/time/zone/b;-><init>(JLj$/time/x;Lj$/time/x;)V

    aput-object v12, v2, v8

    :cond_bd
    move v4, v6

    goto :goto_c1

    :cond_bf
    move-wide/from16 v10, v16

    :goto_c1
    move-wide/from16 v12, v18

    const-wide/16 v6, 0x1

    goto :goto_55

    :cond_c6
    const/16 v4, 0x77c

    if-gt v4, v1, :cond_d1

    if-ge v1, v5, :cond_d1

    iget-object v1, v0, Lj$/time/zone/f;->h:Lj$/util/concurrent/ConcurrentHashMap;

    invoke-interface {v1, v3, v2}, Ljava/util/concurrent/ConcurrentMap;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_d1
    return-object v2

    :cond_d2
    iget-object v2, v0, Lj$/time/zone/f;->f:[Lj$/time/zone/e;

    array-length v4, v2

    new-array v4, v4, [Lj$/time/zone/b;

    const/4 v6, 0x0

    :goto_d8
    array-length v7, v2

    if-ge v6, v7, :cond_19e

    aget-object v7, v2, v6

    iget-byte v10, v7, Lj$/time/zone/e;->b:B

    const-string v11, "month"

    if-gez v10, :cond_121

    iget-object v10, v7, Lj$/time/zone/e;->a:Lj$/time/l;

    sget-object v12, Lj$/time/chrono/t;->c:Lj$/time/chrono/t;

    int-to-long v13, v1

    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v13, v14}, Lj$/time/chrono/t;->j(J)Z

    move-result v12

    invoke-virtual {v10, v12}, Lj$/time/l;->D(Z)I

    move-result v12

    add-int/2addr v12, v9

    iget-byte v15, v7, Lj$/time/zone/e;->b:B

    add-int/2addr v12, v15

    sget-object v15, Lj$/time/f;->d:Lj$/time/f;

    sget-object v15, Lj$/time/temporal/a;->YEAR:Lj$/time/temporal/a;

    invoke-virtual {v15, v13, v14}, Lj$/time/temporal/a;->s(J)V

    invoke-static {v10, v11}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    sget-object v11, Lj$/time/temporal/a;->DAY_OF_MONTH:Lj$/time/temporal/a;

    int-to-long v13, v12

    invoke-virtual {v11, v13, v14}, Lj$/time/temporal/a;->s(J)V

    invoke-virtual {v10}, Lj$/time/l;->getValue()I

    move-result v10

    invoke-static {v1, v10, v12}, Lj$/time/f;->D(III)Lj$/time/f;

    move-result-object v10

    iget-object v11, v7, Lj$/time/zone/e;->c:Lj$/time/c;

    if-eqz v11, :cond_14d

    invoke-virtual {v11}, Lj$/time/c;->getValue()I

    move-result v11

    new-instance v12, Lj$/time/temporal/p;

    invoke-direct {v12, v11, v9}, Lj$/time/temporal/p;-><init>(II)V

    invoke-virtual {v10, v12}, Lj$/time/f;->S(Lj$/time/temporal/o;)Lj$/time/f;

    move-result-object v10

    goto :goto_14d

    :cond_121
    iget-object v12, v7, Lj$/time/zone/e;->a:Lj$/time/l;

    sget-object v13, Lj$/time/f;->d:Lj$/time/f;

    sget-object v13, Lj$/time/temporal/a;->YEAR:Lj$/time/temporal/a;

    int-to-long v14, v1

    invoke-virtual {v13, v14, v15}, Lj$/time/temporal/a;->s(J)V

    invoke-static {v12, v11}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    sget-object v11, Lj$/time/temporal/a;->DAY_OF_MONTH:Lj$/time/temporal/a;

    int-to-long v13, v10

    invoke-virtual {v11, v13, v14}, Lj$/time/temporal/a;->s(J)V

    invoke-virtual {v12}, Lj$/time/l;->getValue()I

    move-result v11

    invoke-static {v1, v11, v10}, Lj$/time/f;->D(III)Lj$/time/f;

    move-result-object v10

    iget-object v11, v7, Lj$/time/zone/e;->c:Lj$/time/c;

    if-eqz v11, :cond_14d

    invoke-virtual {v11}, Lj$/time/c;->getValue()I

    move-result v11

    new-instance v12, Lj$/time/temporal/p;

    invoke-direct {v12, v11, v8}, Lj$/time/temporal/p;-><init>(II)V

    invoke-virtual {v10, v12}, Lj$/time/f;->S(Lj$/time/temporal/o;)Lj$/time/f;

    move-result-object v10

    :cond_14d
    :goto_14d
    iget-boolean v11, v7, Lj$/time/zone/e;->e:Z

    if-eqz v11, :cond_158

    const-wide/16 v11, 0x1

    invoke-virtual {v10, v11, v12}, Lj$/time/f;->N(J)Lj$/time/f;

    move-result-object v10

    goto :goto_15a

    :cond_158
    const-wide/16 v11, 0x1

    :goto_15a
    iget-object v13, v7, Lj$/time/zone/e;->d:Lj$/time/j;

    invoke-static {v10, v13}, Lj$/time/h;->F(Lj$/time/f;Lj$/time/j;)Lj$/time/h;

    move-result-object v10

    iget-object v13, v7, Lj$/time/zone/e;->f:Lj$/time/zone/d;

    iget-object v14, v7, Lj$/time/zone/e;->g:Lj$/time/x;

    iget-object v15, v7, Lj$/time/zone/e;->h:Lj$/time/x;

    invoke-virtual {v13}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v16, Lj$/time/zone/c;->a:[I

    invoke-virtual {v13}, Ljava/lang/Enum;->ordinal()I

    move-result v13

    aget v13, v16, v13

    if-eq v13, v9, :cond_182

    const/4 v8, 0x2

    if-eq v13, v8, :cond_177

    goto :goto_18e

    :cond_177
    iget v8, v15, Lj$/time/x;->b:I

    iget v13, v14, Lj$/time/x;->b:I

    sub-int/2addr v8, v13

    int-to-long v13, v8

    invoke-virtual {v10, v13, v14}, Lj$/time/h;->I(J)Lj$/time/h;

    move-result-object v10

    goto :goto_18e

    :cond_182
    iget v8, v15, Lj$/time/x;->b:I

    sget-object v13, Lj$/time/x;->f:Lj$/time/x;

    iget v13, v13, Lj$/time/x;->b:I

    sub-int/2addr v8, v13

    int-to-long v13, v8

    invoke-virtual {v10, v13, v14}, Lj$/time/h;->I(J)Lj$/time/h;

    move-result-object v10

    :goto_18e
    new-instance v8, Lj$/time/zone/b;

    iget-object v13, v7, Lj$/time/zone/e;->h:Lj$/time/x;

    iget-object v7, v7, Lj$/time/zone/e;->i:Lj$/time/x;

    invoke-direct {v8, v10, v13, v7}, Lj$/time/zone/b;-><init>(Lj$/time/h;Lj$/time/x;Lj$/time/x;)V

    aput-object v8, v4, v6

    add-int/lit8 v6, v6, 0x1

    const/4 v8, 0x0

    goto/16 :goto_d8

    :cond_19e
    if-ge v1, v5, :cond_1a5

    iget-object v1, v0, Lj$/time/zone/f;->h:Lj$/util/concurrent/ConcurrentHashMap;

    invoke-interface {v1, v3, v4}, Ljava/util/concurrent/ConcurrentMap;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1a5
    return-object v4
.end method

.method public final d(Lj$/time/Instant;)Lj$/time/x;
    .registers 9

    iget-object v0, p0, Lj$/time/zone/f;->g:Ljava/util/TimeZone;

    if-eqz v0, :cond_11

    invoke-virtual {p1}, Lj$/time/Instant;->toEpochMilli()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/util/TimeZone;->getOffset(J)I

    move-result p1

    invoke-static {p1}, Lj$/time/zone/f;->g(I)Lj$/time/x;

    move-result-object p1

    return-object p1

    :cond_11
    iget-object v0, p0, Lj$/time/zone/f;->c:[J

    array-length v1, v0

    const/4 v2, 0x0

    if-nez v1, :cond_1c

    iget-object p1, p0, Lj$/time/zone/f;->b:[Lj$/time/x;

    aget-object p1, p1, v2

    return-object p1

    :cond_1c
    iget-wide v3, p1, Lj$/time/Instant;->a:J

    iget-object p1, p0, Lj$/time/zone/f;->f:[Lj$/time/zone/e;

    array-length p1, p1

    if-lez p1, :cond_50

    array-length p1, v0

    add-int/lit8 p1, p1, -0x1

    aget-wide v5, v0, p1

    cmp-long p1, v3, v5

    if-lez p1, :cond_50

    iget-object p1, p0, Lj$/time/zone/f;->e:[Lj$/time/x;

    array-length v0, p1

    add-int/lit8 v0, v0, -0x1

    aget-object p1, p1, v0

    invoke-static {v3, v4, p1}, Lj$/time/zone/f;->c(JLj$/time/x;)I

    move-result p1

    invoke-virtual {p0, p1}, Lj$/time/zone/f;->b(I)[Lj$/time/zone/b;

    move-result-object p1

    const/4 v0, 0x0

    :goto_3c
    array-length v1, p1

    if-ge v2, v1, :cond_4d

    aget-object v0, p1, v2

    iget-wide v5, v0, Lj$/time/zone/b;->a:J

    cmp-long v1, v3, v5

    if-gez v1, :cond_4a

    iget-object p1, v0, Lj$/time/zone/b;->c:Lj$/time/x;

    return-object p1

    :cond_4a
    add-int/lit8 v2, v2, 0x1

    goto :goto_3c

    :cond_4d
    iget-object p1, v0, Lj$/time/zone/b;->d:Lj$/time/x;

    return-object p1

    :cond_50
    invoke-static {v0, v3, v4}, Ljava/util/Arrays;->binarySearch([JJ)I

    move-result p1

    if-gez p1, :cond_59

    neg-int p1, p1

    add-int/lit8 p1, p1, -0x2

    :cond_59
    iget-object v0, p0, Lj$/time/zone/f;->e:[Lj$/time/x;

    add-int/lit8 p1, p1, 0x1

    aget-object p1, v0, p1

    return-object p1
.end method

.method public final e(Lj$/time/h;)Ljava/lang/Object;
    .registers 10

    iget-object v0, p0, Lj$/time/zone/f;->g:Ljava/util/TimeZone;

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-eqz v0, :cond_44

    iget-object v0, p1, Lj$/time/h;->a:Lj$/time/f;

    iget v0, v0, Lj$/time/f;->a:I

    invoke-virtual {p0, v0}, Lj$/time/zone/f;->b(I)[Lj$/time/zone/b;

    move-result-object v0

    array-length v3, v0

    if-nez v3, :cond_28

    iget-object v0, p0, Lj$/time/zone/f;->g:Ljava/util/TimeZone;

    iget-object v1, p0, Lj$/time/zone/f;->b:[Lj$/time/x;

    aget-object v1, v1, v2

    invoke-static {p1, v1}, Lj$/com/android/tools/r8/a;->s(Lj$/time/chrono/e;Lj$/time/x;)J

    move-result-wide v1

    const-wide/16 v3, 0x3e8

    mul-long v1, v1, v3

    invoke-virtual {v0, v1, v2}, Ljava/util/TimeZone;->getOffset(J)I

    move-result p1

    invoke-static {p1}, Lj$/time/zone/f;->g(I)Lj$/time/x;

    move-result-object p1

    return-object p1

    :cond_28
    array-length v3, v0

    :goto_29
    if-ge v2, v3, :cond_43

    aget-object v1, v0, v2

    invoke-static {p1, v1}, Lj$/time/zone/f;->a(Lj$/time/h;Lj$/time/zone/b;)Ljava/lang/Object;

    move-result-object v4

    instance-of v5, v4, Lj$/time/zone/b;

    if-nez v5, :cond_42

    iget-object v1, v1, Lj$/time/zone/b;->c:Lj$/time/x;

    invoke-virtual {v4, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3e

    goto :goto_42

    :cond_3e
    add-int/lit8 v2, v2, 0x1

    move-object v1, v4

    goto :goto_29

    :cond_42
    :goto_42
    return-object v4

    :cond_43
    return-object v1

    :cond_44
    iget-object v0, p0, Lj$/time/zone/f;->c:[J

    array-length v0, v0

    if-nez v0, :cond_4e

    iget-object p1, p0, Lj$/time/zone/f;->b:[Lj$/time/x;

    aget-object p1, p1, v2

    return-object p1

    :cond_4e
    iget-object v0, p0, Lj$/time/zone/f;->f:[Lj$/time/zone/e;

    array-length v0, v0

    if-lez v0, :cond_ac

    iget-object v0, p0, Lj$/time/zone/f;->d:[Lj$/time/h;

    array-length v3, v0

    add-int/lit8 v3, v3, -0x1

    aget-object v0, v0, v3

    if-eqz v0, :cond_66

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p1, v0}, Lj$/time/h;->C(Lj$/time/h;)I

    move-result v0

    if-lez v0, :cond_ac

    goto :goto_88

    :cond_66
    iget-object v3, p1, Lj$/time/h;->a:Lj$/time/f;

    invoke-virtual {v3}, Lj$/time/f;->x()J

    move-result-wide v3

    iget-object v5, v0, Lj$/time/h;->a:Lj$/time/f;

    invoke-virtual {v5}, Lj$/time/f;->x()J

    move-result-wide v5

    cmp-long v7, v3, v5

    if-gtz v7, :cond_88

    if-nez v7, :cond_ac

    iget-object v3, p1, Lj$/time/h;->b:Lj$/time/j;

    invoke-virtual {v3}, Lj$/time/j;->N()J

    move-result-wide v3

    iget-object v0, v0, Lj$/time/h;->b:Lj$/time/j;

    invoke-virtual {v0}, Lj$/time/j;->N()J

    move-result-wide v5

    cmp-long v0, v3, v5

    if-lez v0, :cond_ac

    :cond_88
    :goto_88
    iget-object v0, p1, Lj$/time/h;->a:Lj$/time/f;

    iget v0, v0, Lj$/time/f;->a:I

    invoke-virtual {p0, v0}, Lj$/time/zone/f;->b(I)[Lj$/time/zone/b;

    move-result-object v0

    array-length v3, v0

    :goto_91
    if-ge v2, v3, :cond_ab

    aget-object v1, v0, v2

    invoke-static {p1, v1}, Lj$/time/zone/f;->a(Lj$/time/h;Lj$/time/zone/b;)Ljava/lang/Object;

    move-result-object v4

    instance-of v5, v4, Lj$/time/zone/b;

    if-nez v5, :cond_aa

    iget-object v1, v1, Lj$/time/zone/b;->c:Lj$/time/x;

    invoke-virtual {v4, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_a6

    goto :goto_aa

    :cond_a6
    add-int/lit8 v2, v2, 0x1

    move-object v1, v4

    goto :goto_91

    :cond_aa
    :goto_aa
    return-object v4

    :cond_ab
    return-object v1

    :cond_ac
    iget-object v0, p0, Lj$/time/zone/f;->d:[Lj$/time/h;

    invoke-static {v0, p1}, Ljava/util/Arrays;->binarySearch([Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p1

    const/4 v0, -0x1

    if-ne p1, v0, :cond_ba

    iget-object p1, p0, Lj$/time/zone/f;->e:[Lj$/time/x;

    aget-object p1, p1, v2

    return-object p1

    :cond_ba
    if-gez p1, :cond_c0

    neg-int p1, p1

    add-int/lit8 p1, p1, -0x2

    goto :goto_d4

    :cond_c0
    iget-object v0, p0, Lj$/time/zone/f;->d:[Lj$/time/h;

    array-length v1, v0

    add-int/lit8 v1, v1, -0x1

    if-ge p1, v1, :cond_d4

    aget-object v1, v0, p1

    add-int/lit8 v2, p1, 0x1

    aget-object v0, v0, v2

    invoke-virtual {v1, v0}, Lj$/time/h;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d4

    move p1, v2

    :cond_d4
    :goto_d4
    and-int/lit8 v0, p1, 0x1

    if-nez v0, :cond_fc

    iget-object v0, p0, Lj$/time/zone/f;->d:[Lj$/time/h;

    aget-object v1, v0, p1

    add-int/lit8 v2, p1, 0x1

    aget-object v0, v0, v2

    iget-object v2, p0, Lj$/time/zone/f;->e:[Lj$/time/x;

    div-int/lit8 p1, p1, 0x2

    aget-object v3, v2, p1

    add-int/lit8 p1, p1, 0x1

    aget-object p1, v2, p1

    iget v2, p1, Lj$/time/x;->b:I

    iget v4, v3, Lj$/time/x;->b:I

    if-le v2, v4, :cond_f6

    new-instance v0, Lj$/time/zone/b;

    invoke-direct {v0, v1, v3, p1}, Lj$/time/zone/b;-><init>(Lj$/time/h;Lj$/time/x;Lj$/time/x;)V

    return-object v0

    :cond_f6
    new-instance v1, Lj$/time/zone/b;

    invoke-direct {v1, v0, v3, p1}, Lj$/time/zone/b;-><init>(Lj$/time/h;Lj$/time/x;Lj$/time/x;)V

    return-object v1

    :cond_fc
    iget-object v0, p0, Lj$/time/zone/f;->e:[Lj$/time/x;

    div-int/lit8 p1, p1, 0x2

    add-int/lit8 p1, p1, 0x1

    aget-object p1, v0, p1

    return-object p1
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lj$/time/zone/f;

    const/4 v2, 0x0

    if-eqz v1, :cond_48

    check-cast p1, Lj$/time/zone/f;

    iget-object v1, p0, Lj$/time/zone/f;->g:Ljava/util/TimeZone;

    iget-object v3, p1, Lj$/time/zone/f;->g:Ljava/util/TimeZone;

    invoke-static {v1, v3}, Lj$/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_48

    iget-object v1, p0, Lj$/time/zone/f;->a:[J

    iget-object v3, p1, Lj$/time/zone/f;->a:[J

    invoke-static {v1, v3}, Ljava/util/Arrays;->equals([J[J)Z

    move-result v1

    if-eqz v1, :cond_48

    iget-object v1, p0, Lj$/time/zone/f;->b:[Lj$/time/x;

    iget-object v3, p1, Lj$/time/zone/f;->b:[Lj$/time/x;

    invoke-static {v1, v3}, Ljava/util/Arrays;->equals([Ljava/lang/Object;[Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_48

    iget-object v1, p0, Lj$/time/zone/f;->c:[J

    iget-object v3, p1, Lj$/time/zone/f;->c:[J

    invoke-static {v1, v3}, Ljava/util/Arrays;->equals([J[J)Z

    move-result v1

    if-eqz v1, :cond_48

    iget-object v1, p0, Lj$/time/zone/f;->e:[Lj$/time/x;

    iget-object v3, p1, Lj$/time/zone/f;->e:[Lj$/time/x;

    invoke-static {v1, v3}, Ljava/util/Arrays;->equals([Ljava/lang/Object;[Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_48

    iget-object v1, p0, Lj$/time/zone/f;->f:[Lj$/time/zone/e;

    iget-object p1, p1, Lj$/time/zone/f;->f:[Lj$/time/zone/e;

    invoke-static {v1, p1}, Ljava/util/Arrays;->equals([Ljava/lang/Object;[Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_48

    return v0

    :cond_48
    return v2
.end method

.method public final f(Lj$/time/h;)Ljava/util/List;
    .registers 6

    invoke-virtual {p0, p1}, Lj$/time/zone/f;->e(Lj$/time/h;)Ljava/lang/Object;

    move-result-object p1

    instance-of v0, p1, Lj$/time/zone/b;

    if-eqz v0, :cond_38

    check-cast p1, Lj$/time/zone/b;

    invoke-virtual {p1}, Lj$/time/zone/b;->i()Z

    move-result v0

    if-eqz v0, :cond_13

    sget-object p1, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    return-object p1

    :cond_13
    iget-object v0, p1, Lj$/time/zone/b;->c:Lj$/time/x;

    iget-object p1, p1, Lj$/time/zone/b;->d:Lj$/time/x;

    const/4 v1, 0x2

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const/4 v0, 0x1

    aput-object p1, v2, v0

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1, v1}, Ljava/util/ArrayList;-><init>(I)V

    :goto_25
    if-ge v3, v1, :cond_33

    aget-object v0, v2, v3

    invoke-static {v0}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_25

    :cond_33
    invoke-static {p1}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    return-object p1

    :cond_38
    check-cast p1, Lj$/time/x;

    invoke-static {p1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public final hashCode()I
    .registers 3

    iget-object v0, p0, Lj$/time/zone/f;->g:Ljava/util/TimeZone;

    invoke-static {v0}, Lj$/util/Objects;->hashCode(Ljava/lang/Object;)I

    move-result v0

    iget-object v1, p0, Lj$/time/zone/f;->a:[J

    invoke-static {v1}, Ljava/util/Arrays;->hashCode([J)I

    move-result v1

    xor-int/2addr v0, v1

    iget-object v1, p0, Lj$/time/zone/f;->b:[Lj$/time/x;

    invoke-static {v1}, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I

    move-result v1

    xor-int/2addr v0, v1

    iget-object v1, p0, Lj$/time/zone/f;->c:[J

    invoke-static {v1}, Ljava/util/Arrays;->hashCode([J)I

    move-result v1

    xor-int/2addr v0, v1

    iget-object v1, p0, Lj$/time/zone/f;->e:[Lj$/time/x;

    invoke-static {v1}, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I

    move-result v1

    xor-int/2addr v0, v1

    iget-object v1, p0, Lj$/time/zone/f;->f:[Lj$/time/zone/e;

    invoke-static {v1}, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I

    move-result v1

    xor-int/2addr v0, v1

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 5

    iget-object v0, p0, Lj$/time/zone/f;->g:Ljava/util/TimeZone;

    const-string v1, "]"

    if-eqz v0, :cond_1c

    invoke-virtual {v0}, Ljava/util/TimeZone;->getID()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "ZoneRules[timeZone="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_1c
    iget-object v0, p0, Lj$/time/zone/f;->b:[Lj$/time/x;

    array-length v2, v0

    add-int/lit8 v2, v2, -0x1

    aget-object v0, v0, v2

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "ZoneRules[currentStandardOffset="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class j$.time.temporal.p (j$.time.temporal.p)
.class public final synthetic Lj$/time/temporal/p;
.super Ljava/lang/Object;

# interfaces
.implements Lj$/time/temporal/o;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:I


# direct methods
.method public synthetic constructor <init>(II)V
    .registers 3

    iput p2, p0, Lj$/time/temporal/p;->a:I

    iput p1, p0, Lj$/time/temporal/p;->b:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final o(Lj$/time/temporal/m;)Lj$/time/temporal/m;
    .registers 5

    iget v0, p0, Lj$/time/temporal/p;->a:I

    packed-switch v0, :pswitch_data_3c

    sget-object v0, Lj$/time/temporal/a;->DAY_OF_WEEK:Lj$/time/temporal/a;

    invoke-interface {p1, v0}, Lj$/time/temporal/n;->i(Lj$/time/temporal/q;)I

    move-result v0

    iget v1, p0, Lj$/time/temporal/p;->b:I

    if-ne v0, v1, :cond_10

    goto :goto_1f

    :cond_10
    sub-int/2addr v1, v0

    if-ltz v1, :cond_17

    rsub-int/lit8 v0, v1, 0x7

    :goto_15
    int-to-long v0, v0

    goto :goto_19

    :cond_17
    neg-int v0, v1

    goto :goto_15

    :goto_19
    sget-object v2, Lj$/time/temporal/b;->DAYS:Lj$/time/temporal/b;

    invoke-interface {p1, v0, v1, v2}, Lj$/time/temporal/m;->s(JLj$/time/temporal/b;)Lj$/time/temporal/m;

    move-result-object p1

    :goto_1f
    return-object p1

    :pswitch_20
    sget-object v0, Lj$/time/temporal/a;->DAY_OF_WEEK:Lj$/time/temporal/a;

    invoke-interface {p1, v0}, Lj$/time/temporal/n;->i(Lj$/time/temporal/q;)I

    move-result v0

    iget v1, p0, Lj$/time/temporal/p;->b:I

    if-ne v0, v1, :cond_2b

    goto :goto_3a

    :cond_2b
    sub-int/2addr v0, v1

    if-ltz v0, :cond_32

    rsub-int/lit8 v0, v0, 0x7

    :goto_30
    int-to-long v0, v0

    goto :goto_34

    :cond_32
    neg-int v0, v0

    goto :goto_30

    :goto_34
    sget-object v2, Lj$/time/temporal/b;->DAYS:Lj$/time/temporal/b;

    invoke-interface {p1, v0, v1, v2}, Lj$/time/temporal/m;->d(JLj$/time/temporal/s;)Lj$/time/temporal/m;

    move-result-object p1

    :goto_3a
    return-object p1

    nop

    :pswitch_data_3c
    .packed-switch 0x0
        :pswitch_20
    .end packed-switch
.end method
