###### Class ab.b (ab.b)
.class public final Lab/b;
.super Ljava/lang/Object;


# instance fields
.field public final a:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

.field public final b:Lab/c;

.field public final c:Ldb/b;

.field public final d:Lab/e;

.field public final e:Lhb/b;


# direct methods
.method public constructor <init>(Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;Lab/c;Ldb/b;Lab/e;Lhb/b;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lab/b;->a:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    iput-object p2, p0, Lab/b;->b:Lab/c;

    iput-object p3, p0, Lab/b;->c:Ldb/b;

    iput-object p4, p0, Lab/b;->d:Lab/e;

    iput-object p5, p0, Lab/b;->e:Lhb/b;

    return-void
.end method


# virtual methods
.method public final a(Landroidx/recyclerview/widget/RecyclerView$z;)I
    .registers 4

    iget-object v0, p0, Lab/b;->b:Lab/c;

    invoke-virtual {v0}, Lab/c;->b()Z

    move-result v1

    if-eqz v1, :cond_b

    iget p1, v0, Lab/c;->b:I

    return p1

    :cond_b
    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView$z;->b()I

    move-result v0

    const/4 v1, 0x1

    if-ge v0, v1, :cond_14

    const/4 p1, 0x0

    return p1

    :cond_14
    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView$z;->b()I

    move-result p1

    sub-int/2addr p1, v1

    iget-object v0, p0, Lab/b;->c:Ldb/b;

    invoke-virtual {v0, p1}, Ldb/b;->g(I)I

    move-result p1

    add-int/2addr p1, v1

    return p1
.end method

.method public final b(Landroidx/recyclerview/widget/RecyclerView$z;)I
    .registers 4

    iget-object v0, p0, Lab/b;->b:Lab/c;

    invoke-virtual {v0}, Lab/c;->a()Z

    move-result v1

    if-eqz v1, :cond_b

    iget p1, v0, Lab/c;->b:I

    return p1

    :cond_b
    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView$z;->b()I

    move-result v0

    const/4 v1, 0x1

    if-ge v0, v1, :cond_14

    const/4 p1, 0x0

    return p1

    :cond_14
    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView$z;->b()I

    move-result p1

    sub-int/2addr p1, v1

    iget-object v0, p0, Lab/b;->c:Ldb/b;

    invoke-virtual {v0, p1}, Ldb/b;->g(I)I

    move-result p1

    add-int/2addr p1, v1

    return p1
.end method
