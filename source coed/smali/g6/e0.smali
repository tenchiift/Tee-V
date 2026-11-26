###### Class g6.e0 (g6.e0)
.class public final Lg6/e0;
.super Ljava/lang/Object;


# instance fields
.field public a:I

.field public final b:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "TV;>;"
        }
    .end annotation
.end field

.field public final c:La9/a;


# direct methods
.method public constructor <init>(La9/a;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lg6/e0;->b:Landroid/util/SparseArray;

    iput-object p1, p0, Lg6/e0;->c:La9/a;

    const/4 p1, -0x1

    iput p1, p0, Lg6/e0;->a:I

    return-void
.end method


# virtual methods
.method public final a(I)Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TV;"
        }
    .end annotation

    iget v0, p0, Lg6/e0;->a:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_8

    const/4 v0, 0x0

    iput v0, p0, Lg6/e0;->a:I

    :cond_8
    :goto_8
    iget v0, p0, Lg6/e0;->a:I

    iget-object v1, p0, Lg6/e0;->b:Landroid/util/SparseArray;

    if-lez v0, :cond_1b

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v0

    if-ge p1, v0, :cond_1b

    iget v0, p0, Lg6/e0;->a:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lg6/e0;->a:I

    goto :goto_8

    :cond_1b
    :goto_1b
    iget v0, p0, Lg6/e0;->a:I

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    if-ge v0, v2, :cond_36

    iget v0, p0, Lg6/e0;->a:I

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v0

    if-lt p1, v0, :cond_36

    iget v0, p0, Lg6/e0;->a:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lg6/e0;->a:I

    goto :goto_1b

    :cond_36
    iget p1, p0, Lg6/e0;->a:I

    invoke-virtual {v1, p1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
