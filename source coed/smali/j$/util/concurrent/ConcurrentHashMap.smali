###### Class j$.util.concurrent.ConcurrentHashMap (j$.util.concurrent.ConcurrentHashMap)
.class public Lj$/util/concurrent/ConcurrentHashMap;
.super Ljava/util/AbstractMap;

# interfaces
.implements Ljava/util/concurrent/ConcurrentMap;
.implements Ljava/io/Serializable;
.implements Lj$/util/concurrent/u;


# static fields
.field public static final g:I

.field public static final h:Lj$/sun/misc/a;

.field public static final i:J

.field public static final j:J

.field public static final k:J

.field public static final l:J

.field public static final m:J

.field public static final n:I

.field public static final o:I

.field private static final serialPersistentFields:[Ljava/io/ObjectStreamField;

.field private static final serialVersionUID:J = 0x6499de129d87293dL


# instance fields
.field public volatile transient a:[Lj$/util/concurrent/l;

.field public volatile transient b:[Lj$/util/concurrent/l;

.field private volatile transient baseCount:J

.field public volatile transient c:[Lj$/util/concurrent/c;

.field private volatile transient cellsBusy:I

.field public transient d:Lj$/util/concurrent/i;

.field public transient e:Lj$/util/concurrent/s;

.field public transient f:Lj$/util/concurrent/e;

.field private volatile transient sizeCtl:I

.field private volatile transient transferIndex:I


# direct methods
.method static constructor <clinit>()V
    .registers 4

    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Runtime;->availableProcessors()I

    move-result v0

    sput v0, Lj$/util/concurrent/ConcurrentHashMap;->g:I

    const/4 v0, 0x3

    new-array v0, v0, [Ljava/io/ObjectStreamField;

    new-instance v1, Ljava/io/ObjectStreamField;

    const-string v2, "segments"

    const-class v3, [Lj$/util/concurrent/n;

    invoke-direct {v1, v2, v3}, Ljava/io/ObjectStreamField;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    const/4 v2, 0x0

    aput-object v1, v0, v2

    new-instance v1, Ljava/io/ObjectStreamField;

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const-string v3, "segmentMask"

    invoke-direct {v1, v3, v2}, Ljava/io/ObjectStreamField;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    const/4 v3, 0x1

    aput-object v1, v0, v3

    new-instance v1, Ljava/io/ObjectStreamField;

    const-string v3, "segmentShift"

    invoke-direct {v1, v3, v2}, Ljava/io/ObjectStreamField;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    const/4 v2, 0x2

    aput-object v1, v0, v2

    sput-object v0, Lj$/util/concurrent/ConcurrentHashMap;->serialPersistentFields:[Ljava/io/ObjectStreamField;

    sget-object v0, Lj$/sun/misc/a;->b:Lj$/sun/misc/a;

    sput-object v0, Lj$/util/concurrent/ConcurrentHashMap;->h:Lj$/sun/misc/a;

    const-class v1, Lj$/util/concurrent/ConcurrentHashMap;

    const-string v2, "sizeCtl"

    invoke-virtual {v0, v1, v2}, Lj$/sun/misc/a;->h(Ljava/lang/Class;Ljava/lang/String;)J

    move-result-wide v1

    sput-wide v1, Lj$/util/concurrent/ConcurrentHashMap;->i:J

    const-class v1, Lj$/util/concurrent/ConcurrentHashMap;

    const-string v2, "transferIndex"

    invoke-virtual {v0, v1, v2}, Lj$/sun/misc/a;->h(Ljava/lang/Class;Ljava/lang/String;)J

    move-result-wide v1

    sput-wide v1, Lj$/util/concurrent/ConcurrentHashMap;->j:J

    const-class v1, Lj$/util/concurrent/ConcurrentHashMap;

    const-string v2, "baseCount"

    invoke-virtual {v0, v1, v2}, Lj$/sun/misc/a;->h(Ljava/lang/Class;Ljava/lang/String;)J

    move-result-wide v1

    sput-wide v1, Lj$/util/concurrent/ConcurrentHashMap;->k:J

    const-class v1, Lj$/util/concurrent/ConcurrentHashMap;

    const-string v2, "cellsBusy"

    invoke-virtual {v0, v1, v2}, Lj$/sun/misc/a;->h(Ljava/lang/Class;Ljava/lang/String;)J

    move-result-wide v1

    sput-wide v1, Lj$/util/concurrent/ConcurrentHashMap;->l:J

    const-class v1, Lj$/util/concurrent/c;

    const-string v2, "value"

    invoke-virtual {v0, v1, v2}, Lj$/sun/misc/a;->h(Ljava/lang/Class;Ljava/lang/String;)J

    move-result-wide v1

    sput-wide v1, Lj$/util/concurrent/ConcurrentHashMap;->m:J

    const-class v1, [Lj$/util/concurrent/l;

    invoke-virtual {v0, v1}, Lj$/sun/misc/a;->a(Ljava/lang/Class;)I

    move-result v1

    sput v1, Lj$/util/concurrent/ConcurrentHashMap;->n:I

    const-class v1, [Lj$/util/concurrent/l;

    invoke-virtual {v0, v1}, Lj$/sun/misc/a;->b(Ljava/lang/Class;)I

    move-result v0

    add-int/lit8 v1, v0, -0x1

    and-int/2addr v1, v0

    if-nez v1, :cond_87

    invoke-static {v0}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v0

    rsub-int/lit8 v0, v0, 0x1f

    sput v0, Lj$/util/concurrent/ConcurrentHashMap;->o:I

    const-class v0, Ljava/util/concurrent/locks/LockSupport;

    const-class v0, Lj$/util/concurrent/m;

    return-void

    :cond_87
    new-instance v0, Ljava/lang/ExceptionInInitializerError;

    const-string v1, "array index scale not a power of two"

    invoke-direct {v0, v1}, Ljava/lang/ExceptionInInitializerError;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/util/AbstractMap;-><init>()V

    return-void
.end method

.method public constructor <init>(I)V
    .registers 4

    const/high16 v0, 0x3f400000    # 0.75f

    const/4 v1, 0x1

    invoke-direct {p0, p1, v0, v1}, Lj$/util/concurrent/ConcurrentHashMap;-><init>(IFI)V

    return-void
.end method

.method public constructor <init>(IFI)V
    .registers 6

    invoke-direct {p0}, Ljava/util/AbstractMap;-><init>()V

    const/4 v0, 0x0

    cmpl-float v0, p2, v0

    if-lez v0, :cond_29

    if-ltz p1, :cond_29

    if-lez p3, :cond_29

    if-ge p1, p3, :cond_f

    move p1, p3

    :cond_f
    int-to-long v0, p1

    long-to-float p1, v0

    div-float/2addr p1, p2

    float-to-double p1, p1

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    add-double/2addr p1, v0

    double-to-long p1, p1

    const-wide/32 v0, 0x40000000

    cmp-long p3, p1, v0

    if-ltz p3, :cond_21

    const/high16 p1, 0x40000000    # 2.0f

    goto :goto_26

    :cond_21
    long-to-int p2, p1

    invoke-static {p2}, Lj$/util/concurrent/ConcurrentHashMap;->l(I)I

    move-result p1

    :goto_26
    iput p1, p0, Lj$/util/concurrent/ConcurrentHashMap;->sizeCtl:I

    return-void

    :cond_29
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1
.end method

.method public constructor <init>(Ljava/util/Map;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "+TK;+TV;>;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/util/AbstractMap;-><init>()V

    const/16 v0, 0x10

    iput v0, p0, Lj$/util/concurrent/ConcurrentHashMap;->sizeCtl:I

    invoke-virtual {p0, p1}, Lj$/util/concurrent/ConcurrentHashMap;->putAll(Ljava/util/Map;)V

    return-void
.end method

.method public static final b([Lj$/util/concurrent/l;ILj$/util/concurrent/l;)Z
    .registers 8

    sget-object v0, Lj$/util/concurrent/ConcurrentHashMap;->h:Lj$/sun/misc/a;

    int-to-long v1, p1

    sget p1, Lj$/util/concurrent/ConcurrentHashMap;->o:I

    shl-long/2addr v1, p1

    sget p1, Lj$/util/concurrent/ConcurrentHashMap;->n:I

    int-to-long v3, p1

    add-long/2addr v1, v3

    iget-object p1, v0, Lj$/sun/misc/a;->a:Lsun/misc/Unsafe;

    invoke-static {p1, p0, v1, v2, p2}, Lj$/com/android/tools/r8/a;->y(Lsun/misc/Unsafe;Ljava/lang/Object;JLj$/util/concurrent/l;)Z

    move-result p0

    return p0
.end method

.method public static c(Ljava/lang/Object;)Ljava/lang/Class;
    .registers 8

    instance-of v0, p0, Ljava/lang/Comparable;

    if-eqz v0, :cond_3a

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    const-class v0, Ljava/lang/String;

    if-ne p0, v0, :cond_d

    goto :goto_36

    :cond_d
    invoke-virtual {p0}, Ljava/lang/Class;->getGenericInterfaces()[Ljava/lang/reflect/Type;

    move-result-object v0

    if-eqz v0, :cond_3a

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_16
    if-ge v3, v1, :cond_3a

    aget-object v4, v0, v3

    instance-of v5, v4, Ljava/lang/reflect/ParameterizedType;

    if-eqz v5, :cond_37

    check-cast v4, Ljava/lang/reflect/ParameterizedType;

    invoke-interface {v4}, Ljava/lang/reflect/ParameterizedType;->getRawType()Ljava/lang/reflect/Type;

    move-result-object v5

    const-class v6, Ljava/lang/Comparable;

    if-ne v5, v6, :cond_37

    invoke-interface {v4}, Ljava/lang/reflect/ParameterizedType;->getActualTypeArguments()[Ljava/lang/reflect/Type;

    move-result-object v4

    if-eqz v4, :cond_37

    array-length v5, v4

    const/4 v6, 0x1

    if-ne v5, v6, :cond_37

    aget-object v4, v4, v2

    if-ne v4, p0, :cond_37

    :goto_36
    return-object p0

    :cond_37
    add-int/lit8 v3, v3, 0x1

    goto :goto_16

    :cond_3a
    const/4 p0, 0x0

    return-object p0
.end method

.method public static final h([Lj$/util/concurrent/l;ILj$/util/concurrent/l;)V
    .registers 8

    sget-object v0, Lj$/util/concurrent/ConcurrentHashMap;->h:Lj$/sun/misc/a;

    int-to-long v1, p1

    sget p1, Lj$/util/concurrent/ConcurrentHashMap;->o:I

    shl-long/2addr v1, p1

    sget p1, Lj$/util/concurrent/ConcurrentHashMap;->n:I

    int-to-long v3, p1

    add-long/2addr v1, v3

    invoke-virtual {v0, p0, v1, v2, p2}, Lj$/sun/misc/a;->j(Ljava/lang/Object;JLj$/util/concurrent/l;)V

    return-void
.end method

.method public static final i(I)I
    .registers 2

    ushr-int/lit8 v0, p0, 0x10

    xor-int/2addr p0, v0

    const v0, 0x7fffffff

    and-int/2addr p0, v0

    return p0
.end method

.method public static final k([Lj$/util/concurrent/l;I)Lj$/util/concurrent/l;
    .registers 7

    sget-object v0, Lj$/util/concurrent/ConcurrentHashMap;->h:Lj$/sun/misc/a;

    int-to-long v1, p1

    sget p1, Lj$/util/concurrent/ConcurrentHashMap;->o:I

    shl-long/2addr v1, p1

    sget p1, Lj$/util/concurrent/ConcurrentHashMap;->n:I

    int-to-long v3, p1

    add-long/2addr v1, v3

    invoke-virtual {v0, p0, v1, v2}, Lj$/sun/misc/a;->f(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lj$/util/concurrent/l;

    return-object p0
.end method

.method public static final l(I)I
    .registers 3

    const/4 v0, 0x1

    sub-int/2addr p0, v0

    invoke-static {p0}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result p0

    const/4 v1, -0x1

    ushr-int p0, v1, p0

    if-gez p0, :cond_c

    return v0

    :cond_c
    const/high16 v1, 0x40000000    # 2.0f

    if-lt p0, v1, :cond_11

    return v1

    :cond_11
    add-int/2addr p0, v0

    return p0
.end method

.method public static p(Lj$/util/concurrent/r;)Lj$/util/concurrent/l;
    .registers 7

    const/4 v0, 0x0

    move-object v1, v0

    :goto_2
    if-eqz p0, :cond_19

    new-instance v2, Lj$/util/concurrent/l;

    iget v3, p0, Lj$/util/concurrent/l;->a:I

    iget-object v4, p0, Lj$/util/concurrent/l;->b:Ljava/lang/Object;

    iget-object v5, p0, Lj$/util/concurrent/l;->c:Ljava/lang/Object;

    invoke-direct {v2, v3, v4, v5}, Lj$/util/concurrent/l;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    if-nez v1, :cond_13

    move-object v0, v2

    goto :goto_15

    :cond_13
    iput-object v2, v1, Lj$/util/concurrent/l;->d:Lj$/util/concurrent/l;

    :goto_15
    iget-object p0, p0, Lj$/util/concurrent/l;->d:Lj$/util/concurrent/l;

    move-object v1, v2

    goto :goto_2

    :cond_19
    return-object v0
.end method

.method private readObject(Ljava/io/ObjectInputStream;)V
    .registers 26

    move-object/from16 v0, p0

    const/4 v1, -0x1

    iput v1, v0, Lj$/util/concurrent/ConcurrentHashMap;->sizeCtl:I

    invoke-virtual/range {p1 .. p1}, Ljava/io/ObjectInputStream;->defaultReadObject()V

    const-wide/16 v1, 0x0

    move-wide v4, v1

    const/4 v6, 0x0

    :goto_c
    invoke-virtual/range {p1 .. p1}, Ljava/io/ObjectInputStream;->readObject()Ljava/lang/Object;

    move-result-object v7

    invoke-virtual/range {p1 .. p1}, Ljava/io/ObjectInputStream;->readObject()Ljava/lang/Object;

    move-result-object v8

    const-wide/16 v9, 0x1

    if-eqz v7, :cond_2a

    if-eqz v8, :cond_2a

    new-instance v11, Lj$/util/concurrent/l;

    invoke-virtual {v7}, Ljava/lang/Object;->hashCode()I

    move-result v12

    invoke-static {v12}, Lj$/util/concurrent/ConcurrentHashMap;->i(I)I

    move-result v12

    invoke-direct {v11, v12, v7, v8, v6}, Lj$/util/concurrent/l;-><init>(ILjava/lang/Object;Ljava/lang/Object;Lj$/util/concurrent/l;)V

    add-long/2addr v4, v9

    move-object v6, v11

    goto :goto_c

    :cond_2a
    const/4 v7, 0x0

    cmp-long v8, v4, v1

    if-nez v8, :cond_32

    iput v7, v0, Lj$/util/concurrent/ConcurrentHashMap;->sizeCtl:I

    return-void

    :cond_32
    long-to-float v4, v4

    const/high16 v5, 0x3f400000    # 0.75f

    div-float/2addr v4, v5

    float-to-double v4, v4

    const-wide/high16 v11, 0x3ff0000000000000L    # 1.0

    add-double/2addr v4, v11

    double-to-long v4, v4

    const-wide/32 v11, 0x40000000

    cmp-long v8, v4, v11

    if-ltz v8, :cond_45

    const/high16 v4, 0x40000000    # 2.0f

    goto :goto_4a

    :cond_45
    long-to-int v5, v4

    invoke-static {v5}, Lj$/util/concurrent/ConcurrentHashMap;->l(I)I

    move-result v4

    :goto_4a
    new-array v5, v4, [Lj$/util/concurrent/l;

    add-int/lit8 v8, v4, -0x1

    :goto_4e
    if-eqz v6, :cond_de

    iget-object v11, v6, Lj$/util/concurrent/l;->d:Lj$/util/concurrent/l;

    iget v12, v6, Lj$/util/concurrent/l;->a:I

    and-int v13, v12, v8

    invoke-static {v5, v13}, Lj$/util/concurrent/ConcurrentHashMap;->k([Lj$/util/concurrent/l;I)Lj$/util/concurrent/l;

    move-result-object v14

    const/4 v15, 0x1

    if-nez v14, :cond_61

    move-wide/from16 v16, v9

    goto/16 :goto_cf

    :cond_61
    iget-object v3, v6, Lj$/util/concurrent/l;->b:Ljava/lang/Object;

    iget v7, v14, Lj$/util/concurrent/l;->a:I

    if-gez v7, :cond_77

    move-object v7, v14

    check-cast v7, Lj$/util/concurrent/q;

    iget-object v15, v6, Lj$/util/concurrent/l;->c:Ljava/lang/Object;

    invoke-virtual {v7, v12, v3, v15}, Lj$/util/concurrent/q;->e(ILjava/lang/Object;Ljava/lang/Object;)Lj$/util/concurrent/r;

    move-result-object v3

    if-nez v3, :cond_73

    add-long/2addr v1, v9

    :cond_73
    move-wide/from16 v16, v9

    :goto_75
    const/4 v15, 0x0

    goto :goto_cf

    :cond_77
    move-wide/from16 v16, v9

    move-object v7, v14

    const/4 v9, 0x0

    :goto_7b
    if-eqz v7, :cond_94

    iget v10, v7, Lj$/util/concurrent/l;->a:I

    if-ne v10, v12, :cond_8f

    iget-object v10, v7, Lj$/util/concurrent/l;->b:Ljava/lang/Object;

    if-eq v10, v3, :cond_8d

    if-eqz v10, :cond_8f

    invoke-virtual {v3, v10}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_8f

    :cond_8d
    const/4 v15, 0x0

    goto :goto_94

    :cond_8f
    add-int/lit8 v9, v9, 0x1

    iget-object v7, v7, Lj$/util/concurrent/l;->d:Lj$/util/concurrent/l;

    goto :goto_7b

    :cond_94
    :goto_94
    if-eqz v15, :cond_cf

    const/16 v3, 0x8

    if-lt v9, v3, :cond_cf

    add-long v1, v1, v16

    iput-object v14, v6, Lj$/util/concurrent/l;->d:Lj$/util/concurrent/l;

    move-object v3, v6

    const/4 v7, 0x0

    const/4 v9, 0x0

    :goto_a1
    if-eqz v3, :cond_c6

    new-instance v18, Lj$/util/concurrent/r;

    iget v10, v3, Lj$/util/concurrent/l;->a:I

    iget-object v12, v3, Lj$/util/concurrent/l;->b:Ljava/lang/Object;

    iget-object v15, v3, Lj$/util/concurrent/l;->c:Ljava/lang/Object;

    const/16 v22, 0x0

    const/16 v23, 0x0

    move/from16 v19, v10

    move-object/from16 v20, v12

    move-object/from16 v21, v15

    invoke-direct/range {v18 .. v23}, Lj$/util/concurrent/r;-><init>(ILjava/lang/Object;Ljava/lang/Object;Lj$/util/concurrent/l;Lj$/util/concurrent/r;)V

    move-object/from16 v10, v18

    iput-object v9, v10, Lj$/util/concurrent/r;->h:Lj$/util/concurrent/r;

    if-nez v9, :cond_c0

    move-object v7, v10

    goto :goto_c2

    :cond_c0
    iput-object v10, v9, Lj$/util/concurrent/l;->d:Lj$/util/concurrent/l;

    :goto_c2
    iget-object v3, v3, Lj$/util/concurrent/l;->d:Lj$/util/concurrent/l;

    move-object v9, v10

    goto :goto_a1

    :cond_c6
    new-instance v3, Lj$/util/concurrent/q;

    invoke-direct {v3, v7}, Lj$/util/concurrent/q;-><init>(Lj$/util/concurrent/r;)V

    invoke-static {v5, v13, v3}, Lj$/util/concurrent/ConcurrentHashMap;->h([Lj$/util/concurrent/l;ILj$/util/concurrent/l;)V

    goto :goto_75

    :cond_cf
    :goto_cf
    if-eqz v15, :cond_d8

    add-long v1, v1, v16

    iput-object v14, v6, Lj$/util/concurrent/l;->d:Lj$/util/concurrent/l;

    invoke-static {v5, v13, v6}, Lj$/util/concurrent/ConcurrentHashMap;->h([Lj$/util/concurrent/l;ILj$/util/concurrent/l;)V

    :cond_d8
    move-object v6, v11

    move-wide/from16 v9, v16

    const/4 v7, 0x0

    goto/16 :goto_4e

    :cond_de
    iput-object v5, v0, Lj$/util/concurrent/ConcurrentHashMap;->a:[Lj$/util/concurrent/l;

    ushr-int/lit8 v3, v4, 0x2

    sub-int/2addr v4, v3

    iput v4, v0, Lj$/util/concurrent/ConcurrentHashMap;->sizeCtl:I

    iput-wide v1, v0, Lj$/util/concurrent/ConcurrentHashMap;->baseCount:J

    return-void
.end method

.method private writeObject(Ljava/io/ObjectOutputStream;)V
    .registers 9

    const/4 v0, 0x0

    const/4 v1, 0x1

    const/4 v2, 0x1

    const/4 v3, 0x0

    :goto_4
    const/16 v4, 0x10

    if-ge v2, v4, :cond_d

    add-int/lit8 v3, v3, 0x1

    shl-int/lit8 v2, v2, 0x1

    goto :goto_4

    :cond_d
    rsub-int/lit8 v3, v3, 0x20

    sub-int/2addr v2, v1

    new-array v1, v4, [Lj$/util/concurrent/n;

    const/4 v5, 0x0

    :goto_13
    if-ge v5, v4, :cond_1f

    new-instance v6, Lj$/util/concurrent/n;

    invoke-direct {v6}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    aput-object v6, v1, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_13

    :cond_1f
    invoke-virtual {p1}, Ljava/io/ObjectOutputStream;->putFields()Ljava/io/ObjectOutputStream$PutField;

    move-result-object v4

    const-string v5, "segments"

    invoke-virtual {v4, v5, v1}, Ljava/io/ObjectOutputStream$PutField;->put(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v1, "segmentShift"

    invoke-virtual {v4, v1, v3}, Ljava/io/ObjectOutputStream$PutField;->put(Ljava/lang/String;I)V

    const-string v1, "segmentMask"

    invoke-virtual {v4, v1, v2}, Ljava/io/ObjectOutputStream$PutField;->put(Ljava/lang/String;I)V

    invoke-virtual {p1}, Ljava/io/ObjectOutputStream;->writeFields()V

    iget-object v1, p0, Lj$/util/concurrent/ConcurrentHashMap;->a:[Lj$/util/concurrent/l;

    if-eqz v1, :cond_51

    new-instance v2, Lj$/util/concurrent/p;

    array-length v3, v1

    array-length v4, v1

    invoke-direct {v2, v1, v3, v0, v4}, Lj$/util/concurrent/p;-><init>([Lj$/util/concurrent/l;III)V

    :goto_40
    invoke-virtual {v2}, Lj$/util/concurrent/p;->a()Lj$/util/concurrent/l;

    move-result-object v0

    if-eqz v0, :cond_51

    iget-object v1, v0, Lj$/util/concurrent/l;->b:Ljava/lang/Object;

    invoke-virtual {p1, v1}, Ljava/io/ObjectOutputStream;->writeObject(Ljava/lang/Object;)V

    iget-object v0, v0, Lj$/util/concurrent/l;->c:Ljava/lang/Object;

    invoke-virtual {p1, v0}, Ljava/io/ObjectOutputStream;->writeObject(Ljava/lang/Object;)V

    goto :goto_40

    :cond_51
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ljava/io/ObjectOutputStream;->writeObject(Ljava/lang/Object;)V

    invoke-virtual {p1, v0}, Ljava/io/ObjectOutputStream;->writeObject(Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public final a(JI)V
    .registers 28

    move-object/from16 v1, p0

    move-wide/from16 v8, p1

    move/from16 v10, p3

    iget-object v11, v1, Lj$/util/concurrent/ConcurrentHashMap;->c:[Lj$/util/concurrent/c;

    const/4 v12, 0x2

    if-nez v11, :cond_19

    sget-object v0, Lj$/util/concurrent/ConcurrentHashMap;->h:Lj$/sun/misc/a;

    sget-wide v2, Lj$/util/concurrent/ConcurrentHashMap;->k:J

    iget-wide v4, v1, Lj$/util/concurrent/ConcurrentHashMap;->baseCount:J

    add-long v6, v4, v8

    invoke-virtual/range {v0 .. v7}, Lj$/sun/misc/a;->d(Ljava/lang/Object;JJJ)Z

    move-result v0

    if-nez v0, :cond_48

    :cond_19
    const/4 v13, 0x1

    if-eqz v11, :cond_a4

    array-length v0, v11

    sub-int/2addr v0, v13

    if-ltz v0, :cond_a4

    sget-object v2, Lj$/util/concurrent/ThreadLocalRandom;->f:Lj$/util/concurrent/v;

    invoke-virtual {v2}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lj$/util/concurrent/ThreadLocalRandom;

    iget v2, v2, Lj$/util/concurrent/ThreadLocalRandom;->b:I

    and-int/2addr v0, v2

    aget-object v15, v11, v0

    if-eqz v15, :cond_a4

    sget-object v14, Lj$/util/concurrent/ConcurrentHashMap;->h:Lj$/sun/misc/a;

    sget-wide v16, Lj$/util/concurrent/ConcurrentHashMap;->m:J

    iget-wide v2, v15, Lj$/util/concurrent/c;->value:J

    add-long v20, v2, v8

    move-wide/from16 v18, v2

    invoke-virtual/range {v14 .. v21}, Lj$/sun/misc/a;->d(Ljava/lang/Object;JJJ)Z

    move-result v0

    if-nez v0, :cond_40

    goto :goto_a5

    :cond_40
    if-gt v10, v13, :cond_44

    goto/16 :goto_1aa

    :cond_44
    invoke-virtual {v1}, Lj$/util/concurrent/ConcurrentHashMap;->j()J

    move-result-wide v6

    :cond_48
    if-ltz v10, :cond_1aa

    :goto_4a
    iget v4, v1, Lj$/util/concurrent/ConcurrentHashMap;->sizeCtl:I

    int-to-long v2, v4

    cmp-long v0, v6, v2

    if-ltz v0, :cond_1aa

    iget-object v6, v1, Lj$/util/concurrent/ConcurrentHashMap;->a:[Lj$/util/concurrent/l;

    if-eqz v6, :cond_1aa

    array-length v0, v6

    const/high16 v2, 0x40000000    # 2.0f

    if-ge v0, v2, :cond_1aa

    invoke-static {v0}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v0

    const v2, 0x8000

    or-int/2addr v0, v2

    if-gez v4, :cond_8c

    ushr-int/lit8 v2, v4, 0x10

    if-ne v2, v0, :cond_1aa

    add-int/lit8 v2, v0, 0x1

    if-eq v4, v2, :cond_1aa

    const v2, 0xffff

    add-int/2addr v0, v2

    if-eq v4, v0, :cond_1aa

    iget-object v7, v1, Lj$/util/concurrent/ConcurrentHashMap;->b:[Lj$/util/concurrent/l;

    if-eqz v7, :cond_1aa

    iget v0, v1, Lj$/util/concurrent/ConcurrentHashMap;->transferIndex:I

    if-gtz v0, :cond_7c

    goto/16 :goto_1aa

    :cond_7c
    sget-object v0, Lj$/util/concurrent/ConcurrentHashMap;->h:Lj$/sun/misc/a;

    sget-wide v2, Lj$/util/concurrent/ConcurrentHashMap;->i:J

    add-int/lit8 v5, v4, 0x1

    invoke-virtual/range {v0 .. v5}, Lj$/sun/misc/a;->c(Ljava/lang/Object;JII)Z

    move-result v0

    if-eqz v0, :cond_9f

    invoke-virtual {v1, v6, v7}, Lj$/util/concurrent/ConcurrentHashMap;->m([Lj$/util/concurrent/l;[Lj$/util/concurrent/l;)V

    goto :goto_9f

    :cond_8c
    move v2, v0

    sget-object v0, Lj$/util/concurrent/ConcurrentHashMap;->h:Lj$/sun/misc/a;

    move v5, v2

    sget-wide v2, Lj$/util/concurrent/ConcurrentHashMap;->i:J

    shl-int/lit8 v5, v5, 0x10

    add-int/2addr v5, v12

    invoke-virtual/range {v0 .. v5}, Lj$/sun/misc/a;->c(Ljava/lang/Object;JII)Z

    move-result v0

    if-eqz v0, :cond_9f

    const/4 v0, 0x0

    invoke-virtual {v1, v6, v0}, Lj$/util/concurrent/ConcurrentHashMap;->m([Lj$/util/concurrent/l;[Lj$/util/concurrent/l;)V

    :cond_9f
    :goto_9f
    invoke-virtual {v1}, Lj$/util/concurrent/ConcurrentHashMap;->j()J

    move-result-wide v6

    goto :goto_4a

    :cond_a4
    const/4 v0, 0x1

    :goto_a5
    sget-object v2, Lj$/util/concurrent/ThreadLocalRandom;->f:Lj$/util/concurrent/v;

    invoke-virtual {v2}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lj$/util/concurrent/ThreadLocalRandom;

    iget v3, v3, Lj$/util/concurrent/ThreadLocalRandom;->b:I

    if-nez v3, :cond_bd

    invoke-static {}, Lj$/util/concurrent/ThreadLocalRandom;->d()V

    invoke-virtual {v2}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lj$/util/concurrent/ThreadLocalRandom;

    iget v3, v0, Lj$/util/concurrent/ThreadLocalRandom;->b:I

    const/4 v0, 0x1

    :cond_bd
    const/4 v10, 0x0

    move v11, v0

    move v14, v3

    :goto_c0
    const/4 v15, 0x0

    :cond_c1
    :goto_c1
    iget-object v6, v1, Lj$/util/concurrent/ConcurrentHashMap;->c:[Lj$/util/concurrent/c;

    if-eqz v6, :cond_16a

    array-length v7, v6

    if-lez v7, :cond_16a

    add-int/lit8 v0, v7, -0x1

    and-int/2addr v0, v14

    aget-object v0, v6, v0

    if-nez v0, :cond_108

    iget v0, v1, Lj$/util/concurrent/ConcurrentHashMap;->cellsBusy:I

    if-nez v0, :cond_106

    new-instance v6, Lj$/util/concurrent/c;

    invoke-direct {v6, v8, v9}, Lj$/util/concurrent/c;-><init>(J)V

    iget v0, v1, Lj$/util/concurrent/ConcurrentHashMap;->cellsBusy:I

    if-nez v0, :cond_106

    sget-object v0, Lj$/util/concurrent/ConcurrentHashMap;->h:Lj$/sun/misc/a;

    sget-wide v2, Lj$/util/concurrent/ConcurrentHashMap;->l:J

    const/4 v4, 0x0

    const/4 v5, 0x1

    invoke-virtual/range {v0 .. v5}, Lj$/sun/misc/a;->c(Ljava/lang/Object;JII)Z

    move-result v0

    if-eqz v0, :cond_106

    :try_start_e8
    iget-object v0, v1, Lj$/util/concurrent/ConcurrentHashMap;->c:[Lj$/util/concurrent/c;

    if-eqz v0, :cond_fc

    array-length v2, v0

    if-lez v2, :cond_fc

    add-int/lit8 v2, v2, -0x1

    and-int/2addr v2, v14

    aget-object v3, v0, v2

    if-nez v3, :cond_fc

    aput-object v6, v0, v2
    :try_end_f8
    .catchall {:try_start_e8 .. :try_end_f8} :catchall_fa

    const/4 v0, 0x1

    goto :goto_fd

    :catchall_fa
    move-exception v0

    goto :goto_103

    :cond_fc
    const/4 v0, 0x0

    :goto_fd
    iput v10, v1, Lj$/util/concurrent/ConcurrentHashMap;->cellsBusy:I

    if-eqz v0, :cond_c1

    goto/16 :goto_1aa

    :goto_103
    iput v10, v1, Lj$/util/concurrent/ConcurrentHashMap;->cellsBusy:I

    throw v0

    :cond_106
    :goto_106
    const/4 v15, 0x0

    goto :goto_155

    :cond_108
    if-nez v11, :cond_10c

    const/4 v11, 0x1

    goto :goto_155

    :cond_10c
    sget-object v16, Lj$/util/concurrent/ConcurrentHashMap;->h:Lj$/sun/misc/a;

    sget-wide v18, Lj$/util/concurrent/ConcurrentHashMap;->m:J

    iget-wide v2, v0, Lj$/util/concurrent/c;->value:J

    add-long v22, v2, v8

    move-object/from16 v17, v0

    move-wide/from16 v20, v2

    invoke-virtual/range {v16 .. v23}, Lj$/sun/misc/a;->d(Ljava/lang/Object;JJJ)Z

    move-result v0

    if-eqz v0, :cond_120

    goto/16 :goto_1aa

    :cond_120
    iget-object v0, v1, Lj$/util/concurrent/ConcurrentHashMap;->c:[Lj$/util/concurrent/c;

    if-ne v0, v6, :cond_106

    sget v0, Lj$/util/concurrent/ConcurrentHashMap;->g:I

    if-lt v7, v0, :cond_129

    goto :goto_106

    :cond_129
    if-nez v15, :cond_12d

    const/4 v15, 0x1

    goto :goto_155

    :cond_12d
    iget v0, v1, Lj$/util/concurrent/ConcurrentHashMap;->cellsBusy:I

    if-nez v0, :cond_155

    sget-wide v2, Lj$/util/concurrent/ConcurrentHashMap;->l:J

    const/4 v4, 0x0

    const/4 v5, 0x1

    move-object/from16 v0, v16

    invoke-virtual/range {v0 .. v5}, Lj$/sun/misc/a;->c(Ljava/lang/Object;JII)Z

    move-result v0

    if-eqz v0, :cond_155

    :try_start_13d
    iget-object v0, v1, Lj$/util/concurrent/ConcurrentHashMap;->c:[Lj$/util/concurrent/c;

    if-ne v0, v6, :cond_14e

    shl-int/lit8 v0, v7, 0x1

    invoke-static {v6, v0}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lj$/util/concurrent/c;

    iput-object v0, v1, Lj$/util/concurrent/ConcurrentHashMap;->c:[Lj$/util/concurrent/c;
    :try_end_14b
    .catchall {:try_start_13d .. :try_end_14b} :catchall_14c

    goto :goto_14e

    :catchall_14c
    move-exception v0

    goto :goto_152

    :cond_14e
    :goto_14e
    iput v10, v1, Lj$/util/concurrent/ConcurrentHashMap;->cellsBusy:I

    goto/16 :goto_c0

    :goto_152
    iput v10, v1, Lj$/util/concurrent/ConcurrentHashMap;->cellsBusy:I

    throw v0

    :cond_155
    :goto_155
    shl-int/lit8 v0, v14, 0xd

    xor-int/2addr v0, v14

    ushr-int/lit8 v2, v0, 0x11

    xor-int/2addr v0, v2

    shl-int/lit8 v2, v0, 0x5

    xor-int/2addr v0, v2

    sget-object v2, Lj$/util/concurrent/ThreadLocalRandom;->f:Lj$/util/concurrent/v;

    invoke-virtual {v2}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lj$/util/concurrent/ThreadLocalRandom;

    iput v0, v2, Lj$/util/concurrent/ThreadLocalRandom;->b:I

    move v14, v0

    goto :goto_1ab

    :cond_16a
    iget v0, v1, Lj$/util/concurrent/ConcurrentHashMap;->cellsBusy:I

    if-nez v0, :cond_19c

    iget-object v0, v1, Lj$/util/concurrent/ConcurrentHashMap;->c:[Lj$/util/concurrent/c;

    if-ne v0, v6, :cond_19c

    sget-object v0, Lj$/util/concurrent/ConcurrentHashMap;->h:Lj$/sun/misc/a;

    sget-wide v2, Lj$/util/concurrent/ConcurrentHashMap;->l:J

    const/4 v4, 0x0

    const/4 v5, 0x1

    invoke-virtual/range {v0 .. v5}, Lj$/sun/misc/a;->c(Ljava/lang/Object;JII)Z

    move-result v0

    if-eqz v0, :cond_19c

    :try_start_17e
    iget-object v0, v1, Lj$/util/concurrent/ConcurrentHashMap;->c:[Lj$/util/concurrent/c;

    if-ne v0, v6, :cond_193

    new-array v0, v12, [Lj$/util/concurrent/c;

    and-int/lit8 v2, v14, 0x1

    new-instance v3, Lj$/util/concurrent/c;

    invoke-direct {v3, v8, v9}, Lj$/util/concurrent/c;-><init>(J)V

    aput-object v3, v0, v2

    iput-object v0, v1, Lj$/util/concurrent/ConcurrentHashMap;->c:[Lj$/util/concurrent/c;
    :try_end_18f
    .catchall {:try_start_17e .. :try_end_18f} :catchall_191

    const/4 v0, 0x1

    goto :goto_194

    :catchall_191
    move-exception v0

    goto :goto_199

    :cond_193
    const/4 v0, 0x0

    :goto_194
    iput v10, v1, Lj$/util/concurrent/ConcurrentHashMap;->cellsBusy:I

    if-eqz v0, :cond_1ab

    goto :goto_1aa

    :goto_199
    iput v10, v1, Lj$/util/concurrent/ConcurrentHashMap;->cellsBusy:I

    throw v0

    :cond_19c
    sget-object v0, Lj$/util/concurrent/ConcurrentHashMap;->h:Lj$/sun/misc/a;

    sget-wide v2, Lj$/util/concurrent/ConcurrentHashMap;->k:J

    iget-wide v4, v1, Lj$/util/concurrent/ConcurrentHashMap;->baseCount:J

    add-long v6, v4, v8

    invoke-virtual/range {v0 .. v7}, Lj$/sun/misc/a;->d(Ljava/lang/Object;JJJ)Z

    move-result v0

    if-eqz v0, :cond_1ab

    :cond_1aa
    :goto_1aa
    return-void

    :cond_1ab
    :goto_1ab
    move-object/from16 v1, p0

    goto/16 :goto_c1
.end method

.method public clear()V
    .registers 13

    iget-object v0, p0, Lj$/util/concurrent/ConcurrentHashMap;->a:[Lj$/util/concurrent/l;

    const-wide/16 v1, 0x0

    const/4 v3, 0x0

    move-wide v5, v1

    :goto_6
    const/4 v4, 0x0

    :goto_7
    const/4 v7, -0x1

    if-eqz v0, :cond_4a

    array-length v8, v0

    if-ge v4, v8, :cond_4a

    invoke-static {v0, v4}, Lj$/util/concurrent/ConcurrentHashMap;->k([Lj$/util/concurrent/l;I)Lj$/util/concurrent/l;

    move-result-object v8

    if-nez v8, :cond_16

    add-int/lit8 v4, v4, 0x1

    goto :goto_7

    :cond_16
    iget v9, v8, Lj$/util/concurrent/l;->a:I

    if-ne v9, v7, :cond_1f

    invoke-virtual {p0, v0, v8}, Lj$/util/concurrent/ConcurrentHashMap;->d([Lj$/util/concurrent/l;Lj$/util/concurrent/l;)[Lj$/util/concurrent/l;

    move-result-object v0

    goto :goto_6

    :cond_1f
    monitor-enter v8

    :try_start_20
    invoke-static {v0, v4}, Lj$/util/concurrent/ConcurrentHashMap;->k([Lj$/util/concurrent/l;I)Lj$/util/concurrent/l;

    move-result-object v7

    if-ne v7, v8, :cond_46

    const/4 v7, 0x0

    if-ltz v9, :cond_2b

    move-object v9, v8

    goto :goto_38

    :cond_2b
    instance-of v9, v8, Lj$/util/concurrent/q;

    if-eqz v9, :cond_37

    move-object v9, v8

    check-cast v9, Lj$/util/concurrent/q;

    iget-object v9, v9, Lj$/util/concurrent/q;->f:Lj$/util/concurrent/r;

    goto :goto_38

    :catchall_35
    move-exception v0

    goto :goto_48

    :cond_37
    move-object v9, v7

    :goto_38
    if-eqz v9, :cond_40

    const-wide/16 v10, 0x1

    sub-long/2addr v5, v10

    iget-object v9, v9, Lj$/util/concurrent/l;->d:Lj$/util/concurrent/l;

    goto :goto_38

    :cond_40
    add-int/lit8 v9, v4, 0x1

    invoke-static {v0, v4, v7}, Lj$/util/concurrent/ConcurrentHashMap;->h([Lj$/util/concurrent/l;ILj$/util/concurrent/l;)V

    move v4, v9

    :cond_46
    monitor-exit v8

    goto :goto_7

    :goto_48
    monitor-exit v8
    :try_end_49
    .catchall {:try_start_20 .. :try_end_49} :catchall_35

    throw v0

    :cond_4a
    cmp-long v0, v5, v1

    if-eqz v0, :cond_51

    invoke-virtual {p0, v5, v6, v7}, Lj$/util/concurrent/ConcurrentHashMap;->a(JI)V

    :cond_51
    return-void
.end method

.method public final compute(Ljava/lang/Object;Ljava/util/function/BiFunction;)Ljava/lang/Object;
    .registers 16

    const/4 v0, 0x0

    if-eqz p1, :cond_121

    if-eqz p2, :cond_121

    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-static {v1}, Lj$/util/concurrent/ConcurrentHashMap;->i(I)I

    move-result v1

    iget-object v2, p0, Lj$/util/concurrent/ConcurrentHashMap;->a:[Lj$/util/concurrent/l;

    const/4 v3, 0x0

    move-object v5, v0

    const/4 v4, 0x0

    :cond_12
    :goto_12
    if-eqz v2, :cond_11b

    array-length v6, v2

    if-nez v6, :cond_19

    goto/16 :goto_11b

    :cond_19
    add-int/lit8 v6, v6, -0x1

    and-int/2addr v6, v1

    invoke-static {v2, v6}, Lj$/util/concurrent/ConcurrentHashMap;->k([Lj$/util/concurrent/l;I)Lj$/util/concurrent/l;

    move-result-object v7

    const/4 v8, 0x1

    if-nez v7, :cond_51

    new-instance v9, Lj$/util/concurrent/m;

    invoke-direct {v9}, Lj$/util/concurrent/m;-><init>()V

    monitor-enter v9

    :try_start_29
    invoke-static {v2, v6, v9}, Lj$/util/concurrent/ConcurrentHashMap;->b([Lj$/util/concurrent/l;ILj$/util/concurrent/l;)Z

    move-result v7
    :try_end_2d
    .catchall {:try_start_29 .. :try_end_2d} :catchall_44

    if-eqz v7, :cond_4a

    :try_start_2f
    invoke-interface {p2, p1, v0}, Ljava/util/function/BiFunction;->apply(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    if-eqz v5, :cond_3e

    new-instance v3, Lj$/util/concurrent/l;

    invoke-direct {v3, v1, p1, v5}, Lj$/util/concurrent/l;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V
    :try_end_3a
    .catchall {:try_start_2f .. :try_end_3a} :catchall_3c

    const/4 v4, 0x1

    goto :goto_3f

    :catchall_3c
    move-exception p1

    goto :goto_46

    :cond_3e
    move-object v3, v0

    :goto_3f
    :try_start_3f
    invoke-static {v2, v6, v3}, Lj$/util/concurrent/ConcurrentHashMap;->h([Lj$/util/concurrent/l;ILj$/util/concurrent/l;)V

    const/4 v3, 0x1

    goto :goto_4a

    :catchall_44
    move-exception p1

    goto :goto_4f

    :goto_46
    invoke-static {v2, v6, v0}, Lj$/util/concurrent/ConcurrentHashMap;->h([Lj$/util/concurrent/l;ILj$/util/concurrent/l;)V

    throw p1

    :cond_4a
    :goto_4a
    monitor-exit v9

    if-eqz v3, :cond_12

    goto/16 :goto_112

    :goto_4f
    monitor-exit v9
    :try_end_50
    .catchall {:try_start_3f .. :try_end_50} :catchall_44

    throw p1

    :cond_51
    iget v9, v7, Lj$/util/concurrent/l;->a:I

    const/4 v10, -0x1

    if-ne v9, v10, :cond_5b

    invoke-virtual {p0, v2, v7}, Lj$/util/concurrent/ConcurrentHashMap;->d([Lj$/util/concurrent/l;Lj$/util/concurrent/l;)[Lj$/util/concurrent/l;

    move-result-object v2

    goto :goto_12

    :cond_5b
    monitor-enter v7

    :try_start_5c
    invoke-static {v2, v6}, Lj$/util/concurrent/ConcurrentHashMap;->k([Lj$/util/concurrent/l;I)Lj$/util/concurrent/l;

    move-result-object v11

    if-ne v11, v7, :cond_108

    if-ltz v9, :cond_bf

    move-object v9, v0

    move-object v5, v7

    const/4 v3, 0x1

    :goto_67
    iget v11, v5, Lj$/util/concurrent/l;->a:I

    if-ne v11, v1, :cond_96

    iget-object v11, v5, Lj$/util/concurrent/l;->b:Ljava/lang/Object;

    if-eq v11, p1, :cond_7b

    if-eqz v11, :cond_96

    invoke-virtual {p1, v11}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_96

    goto :goto_7b

    :catchall_78
    move-exception p1

    goto/16 :goto_119

    :cond_7b
    :goto_7b
    iget-object v8, v5, Lj$/util/concurrent/l;->c:Ljava/lang/Object;

    invoke-interface {p2, p1, v8}, Ljava/util/function/BiFunction;->apply(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    if-eqz v8, :cond_88

    iput-object v8, v5, Lj$/util/concurrent/l;->c:Ljava/lang/Object;

    move-object v5, v8

    goto/16 :goto_108

    :cond_88
    iget-object v4, v5, Lj$/util/concurrent/l;->d:Lj$/util/concurrent/l;

    if-eqz v9, :cond_8f

    iput-object v4, v9, Lj$/util/concurrent/l;->d:Lj$/util/concurrent/l;

    goto :goto_92

    :cond_8f
    invoke-static {v2, v6, v4}, Lj$/util/concurrent/ConcurrentHashMap;->h([Lj$/util/concurrent/l;ILj$/util/concurrent/l;)V

    :goto_92
    move-object v5, v8

    const/4 v4, -0x1

    goto/16 :goto_108

    :cond_96
    iget-object v9, v5, Lj$/util/concurrent/l;->d:Lj$/util/concurrent/l;

    if-nez v9, :cond_b9

    invoke-interface {p2, p1, v0}, Ljava/util/function/BiFunction;->apply(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    if-eqz v9, :cond_b7

    iget-object v4, v5, Lj$/util/concurrent/l;->d:Lj$/util/concurrent/l;

    if-nez v4, :cond_af

    new-instance v4, Lj$/util/concurrent/l;

    invoke-direct {v4, v1, p1, v9}, Lj$/util/concurrent/l;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    iput-object v4, v5, Lj$/util/concurrent/l;->d:Lj$/util/concurrent/l;

    move-object v5, v9

    const/4 v4, 0x1

    goto/16 :goto_108

    :cond_af
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Recursive update"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_b7
    move-object v5, v9

    goto :goto_108

    :cond_b9
    add-int/lit8 v3, v3, 0x1

    move-object v12, v9

    move-object v9, v5

    move-object v5, v12

    goto :goto_67

    :cond_bf
    instance-of v9, v7, Lj$/util/concurrent/q;

    if-eqz v9, :cond_fb

    move-object v3, v7

    check-cast v3, Lj$/util/concurrent/q;

    iget-object v5, v3, Lj$/util/concurrent/q;->e:Lj$/util/concurrent/r;

    if-eqz v5, :cond_cf

    invoke-virtual {v5, v1, p1, v0}, Lj$/util/concurrent/r;->b(ILjava/lang/Object;Ljava/lang/Class;)Lj$/util/concurrent/r;

    move-result-object v5

    goto :goto_d0

    :cond_cf
    move-object v5, v0

    :goto_d0
    if-nez v5, :cond_d4

    move-object v9, v0

    goto :goto_d6

    :cond_d4
    iget-object v9, v5, Lj$/util/concurrent/l;->c:Ljava/lang/Object;

    :goto_d6
    invoke-interface {p2, p1, v9}, Ljava/util/function/BiFunction;->apply(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    if-eqz v9, :cond_e6

    if-eqz v5, :cond_e1

    iput-object v9, v5, Lj$/util/concurrent/l;->c:Ljava/lang/Object;

    goto :goto_f8

    :cond_e1
    invoke-virtual {v3, v1, p1, v9}, Lj$/util/concurrent/q;->e(ILjava/lang/Object;Ljava/lang/Object;)Lj$/util/concurrent/r;

    const/4 v4, 0x1

    goto :goto_f8

    :cond_e6
    if-eqz v5, :cond_f8

    invoke-virtual {v3, v5}, Lj$/util/concurrent/q;->f(Lj$/util/concurrent/r;)Z

    move-result v4

    if-eqz v4, :cond_f7

    iget-object v3, v3, Lj$/util/concurrent/q;->f:Lj$/util/concurrent/r;

    invoke-static {v3}, Lj$/util/concurrent/ConcurrentHashMap;->p(Lj$/util/concurrent/r;)Lj$/util/concurrent/l;

    move-result-object v3

    invoke-static {v2, v6, v3}, Lj$/util/concurrent/ConcurrentHashMap;->h([Lj$/util/concurrent/l;ILj$/util/concurrent/l;)V

    :cond_f7
    const/4 v4, -0x1

    :cond_f8
    :goto_f8
    move-object v5, v9

    const/4 v3, 0x1

    goto :goto_108

    :cond_fb
    instance-of v8, v7, Lj$/util/concurrent/m;

    if-nez v8, :cond_100

    goto :goto_108

    :cond_100
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Recursive update"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_108
    :goto_108
    monitor-exit v7
    :try_end_109
    .catchall {:try_start_5c .. :try_end_109} :catchall_78

    if-eqz v3, :cond_12

    const/16 p1, 0x8

    if-lt v3, p1, :cond_112

    invoke-virtual {p0, v2, v6}, Lj$/util/concurrent/ConcurrentHashMap;->n([Lj$/util/concurrent/l;I)V

    :cond_112
    :goto_112
    if-eqz v4, :cond_118

    int-to-long p1, v4

    invoke-virtual {p0, p1, p2, v3}, Lj$/util/concurrent/ConcurrentHashMap;->a(JI)V

    :cond_118
    return-object v5

    :goto_119
    :try_start_119
    monitor-exit v7
    :try_end_11a
    .catchall {:try_start_119 .. :try_end_11a} :catchall_78

    throw p1

    :cond_11b
    :goto_11b
    invoke-virtual {p0}, Lj$/util/concurrent/ConcurrentHashMap;->e()[Lj$/util/concurrent/l;

    move-result-object v2

    goto/16 :goto_12

    :cond_121
    throw v0
.end method

.method public final computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;
    .registers 14

    const/4 v0, 0x0

    if-eqz p1, :cond_100

    if-eqz p2, :cond_100

    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-static {v1}, Lj$/util/concurrent/ConcurrentHashMap;->i(I)I

    move-result v1

    iget-object v2, p0, Lj$/util/concurrent/ConcurrentHashMap;->a:[Lj$/util/concurrent/l;

    const/4 v3, 0x0

    move-object v5, v0

    const/4 v4, 0x0

    :cond_12
    :goto_12
    if-eqz v2, :cond_fa

    array-length v6, v2

    if-nez v6, :cond_19

    goto/16 :goto_fa

    :cond_19
    add-int/lit8 v6, v6, -0x1

    and-int/2addr v6, v1

    invoke-static {v2, v6}, Lj$/util/concurrent/ConcurrentHashMap;->k([Lj$/util/concurrent/l;I)Lj$/util/concurrent/l;

    move-result-object v7

    const/4 v8, 0x1

    if-nez v7, :cond_50

    new-instance v9, Lj$/util/concurrent/m;

    invoke-direct {v9}, Lj$/util/concurrent/m;-><init>()V

    monitor-enter v9

    :try_start_29
    invoke-static {v2, v6, v9}, Lj$/util/concurrent/ConcurrentHashMap;->b([Lj$/util/concurrent/l;ILj$/util/concurrent/l;)Z

    move-result v7
    :try_end_2d
    .catchall {:try_start_29 .. :try_end_2d} :catchall_43

    if-eqz v7, :cond_49

    :try_start_2f
    invoke-interface {p2, p1}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    if-eqz v5, :cond_3d

    new-instance v4, Lj$/util/concurrent/l;

    invoke-direct {v4, v1, p1, v5}, Lj$/util/concurrent/l;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V
    :try_end_3a
    .catchall {:try_start_2f .. :try_end_3a} :catchall_3b

    goto :goto_3e

    :catchall_3b
    move-exception p1

    goto :goto_45

    :cond_3d
    move-object v4, v0

    :goto_3e
    :try_start_3e
    invoke-static {v2, v6, v4}, Lj$/util/concurrent/ConcurrentHashMap;->h([Lj$/util/concurrent/l;ILj$/util/concurrent/l;)V

    const/4 v4, 0x1

    goto :goto_49

    :catchall_43
    move-exception p1

    goto :goto_4e

    :goto_45
    invoke-static {v2, v6, v0}, Lj$/util/concurrent/ConcurrentHashMap;->h([Lj$/util/concurrent/l;ILj$/util/concurrent/l;)V

    throw p1

    :cond_49
    :goto_49
    monitor-exit v9

    if-eqz v4, :cond_12

    goto/16 :goto_f0

    :goto_4e
    monitor-exit v9
    :try_end_4f
    .catchall {:try_start_3e .. :try_end_4f} :catchall_43

    throw p1

    :cond_50
    iget v9, v7, Lj$/util/concurrent/l;->a:I

    const/4 v10, -0x1

    if-ne v9, v10, :cond_5a

    invoke-virtual {p0, v2, v7}, Lj$/util/concurrent/ConcurrentHashMap;->d([Lj$/util/concurrent/l;Lj$/util/concurrent/l;)[Lj$/util/concurrent/l;

    move-result-object v2

    goto :goto_12

    :cond_5a
    if-ne v9, v1, :cond_6d

    iget-object v10, v7, Lj$/util/concurrent/l;->b:Ljava/lang/Object;

    if-eq v10, p1, :cond_68

    if-eqz v10, :cond_6d

    invoke-virtual {p1, v10}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6d

    :cond_68
    iget-object v10, v7, Lj$/util/concurrent/l;->c:Ljava/lang/Object;

    if-eqz v10, :cond_6d

    return-object v10

    :cond_6d
    monitor-enter v7

    :try_start_6e
    invoke-static {v2, v6}, Lj$/util/concurrent/ConcurrentHashMap;->k([Lj$/util/concurrent/l;I)Lj$/util/concurrent/l;

    move-result-object v10

    if-ne v10, v7, :cond_e2

    if-ltz v9, :cond_b4

    move-object v5, v7

    const/4 v4, 0x1

    :goto_78
    iget v9, v5, Lj$/util/concurrent/l;->a:I

    if-ne v9, v1, :cond_8f

    iget-object v9, v5, Lj$/util/concurrent/l;->b:Ljava/lang/Object;

    if-eq v9, p1, :cond_8c

    if-eqz v9, :cond_8f

    invoke-virtual {p1, v9}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_8f

    goto :goto_8c

    :catchall_89
    move-exception p1

    goto/16 :goto_f8

    :cond_8c
    :goto_8c
    iget-object v5, v5, Lj$/util/concurrent/l;->c:Ljava/lang/Object;

    goto :goto_e2

    :cond_8f
    iget-object v9, v5, Lj$/util/concurrent/l;->d:Lj$/util/concurrent/l;

    if-nez v9, :cond_b0

    invoke-interface {p2, p1}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    if-eqz v9, :cond_ae

    iget-object v10, v5, Lj$/util/concurrent/l;->d:Lj$/util/concurrent/l;

    if-nez v10, :cond_a6

    new-instance v10, Lj$/util/concurrent/l;

    invoke-direct {v10, v1, p1, v9}, Lj$/util/concurrent/l;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    iput-object v10, v5, Lj$/util/concurrent/l;->d:Lj$/util/concurrent/l;

    move-object v5, v9

    goto :goto_e3

    :cond_a6
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Recursive update"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_ae
    move-object v5, v9

    goto :goto_e2

    :cond_b0
    add-int/lit8 v4, v4, 0x1

    move-object v5, v9

    goto :goto_78

    :cond_b4
    instance-of v9, v7, Lj$/util/concurrent/q;

    if-eqz v9, :cond_d5

    move-object v4, v7

    check-cast v4, Lj$/util/concurrent/q;

    iget-object v5, v4, Lj$/util/concurrent/q;->e:Lj$/util/concurrent/r;

    if-eqz v5, :cond_ca

    invoke-virtual {v5, v1, p1, v0}, Lj$/util/concurrent/r;->b(ILjava/lang/Object;Ljava/lang/Class;)Lj$/util/concurrent/r;

    move-result-object v5

    if-eqz v5, :cond_ca

    iget-object v4, v5, Lj$/util/concurrent/l;->c:Ljava/lang/Object;

    move-object v5, v4

    :cond_c8
    const/4 v8, 0x0

    goto :goto_d3

    :cond_ca
    invoke-interface {p2, p1}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    if-eqz v5, :cond_c8

    invoke-virtual {v4, v1, p1, v5}, Lj$/util/concurrent/q;->e(ILjava/lang/Object;Ljava/lang/Object;)Lj$/util/concurrent/r;

    :goto_d3
    const/4 v4, 0x2

    goto :goto_e3

    :cond_d5
    instance-of v8, v7, Lj$/util/concurrent/m;

    if-nez v8, :cond_da

    goto :goto_e2

    :cond_da
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Recursive update"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_e2
    :goto_e2
    const/4 v8, 0x0

    :goto_e3
    monitor-exit v7
    :try_end_e4
    .catchall {:try_start_6e .. :try_end_e4} :catchall_89

    if-eqz v4, :cond_12

    const/16 p1, 0x8

    if-lt v4, p1, :cond_ed

    invoke-virtual {p0, v2, v6}, Lj$/util/concurrent/ConcurrentHashMap;->n([Lj$/util/concurrent/l;I)V

    :cond_ed
    if-nez v8, :cond_f0

    return-object v5

    :cond_f0
    :goto_f0
    if-eqz v5, :cond_f7

    const-wide/16 p1, 0x1

    invoke-virtual {p0, p1, p2, v4}, Lj$/util/concurrent/ConcurrentHashMap;->a(JI)V

    :cond_f7
    return-object v5

    :goto_f8
    :try_start_f8
    monitor-exit v7
    :try_end_f9
    .catchall {:try_start_f8 .. :try_end_f9} :catchall_89

    throw p1

    :cond_fa
    :goto_fa
    invoke-virtual {p0}, Lj$/util/concurrent/ConcurrentHashMap;->e()[Lj$/util/concurrent/l;

    move-result-object v2

    goto/16 :goto_12

    :cond_100
    throw v0
.end method

.method public final computeIfPresent(Ljava/lang/Object;Ljava/util/function/BiFunction;)Ljava/lang/Object;
    .registers 16

    const/4 v0, 0x0

    if-eqz p1, :cond_bd

    if-eqz p2, :cond_bd

    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-static {v1}, Lj$/util/concurrent/ConcurrentHashMap;->i(I)I

    move-result v1

    iget-object v2, p0, Lj$/util/concurrent/ConcurrentHashMap;->a:[Lj$/util/concurrent/l;

    const/4 v3, 0x0

    move-object v5, v0

    const/4 v4, 0x0

    :cond_12
    :goto_12
    if-eqz v2, :cond_b7

    array-length v6, v2

    if-nez v6, :cond_19

    goto/16 :goto_b7

    :cond_19
    add-int/lit8 v6, v6, -0x1

    and-int/2addr v6, v1

    invoke-static {v2, v6}, Lj$/util/concurrent/ConcurrentHashMap;->k([Lj$/util/concurrent/l;I)Lj$/util/concurrent/l;

    move-result-object v7

    if-nez v7, :cond_24

    goto/16 :goto_ae

    :cond_24
    iget v8, v7, Lj$/util/concurrent/l;->a:I

    const/4 v9, -0x1

    if-ne v8, v9, :cond_2e

    invoke-virtual {p0, v2, v7}, Lj$/util/concurrent/ConcurrentHashMap;->d([Lj$/util/concurrent/l;Lj$/util/concurrent/l;)[Lj$/util/concurrent/l;

    move-result-object v2

    goto :goto_12

    :cond_2e
    monitor-enter v7

    :try_start_2f
    invoke-static {v2, v6}, Lj$/util/concurrent/ConcurrentHashMap;->k([Lj$/util/concurrent/l;I)Lj$/util/concurrent/l;

    move-result-object v10

    if-ne v10, v7, :cond_ab

    if-ltz v8, :cond_70

    const/4 v4, 0x1

    move-object v10, v0

    move-object v8, v7

    :goto_3a
    iget v11, v8, Lj$/util/concurrent/l;->a:I

    if-ne v11, v1, :cond_65

    iget-object v11, v8, Lj$/util/concurrent/l;->b:Ljava/lang/Object;

    if-eq v11, p1, :cond_4e

    if-eqz v11, :cond_65

    invoke-virtual {p1, v11}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_65

    goto :goto_4e

    :catchall_4b
    move-exception p1

    goto/16 :goto_b5

    :cond_4e
    :goto_4e
    iget-object v5, v8, Lj$/util/concurrent/l;->c:Ljava/lang/Object;

    invoke-interface {p2, p1, v5}, Ljava/util/function/BiFunction;->apply(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    if-eqz v5, :cond_59

    iput-object v5, v8, Lj$/util/concurrent/l;->c:Ljava/lang/Object;

    goto :goto_ab

    :cond_59
    iget-object v3, v8, Lj$/util/concurrent/l;->d:Lj$/util/concurrent/l;

    if-eqz v10, :cond_60

    iput-object v3, v10, Lj$/util/concurrent/l;->d:Lj$/util/concurrent/l;

    goto :goto_63

    :cond_60
    invoke-static {v2, v6, v3}, Lj$/util/concurrent/ConcurrentHashMap;->h([Lj$/util/concurrent/l;ILj$/util/concurrent/l;)V

    :goto_63
    const/4 v3, -0x1

    goto :goto_ab

    :cond_65
    iget-object v10, v8, Lj$/util/concurrent/l;->d:Lj$/util/concurrent/l;

    if-nez v10, :cond_6a

    goto :goto_ab

    :cond_6a
    add-int/lit8 v4, v4, 0x1

    move-object v12, v10

    move-object v10, v8

    move-object v8, v12

    goto :goto_3a

    :cond_70
    instance-of v8, v7, Lj$/util/concurrent/q;

    if-eqz v8, :cond_9e

    move-object v4, v7

    check-cast v4, Lj$/util/concurrent/q;

    iget-object v8, v4, Lj$/util/concurrent/q;->e:Lj$/util/concurrent/r;

    if-eqz v8, :cond_9c

    invoke-virtual {v8, v1, p1, v0}, Lj$/util/concurrent/r;->b(ILjava/lang/Object;Ljava/lang/Class;)Lj$/util/concurrent/r;

    move-result-object v8

    if-eqz v8, :cond_9c

    iget-object v5, v8, Lj$/util/concurrent/l;->c:Ljava/lang/Object;

    invoke-interface {p2, p1, v5}, Ljava/util/function/BiFunction;->apply(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    if-eqz v5, :cond_8c

    iput-object v5, v8, Lj$/util/concurrent/l;->c:Ljava/lang/Object;

    goto :goto_9c

    :cond_8c
    invoke-virtual {v4, v8}, Lj$/util/concurrent/q;->f(Lj$/util/concurrent/r;)Z

    move-result v3

    if-eqz v3, :cond_9b

    iget-object v3, v4, Lj$/util/concurrent/q;->f:Lj$/util/concurrent/r;

    invoke-static {v3}, Lj$/util/concurrent/ConcurrentHashMap;->p(Lj$/util/concurrent/r;)Lj$/util/concurrent/l;

    move-result-object v3

    invoke-static {v2, v6, v3}, Lj$/util/concurrent/ConcurrentHashMap;->h([Lj$/util/concurrent/l;ILj$/util/concurrent/l;)V

    :cond_9b
    const/4 v3, -0x1

    :cond_9c
    :goto_9c
    const/4 v4, 0x2

    goto :goto_ab

    :cond_9e
    instance-of v6, v7, Lj$/util/concurrent/m;

    if-nez v6, :cond_a3

    goto :goto_ab

    :cond_a3
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Recursive update"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_ab
    :goto_ab
    monitor-exit v7
    :try_end_ac
    .catchall {:try_start_2f .. :try_end_ac} :catchall_4b

    if-eqz v4, :cond_12

    :goto_ae
    if-eqz v3, :cond_b4

    int-to-long p1, v3

    invoke-virtual {p0, p1, p2, v4}, Lj$/util/concurrent/ConcurrentHashMap;->a(JI)V

    :cond_b4
    return-object v5

    :goto_b5
    :try_start_b5
    monitor-exit v7
    :try_end_b6
    .catchall {:try_start_b5 .. :try_end_b6} :catchall_4b

    throw p1

    :cond_b7
    :goto_b7
    invoke-virtual {p0}, Lj$/util/concurrent/ConcurrentHashMap;->e()[Lj$/util/concurrent/l;

    move-result-object v2

    goto/16 :goto_12

    :cond_bd
    throw v0
.end method

.method public containsKey(Ljava/lang/Object;)Z
    .registers 2

    invoke-virtual {p0, p1}, Lj$/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_8

    const/4 p1, 0x1

    return p1

    :cond_8
    const/4 p1, 0x0

    return p1
.end method

.method public final containsValue(Ljava/lang/Object;)Z
    .registers 7

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, p0, Lj$/util/concurrent/ConcurrentHashMap;->a:[Lj$/util/concurrent/l;

    const/4 v1, 0x0

    if-eqz v0, :cond_23

    new-instance v2, Lj$/util/concurrent/p;

    array-length v3, v0

    array-length v4, v0

    invoke-direct {v2, v0, v3, v1, v4}, Lj$/util/concurrent/p;-><init>([Lj$/util/concurrent/l;III)V

    :cond_f
    invoke-virtual {v2}, Lj$/util/concurrent/p;->a()Lj$/util/concurrent/l;

    move-result-object v0

    if-eqz v0, :cond_23

    iget-object v0, v0, Lj$/util/concurrent/l;->c:Ljava/lang/Object;

    if-eq v0, p1, :cond_21

    if-eqz v0, :cond_f

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    :cond_21
    const/4 p1, 0x1

    return p1

    :cond_23
    return v1
.end method

.method public final d([Lj$/util/concurrent/l;Lj$/util/concurrent/l;)[Lj$/util/concurrent/l;
    .registers 11

    instance-of v0, p2, Lj$/util/concurrent/g;

    if-eqz v0, :cond_42

    check-cast p2, Lj$/util/concurrent/g;

    iget-object p2, p2, Lj$/util/concurrent/g;->e:[Lj$/util/concurrent/l;

    array-length v0, p1

    invoke-static {v0}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v0

    const v1, 0x8000

    or-int/2addr v0, v1

    :cond_11
    iget-object v1, p0, Lj$/util/concurrent/ConcurrentHashMap;->b:[Lj$/util/concurrent/l;

    if-ne p2, v1, :cond_2f

    iget-object v1, p0, Lj$/util/concurrent/ConcurrentHashMap;->a:[Lj$/util/concurrent/l;

    if-ne v1, p1, :cond_2f

    iget v6, p0, Lj$/util/concurrent/ConcurrentHashMap;->sizeCtl:I

    if-gez v6, :cond_2f

    ushr-int/lit8 v1, v6, 0x10

    if-ne v1, v0, :cond_2f

    add-int/lit8 v1, v0, 0x1

    if-eq v6, v1, :cond_2f

    const v1, 0xffff

    add-int/2addr v1, v0

    if-eq v6, v1, :cond_2f

    iget v1, p0, Lj$/util/concurrent/ConcurrentHashMap;->transferIndex:I

    if-gtz v1, :cond_31

    :cond_2f
    move-object v3, p0

    goto :goto_41

    :cond_31
    sget-object v2, Lj$/util/concurrent/ConcurrentHashMap;->h:Lj$/sun/misc/a;

    sget-wide v4, Lj$/util/concurrent/ConcurrentHashMap;->i:J

    add-int/lit8 v7, v6, 0x1

    move-object v3, p0

    invoke-virtual/range {v2 .. v7}, Lj$/sun/misc/a;->c(Ljava/lang/Object;JII)Z

    move-result v1

    if-eqz v1, :cond_11

    invoke-virtual {p0, p1, p2}, Lj$/util/concurrent/ConcurrentHashMap;->m([Lj$/util/concurrent/l;[Lj$/util/concurrent/l;)V

    :goto_41
    return-object p2

    :cond_42
    move-object v3, p0

    iget-object p1, v3, Lj$/util/concurrent/ConcurrentHashMap;->a:[Lj$/util/concurrent/l;

    return-object p1
.end method

.method public final e()[Lj$/util/concurrent/l;
    .registers 9

    :cond_0
    :goto_0
    iget-object v0, p0, Lj$/util/concurrent/ConcurrentHashMap;->a:[Lj$/util/concurrent/l;

    if-eqz v0, :cond_9

    array-length v1, v0

    if-nez v1, :cond_8

    goto :goto_9

    :cond_8
    return-object v0

    :cond_9
    :goto_9
    iget v6, p0, Lj$/util/concurrent/ConcurrentHashMap;->sizeCtl:I

    if-gez v6, :cond_11

    invoke-static {}, Ljava/lang/Thread;->yield()V

    goto :goto_0

    :cond_11
    sget-object v2, Lj$/util/concurrent/ConcurrentHashMap;->h:Lj$/sun/misc/a;

    sget-wide v4, Lj$/util/concurrent/ConcurrentHashMap;->i:J

    const/4 v7, -0x1

    move-object v3, p0

    invoke-virtual/range {v2 .. v7}, Lj$/sun/misc/a;->c(Ljava/lang/Object;JII)Z

    move-result v0

    if-eqz v0, :cond_0

    :try_start_1d
    iget-object v0, v3, Lj$/util/concurrent/ConcurrentHashMap;->a:[Lj$/util/concurrent/l;

    if-eqz v0, :cond_27

    array-length v1, v0

    if-nez v1, :cond_36

    goto :goto_27

    :catchall_25
    move-exception v0

    goto :goto_39

    :cond_27
    :goto_27
    if-lez v6, :cond_2b

    move v0, v6

    goto :goto_2d

    :cond_2b
    const/16 v0, 0x10

    :goto_2d
    new-array v1, v0, [Lj$/util/concurrent/l;

    iput-object v1, v3, Lj$/util/concurrent/ConcurrentHashMap;->a:[Lj$/util/concurrent/l;
    :try_end_31
    .catchall {:try_start_1d .. :try_end_31} :catchall_25

    ushr-int/lit8 v2, v0, 0x2

    sub-int v6, v0, v2

    move-object v0, v1

    :cond_36
    iput v6, v3, Lj$/util/concurrent/ConcurrentHashMap;->sizeCtl:I

    return-object v0

    :goto_39
    iput v6, v3, Lj$/util/concurrent/ConcurrentHashMap;->sizeCtl:I

    throw v0
.end method

.method public entrySet()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/util/Map$Entry<",
            "TK;TV;>;>;"
        }
    .end annotation

    iget-object v0, p0, Lj$/util/concurrent/ConcurrentHashMap;->f:Lj$/util/concurrent/e;

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    new-instance v0, Lj$/util/concurrent/e;

    invoke-direct {v0, p0}, Lj$/util/concurrent/b;-><init>(Lj$/util/concurrent/ConcurrentHashMap;)V

    iput-object v0, p0, Lj$/util/concurrent/ConcurrentHashMap;->f:Lj$/util/concurrent/e;

    return-object v0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 6

    if-eq p1, p0, :cond_5e

    instance-of v0, p1, Ljava/util/Map;

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    :cond_8
    check-cast p1, Ljava/util/Map;

    iget-object v0, p0, Lj$/util/concurrent/ConcurrentHashMap;->a:[Lj$/util/concurrent/l;

    if-nez v0, :cond_10

    const/4 v2, 0x0

    goto :goto_11

    :cond_10
    array-length v2, v0

    :goto_11
    new-instance v3, Lj$/util/concurrent/p;

    invoke-direct {v3, v0, v2, v1, v2}, Lj$/util/concurrent/p;-><init>([Lj$/util/concurrent/l;III)V

    :cond_16
    invoke-virtual {v3}, Lj$/util/concurrent/p;->a()Lj$/util/concurrent/l;

    move-result-object v0

    if-eqz v0, :cond_2f

    iget-object v2, v0, Lj$/util/concurrent/l;->c:Ljava/lang/Object;

    iget-object v0, v0, Lj$/util/concurrent/l;->b:Ljava/lang/Object;

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_2e

    if-eq v0, v2, :cond_16

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_16

    :cond_2e
    return v1

    :cond_2f
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_37
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5e

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_5d

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_5d

    invoke-virtual {p0, v2}, Lj$/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_5d

    if-eq v0, v2, :cond_37

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_37

    :cond_5d
    return v1

    :cond_5e
    const/4 p1, 0x1

    return p1
.end method

.method public final f(Ljava/lang/Object;Ljava/lang/Object;Z)Ljava/lang/Object;
    .registers 12

    const/4 v0, 0x0

    if-eqz p1, :cond_c2

    if-eqz p2, :cond_c2

    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-static {v1}, Lj$/util/concurrent/ConcurrentHashMap;->i(I)I

    move-result v1

    iget-object v2, p0, Lj$/util/concurrent/ConcurrentHashMap;->a:[Lj$/util/concurrent/l;

    const/4 v3, 0x0

    :cond_10
    :goto_10
    if-eqz v2, :cond_bc

    array-length v4, v2

    if-nez v4, :cond_17

    goto/16 :goto_bc

    :cond_17
    add-int/lit8 v4, v4, -0x1

    and-int/2addr v4, v1

    invoke-static {v2, v4}, Lj$/util/concurrent/ConcurrentHashMap;->k([Lj$/util/concurrent/l;I)Lj$/util/concurrent/l;

    move-result-object v5

    if-nez v5, :cond_2d

    new-instance v5, Lj$/util/concurrent/l;

    invoke-direct {v5, v1, p1, p2}, Lj$/util/concurrent/l;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v2, v4, v5}, Lj$/util/concurrent/ConcurrentHashMap;->b([Lj$/util/concurrent/l;ILj$/util/concurrent/l;)Z

    move-result v4

    if-eqz v4, :cond_10

    goto/16 :goto_b4

    :cond_2d
    iget v6, v5, Lj$/util/concurrent/l;->a:I

    const/4 v7, -0x1

    if-ne v6, v7, :cond_37

    invoke-virtual {p0, v2, v5}, Lj$/util/concurrent/ConcurrentHashMap;->d([Lj$/util/concurrent/l;Lj$/util/concurrent/l;)[Lj$/util/concurrent/l;

    move-result-object v2

    goto :goto_10

    :cond_37
    if-eqz p3, :cond_4c

    if-ne v6, v1, :cond_4c

    iget-object v7, v5, Lj$/util/concurrent/l;->b:Ljava/lang/Object;

    if-eq v7, p1, :cond_47

    if-eqz v7, :cond_4c

    invoke-virtual {p1, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_4c

    :cond_47
    iget-object v7, v5, Lj$/util/concurrent/l;->c:Ljava/lang/Object;

    if-eqz v7, :cond_4c

    return-object v7

    :cond_4c
    monitor-enter v5

    :try_start_4d
    invoke-static {v2, v4}, Lj$/util/concurrent/ConcurrentHashMap;->k([Lj$/util/concurrent/l;I)Lj$/util/concurrent/l;

    move-result-object v7

    if-ne v7, v5, :cond_a6

    if-ltz v6, :cond_81

    const/4 v3, 0x1

    move-object v6, v5

    :goto_57
    iget v7, v6, Lj$/util/concurrent/l;->a:I

    if-ne v7, v1, :cond_71

    iget-object v7, v6, Lj$/util/concurrent/l;->b:Ljava/lang/Object;

    if-eq v7, p1, :cond_6a

    if-eqz v7, :cond_71

    invoke-virtual {p1, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_71

    goto :goto_6a

    :catchall_68
    move-exception p1

    goto :goto_ba

    :cond_6a
    :goto_6a
    iget-object v7, v6, Lj$/util/concurrent/l;->c:Ljava/lang/Object;

    if-nez p3, :cond_a7

    iput-object p2, v6, Lj$/util/concurrent/l;->c:Ljava/lang/Object;

    goto :goto_a7

    :cond_71
    iget-object v7, v6, Lj$/util/concurrent/l;->d:Lj$/util/concurrent/l;

    if-nez v7, :cond_7d

    new-instance v7, Lj$/util/concurrent/l;

    invoke-direct {v7, v1, p1, p2}, Lj$/util/concurrent/l;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    iput-object v7, v6, Lj$/util/concurrent/l;->d:Lj$/util/concurrent/l;

    goto :goto_a6

    :cond_7d
    add-int/lit8 v3, v3, 0x1

    move-object v6, v7

    goto :goto_57

    :cond_81
    instance-of v6, v5, Lj$/util/concurrent/q;

    if-eqz v6, :cond_99

    move-object v3, v5

    check-cast v3, Lj$/util/concurrent/q;

    invoke-virtual {v3, v1, p1, p2}, Lj$/util/concurrent/q;->e(ILjava/lang/Object;Ljava/lang/Object;)Lj$/util/concurrent/r;

    move-result-object v3

    if-eqz v3, :cond_96

    iget-object v6, v3, Lj$/util/concurrent/l;->c:Ljava/lang/Object;

    if-nez p3, :cond_94

    iput-object p2, v3, Lj$/util/concurrent/l;->c:Ljava/lang/Object;

    :cond_94
    move-object v7, v6

    goto :goto_97

    :cond_96
    move-object v7, v0

    :goto_97
    const/4 v3, 0x2

    goto :goto_a7

    :cond_99
    instance-of v6, v5, Lj$/util/concurrent/m;

    if-nez v6, :cond_9e

    goto :goto_a6

    :cond_9e
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Recursive update"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_a6
    :goto_a6
    move-object v7, v0

    :cond_a7
    :goto_a7
    monitor-exit v5
    :try_end_a8
    .catchall {:try_start_4d .. :try_end_a8} :catchall_68

    if-eqz v3, :cond_10

    const/16 p1, 0x8

    if-lt v3, p1, :cond_b1

    invoke-virtual {p0, v2, v4}, Lj$/util/concurrent/ConcurrentHashMap;->n([Lj$/util/concurrent/l;I)V

    :cond_b1
    if-eqz v7, :cond_b4

    return-object v7

    :cond_b4
    :goto_b4
    const-wide/16 p1, 0x1

    invoke-virtual {p0, p1, p2, v3}, Lj$/util/concurrent/ConcurrentHashMap;->a(JI)V

    return-object v0

    :goto_ba
    :try_start_ba
    monitor-exit v5
    :try_end_bb
    .catchall {:try_start_ba .. :try_end_bb} :catchall_68

    throw p1

    :cond_bc
    :goto_bc
    invoke-virtual {p0}, Lj$/util/concurrent/ConcurrentHashMap;->e()[Lj$/util/concurrent/l;

    move-result-object v2

    goto/16 :goto_10

    :cond_c2
    throw v0
.end method

.method public final forEach(Ljava/util/function/BiConsumer;)V
    .registers 7

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, p0, Lj$/util/concurrent/ConcurrentHashMap;->a:[Lj$/util/concurrent/l;

    if-eqz v0, :cond_1d

    new-instance v1, Lj$/util/concurrent/p;

    array-length v2, v0

    const/4 v3, 0x0

    array-length v4, v0

    invoke-direct {v1, v0, v2, v3, v4}, Lj$/util/concurrent/p;-><init>([Lj$/util/concurrent/l;III)V

    :goto_f
    invoke-virtual {v1}, Lj$/util/concurrent/p;->a()Lj$/util/concurrent/l;

    move-result-object v0

    if-eqz v0, :cond_1d

    iget-object v2, v0, Lj$/util/concurrent/l;->b:Ljava/lang/Object;

    iget-object v0, v0, Lj$/util/concurrent/l;->c:Ljava/lang/Object;

    invoke-interface {p1, v2, v0}, Ljava/util/function/BiConsumer;->accept(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_f

    :cond_1d
    return-void
.end method

.method public final g(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 16

    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v0

    invoke-static {v0}, Lj$/util/concurrent/ConcurrentHashMap;->i(I)I

    move-result v0

    iget-object v1, p0, Lj$/util/concurrent/ConcurrentHashMap;->a:[Lj$/util/concurrent/l;

    :cond_a
    :goto_a
    const/4 v2, 0x0

    if-eqz v1, :cond_c0

    array-length v3, v1

    if-eqz v3, :cond_c0

    add-int/lit8 v3, v3, -0x1

    and-int/2addr v3, v0

    invoke-static {v1, v3}, Lj$/util/concurrent/ConcurrentHashMap;->k([Lj$/util/concurrent/l;I)Lj$/util/concurrent/l;

    move-result-object v4

    if-nez v4, :cond_1b

    goto/16 :goto_c0

    :cond_1b
    iget v5, v4, Lj$/util/concurrent/l;->a:I

    const/4 v6, -0x1

    if-ne v5, v6, :cond_25

    invoke-virtual {p0, v1, v4}, Lj$/util/concurrent/ConcurrentHashMap;->d([Lj$/util/concurrent/l;Lj$/util/concurrent/l;)[Lj$/util/concurrent/l;

    move-result-object v1

    goto :goto_a

    :cond_25
    monitor-enter v4

    :try_start_26
    invoke-static {v1, v3}, Lj$/util/concurrent/ConcurrentHashMap;->k([Lj$/util/concurrent/l;I)Lj$/util/concurrent/l;

    move-result-object v7

    if-ne v7, v4, :cond_af

    const/4 v7, 0x1

    if-ltz v5, :cond_6e

    move-object v8, v2

    move-object v5, v4

    :goto_31
    iget v9, v5, Lj$/util/concurrent/l;->a:I

    if-ne v9, v0, :cond_65

    iget-object v9, v5, Lj$/util/concurrent/l;->b:Ljava/lang/Object;

    if-eq v9, p1, :cond_45

    if-eqz v9, :cond_65

    invoke-virtual {p1, v9}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_65

    goto :goto_45

    :catchall_42
    move-exception p1

    goto/16 :goto_be

    :cond_45
    :goto_45
    iget-object v9, v5, Lj$/util/concurrent/l;->c:Ljava/lang/Object;

    if-eqz p3, :cond_53

    if-eq p3, v9, :cond_53

    if-eqz v9, :cond_b0

    invoke-virtual {p3, v9}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_b0

    :cond_53
    if-eqz p2, :cond_58

    iput-object p2, v5, Lj$/util/concurrent/l;->c:Ljava/lang/Object;

    goto :goto_b1

    :cond_58
    if-eqz v8, :cond_5f

    iget-object v3, v5, Lj$/util/concurrent/l;->d:Lj$/util/concurrent/l;

    iput-object v3, v8, Lj$/util/concurrent/l;->d:Lj$/util/concurrent/l;

    goto :goto_b1

    :cond_5f
    iget-object v5, v5, Lj$/util/concurrent/l;->d:Lj$/util/concurrent/l;

    invoke-static {v1, v3, v5}, Lj$/util/concurrent/ConcurrentHashMap;->h([Lj$/util/concurrent/l;ILj$/util/concurrent/l;)V

    goto :goto_b1

    :cond_65
    iget-object v8, v5, Lj$/util/concurrent/l;->d:Lj$/util/concurrent/l;

    if-nez v8, :cond_6a

    goto :goto_b0

    :cond_6a
    move-object v11, v8

    move-object v8, v5

    move-object v5, v11

    goto :goto_31

    :cond_6e
    instance-of v5, v4, Lj$/util/concurrent/q;

    if-eqz v5, :cond_a2

    move-object v5, v4

    check-cast v5, Lj$/util/concurrent/q;

    iget-object v8, v5, Lj$/util/concurrent/q;->e:Lj$/util/concurrent/r;

    if-eqz v8, :cond_b0

    invoke-virtual {v8, v0, p1, v2}, Lj$/util/concurrent/r;->b(ILjava/lang/Object;Ljava/lang/Class;)Lj$/util/concurrent/r;

    move-result-object v8

    if-eqz v8, :cond_b0

    iget-object v9, v8, Lj$/util/concurrent/l;->c:Ljava/lang/Object;

    if-eqz p3, :cond_8d

    if-eq p3, v9, :cond_8d

    if-eqz v9, :cond_b0

    invoke-virtual {p3, v9}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_b0

    :cond_8d
    if-eqz p2, :cond_92

    iput-object p2, v8, Lj$/util/concurrent/l;->c:Ljava/lang/Object;

    goto :goto_b1

    :cond_92
    invoke-virtual {v5, v8}, Lj$/util/concurrent/q;->f(Lj$/util/concurrent/r;)Z

    move-result v8

    if-eqz v8, :cond_b1

    iget-object v5, v5, Lj$/util/concurrent/q;->f:Lj$/util/concurrent/r;

    invoke-static {v5}, Lj$/util/concurrent/ConcurrentHashMap;->p(Lj$/util/concurrent/r;)Lj$/util/concurrent/l;

    move-result-object v5

    invoke-static {v1, v3, v5}, Lj$/util/concurrent/ConcurrentHashMap;->h([Lj$/util/concurrent/l;ILj$/util/concurrent/l;)V

    goto :goto_b1

    :cond_a2
    instance-of v3, v4, Lj$/util/concurrent/m;

    if-nez v3, :cond_a7

    goto :goto_af

    :cond_a7
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Recursive update"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_af
    :goto_af
    const/4 v7, 0x0

    :cond_b0
    :goto_b0
    move-object v9, v2

    :cond_b1
    :goto_b1
    monitor-exit v4
    :try_end_b2
    .catchall {:try_start_26 .. :try_end_b2} :catchall_42

    if-eqz v7, :cond_a

    if-eqz v9, :cond_c0

    if-nez p2, :cond_bd

    const-wide/16 p1, -0x1

    invoke-virtual {p0, p1, p2, v6}, Lj$/util/concurrent/ConcurrentHashMap;->a(JI)V

    :cond_bd
    return-object v9

    :goto_be
    :try_start_be
    monitor-exit v4
    :try_end_bf
    .catchall {:try_start_be .. :try_end_bf} :catchall_42

    throw p1

    :cond_c0
    :goto_c0
    return-object v2
.end method

.method public get(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            ")TV;"
        }
    .end annotation

    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v0

    invoke-static {v0}, Lj$/util/concurrent/ConcurrentHashMap;->i(I)I

    move-result v0

    iget-object v1, p0, Lj$/util/concurrent/ConcurrentHashMap;->a:[Lj$/util/concurrent/l;

    if-eqz v1, :cond_4d

    array-length v2, v1

    if-lez v2, :cond_4d

    add-int/lit8 v2, v2, -0x1

    and-int/2addr v2, v0

    invoke-static {v1, v2}, Lj$/util/concurrent/ConcurrentHashMap;->k([Lj$/util/concurrent/l;I)Lj$/util/concurrent/l;

    move-result-object v1

    if-eqz v1, :cond_4d

    iget v2, v1, Lj$/util/concurrent/l;->a:I

    if-ne v2, v0, :cond_2b

    iget-object v2, v1, Lj$/util/concurrent/l;->b:Ljava/lang/Object;

    if-eq v2, p1, :cond_28

    if-eqz v2, :cond_36

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_36

    :cond_28
    iget-object p1, v1, Lj$/util/concurrent/l;->c:Ljava/lang/Object;

    return-object p1

    :cond_2b
    if-gez v2, :cond_36

    invoke-virtual {v1, v0, p1}, Lj$/util/concurrent/l;->a(ILjava/lang/Object;)Lj$/util/concurrent/l;

    move-result-object p1

    if-eqz p1, :cond_4d

    iget-object p1, p1, Lj$/util/concurrent/l;->c:Ljava/lang/Object;

    return-object p1

    :cond_36
    iget-object v1, v1, Lj$/util/concurrent/l;->d:Lj$/util/concurrent/l;

    if-eqz v1, :cond_4d

    iget v2, v1, Lj$/util/concurrent/l;->a:I

    if-ne v2, v0, :cond_36

    iget-object v2, v1, Lj$/util/concurrent/l;->b:Ljava/lang/Object;

    if-eq v2, p1, :cond_4a

    if-eqz v2, :cond_36

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_36

    :cond_4a
    iget-object p1, v1, Lj$/util/concurrent/l;->c:Ljava/lang/Object;

    return-object p1

    :cond_4d
    const/4 p1, 0x0

    return-object p1
.end method

.method public final getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    invoke-virtual {p0, p1}, Lj$/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-nez p1, :cond_7

    return-object p2

    :cond_7
    return-object p1
.end method

.method public final hashCode()I
    .registers 6

    iget-object v0, p0, Lj$/util/concurrent/ConcurrentHashMap;->a:[Lj$/util/concurrent/l;

    const/4 v1, 0x0

    if-eqz v0, :cond_21

    new-instance v2, Lj$/util/concurrent/p;

    array-length v3, v0

    array-length v4, v0

    invoke-direct {v2, v0, v3, v1, v4}, Lj$/util/concurrent/p;-><init>([Lj$/util/concurrent/l;III)V

    :goto_c
    invoke-virtual {v2}, Lj$/util/concurrent/p;->a()Lj$/util/concurrent/l;

    move-result-object v0

    if-eqz v0, :cond_21

    iget-object v3, v0, Lj$/util/concurrent/l;->b:Ljava/lang/Object;

    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v3

    iget-object v0, v0, Lj$/util/concurrent/l;->c:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    xor-int/2addr v0, v3

    add-int/2addr v1, v0

    goto :goto_c

    :cond_21
    return v1
.end method

.method public isEmpty()Z
    .registers 6

    invoke-virtual {p0}, Lj$/util/concurrent/ConcurrentHashMap;->j()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-gtz v4, :cond_c

    const/4 v0, 0x1

    return v0

    :cond_c
    const/4 v0, 0x0

    return v0
.end method

.method public final j()J
    .registers 8

    iget-object v0, p0, Lj$/util/concurrent/ConcurrentHashMap;->c:[Lj$/util/concurrent/c;

    iget-wide v1, p0, Lj$/util/concurrent/ConcurrentHashMap;->baseCount:J

    if-eqz v0, :cond_14

    array-length v3, v0

    const/4 v4, 0x0

    :goto_8
    if-ge v4, v3, :cond_14

    aget-object v5, v0, v4

    if-eqz v5, :cond_11

    iget-wide v5, v5, Lj$/util/concurrent/c;->value:J

    add-long/2addr v1, v5

    :cond_11
    add-int/lit8 v4, v4, 0x1

    goto :goto_8

    :cond_14
    return-wide v1
.end method

.method public keySet()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "TK;>;"
        }
    .end annotation

    iget-object v0, p0, Lj$/util/concurrent/ConcurrentHashMap;->d:Lj$/util/concurrent/i;

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    new-instance v0, Lj$/util/concurrent/i;

    invoke-direct {v0, p0}, Lj$/util/concurrent/b;-><init>(Lj$/util/concurrent/ConcurrentHashMap;)V

    iput-object v0, p0, Lj$/util/concurrent/ConcurrentHashMap;->d:Lj$/util/concurrent/i;

    return-object v0
.end method

.method public final m([Lj$/util/concurrent/l;[Lj$/util/concurrent/l;)V
    .registers 33

    move-object/from16 v1, p0

    move-object/from16 v6, p1

    array-length v7, v6

    sget v0, Lj$/util/concurrent/ConcurrentHashMap;->g:I

    const/4 v8, 0x1

    if-le v0, v8, :cond_e

    ushr-int/lit8 v2, v7, 0x3

    div-int/2addr v2, v0

    goto :goto_f

    :cond_e
    move v2, v7

    :goto_f
    const/16 v9, 0x10

    if-ge v2, v9, :cond_16

    const/16 v10, 0x10

    goto :goto_17

    :cond_16
    move v10, v2

    :goto_17
    if-nez p2, :cond_29

    shl-int/lit8 v0, v7, 0x1

    :try_start_1b
    new-array v0, v0, [Lj$/util/concurrent/l;
    :try_end_1d
    .catchall {:try_start_1b .. :try_end_1d} :catchall_23

    iput-object v0, v1, Lj$/util/concurrent/ConcurrentHashMap;->b:[Lj$/util/concurrent/l;

    iput v7, v1, Lj$/util/concurrent/ConcurrentHashMap;->transferIndex:I

    move-object v11, v0

    goto :goto_2b

    :catchall_23
    const v0, 0x7fffffff

    iput v0, v1, Lj$/util/concurrent/ConcurrentHashMap;->sizeCtl:I

    return-void

    :cond_29
    move-object/from16 v11, p2

    :goto_2b
    array-length v12, v11

    new-instance v13, Lj$/util/concurrent/g;

    invoke-direct {v13, v11}, Lj$/util/concurrent/g;-><init>([Lj$/util/concurrent/l;)V

    const/4 v0, 0x0

    const/4 v2, 0x0

    const/4 v15, 0x1

    const/16 v16, 0x0

    :goto_36
    const/4 v3, -0x1

    if-eqz v15, :cond_7a

    add-int/lit8 v0, v0, -0x1

    if-ge v0, v2, :cond_3f

    if-eqz v16, :cond_44

    :cond_3f
    move/from16 v18, v0

    move/from16 v17, v2

    goto :goto_75

    :cond_44
    iget v4, v1, Lj$/util/concurrent/ConcurrentHashMap;->transferIndex:I

    if-gtz v4, :cond_4b

    const/4 v0, -0x1

    :goto_49
    const/4 v15, 0x0

    goto :goto_36

    :cond_4b
    move v3, v0

    sget-object v0, Lj$/util/concurrent/ConcurrentHashMap;->h:Lj$/sun/misc/a;

    move v5, v2

    move/from16 v17, v3

    sget-wide v2, Lj$/util/concurrent/ConcurrentHashMap;->j:J

    if-le v4, v10, :cond_60

    sub-int v18, v4, v10

    move/from16 v29, v17

    move/from16 v17, v5

    move/from16 v5, v18

    move/from16 v18, v29

    goto :goto_65

    :cond_60
    move/from16 v18, v17

    move/from16 v17, v5

    const/4 v5, 0x0

    :goto_65
    invoke-virtual/range {v0 .. v5}, Lj$/sun/misc/a;->c(Ljava/lang/Object;JII)Z

    move-result v0

    move v2, v5

    if-eqz v0, :cond_70

    add-int/lit8 v4, v4, -0x1

    move v0, v4

    goto :goto_49

    :cond_70
    move/from16 v2, v17

    move/from16 v0, v18

    goto :goto_36

    :goto_75
    move/from16 v2, v17

    move/from16 v0, v18

    goto :goto_49

    :cond_7a
    move/from16 v17, v2

    const/4 v2, 0x0

    if-ltz v0, :cond_85

    if-ge v0, v7, :cond_85

    add-int v4, v0, v7

    if-lt v4, v12, :cond_8f

    :cond_85
    move/from16 v20, v7

    move/from16 v21, v10

    const/16 v18, 0x1

    const/16 v19, 0x10

    goto/16 :goto_19b

    :cond_8f
    invoke-static {v6, v0}, Lj$/util/concurrent/ConcurrentHashMap;->k([Lj$/util/concurrent/l;I)Lj$/util/concurrent/l;

    move-result-object v5

    if-nez v5, :cond_a4

    invoke-static {v6, v0, v13}, Lj$/util/concurrent/ConcurrentHashMap;->b([Lj$/util/concurrent/l;ILj$/util/concurrent/l;)Z

    move-result v2

    move v15, v2

    move/from16 v20, v7

    move/from16 v21, v10

    const/16 v18, 0x1

    :goto_a0
    const/16 v19, 0x10

    goto/16 :goto_1ce

    :cond_a4
    const/16 v18, 0x1

    iget v8, v5, Lj$/util/concurrent/l;->a:I

    if-ne v8, v3, :cond_b0

    move/from16 v20, v7

    move/from16 v21, v10

    const/4 v15, 0x1

    goto :goto_a0

    :cond_b0
    monitor-enter v5

    :try_start_b1
    invoke-static {v6, v0}, Lj$/util/concurrent/ConcurrentHashMap;->k([Lj$/util/concurrent/l;I)Lj$/util/concurrent/l;

    move-result-object v3

    if-ne v3, v5, :cond_191

    if-ltz v8, :cond_110

    and-int v3, v8, v7

    iget-object v8, v5, Lj$/util/concurrent/l;->d:Lj$/util/concurrent/l;

    move-object v15, v5

    :goto_be
    if-eqz v8, :cond_d1

    const/16 v19, 0x10

    iget v9, v8, Lj$/util/concurrent/l;->a:I

    and-int/2addr v9, v7

    if-eq v9, v3, :cond_c9

    move-object v15, v8

    move v3, v9

    :cond_c9
    iget-object v8, v8, Lj$/util/concurrent/l;->d:Lj$/util/concurrent/l;

    const/16 v9, 0x10

    goto :goto_be

    :catchall_ce
    move-exception v0

    goto/16 :goto_199

    :cond_d1
    const/16 v19, 0x10

    if-nez v3, :cond_d8

    move-object v3, v2

    move-object v2, v15

    goto :goto_d9

    :cond_d8
    move-object v3, v15

    :goto_d9
    move-object v8, v5

    :goto_da
    if-eq v8, v15, :cond_100

    iget v9, v8, Lj$/util/concurrent/l;->a:I

    iget-object v14, v8, Lj$/util/concurrent/l;->b:Ljava/lang/Object;

    move/from16 v20, v7

    iget-object v7, v8, Lj$/util/concurrent/l;->c:Ljava/lang/Object;

    and-int v21, v9, v20

    if-nez v21, :cond_f1

    move/from16 v21, v10

    new-instance v10, Lj$/util/concurrent/l;

    invoke-direct {v10, v9, v14, v7, v2}, Lj$/util/concurrent/l;-><init>(ILjava/lang/Object;Ljava/lang/Object;Lj$/util/concurrent/l;)V

    move-object v2, v10

    goto :goto_f9

    :cond_f1
    move/from16 v21, v10

    new-instance v10, Lj$/util/concurrent/l;

    invoke-direct {v10, v9, v14, v7, v3}, Lj$/util/concurrent/l;-><init>(ILjava/lang/Object;Ljava/lang/Object;Lj$/util/concurrent/l;)V

    move-object v3, v10

    :goto_f9
    iget-object v8, v8, Lj$/util/concurrent/l;->d:Lj$/util/concurrent/l;

    move/from16 v7, v20

    move/from16 v10, v21

    goto :goto_da

    :cond_100
    move/from16 v20, v7

    move/from16 v21, v10

    invoke-static {v11, v0, v2}, Lj$/util/concurrent/ConcurrentHashMap;->h([Lj$/util/concurrent/l;ILj$/util/concurrent/l;)V

    invoke-static {v11, v4, v3}, Lj$/util/concurrent/ConcurrentHashMap;->h([Lj$/util/concurrent/l;ILj$/util/concurrent/l;)V

    invoke-static {v6, v0, v13}, Lj$/util/concurrent/ConcurrentHashMap;->h([Lj$/util/concurrent/l;ILj$/util/concurrent/l;)V

    :goto_10d
    const/4 v15, 0x1

    goto/16 :goto_197

    :cond_110
    move/from16 v20, v7

    move/from16 v21, v10

    const/16 v19, 0x10

    instance-of v3, v5, Lj$/util/concurrent/q;

    if-eqz v3, :cond_197

    move-object v3, v5

    check-cast v3, Lj$/util/concurrent/q;

    iget-object v7, v3, Lj$/util/concurrent/q;->f:Lj$/util/concurrent/r;

    move-object v8, v2

    move-object v9, v8

    move-object v10, v7

    const/4 v14, 0x0

    const/4 v15, 0x0

    move-object v7, v9

    :goto_125
    if-eqz v10, :cond_160

    move-object/from16 v28, v3

    iget v3, v10, Lj$/util/concurrent/l;->a:I

    new-instance v22, Lj$/util/concurrent/r;

    move/from16 v23, v3

    iget-object v3, v10, Lj$/util/concurrent/l;->b:Ljava/lang/Object;

    move-object/from16 v24, v3

    iget-object v3, v10, Lj$/util/concurrent/l;->c:Ljava/lang/Object;

    const/16 v26, 0x0

    const/16 v27, 0x0

    move-object/from16 v25, v3

    invoke-direct/range {v22 .. v27}, Lj$/util/concurrent/r;-><init>(ILjava/lang/Object;Ljava/lang/Object;Lj$/util/concurrent/l;Lj$/util/concurrent/r;)V

    move-object/from16 v3, v22

    and-int v22, v23, v20

    if-nez v22, :cond_150

    iput-object v9, v3, Lj$/util/concurrent/r;->h:Lj$/util/concurrent/r;

    if-nez v9, :cond_14a

    move-object v2, v3

    goto :goto_14c

    :cond_14a
    iput-object v3, v9, Lj$/util/concurrent/l;->d:Lj$/util/concurrent/l;

    :goto_14c
    add-int/lit8 v14, v14, 0x1

    move-object v9, v3

    goto :goto_15b

    :cond_150
    iput-object v8, v3, Lj$/util/concurrent/r;->h:Lj$/util/concurrent/r;

    if-nez v8, :cond_156

    move-object v7, v3

    goto :goto_158

    :cond_156
    iput-object v3, v8, Lj$/util/concurrent/l;->d:Lj$/util/concurrent/l;

    :goto_158
    add-int/lit8 v15, v15, 0x1

    move-object v8, v3

    :goto_15b
    iget-object v10, v10, Lj$/util/concurrent/l;->d:Lj$/util/concurrent/l;

    move-object/from16 v3, v28

    goto :goto_125

    :cond_160
    move-object/from16 v28, v3

    const/4 v3, 0x6

    if-gt v14, v3, :cond_16a

    invoke-static {v2}, Lj$/util/concurrent/ConcurrentHashMap;->p(Lj$/util/concurrent/r;)Lj$/util/concurrent/l;

    move-result-object v2

    goto :goto_175

    :cond_16a
    if-eqz v15, :cond_173

    new-instance v8, Lj$/util/concurrent/q;

    invoke-direct {v8, v2}, Lj$/util/concurrent/q;-><init>(Lj$/util/concurrent/r;)V

    move-object v2, v8

    goto :goto_175

    :cond_173
    move-object/from16 v2, v28

    :goto_175
    if-gt v15, v3, :cond_17c

    invoke-static {v7}, Lj$/util/concurrent/ConcurrentHashMap;->p(Lj$/util/concurrent/r;)Lj$/util/concurrent/l;

    move-result-object v3

    goto :goto_186

    :cond_17c
    if-eqz v14, :cond_184

    new-instance v3, Lj$/util/concurrent/q;

    invoke-direct {v3, v7}, Lj$/util/concurrent/q;-><init>(Lj$/util/concurrent/r;)V

    goto :goto_186

    :cond_184
    move-object/from16 v3, v28

    :goto_186
    invoke-static {v11, v0, v2}, Lj$/util/concurrent/ConcurrentHashMap;->h([Lj$/util/concurrent/l;ILj$/util/concurrent/l;)V

    invoke-static {v11, v4, v3}, Lj$/util/concurrent/ConcurrentHashMap;->h([Lj$/util/concurrent/l;ILj$/util/concurrent/l;)V

    invoke-static {v6, v0, v13}, Lj$/util/concurrent/ConcurrentHashMap;->h([Lj$/util/concurrent/l;ILj$/util/concurrent/l;)V

    goto/16 :goto_10d

    :cond_191
    move/from16 v20, v7

    move/from16 v21, v10

    const/16 v19, 0x10

    :cond_197
    :goto_197
    monitor-exit v5

    goto :goto_1ce

    :goto_199
    monitor-exit v5
    :try_end_19a
    .catchall {:try_start_b1 .. :try_end_19a} :catchall_ce

    throw v0

    :goto_19b
    if-eqz v16, :cond_1a9

    iput-object v2, v1, Lj$/util/concurrent/ConcurrentHashMap;->b:[Lj$/util/concurrent/l;

    iput-object v11, v1, Lj$/util/concurrent/ConcurrentHashMap;->a:[Lj$/util/concurrent/l;

    shl-int/lit8 v0, v20, 0x1

    ushr-int/lit8 v2, v20, 0x1

    sub-int/2addr v0, v2

    iput v0, v1, Lj$/util/concurrent/ConcurrentHashMap;->sizeCtl:I

    return-void

    :cond_1a9
    move v14, v0

    sget-object v0, Lj$/util/concurrent/ConcurrentHashMap;->h:Lj$/sun/misc/a;

    sget-wide v2, Lj$/util/concurrent/ConcurrentHashMap;->i:J

    iget v4, v1, Lj$/util/concurrent/ConcurrentHashMap;->sizeCtl:I

    add-int/lit8 v5, v4, -0x1

    invoke-virtual/range {v0 .. v5}, Lj$/sun/misc/a;->c(Ljava/lang/Object;JII)Z

    move-result v0

    if-eqz v0, :cond_1cd

    add-int/lit8 v4, v4, -0x2

    invoke-static/range {v20 .. v20}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v0

    const v1, 0x8000

    or-int/2addr v0, v1

    shl-int/lit8 v0, v0, 0x10

    if-eq v4, v0, :cond_1c7

    return-void

    :cond_1c7
    move/from16 v0, v20

    const/4 v15, 0x1

    const/16 v16, 0x1

    goto :goto_1ce

    :cond_1cd
    move v0, v14

    :goto_1ce
    move-object/from16 v1, p0

    move/from16 v2, v17

    move/from16 v7, v20

    move/from16 v10, v21

    const/4 v8, 0x1

    const/16 v9, 0x10

    goto/16 :goto_36
.end method

.method public final merge(Ljava/lang/Object;Ljava/lang/Object;Ljava/util/function/BiFunction;)Ljava/lang/Object;
    .registers 21

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    const/4 v4, 0x0

    if-eqz v0, :cond_f9

    if-eqz v2, :cond_f9

    if-eqz v3, :cond_f9

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v5

    invoke-static {v5}, Lj$/util/concurrent/ConcurrentHashMap;->i(I)I

    move-result v5

    iget-object v6, v1, Lj$/util/concurrent/ConcurrentHashMap;->a:[Lj$/util/concurrent/l;

    const/4 v7, 0x0

    move-object v9, v4

    const/4 v8, 0x0

    :cond_1c
    :goto_1c
    if-eqz v6, :cond_f3

    array-length v10, v6

    if-nez v10, :cond_23

    goto/16 :goto_f3

    :cond_23
    add-int/lit8 v10, v10, -0x1

    and-int/2addr v10, v5

    invoke-static {v6, v10}, Lj$/util/concurrent/ConcurrentHashMap;->k([Lj$/util/concurrent/l;I)Lj$/util/concurrent/l;

    move-result-object v11

    const/4 v12, 0x1

    if-nez v11, :cond_3a

    new-instance v11, Lj$/util/concurrent/l;

    invoke-direct {v11, v5, v0, v2}, Lj$/util/concurrent/l;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v6, v10, v11}, Lj$/util/concurrent/ConcurrentHashMap;->b([Lj$/util/concurrent/l;ILj$/util/concurrent/l;)Z

    move-result v10

    if-eqz v10, :cond_1c

    goto/16 :goto_ea

    :cond_3a
    iget v13, v11, Lj$/util/concurrent/l;->a:I

    const/4 v14, -0x1

    if-ne v13, v14, :cond_44

    invoke-virtual {v1, v6, v11}, Lj$/util/concurrent/ConcurrentHashMap;->d([Lj$/util/concurrent/l;Lj$/util/concurrent/l;)[Lj$/util/concurrent/l;

    move-result-object v6

    goto :goto_1c

    :cond_44
    monitor-enter v11

    :try_start_45
    invoke-static {v6, v10}, Lj$/util/concurrent/ConcurrentHashMap;->k([Lj$/util/concurrent/l;I)Lj$/util/concurrent/l;

    move-result-object v15

    if-ne v15, v11, :cond_de

    if-ltz v13, :cond_95

    move-object v13, v4

    move-object v9, v11

    const/4 v7, 0x1

    :goto_50
    iget v15, v9, Lj$/util/concurrent/l;->a:I

    if-ne v15, v5, :cond_7f

    iget-object v15, v9, Lj$/util/concurrent/l;->b:Ljava/lang/Object;

    if-eq v15, v0, :cond_64

    if-eqz v15, :cond_7f

    invoke-virtual {v0, v15}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_7f

    goto :goto_64

    :catchall_61
    move-exception v0

    goto/16 :goto_f1

    :cond_64
    :goto_64
    iget-object v12, v9, Lj$/util/concurrent/l;->c:Ljava/lang/Object;

    invoke-interface {v3, v12, v2}, Ljava/util/function/BiFunction;->apply(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    if-eqz v12, :cond_71

    iput-object v12, v9, Lj$/util/concurrent/l;->c:Ljava/lang/Object;

    move-object v9, v12

    goto/16 :goto_de

    :cond_71
    iget-object v8, v9, Lj$/util/concurrent/l;->d:Lj$/util/concurrent/l;

    if-eqz v13, :cond_78

    iput-object v8, v13, Lj$/util/concurrent/l;->d:Lj$/util/concurrent/l;

    goto :goto_7b

    :cond_78
    invoke-static {v6, v10, v8}, Lj$/util/concurrent/ConcurrentHashMap;->h([Lj$/util/concurrent/l;ILj$/util/concurrent/l;)V

    :goto_7b
    move-object v9, v12

    const/4 v8, -0x1

    goto/16 :goto_de

    :cond_7f
    iget-object v13, v9, Lj$/util/concurrent/l;->d:Lj$/util/concurrent/l;

    if-nez v13, :cond_8d

    new-instance v8, Lj$/util/concurrent/l;

    invoke-direct {v8, v5, v0, v2}, Lj$/util/concurrent/l;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    iput-object v8, v9, Lj$/util/concurrent/l;->d:Lj$/util/concurrent/l;

    move-object v9, v2

    const/4 v8, 0x1

    goto :goto_de

    :cond_8d
    add-int/lit8 v7, v7, 0x1

    move-object/from16 v16, v13

    move-object v13, v9

    move-object/from16 v9, v16

    goto :goto_50

    :cond_95
    instance-of v13, v11, Lj$/util/concurrent/q;

    if-eqz v13, :cond_d1

    move-object v7, v11

    check-cast v7, Lj$/util/concurrent/q;

    iget-object v9, v7, Lj$/util/concurrent/q;->e:Lj$/util/concurrent/r;

    if-nez v9, :cond_a2

    move-object v9, v4

    goto :goto_a6

    :cond_a2
    invoke-virtual {v9, v5, v0, v4}, Lj$/util/concurrent/r;->b(ILjava/lang/Object;Ljava/lang/Class;)Lj$/util/concurrent/r;

    move-result-object v9

    :goto_a6
    if-nez v9, :cond_aa

    move-object v13, v2

    goto :goto_b0

    :cond_aa
    iget-object v13, v9, Lj$/util/concurrent/l;->c:Ljava/lang/Object;

    invoke-interface {v3, v13, v2}, Ljava/util/function/BiFunction;->apply(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    :goto_b0
    if-eqz v13, :cond_bc

    if-eqz v9, :cond_b7

    iput-object v13, v9, Lj$/util/concurrent/l;->c:Ljava/lang/Object;

    goto :goto_ce

    :cond_b7
    invoke-virtual {v7, v5, v0, v13}, Lj$/util/concurrent/q;->e(ILjava/lang/Object;Ljava/lang/Object;)Lj$/util/concurrent/r;

    const/4 v8, 0x1

    goto :goto_ce

    :cond_bc
    if-eqz v9, :cond_ce

    invoke-virtual {v7, v9}, Lj$/util/concurrent/q;->f(Lj$/util/concurrent/r;)Z

    move-result v8

    if-eqz v8, :cond_cd

    iget-object v7, v7, Lj$/util/concurrent/q;->f:Lj$/util/concurrent/r;

    invoke-static {v7}, Lj$/util/concurrent/ConcurrentHashMap;->p(Lj$/util/concurrent/r;)Lj$/util/concurrent/l;

    move-result-object v7

    invoke-static {v6, v10, v7}, Lj$/util/concurrent/ConcurrentHashMap;->h([Lj$/util/concurrent/l;ILj$/util/concurrent/l;)V

    :cond_cd
    const/4 v8, -0x1

    :cond_ce
    :goto_ce
    const/4 v7, 0x2

    move-object v9, v13

    goto :goto_de

    :cond_d1
    instance-of v12, v11, Lj$/util/concurrent/m;

    if-nez v12, :cond_d6

    goto :goto_de

    :cond_d6
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "Recursive update"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_de
    :goto_de
    monitor-exit v11
    :try_end_df
    .catchall {:try_start_45 .. :try_end_df} :catchall_61

    if-eqz v7, :cond_1c

    const/16 v0, 0x8

    if-lt v7, v0, :cond_e8

    invoke-virtual {v1, v6, v10}, Lj$/util/concurrent/ConcurrentHashMap;->n([Lj$/util/concurrent/l;I)V

    :cond_e8
    move v12, v8

    move-object v2, v9

    :goto_ea
    if-eqz v12, :cond_f0

    int-to-long v3, v12

    invoke-virtual {v1, v3, v4, v7}, Lj$/util/concurrent/ConcurrentHashMap;->a(JI)V

    :cond_f0
    return-object v2

    :goto_f1
    :try_start_f1
    monitor-exit v11
    :try_end_f2
    .catchall {:try_start_f1 .. :try_end_f2} :catchall_61

    throw v0

    :cond_f3
    :goto_f3
    invoke-virtual {v1}, Lj$/util/concurrent/ConcurrentHashMap;->e()[Lj$/util/concurrent/l;

    move-result-object v6

    goto/16 :goto_1c

    :cond_f9
    throw v4
.end method

.method public final n([Lj$/util/concurrent/l;I)V
    .registers 13

    array-length v0, p1

    const/16 v1, 0x40

    if-ge v0, v1, :cond_b

    shl-int/lit8 p1, v0, 0x1

    invoke-virtual {p0, p1}, Lj$/util/concurrent/ConcurrentHashMap;->o(I)V

    return-void

    :cond_b
    invoke-static {p1, p2}, Lj$/util/concurrent/ConcurrentHashMap;->k([Lj$/util/concurrent/l;I)Lj$/util/concurrent/l;

    move-result-object v1

    if-eqz v1, :cond_49

    iget v0, v1, Lj$/util/concurrent/l;->a:I

    if-ltz v0, :cond_49

    monitor-enter v1

    :try_start_16
    invoke-static {p1, p2}, Lj$/util/concurrent/ConcurrentHashMap;->k([Lj$/util/concurrent/l;I)Lj$/util/concurrent/l;

    move-result-object v0

    if-ne v0, v1, :cond_45

    const/4 v0, 0x0

    move-object v2, v0

    move-object v3, v1

    :goto_1f
    if-eqz v3, :cond_3d

    new-instance v4, Lj$/util/concurrent/r;

    iget v5, v3, Lj$/util/concurrent/l;->a:I

    iget-object v6, v3, Lj$/util/concurrent/l;->b:Ljava/lang/Object;

    iget-object v7, v3, Lj$/util/concurrent/l;->c:Ljava/lang/Object;

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-direct/range {v4 .. v9}, Lj$/util/concurrent/r;-><init>(ILjava/lang/Object;Ljava/lang/Object;Lj$/util/concurrent/l;Lj$/util/concurrent/r;)V

    iput-object v2, v4, Lj$/util/concurrent/r;->h:Lj$/util/concurrent/r;

    if-nez v2, :cond_34

    move-object v0, v4

    goto :goto_36

    :cond_34
    iput-object v4, v2, Lj$/util/concurrent/l;->d:Lj$/util/concurrent/l;

    :goto_36
    iget-object v3, v3, Lj$/util/concurrent/l;->d:Lj$/util/concurrent/l;

    move-object v2, v4

    goto :goto_1f

    :catchall_3a
    move-exception v0

    move-object p1, v0

    goto :goto_47

    :cond_3d
    new-instance v2, Lj$/util/concurrent/q;

    invoke-direct {v2, v0}, Lj$/util/concurrent/q;-><init>(Lj$/util/concurrent/r;)V

    invoke-static {p1, p2, v2}, Lj$/util/concurrent/ConcurrentHashMap;->h([Lj$/util/concurrent/l;ILj$/util/concurrent/l;)V

    :cond_45
    monitor-exit v1

    return-void

    :goto_47
    monitor-exit v1
    :try_end_48
    .catchall {:try_start_16 .. :try_end_48} :catchall_3a

    throw p1

    :cond_49
    return-void
.end method

.method public final o(I)V
    .registers 11

    const/high16 v0, 0x20000000

    const/high16 v1, 0x40000000    # 2.0f

    if-lt p1, v0, :cond_9

    const/high16 p1, 0x40000000    # 2.0f

    goto :goto_12

    :cond_9
    ushr-int/lit8 v0, p1, 0x1

    add-int/2addr p1, v0

    add-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Lj$/util/concurrent/ConcurrentHashMap;->l(I)I

    move-result p1

    :cond_12
    :goto_12
    iget v6, p0, Lj$/util/concurrent/ConcurrentHashMap;->sizeCtl:I

    if-ltz v6, :cond_23

    iget-object v0, p0, Lj$/util/concurrent/ConcurrentHashMap;->a:[Lj$/util/concurrent/l;

    if-eqz v0, :cond_1d

    array-length v2, v0

    if-nez v2, :cond_1f

    :cond_1d
    move-object v3, p0

    goto :goto_48

    :cond_1f
    if-le p1, v6, :cond_23

    if-lt v2, v1, :cond_25

    :cond_23
    move-object v3, p0

    goto :goto_6e

    :cond_25
    iget-object v3, p0, Lj$/util/concurrent/ConcurrentHashMap;->a:[Lj$/util/concurrent/l;

    if-ne v0, v3, :cond_46

    invoke-static {v2}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v2

    const v3, 0x8000

    or-int/2addr v2, v3

    move v3, v2

    sget-object v2, Lj$/util/concurrent/ConcurrentHashMap;->h:Lj$/sun/misc/a;

    sget-wide v4, Lj$/util/concurrent/ConcurrentHashMap;->i:J

    shl-int/lit8 v3, v3, 0x10

    add-int/lit8 v7, v3, 0x2

    move-object v3, p0

    invoke-virtual/range {v2 .. v7}, Lj$/sun/misc/a;->c(Ljava/lang/Object;JII)Z

    move-result v2

    if-eqz v2, :cond_12

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v2}, Lj$/util/concurrent/ConcurrentHashMap;->m([Lj$/util/concurrent/l;[Lj$/util/concurrent/l;)V

    goto :goto_12

    :cond_46
    move-object v3, p0

    goto :goto_12

    :goto_48
    if-le v6, p1, :cond_4c

    move v8, v6

    goto :goto_4d

    :cond_4c
    move v8, p1

    :goto_4d
    sget-object v2, Lj$/util/concurrent/ConcurrentHashMap;->h:Lj$/sun/misc/a;

    sget-wide v4, Lj$/util/concurrent/ConcurrentHashMap;->i:J

    const/4 v7, -0x1

    invoke-virtual/range {v2 .. v7}, Lj$/sun/misc/a;->c(Ljava/lang/Object;JII)Z

    move-result v2

    if-eqz v2, :cond_12

    :try_start_58
    iget-object v2, v3, Lj$/util/concurrent/ConcurrentHashMap;->a:[Lj$/util/concurrent/l;

    if-ne v2, v0, :cond_68

    new-array v0, v8, [Lj$/util/concurrent/l;

    iput-object v0, v3, Lj$/util/concurrent/ConcurrentHashMap;->a:[Lj$/util/concurrent/l;
    :try_end_60
    .catchall {:try_start_58 .. :try_end_60} :catchall_65

    ushr-int/lit8 v0, v8, 0x2

    sub-int v6, v8, v0

    goto :goto_68

    :catchall_65
    move-exception v0

    move-object p1, v0

    goto :goto_6b

    :cond_68
    :goto_68
    iput v6, v3, Lj$/util/concurrent/ConcurrentHashMap;->sizeCtl:I

    goto :goto_12

    :goto_6b
    iput v6, v3, Lj$/util/concurrent/ConcurrentHashMap;->sizeCtl:I

    throw p1

    :goto_6e
    return-void
.end method

.method public put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TK;TV;)TV;"
        }
    .end annotation

    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, v0}, Lj$/util/concurrent/ConcurrentHashMap;->f(Ljava/lang/Object;Ljava/lang/Object;Z)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final putAll(Ljava/util/Map;)V
    .registers 5

    invoke-interface {p1}, Ljava/util/Map;->size()I

    move-result v0

    invoke-virtual {p0, v0}, Lj$/util/concurrent/ConcurrentHashMap;->o(I)V

    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_f
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_28

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v0, v2}, Lj$/util/concurrent/ConcurrentHashMap;->f(Ljava/lang/Object;Ljava/lang/Object;Z)Ljava/lang/Object;

    goto :goto_f

    :cond_28
    return-void
.end method

.method public putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TK;TV;)TV;"
        }
    .end annotation

    const/4 v0, 0x1

    invoke-virtual {p0, p1, p2, v0}, Lj$/util/concurrent/ConcurrentHashMap;->f(Ljava/lang/Object;Ljava/lang/Object;Z)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public remove(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            ")TV;"
        }
    .end annotation

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0, v0}, Lj$/util/concurrent/ConcurrentHashMap;->g(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public remove(Ljava/lang/Object;Ljava/lang/Object;)Z
    .registers 4

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-eqz p2, :cond_e

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0, p2}, Lj$/util/concurrent/ConcurrentHashMap;->g(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_e

    const/4 p1, 0x1

    return p1

    :cond_e
    const/4 p1, 0x0

    return p1
.end method

.method public final replace(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    const/4 v0, 0x0

    if-eqz p1, :cond_a

    if-eqz p2, :cond_a

    invoke-virtual {p0, p1, p2, v0}, Lj$/util/concurrent/ConcurrentHashMap;->g(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :cond_a
    throw v0
.end method

.method public final replace(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z
    .registers 4

    if-eqz p1, :cond_10

    if-eqz p2, :cond_10

    if-eqz p3, :cond_10

    invoke-virtual {p0, p1, p3, p2}, Lj$/util/concurrent/ConcurrentHashMap;->g(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_e

    const/4 p1, 0x1

    return p1

    :cond_e
    const/4 p1, 0x0

    return p1

    :cond_10
    const/4 p1, 0x0

    throw p1
.end method

.method public final replaceAll(Ljava/util/function/BiFunction;)V
    .registers 7

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, p0, Lj$/util/concurrent/ConcurrentHashMap;->a:[Lj$/util/concurrent/l;

    if-eqz v0, :cond_2d

    new-instance v1, Lj$/util/concurrent/p;

    array-length v2, v0

    const/4 v3, 0x0

    array-length v4, v0

    invoke-direct {v1, v0, v2, v3, v4}, Lj$/util/concurrent/p;-><init>([Lj$/util/concurrent/l;III)V

    :cond_f
    :goto_f
    invoke-virtual {v1}, Lj$/util/concurrent/p;->a()Lj$/util/concurrent/l;

    move-result-object v0

    if-eqz v0, :cond_2d

    iget-object v2, v0, Lj$/util/concurrent/l;->c:Ljava/lang/Object;

    iget-object v0, v0, Lj$/util/concurrent/l;->b:Ljava/lang/Object;

    :cond_19
    invoke-interface {p1, v0, v2}, Ljava/util/function/BiFunction;->apply(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p0, v0, v3, v2}, Lj$/util/concurrent/ConcurrentHashMap;->g(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_f

    invoke-virtual {p0, v0}, Lj$/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_19

    goto :goto_f

    :cond_2d
    return-void
.end method

.method public size()I
    .registers 6

    invoke-virtual {p0}, Lj$/util/concurrent/ConcurrentHashMap;->j()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-gez v4, :cond_c

    const/4 v0, 0x0

    return v0

    :cond_c
    const-wide/32 v2, 0x7fffffff

    cmp-long v4, v0, v2

    if-lez v4, :cond_17

    const v0, 0x7fffffff

    return v0

    :cond_17
    long-to-int v1, v0

    return v1
.end method

.method public final toString()Ljava/lang/String;
    .registers 6

    iget-object v0, p0, Lj$/util/concurrent/ConcurrentHashMap;->a:[Lj$/util/concurrent/l;

    const/4 v1, 0x0

    if-nez v0, :cond_7

    const/4 v2, 0x0

    goto :goto_8

    :cond_7
    array-length v2, v0

    :goto_8
    new-instance v3, Lj$/util/concurrent/p;

    invoke-direct {v3, v0, v2, v1, v2}, Lj$/util/concurrent/p;-><init>([Lj$/util/concurrent/l;III)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Lj$/util/concurrent/p;->a()Lj$/util/concurrent/l;

    move-result-object v1

    if-eqz v1, :cond_3e

    :goto_1a
    iget-object v2, v1, Lj$/util/concurrent/l;->b:Ljava/lang/Object;

    iget-object v1, v1, Lj$/util/concurrent/l;->c:Ljava/lang/Object;

    const-string v4, "(this Map)"

    if-ne v2, p0, :cond_23

    move-object v2, v4

    :cond_23
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v2, 0x3d

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    if-ne v1, p0, :cond_2e

    move-object v1, v4

    :cond_2e
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Lj$/util/concurrent/p;->a()Lj$/util/concurrent/l;

    move-result-object v1

    if-nez v1, :cond_38

    goto :goto_3e

    :cond_38
    const-string v2, ", "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1a

    :cond_3e
    :goto_3e
    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public values()Ljava/util/Collection;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "TV;>;"
        }
    .end annotation

    iget-object v0, p0, Lj$/util/concurrent/ConcurrentHashMap;->e:Lj$/util/concurrent/s;

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    new-instance v0, Lj$/util/concurrent/s;

    invoke-direct {v0, p0}, Lj$/util/concurrent/b;-><init>(Lj$/util/concurrent/ConcurrentHashMap;)V

    iput-object v0, p0, Lj$/util/concurrent/ConcurrentHashMap;->e:Lj$/util/concurrent/s;

    return-object v0
.end method
