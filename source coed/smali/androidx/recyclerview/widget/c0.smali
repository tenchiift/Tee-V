###### Class androidx.recyclerview.widget.c0 (androidx.recyclerview.widget.c0)
.class public final Landroidx/recyclerview/widget/c0;
.super Ljava/lang/Object;


# instance fields
.field public final a:Lv/g;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lv/g<",
            "Landroidx/recyclerview/widget/RecyclerView$d0;",
            "Landroidx/recyclerview/widget/c0$a;",
            ">;"
        }
    .end annotation
.end field

.field public final b:Lv/d;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lv/d<",
            "Landroidx/recyclerview/widget/RecyclerView$d0;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lv/g;

    invoke-direct {v0}, Lv/g;-><init>()V

    iput-object v0, p0, Landroidx/recyclerview/widget/c0;->a:Lv/g;

    new-instance v0, Lv/d;

    invoke-direct {v0}, Lv/d;-><init>()V

    iput-object v0, p0, Landroidx/recyclerview/widget/c0;->b:Lv/d;

    return-void
.end method


# virtual methods
.method public final a(Landroidx/recyclerview/widget/RecyclerView$d0;Landroidx/recyclerview/widget/RecyclerView$l$b;)V
    .registers 5

    iget-object v0, p0, Landroidx/recyclerview/widget/c0;->a:Lv/g;

    invoke-virtual {v0, p1}, Lv/g;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/recyclerview/widget/c0$a;

    if-nez v1, :cond_11

    invoke-static {}, Landroidx/recyclerview/widget/c0$a;->a()Landroidx/recyclerview/widget/c0$a;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lv/g;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_11
    iput-object p2, v1, Landroidx/recyclerview/widget/c0$a;->c:Landroidx/recyclerview/widget/RecyclerView$l$b;

    iget p1, v1, Landroidx/recyclerview/widget/c0$a;->a:I

    or-int/lit8 p1, p1, 0x8

    iput p1, v1, Landroidx/recyclerview/widget/c0$a;->a:I

    return-void
.end method

