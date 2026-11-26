###### Class androidx.recyclerview.widget.b0 (androidx.recyclerview.widget.b0)
.class public final Landroidx/recyclerview/widget/b0;
.super Ljava/lang/Object;


# instance fields
.field public final a:Landroidx/recyclerview/widget/b0$b;

.field public final b:Landroidx/recyclerview/widget/b0$a;


# direct methods
.method public constructor <init>(Landroidx/recyclerview/widget/b0$b;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/recyclerview/widget/b0;->a:Landroidx/recyclerview/widget/b0$b;

    new-instance p1, Landroidx/recyclerview/widget/b0$a;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p1, Landroidx/recyclerview/widget/b0$a;->a:I

    iput-object p1, p0, Landroidx/recyclerview/widget/b0;->b:Landroidx/recyclerview/widget/b0$a;

    return-void
.end method


# virtual methods
.method public final a(IIII)Landroid/view/View;
    .registers 14

    iget-object v0, p0, Landroidx/recyclerview/widget/b0;->a:Landroidx/recyclerview/widget/b0$b;

    invoke-interface {v0}, Landroidx/recyclerview/widget/b0$b;->b()I

    move-result v1

    invoke-interface {v0}, Landroidx/recyclerview/widget/b0$b;->c()I

    move-result v2

    if-le p2, p1, :cond_e

    const/4 v3, 0x1

    goto :goto_f

    :cond_e
    const/4 v3, -0x1

    :goto_f
    const/4 v4, 0x0

    :goto_10
    if-eq p1, p2, :cond_40

    invoke-interface {v0, p1}, Landroidx/recyclerview/widget/b0$b;->d(I)Landroid/view/View;

    move-result-object v5

    invoke-interface {v0, v5}, Landroidx/recyclerview/widget/b0$b;->a(Landroid/view/View;)I

    move-result v6

    invoke-interface {v0, v5}, Landroidx/recyclerview/widget/b0$b;->e(Landroid/view/View;)I

    move-result v7

    iget-object v8, p0, Landroidx/recyclerview/widget/b0;->b:Landroidx/recyclerview/widget/b0$a;

    iput v1, v8, Landroidx/recyclerview/widget/b0$a;->b:I

    iput v2, v8, Landroidx/recyclerview/widget/b0$a;->c:I

    iput v6, v8, Landroidx/recyclerview/widget/b0$a;->d:I

    iput v7, v8, Landroidx/recyclerview/widget/b0$a;->e:I

    if-eqz p3, :cond_33

    iput p3, v8, Landroidx/recyclerview/widget/b0$a;->a:I

    invoke-virtual {v8}, Landroidx/recyclerview/widget/b0$a;->a()Z

    move-result v6

    if-eqz v6, :cond_33

    return-object v5

    :cond_33
    if-eqz p4, :cond_3e

    iput p4, v8, Landroidx/recyclerview/widget/b0$a;->a:I

    invoke-virtual {v8}, Landroidx/recyclerview/widget/b0$a;->a()Z

    move-result v6

    if-eqz v6, :cond_3e

    move-object v4, v5

    :cond_3e
    add-int/2addr p1, v3

    goto :goto_10

    :cond_40
    return-object v4
.end method

.method public final b(Landroid/view/View;)Z
    .registers 6

    iget-object v0, p0, Landroidx/recyclerview/widget/b0;->a:Landroidx/recyclerview/widget/b0$b;

    invoke-interface {v0}, Landroidx/recyclerview/widget/b0$b;->b()I

    move-result v1

    invoke-interface {v0}, Landroidx/recyclerview/widget/b0$b;->c()I

    move-result v2

    invoke-interface {v0, p1}, Landroidx/recyclerview/widget/b0$b;->a(Landroid/view/View;)I

    move-result v3

    invoke-interface {v0, p1}, Landroidx/recyclerview/widget/b0$b;->e(Landroid/view/View;)I

    move-result p1

    iget-object v0, p0, Landroidx/recyclerview/widget/b0;->b:Landroidx/recyclerview/widget/b0$a;

    iput v1, v0, Landroidx/recyclerview/widget/b0$a;->b:I

    iput v2, v0, Landroidx/recyclerview/widget/b0$a;->c:I

    iput v3, v0, Landroidx/recyclerview/widget/b0$a;->d:I

    iput p1, v0, Landroidx/recyclerview/widget/b0$a;->e:I

    const/16 p1, 0x6003

    iput p1, v0, Landroidx/recyclerview/widget/b0$a;->a:I

    invoke-virtual {v0}, Landroidx/recyclerview/widget/b0$a;->a()Z

    move-result p1

    return p1
.end method

###### Class androidx.recyclerview.widget.b0.a (androidx.recyclerview.widget.b0$a)
.class public final Landroidx/recyclerview/widget/b0$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field public a:I

.field public b:I

.field public c:I

.field public d:I

.field public e:I


# virtual methods
.method public final a()Z
    .registers 7

    iget v0, p0, Landroidx/recyclerview/widget/b0$a;->a:I

    and-int/lit8 v1, v0, 0x7

    const/4 v2, 0x2

    const/4 v3, 0x4

    const/4 v4, 0x1

    if-eqz v1, :cond_1a

    iget v1, p0, Landroidx/recyclerview/widget/b0$a;->d:I

    iget v5, p0, Landroidx/recyclerview/widget/b0$a;->b:I

    if-le v1, v5, :cond_11

    const/4 v1, 0x1

    goto :goto_16

    :cond_11
    if-ne v1, v5, :cond_15

    const/4 v1, 0x2

    goto :goto_16

    :cond_15
    const/4 v1, 0x4

    :goto_16
    and-int/2addr v1, v0

    if-nez v1, :cond_1a

    goto :goto_5c

    :cond_1a
    and-int/lit8 v1, v0, 0x70

    if-eqz v1, :cond_30

    iget v1, p0, Landroidx/recyclerview/widget/b0$a;->d:I

    iget v5, p0, Landroidx/recyclerview/widget/b0$a;->c:I

    if-le v1, v5, :cond_26

    const/4 v1, 0x1

    goto :goto_2b

    :cond_26
    if-ne v1, v5, :cond_2a

    const/4 v1, 0x2

    goto :goto_2b

    :cond_2a
    const/4 v1, 0x4

    :goto_2b
    shl-int/2addr v1, v3

    and-int/2addr v1, v0

    if-nez v1, :cond_30

    goto :goto_5c

    :cond_30
    and-int/lit16 v1, v0, 0x700

    if-eqz v1, :cond_47

    iget v1, p0, Landroidx/recyclerview/widget/b0$a;->e:I

    iget v5, p0, Landroidx/recyclerview/widget/b0$a;->b:I

    if-le v1, v5, :cond_3c

    const/4 v1, 0x1

    goto :goto_41

    :cond_3c
    if-ne v1, v5, :cond_40

    const/4 v1, 0x2

    goto :goto_41

    :cond_40
    const/4 v1, 0x4

    :goto_41
    shl-int/lit8 v1, v1, 0x8

    and-int/2addr v1, v0

    if-nez v1, :cond_47

    goto :goto_5c

    :cond_47
    and-int/lit16 v1, v0, 0x7000

    if-eqz v1, :cond_5e

    iget v1, p0, Landroidx/recyclerview/widget/b0$a;->e:I

    iget v5, p0, Landroidx/recyclerview/widget/b0$a;->c:I

    if-le v1, v5, :cond_53

    const/4 v2, 0x1

    goto :goto_57

    :cond_53
    if-ne v1, v5, :cond_56

    goto :goto_57

    :cond_56
    const/4 v2, 0x4

    :goto_57
    shl-int/lit8 v1, v2, 0xc

    and-int/2addr v0, v1

    if-nez v0, :cond_5e

    :goto_5c
    const/4 v0, 0x0

    return v0

    :cond_5e
    return v4
.end method

###### Class androidx.recyclerview.widget.b0.b (androidx.recyclerview.widget.b0$b)
.class public interface abstract Landroidx/recyclerview/widget/b0$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "b"
.end annotation


# virtual methods
.method public abstract a(Landroid/view/View;)I
.end method

.method public abstract b()I
.end method

.method public abstract c()I
.end method

.method public abstract d(I)Landroid/view/View;
.end method

.method public abstract e(Landroid/view/View;)I
.end method
