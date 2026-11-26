###### Class hb.e (hb.e)
.class public final Lhb/e;
.super Ljava/lang/Object;


# instance fields
.field public final a:Lab/c;

.field public final b:Lbb/b;

.field public final c:Ldb/b;

.field public final d:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Lhb/e$a;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lab/c;Lbb/b;Ldb/b;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lhb/e;->a:Lab/c;

    iput-object p2, p0, Lhb/e;->b:Lbb/b;

    iput-object p3, p0, Lhb/e;->c:Ldb/b;

    new-instance p1, Ljava/util/LinkedList;

    invoke-direct {p1}, Ljava/util/LinkedList;-><init>()V

    iput-object p1, p0, Lhb/e;->d:Ljava/util/LinkedList;

    return-void
.end method


# virtual methods
.method public final a(I)V
    .registers 6

    iget-object v0, p0, Lhb/e;->d:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->peekLast()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lhb/e$a;

    if-eqz v1, :cond_15

    iget v1, v1, Lhb/e$a;->c:I

    invoke-static {p1}, Ljava/lang/Integer;->signum(I)I

    move-result p1

    if-eq v1, p1, :cond_15

    invoke-virtual {v0}, Ljava/util/LinkedList;->removeLast()Ljava/lang/Object;

    :cond_15
    invoke-virtual {v0}, Ljava/util/AbstractCollection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_19
    :goto_19
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_58

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lhb/e$a;

    iget-object v1, v0, Lhb/e$a;->a:Landroid/view/View;

    iget-object v2, p0, Lhb/e;->b:Lbb/b;

    iget-object v3, v0, Lhb/e$a;->b:Landroid/view/View;

    invoke-virtual {v2, v1, v3}, Lbb/b;->a(Landroid/view/View;Landroid/view/View;)I

    move-result v2

    if-eqz v2, :cond_54

    invoke-static {v2}, Ljava/lang/Integer;->signum(I)I

    move-result v2

    iget v0, v0, Lhb/e$a;->c:I

    if-eq v2, v0, :cond_3a

    goto :goto_54

    :cond_3a
    iget-object v0, p0, Lhb/e;->c:Ldb/b;

    invoke-virtual {v0, v1}, Ldb/b;->e(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView$d0;

    move-result-object v0

    if-nez v0, :cond_44

    const/4 v0, 0x1

    goto :goto_52

    :cond_44
    iget-object v0, v0, Landroidx/recyclerview/widget/RecyclerView$d0;->itemView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroidx/recyclerview/widget/RecyclerView$p;

    iget-object v0, v0, Landroidx/recyclerview/widget/RecyclerView$p;->a:Landroidx/recyclerview/widget/RecyclerView$d0;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView$d0;->isRemoved()Z

    move-result v0

    :goto_52
    if-eqz v0, :cond_19

    :cond_54
    :goto_54
    invoke-interface {p1}, Ljava/util/Iterator;->remove()V

    goto :goto_19

    :cond_58
    return-void
.end method

.method public final b()Z
    .registers 4

    iget-object v0, p0, Lhb/e;->a:Lab/c;

    iget-boolean v1, v0, Lab/c;->o:Z

    const/4 v2, 0x0

    if-nez v1, :cond_8

    return v2

    :cond_8
    iget v0, v0, Lab/c;->q:I

    const v1, 0x7fffffff

    if-eq v0, v1, :cond_11

    const/4 v0, 0x1

    return v0

    :cond_11
    return v2
.end method

###### Class hb.e.a (hb.e$a)
.class public final Lhb/e$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:Landroid/view/View;

.field public final b:Landroid/view/View;

.field public final c:I


# direct methods
.method public constructor <init>(Landroid/view/View;Landroid/view/View;I)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lhb/e$a;->a:Landroid/view/View;

    iput-object p2, p0, Lhb/e$a;->b:Landroid/view/View;

    iput p3, p0, Lhb/e$a;->c:I

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lhb/e$a;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lhb/e$a;

    iget-object v1, p0, Lhb/e$a;->a:Landroid/view/View;

    iget-object v3, p1, Lhb/e$a;->a:Landroid/view/View;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    return v2

    :cond_17
    iget-object v1, p0, Lhb/e$a;->b:Landroid/view/View;

    iget-object v3, p1, Lhb/e$a;->b:Landroid/view/View;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_22

    return v2

    :cond_22
    iget v1, p0, Lhb/e$a;->c:I

    iget p1, p1, Lhb/e$a;->c:I

    if-eq v1, p1, :cond_29

    return v2

    :cond_29
    return v0
.end method

.method public final hashCode()I
    .registers 3

    iget-object v0, p0, Lhb/e$a;->a:Landroid/view/View;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lhb/e$a;->b:Landroid/view/View;

    if-nez v1, :cond_e

    const/4 v1, 0x0

    goto :goto_12

    :cond_e
    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    :goto_12
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lhb/e$a;->c:I

    add-int/2addr v0, v1

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "PendingAlignment(view="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lhb/e$a;->a:Landroid/view/View;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", childView="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lhb/e$a;->b:Landroid/view/View;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", sign="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ")"

    iget v2, p0, Lhb/e$a;->c:I

    invoke-static {v0, v2, v1}, La0/g;->c(Ljava/lang/StringBuilder;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