.method public final b(Landroidx/recyclerview/widget/RecyclerView$d0;I)Landroidx/recyclerview/widget/RecyclerView$l$b;
    .registers 8

    iget-object v0, p0, Landroidx/recyclerview/widget/c0;->a:Lv/g;

    invoke-virtual {v0, p1}, Lv/g;->d(Ljava/lang/Object;)I

    move-result p1

    const/4 v1, 0x0

    if-gez p1, :cond_a

    goto :goto_44

    :cond_a
    invoke-virtual {v0, p1}, Lv/g;->i(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/recyclerview/widget/c0$a;

    if-eqz v2, :cond_44

    iget v3, v2, Landroidx/recyclerview/widget/c0$a;->a:I

    and-int v4, v3, p2

    if-eqz v4, :cond_44

    not-int v4, p2

    and-int/2addr v3, v4

    iput v3, v2, Landroidx/recyclerview/widget/c0$a;->a:I

    const/4 v4, 0x4

    if-ne p2, v4, :cond_22

    iget-object p2, v2, Landroidx/recyclerview/widget/c0$a;->b:Landroidx/recyclerview/widget/RecyclerView$l$b;

    goto :goto_28

    :cond_22
    const/16 v4, 0x8

    if-ne p2, v4, :cond_3c

    iget-object p2, v2, Landroidx/recyclerview/widget/c0$a;->c:Landroidx/recyclerview/widget/RecyclerView$l$b;

    :goto_28
    and-int/lit8 v3, v3, 0xc

    if-nez v3, :cond_3b

    invoke-virtual {v0, p1}, Lv/g;->g(I)Ljava/lang/Object;

    const/4 p1, 0x0

    iput p1, v2, Landroidx/recyclerview/widget/c0$a;->a:I

    iput-object v1, v2, Landroidx/recyclerview/widget/c0$a;->b:Landroidx/recyclerview/widget/RecyclerView$l$b;

    iput-object v1, v2, Landroidx/recyclerview/widget/c0$a;->c:Landroidx/recyclerview/widget/RecyclerView$l$b;

    sget-object p1, Landroidx/recyclerview/widget/c0$a;->d:Ls0/d;

    invoke-virtual {p1, v2}, Ls0/d;->c(Ljava/lang/Object;)Z

    :cond_3b
    return-object p2

    :cond_3c
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Must provide flag PRE or POST"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_44
    :goto_44
    return-object v1
.end method

.method public final c(Landroidx/recyclerview/widget/RecyclerView$d0;)V
    .registers 3

    iget-object v0, p0, Landroidx/recyclerview/widget/c0;->a:Lv/g;

    invoke-virtual {v0, p1}, Lv/g;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/recyclerview/widget/c0$a;

    if-nez p1, :cond_b

    return-void

    :cond_b
    iget v0, p1, Landroidx/recyclerview/widget/c0$a;->a:I

    and-int/lit8 v0, v0, -0x2

    iput v0, p1, Landroidx/recyclerview/widget/c0$a;->a:I

    return-void
.end method

.method public final d(Landroidx/recyclerview/widget/RecyclerView$d0;)V
    .registers 8

    iget-object v0, p0, Landroidx/recyclerview/widget/c0;->b:Lv/d;

    invoke-virtual {v0}, Lv/d;->h()I

    move-result v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    :goto_8
    if-ltz v1, :cond_20

    invoke-virtual {v0, v1}, Lv/d;->i(I)Ljava/lang/Object;

    move-result-object v3

    if-ne p1, v3, :cond_1d

    iget-object v3, v0, Lv/d;->c:[Ljava/lang/Object;

    aget-object v4, v3, v1

    sget-object v5, Lv/e;->a:Ljava/lang/Object;

    if-eq v4, v5, :cond_20

    aput-object v5, v3, v1

    iput-boolean v2, v0, Lv/d;->a:Z

    goto :goto_20

    :cond_1d
    add-int/lit8 v1, v1, -0x1

    goto :goto_8

    :cond_20
    :goto_20
    iget-object v0, p0, Landroidx/recyclerview/widget/c0;->a:Lv/g;

    invoke-virtual {v0, p1}, Lv/g;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/recyclerview/widget/c0$a;

    if-eqz p1, :cond_37

    const/4 v0, 0x0

    iput v0, p1, Landroidx/recyclerview/widget/c0$a;->a:I

    const/4 v0, 0x0

    iput-object v0, p1, Landroidx/recyclerview/widget/c0$a;->b:Landroidx/recyclerview/widget/RecyclerView$l$b;

    iput-object v0, p1, Landroidx/recyclerview/widget/c0$a;->c:Landroidx/recyclerview/widget/RecyclerView$l$b;

    sget-object v0, Landroidx/recyclerview/widget/c0$a;->d:Ls0/d;

    invoke-virtual {v0, p1}, Ls0/d;->c(Ljava/lang/Object;)Z

    :cond_37
    return-void
.end method

###### Class androidx.recyclerview.widget.c0.a (androidx.recyclerview.widget.c0$a)
.class public final Landroidx/recyclerview/widget/c0$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# static fields
.field public static final d:Ls0/d;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ls0/d;"
        }
    .end annotation
.end field


# instance fields
.field public a:I

.field public b:Landroidx/recyclerview/widget/RecyclerView$l$b;

.field public c:Landroidx/recyclerview/widget/RecyclerView$l$b;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Ls0/d;

    const/16 v1, 0x14

    invoke-direct {v0, v1}, Ls0/d;-><init>(I)V

    sput-object v0, Landroidx/recyclerview/widget/c0$a;->d:Ls0/d;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a()Landroidx/recyclerview/widget/c0$a;
    .registers 1

    sget-object v0, Landroidx/recyclerview/widget/c0$a;->d:Ls0/d;

    invoke-virtual {v0}, Ls0/d;->a()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/recyclerview/widget/c0$a;

    if-nez v0, :cond_f

    new-instance v0, Landroidx/recyclerview/widget/c0$a;

    invoke-direct {v0}, Landroidx/recyclerview/widget/c0$a;-><init>()V

    :cond_f
    return-object v0
.end method
