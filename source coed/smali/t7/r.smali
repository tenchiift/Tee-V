###### Class t7.r (t7.r)
.class public final Lt7/r;
.super Ljava/lang/Object;


# instance fields
.field public final a:Landroid/util/SparseIntArray;

.field public final b:Lq7/c;


# direct methods
.method public constructor <init>()V
    .registers 3

    sget-object v0, Lq7/c;->d:Lq7/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v1, Landroid/util/SparseIntArray;

    invoke-direct {v1}, Landroid/util/SparseIntArray;-><init>()V

    iput-object v1, p0, Lt7/r;->a:Landroid/util/SparseIntArray;

    iput-object v0, p0, Lt7/r;->b:Lq7/c;

    return-void
.end method
