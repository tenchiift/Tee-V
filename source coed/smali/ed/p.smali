###### Class ed.p (ed.p)
.class public final Led/p;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<E:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# static fields
.field public static final synthetic e:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

.field public static final synthetic f:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

.field public static final g:Led/z;


# instance fields
.field private volatile synthetic _next$volatile:Ljava/lang/Object;

.field private volatile synthetic _state$volatile:J

.field public final a:I

.field public final b:Z

.field public final c:I

.field public final synthetic d:Ljava/util/concurrent/atomic/AtomicReferenceArray;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    const-class v0, Ljava/lang/Object;

    const-string v1, "_next$volatile"

    const-class v2, Led/p;

    invoke-static {v2, v0, v1}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->newUpdater(Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/String;)Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    move-result-object v0

    sput-object v0, Led/p;->e:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    const-string v0, "_state$volatile"

    invoke-static {v2, v0}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->newUpdater(Ljava/lang/Class;Ljava/lang/String;)Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    move-result-object v0

    sput-object v0, Led/p;->f:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    new-instance v0, Led/z;

    const-string v1, "REMOVE_FROZEN"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Led/z;-><init>(Ljava/lang/Object;I)V

    sput-object v0, Led/p;->g:Led/z;

    return-void
.end method

.method public constructor <init>(IZ)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Led/p;->a:I

    iput-boolean p2, p0, Led/p;->b:Z

    add-int/lit8 p2, p1, -0x1

    iput p2, p0, Led/p;->c:I

    new-instance v0, Ljava/util/concurrent/atomic/AtomicReferenceArray;

    invoke-direct {v0, p1}, Ljava/util/concurrent/atomic/AtomicReferenceArray;-><init>(I)V

    iput-object v0, p0, Led/p;->d:Ljava/util/concurrent/atomic/AtomicReferenceArray;

    const v0, 0x3fffffff    # 1.9999999f

    const-string v1, "Check failed."

    if-gt p2, v0, :cond_23

    and-int/2addr p1, p2

    if-nez p1, :cond_1d

    return-void

    :cond_1d
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_23
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public final a(Ljava/lang/Object;)I
    .registers 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;)I"
        }
    .end annotation

    :cond_0
    sget-object v0, Led/p;->f:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->get(Ljava/lang/Object;)J

    move-result-wide v3

    const-wide/high16 v1, 0x3000000000000000L    # 1.727233711018889E-77

    and-long/2addr v1, v3

    const-wide/16 v7, 0x0

    cmp-long v5, v1, v7

    if-eqz v5, :cond_18

    const-wide/high16 v0, 0x2000000000000000L

    and-long/2addr v0, v3

    cmp-long p1, v0, v7

    if-eqz p1, :cond_4f

    const/4 p1, 0x2

    return p1

    :cond_18
    const-wide/32 v1, 0x3fffffff

    and-long/2addr v1, v3

    long-to-int v2, v1

    const-wide v5, 0xfffffffc0000000L

    and-long/2addr v5, v3

    const/16 v1, 0x1e

    shr-long/2addr v5, v1

    long-to-int v9, v5

    add-int/lit8 v5, v9, 0x2

    iget v10, p0, Led/p;->c:I

    and-int/2addr v5, v10

    and-int v6, v2, v10

    if-ne v5, v6, :cond_31

    goto :goto_4f

    :cond_31
    iget-boolean v5, p0, Led/p;->b:Z

    const v6, 0x3fffffff    # 1.9999999f

    iget-object v11, p0, Led/p;->d:Ljava/util/concurrent/atomic/AtomicReferenceArray;

    if-nez v5, :cond_51

    and-int v5, v9, v10

    invoke-virtual {v11, v5}, Ljava/util/concurrent/atomic/AtomicReferenceArray;->get(I)Ljava/lang/Object;

    move-result-object v5

    if-eqz v5, :cond_51

    const/16 v0, 0x400

    iget v1, p0, Led/p;->a:I

    if-lt v1, v0, :cond_4f

    sub-int/2addr v9, v2

    and-int v0, v9, v6

    shr-int/lit8 v1, v1, 0x1

    if-le v0, v1, :cond_0

    :cond_4f
    :goto_4f
    const/4 p1, 0x1

    return p1

    :cond_51
    add-int/lit8 v2, v9, 0x1

    and-int/2addr v2, v6

    const-wide v5, -0xfffffffc0000001L    # -3.1050369248997324E231

    and-long/2addr v5, v3

    int-to-long v12, v2

    shl-long v1, v12, v1

    or-long/2addr v5, v1

    sget-object v1, Led/p;->f:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    move-object v2, p0

    invoke-virtual/range {v1 .. v6}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->compareAndSet(Ljava/lang/Object;JJ)Z

    move-result v1

    if-eqz v1, :cond_0

    and-int v1, v9, v10

    invoke-virtual {v11, v1, p1}, Ljava/util/concurrent/atomic/AtomicReferenceArray;->set(ILjava/lang/Object;)V

    move-object v1, p0

    :cond_6d
    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->get(Ljava/lang/Object;)J

    move-result-wide v2

    const-wide/high16 v4, 0x1000000000000000L

    and-long/2addr v2, v4

    cmp-long v4, v2, v7

    if-eqz v4, :cond_96

    invoke-virtual {v1}, Led/p;->c()Led/p;

    move-result-object v1

    iget-object v2, v1, Led/p;->d:Ljava/util/concurrent/atomic/AtomicReferenceArray;

    iget v3, v1, Led/p;->c:I

    and-int/2addr v3, v9

    invoke-virtual {v2, v3}, Ljava/util/concurrent/atomic/AtomicReferenceArray;->get(I)Ljava/lang/Object;

    move-result-object v4

    instance-of v5, v4, Led/p$a;

    if-eqz v5, :cond_93

    check-cast v4, Led/p$a;

    iget v4, v4, Led/p$a;->a:I

    if-ne v4, v9, :cond_93

    invoke-virtual {v2, v3, p1}, Ljava/util/concurrent/atomic/AtomicReferenceArray;->set(ILjava/lang/Object;)V

    goto :goto_94

    :cond_93
    const/4 v1, 0x0

    :goto_94
    if-nez v1, :cond_6d

    :cond_96
    const/4 p1, 0x0

    return p1
