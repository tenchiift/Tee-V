###### Class i5.j (i5.j)
.class public final Li5/j;
.super Ljava/lang/Object;


# instance fields
.field public final a:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Li5/i$a;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Li5/j;->a:Landroid/util/SparseArray;

    return-void
.end method


# virtual methods
.method public final a(ILcom/google/android/gms/cast/MediaInfo;J)V
    .registers 18

    sget-object v1, Li5/i$a;->d:Li5/i$a;

    iget-object v2, p0, Li5/j;->a:Landroid/util/SparseArray;

    invoke-virtual {v2, p1, v1}, Landroid/util/SparseArray;->get(ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Li5/i$a;

    const-wide v3, -0x7fffffffffffffffL    # -4.9E-324

    if-nez p2, :cond_13

    :cond_11
    move-wide v5, v3

    goto :goto_25

    :cond_13
    iget-wide v5, p2, Lcom/google/android/gms/cast/MediaInfo;->e:J

    const-wide/16 v7, -0x1

    cmp-long v9, v5, v7

    if-eqz v9, :cond_11

    const-wide/16 v7, -0x3e8

    cmp-long v9, v5, v7

    if-eqz v9, :cond_11

    invoke-static {v5, v6}, Lc5/f;->b(J)J

    move-result-wide v5

    :goto_25
    cmp-long v7, v5, v3

    if-nez v7, :cond_2b

    iget-wide v5, v1, Li5/i$a;->a:J

    :cond_2b
    move-wide v8, v5

    if-nez p2, :cond_32

    iget-boolean v0, v1, Li5/i$a;->c:Z

    move v12, v0

    goto :goto_3c

    :cond_32
    iget v0, p2, Lcom/google/android/gms/cast/MediaInfo;->b:I

    const/4 v5, 0x2

    if-ne v0, v5, :cond_3a

    const/4 v0, 0x1

    const/4 v12, 0x1

    goto :goto_3c

    :cond_3a
    const/4 v0, 0x0

    const/4 v12, 0x0

    :goto_3c
    cmp-long v0, p3, v3

    if-nez v0, :cond_44

    iget-wide v3, v1, Li5/i$a;->b:J

    move-wide v10, v3

    goto :goto_46

    :cond_44
    move-wide/from16 v10, p3

    :goto_46
    iget-wide v3, v1, Li5/i$a;->a:J

    cmp-long v0, v8, v3

    if-nez v0, :cond_57

    iget-wide v3, v1, Li5/i$a;->b:J

    cmp-long v0, v10, v3

    if-nez v0, :cond_57

    iget-boolean v0, v1, Li5/i$a;->c:Z

    if-ne v12, v0, :cond_57

    goto :goto_5d

    :cond_57
    new-instance v7, Li5/i$a;

    invoke-direct/range {v7 .. v12}, Li5/i$a;-><init>(JJZ)V

    move-object v1, v7

    :goto_5d
    invoke-virtual {v2, p1, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    return-void
.end method
