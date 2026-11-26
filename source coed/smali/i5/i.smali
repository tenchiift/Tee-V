###### Class i5.i (i5.i)
.class public final Li5/i;
.super Lc5/q1;


# static fields
.field public static final g:Li5/i;


# instance fields
.field public final b:Landroid/util/SparseIntArray;

.field public final c:[I

.field public final d:[J

.field public final e:[J

.field public final f:[Z


# direct methods
.method static constructor <clinit>()V
    .registers 3

    new-instance v0, Li5/i;

    const/4 v1, 0x0

    new-array v1, v1, [I

    new-instance v2, Landroid/util/SparseArray;

    invoke-direct {v2}, Landroid/util/SparseArray;-><init>()V

    invoke-direct {v0, v1, v2}, Li5/i;-><init>([ILandroid/util/SparseArray;)V

    sput-object v0, Li5/i;->g:Li5/i;

    return-void
.end method

.method public constructor <init>([ILandroid/util/SparseArray;)V
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([I",
            "Landroid/util/SparseArray<",
            "Li5/i$a;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Lc5/q1;-><init>()V

    array-length v0, p1

    new-instance v1, Landroid/util/SparseIntArray;

    invoke-direct {v1, v0}, Landroid/util/SparseIntArray;-><init>(I)V

    iput-object v1, p0, Li5/i;->b:Landroid/util/SparseIntArray;

    invoke-static {p1, v0}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object p1

    iput-object p1, p0, Li5/i;->c:[I

    new-array p1, v0, [J

    iput-object p1, p0, Li5/i;->d:[J

    new-array p1, v0, [J

    iput-object p1, p0, Li5/i;->e:[J

    new-array p1, v0, [Z

    iput-object p1, p0, Li5/i;->f:[Z

    const/4 p1, 0x0

    :goto_1e
    iget-object v0, p0, Li5/i;->c:[I

    array-length v1, v0

    if-ge p1, v1, :cond_52

    aget v0, v0, p1

    iget-object v1, p0, Li5/i;->b:Landroid/util/SparseIntArray;

    invoke-virtual {v1, v0, p1}, Landroid/util/SparseIntArray;->put(II)V

    sget-object v1, Li5/i$a;->d:Li5/i$a;

    invoke-virtual {p2, v0, v1}, Landroid/util/SparseArray;->get(ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Li5/i$a;

    iget-object v1, p0, Li5/i;->d:[J

    iget-wide v2, v0, Li5/i$a;->a:J

    aput-wide v2, v1, p1

    iget-object v1, p0, Li5/i;->e:[J

    iget-wide v2, v0, Li5/i$a;->b:J

    const-wide v4, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v6, v2, v4

    if-nez v6, :cond_47

    const-wide/16 v2, 0x0

    :cond_47
    aput-wide v2, v1, p1

    iget-object v1, p0, Li5/i;->f:[Z

    iget-boolean v0, v0, Li5/i$a;->c:Z

    aput-boolean v0, v1, p1

    add-int/lit8 p1, p1, 0x1

    goto :goto_1e

    :cond_52
    return-void
.end method


# virtual methods
.method public final b(Ljava/lang/Object;)I
    .registers 4

    instance-of v0, p1, Ljava/lang/Integer;

    const/4 v1, -0x1

    if-eqz v0, :cond_12

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iget-object v0, p0, Li5/i;->b:Landroid/util/SparseIntArray;

    invoke-virtual {v0, p1, v1}, Landroid/util/SparseIntArray;->get(II)I

    move-result p1

    return p1

    :cond_12
    return v1
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Li5/i;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Li5/i;

    iget-object v1, p0, Li5/i;->c:[I

    iget-object v3, p1, Li5/i;->c:[I

    invoke-static {v1, v3}, Ljava/util/Arrays;->equals([I[I)Z

    move-result v1

    if-eqz v1, :cond_35

    iget-object v1, p0, Li5/i;->d:[J

    iget-object v3, p1, Li5/i;->d:[J

    invoke-static {v1, v3}, Ljava/util/Arrays;->equals([J[J)Z

    move-result v1

    if-eqz v1, :cond_35

    iget-object v1, p0, Li5/i;->e:[J

    iget-object v3, p1, Li5/i;->e:[J

    invoke-static {v1, v3}, Ljava/util/Arrays;->equals([J[J)Z

    move-result v1

    if-eqz v1, :cond_35

    iget-object v1, p0, Li5/i;->f:[Z

    iget-object p1, p1, Li5/i;->f:[Z

    invoke-static {v1, p1}, Ljava/util/Arrays;->equals([Z[Z)Z

    move-result p1

    if-eqz p1, :cond_35

    return v0

    :cond_35
    return v2
.end method

.method public final f(ILc5/q1$b;Z)Lc5/q1$b;
    .registers 8

    iget-object p3, p0, Li5/i;->c:[I

    aget p3, p3, p1

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    iget-object v1, p0, Li5/i;->d:[J

    aget-wide v2, v1, p1

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lh6/a;->c:Lh6/a;

    iput-object v0, p2, Lc5/q1$b;->a:Ljava/lang/Object;

    iput-object p3, p2, Lc5/q1$b;->b:Ljava/lang/Object;

    iput p1, p2, Lc5/q1$b;->c:I

    iput-wide v2, p2, Lc5/q1$b;->d:J

    const-wide/16 v2, 0x0

    iput-wide v2, p2, Lc5/q1$b;->e:J

    iput-object v1, p2, Lc5/q1$b;->g:Lh6/a;

    const/4 p1, 0x0

    iput-boolean p1, p2, Lc5/q1$b;->f:Z

    return-object p2
.end method

.method public final h()I
    .registers 2

    iget-object v0, p0, Li5/i;->c:[I

    array-length v0, v0

    return v0
.end method

.method public final hashCode()I
    .registers 3

    iget-object v0, p0, Li5/i;->c:[I

    invoke-static {v0}, Ljava/util/Arrays;->hashCode([I)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Li5/i;->d:[J

    invoke-static {v1}, Ljava/util/Arrays;->hashCode([J)I

    move-result v1

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-object v0, p0, Li5/i;->e:[J

    invoke-static {v0}, Ljava/util/Arrays;->hashCode([J)I

    move-result v0

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Li5/i;->f:[Z

    invoke-static {v1}, Ljava/util/Arrays;->hashCode([Z)I

    move-result v1

    add-int/2addr v1, v0

    return v1
.end method

.method public final l(I)Ljava/lang/Object;
    .registers 3

    iget-object v0, p0, Li5/i;->c:[I

    aget p1, v0, p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1
.end method

.method public final m(ILc5/q1$c;J)Lc5/q1$c;
    .registers 37

    move-object/from16 v0, p0

    iget-object v1, v0, Li5/i;->d:[J

    aget-wide v17, v1, p1

    const-wide v1, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v3, v17, v1

    if-nez v3, :cond_12

    const/4 v1, 0x1

    const/4 v13, 0x1

    goto :goto_14

    :cond_12
    const/4 v1, 0x0

    const/4 v13, 0x0

    :goto_14
    sget-object v6, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    sget-object v1, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    sget-object v2, Landroid/net/Uri;->EMPTY:Landroid/net/Uri;

    iget-object v9, v0, Li5/i;->c:[I

    aget v1, v9, p1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    const/4 v4, 0x0

    if-eqz v2, :cond_30

    new-instance v1, Lc5/t0$f;

    const/4 v3, 0x0

    move-object v5, v4

    move-object v7, v6

    invoke-direct/range {v1 .. v8}, Lc5/t0$f;-><init>(Landroid/net/Uri;Ljava/lang/String;Lc5/t0$d;Lc5/t0$a;Ljava/util/List;Ljava/util/List;Ljava/lang/Object;)V

    move-object/from16 v22, v1

    goto :goto_32

    :cond_30
    move-object/from16 v22, v4

    :goto_32
    new-instance v19, Lc5/t0;

    new-instance v1, Lc5/t0$c;

    const-wide/high16 v2, -0x8000000000000000L

    invoke-direct {v1, v2, v3}, Lc5/t0$c;-><init>(J)V

    new-instance v23, Lc5/t0$e;

    const-wide v24, -0x7fffffffffffffffL    # -4.9E-324

    const v30, -0x800001

    move-wide/from16 v26, v24

    move-wide/from16 v28, v24

    move/from16 v31, v30

    invoke-direct/range {v23 .. v31}, Lc5/t0$e;-><init>(JJJFF)V

    sget-object v24, Lc5/u0;->s:Lc5/u0;

    const-string v20, ""

    move-object/from16 v21, v1

    invoke-direct/range {v19 .. v24}, Lc5/t0;-><init>(Ljava/lang/String;Lc5/t0$c;Lc5/t0$f;Lc5/t0$e;Lc5/u0;)V

    aget v1, v9, p1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    xor-int/lit8 v12, v13, 0x1

    iget-object v1, v0, Li5/i;->f:[Z

    aget-boolean v1, v1, p1

    if-eqz v1, :cond_68

    :goto_65
    move-object/from16 v14, v23

    goto :goto_6b

    :cond_68
    const/16 v23, 0x0

    goto :goto_65

    :goto_6b
    iget-object v1, v0, Li5/i;->e:[J

    aget-wide v15, v1, p1

    const-wide/16 v21, 0x0

    const/4 v5, 0x0

    const-wide v6, -0x7fffffffffffffffL    # -4.9E-324

    const-wide v8, -0x7fffffffffffffffL    # -4.9E-324

    const-wide v10, -0x7fffffffffffffffL    # -4.9E-324

    move/from16 v20, p1

    move-object/from16 v2, p2

    move-object/from16 v4, v19

    move/from16 v19, p1

    invoke-virtual/range {v2 .. v22}, Lc5/q1$c;->b(Ljava/lang/Object;Lc5/t0;Ljava/lang/Object;JJJZZLc5/t0$e;JJIIJ)V

    return-object p2
.end method

.method public final o()I
    .registers 2

    iget-object v0, p0, Li5/i;->c:[I

    array-length v0, v0

    return v0
.end method

###### Class i5.i.a (i5.i$a)
.class public final Li5/i$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# static fields
.field public static final d:Li5/i$a;


# instance fields
.field public final a:J

.field public final b:J

.field public final c:Z


# direct methods
.method static constructor <clinit>()V
    .registers 6

    new-instance v0, Li5/i$a;

    const-wide v3, -0x7fffffffffffffffL    # -4.9E-324

    const/4 v5, 0x0

    const-wide v1, -0x7fffffffffffffffL    # -4.9E-324

    invoke-direct/range {v0 .. v5}, Li5/i$a;-><init>(JJZ)V

    sput-object v0, Li5/i$a;->d:Li5/i$a;

    return-void
.end method

.method public constructor <init>(JJZ)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Li5/i$a;->a:J

    iput-wide p3, p0, Li5/i$a;->b:J

    iput-boolean p5, p0, Li5/i$a;->c:Z

    return-void
.end method