.end method

.method public final b()Z
    .registers 12

    :cond_0
    sget-object v0, Led/p;->f:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->get(Ljava/lang/Object;)J

    move-result-wide v2

    const-wide/high16 v4, 0x2000000000000000L

    and-long v6, v2, v4

    const/4 v8, 0x1

    const-wide/16 v9, 0x0

    cmp-long v1, v6, v9

    if-eqz v1, :cond_12

    return v8

    :cond_12
    const-wide/high16 v6, 0x1000000000000000L

    and-long/2addr v6, v2

    cmp-long v1, v6, v9

    if-eqz v1, :cond_1b

    const/4 v0, 0x0

    return v0

    :cond_1b
    or-long/2addr v4, v2

    move-object v1, p0

    invoke-virtual/range {v0 .. v5}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->compareAndSet(Ljava/lang/Object;JJ)Z

    move-result v0

    if-eqz v0, :cond_0

    return v8
.end method

.method public final c()Led/p;
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Led/p<",
            "TE;>;"
        }
    .end annotation

    :cond_0
    sget-object v0, Led/p;->f:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->get(Ljava/lang/Object;)J

    move-result-wide v2

    const-wide/high16 v4, 0x1000000000000000L

    and-long v6, v2, v4

    const-wide/16 v8, 0x0

    cmp-long v1, v6, v8

    if-eqz v1, :cond_12

    move-object v1, p0

    goto :goto_1b

    :cond_12
    or-long/2addr v4, v2

    move-object v1, p0

    invoke-virtual/range {v0 .. v5}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->compareAndSet(Ljava/lang/Object;JJ)Z

    move-result v2

    if-eqz v2, :cond_0

    move-wide v2, v4

    :goto_1b
    sget-object v4, Led/p;->e:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v4, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Led/p;

    if-eqz v5, :cond_26

    return-object v5

    :cond_26
    new-instance v5, Led/p;

    iget v6, v1, Led/p;->a:I

    mul-int/lit8 v6, v6, 0x2

    iget-boolean v7, v1, Led/p;->b:Z

    invoke-direct {v5, v6, v7}, Led/p;-><init>(IZ)V

    const-wide/32 v6, 0x3fffffff

    and-long/2addr v6, v2

    long-to-int v7, v6

    const-wide v8, 0xfffffffc0000000L

    and-long/2addr v8, v2

    const/16 v6, 0x1e

    shr-long/2addr v8, v6

    long-to-int v6, v8

    :goto_40
    iget v8, v1, Led/p;->c:I

    and-int v9, v7, v8

    and-int/2addr v8, v6

    if-eq v9, v8, :cond_5f

    iget-object v8, v1, Led/p;->d:Ljava/util/concurrent/atomic/AtomicReferenceArray;

    invoke-virtual {v8, v9}, Ljava/util/concurrent/atomic/AtomicReferenceArray;->get(I)Ljava/lang/Object;

    move-result-object v8

    if-nez v8, :cond_54

    new-instance v8, Led/p$a;

    invoke-direct {v8, v7}, Led/p$a;-><init>(I)V

    :cond_54
    iget v9, v5, Led/p;->c:I

    and-int/2addr v9, v7

    iget-object v10, v5, Led/p;->d:Ljava/util/concurrent/atomic/AtomicReferenceArray;

    invoke-virtual {v10, v9, v8}, Ljava/util/concurrent/atomic/AtomicReferenceArray;->set(ILjava/lang/Object;)V

    add-int/lit8 v7, v7, 0x1

    goto :goto_40

    :cond_5f
    const-wide v6, -0x1000000000000001L    # -3.1050361846014175E231

    and-long/2addr v6, v2

    invoke-virtual {v0, v5, v6, v7}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->set(Ljava/lang/Object;J)V

    :cond_68
    const/4 v6, 0x0

    invoke-virtual {v4, p0, v6, v5}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_70

    goto :goto_1b

    :cond_70
    invoke-virtual {v4, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    if-eqz v6, :cond_68

    goto :goto_1b
.end method

.method public final d()Ljava/lang/Object;
    .registers 31

    move-object/from16 v1, p0

    :cond_2
    sget-object v6, Led/p;->f:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    invoke-virtual {v6, v1}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->get(Ljava/lang/Object;)J

    move-result-wide v2

    const-wide/high16 v7, 0x1000000000000000L

    and-long v4, v2, v7

    const-wide/16 v9, 0x0

    cmp-long v0, v4, v9

    if-eqz v0, :cond_15

    sget-object v0, Led/p;->g:Led/z;

    return-object v0

    :cond_15
    const-wide/32 v11, 0x3fffffff

    and-long v4, v2, v11

    long-to-int v0, v4

    const-wide v4, 0xfffffffc0000000L

    and-long/2addr v4, v2

    const/16 v13, 0x1e

    shr-long/2addr v4, v13

    long-to-int v5, v4

    iget v4, v1, Led/p;->c:I

    and-int/2addr v5, v4

    and-int v13, v0, v4

    const/4 v14, 0x0

    if-ne v5, v13, :cond_2e

    goto :goto_41

    :cond_2e
    iget-object v15, v1, Led/p;->d:Ljava/util/concurrent/atomic/AtomicReferenceArray;

    invoke-virtual {v15, v13}, Ljava/util/concurrent/atomic/AtomicReferenceArray;->get(I)Ljava/lang/Object;

    move-result-object v4

    iget-boolean v5, v1, Led/p;->b:Z

    if-nez v4, :cond_3b

    if-eqz v5, :cond_2

    goto :goto_41

    :cond_3b
    move-wide/from16 v16, v7

    instance-of v7, v4, Led/p$a;

    if-eqz v7, :cond_42

    :goto_41
    return-object v14

    :cond_42
    add-int/lit8 v0, v0, 0x1

    const v7, 0x3fffffff    # 1.9999999f

    and-int/2addr v0, v7

    const-wide/32 v7, -0x40000000

    and-long v18, v2, v7

    move-wide/from16 v20, v7

    int-to-long v7, v0

    or-long v18, v18, v7

    sget-object v0, Led/p;->f:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    move-wide/from16 v28, v18

    move-object/from16 v18, v4

    move/from16 v19, v5

    move-wide/from16 v4, v28

    invoke-virtual/range {v0 .. v5}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->compareAndSet(Ljava/lang/Object;JJ)Z

    move-result v0

    if-eqz v0, :cond_66

    invoke-virtual {v15, v13, v14}, Ljava/util/concurrent/atomic/AtomicReferenceArray;->set(ILjava/lang/Object;)V

    return-object v18

    :cond_66
    move-object/from16 v1, p0

    if-eqz v19, :cond_2

    :cond_6a
    :goto_6a
    invoke-virtual {v6, v1}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->get(Ljava/lang/Object;)J

    move-result-wide v24

    and-long v2, v24, v11

    long-to-int v0, v2

    and-long v2, v24, v16

    cmp-long v4, v2, v9

    if-eqz v4, :cond_7d

    invoke-virtual {v1}, Led/p;->c()Led/p;

    move-result-object v0

    move-object v1, v0

    goto :goto_96

    :cond_7d
    and-long v2, v24, v20

    or-long v26, v2, v7

    sget-object v22, Led/p;->f:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    move-object/from16 v23, v1

    invoke-virtual/range {v22 .. v27}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->compareAndSet(Ljava/lang/Object;JJ)Z

    move-result v1

    move-object/from16 v2, v23

    if-eqz v1, :cond_99

    iget-object v1, v2, Led/p;->d:Ljava/util/concurrent/atomic/AtomicReferenceArray;

    iget v2, v2, Led/p;->c:I

    and-int/2addr v0, v2

    invoke-virtual {v1, v0, v14}, Ljava/util/concurrent/atomic/AtomicReferenceArray;->set(ILjava/lang/Object;)V

    move-object v1, v14

    :goto_96
    if-nez v1, :cond_6a

    return-object v18

    :cond_99
    move-object v1, v2

    goto :goto_6a
.end method

###### Class ed.p.a (ed.p$a)
.class public final Led/p$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:I


# direct methods
.method public constructor <init>(I)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Led/p$a;->a:I

    return-void
.end method
