###### Class androidx.recyclerview.widget.k (androidx.recyclerview.widget.k)
.class public final Landroidx/recyclerview/widget/k;
.super Ljava/lang/Object;


# static fields
.field public static final a:Landroidx/recyclerview/widget/k$a;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Landroidx/recyclerview/widget/k$a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Landroidx/recyclerview/widget/k;->a:Landroidx/recyclerview/widget/k$a;

    return-void
.end method

###### Class androidx.recyclerview.widget.k.a (androidx.recyclerview.widget.k$a)
.class public final Landroidx/recyclerview/widget/k$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Landroidx/recyclerview/widget/k$c;",
        ">;"
    }
.end annotation


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    check-cast p1, Landroidx/recyclerview/widget/k$c;

    check-cast p2, Landroidx/recyclerview/widget/k$c;

    iget p1, p1, Landroidx/recyclerview/widget/k$c;->a:I

    iget p2, p2, Landroidx/recyclerview/widget/k$c;->a:I

    sub-int/2addr p1, p2

    return p1
.end method

###### Class androidx.recyclerview.widget.k.b (androidx.recyclerview.widget.k$b)
.class public abstract Landroidx/recyclerview/widget/k$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "b"
.end annotation

###### Class androidx.recyclerview.widget.k.c (androidx.recyclerview.widget.k$c)
.class public final Landroidx/recyclerview/widget/k$c;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "c"
.end annotation


# instance fields
.field public final a:I

.field public final b:I

.field public final c:I


# direct methods
.method public constructor <init>(III)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Landroidx/recyclerview/widget/k$c;->a:I

    iput p2, p0, Landroidx/recyclerview/widget/k$c;->b:I

    iput p3, p0, Landroidx/recyclerview/widget/k$c;->c:I

    return-void
.end method

###### Class androidx.recyclerview.widget.k.d (androidx.recyclerview.widget.k$d)
.class public final Landroidx/recyclerview/widget/k$d;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "d"
.end annotation


# instance fields
.field public final a:[I

.field public final b:Lmh/p$a;

.field public final c:I

.field public final d:I

.field public final e:Z


# direct methods
.method public constructor <init>(Lmh/p$a;Ljava/util/ArrayList;[I[I)V
    .registers 15

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p4, p0, Landroidx/recyclerview/widget/k$d;->a:[I

    const/4 v0, 0x0

    invoke-static {p3, v0}, Ljava/util/Arrays;->fill([II)V

    invoke-static {p4, v0}, Ljava/util/Arrays;->fill([II)V

    iput-object p1, p0, Landroidx/recyclerview/widget/k$d;->b:Lmh/p$a;

    iget-object v1, p1, Lmh/p$a;->a:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    iput v1, p0, Landroidx/recyclerview/widget/k$d;->c:I

    iget-object v2, p1, Lmh/p$a;->b:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    iput v2, p0, Landroidx/recyclerview/widget/k$d;->d:I

    const/4 v3, 0x1

    iput-boolean v3, p0, Landroidx/recyclerview/widget/k$d;->e:Z

    invoke-virtual {p2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_29

    const/4 v4, 0x0

    goto :goto_2f

    :cond_29
    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroidx/recyclerview/widget/k$c;

    :goto_2f
    if-eqz v4, :cond_39

    iget v5, v4, Landroidx/recyclerview/widget/k$c;->a:I

    if-nez v5, :cond_39

    iget v4, v4, Landroidx/recyclerview/widget/k$c;->b:I

    if-eqz v4, :cond_41

    :cond_39
    new-instance v4, Landroidx/recyclerview/widget/k$c;

    invoke-direct {v4, v0, v0, v0}, Landroidx/recyclerview/widget/k$c;-><init>(III)V

    invoke-virtual {p2, v0, v4}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    :cond_41
    new-instance v4, Landroidx/recyclerview/widget/k$c;

    invoke-direct {v4, v1, v2, v0}, Landroidx/recyclerview/widget/k$c;-><init>(III)V

    invoke-virtual {p2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    :cond_4e
    if-ge v2, v1, :cond_70

    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v2, v2, 0x1

    check-cast v4, Landroidx/recyclerview/widget/k$c;

    const/4 v5, 0x0

    :goto_59
    iget v6, v4, Landroidx/recyclerview/widget/k$c;->c:I

    if-ge v5, v6, :cond_4e

    iget v6, v4, Landroidx/recyclerview/widget/k$c;->a:I

    add-int/2addr v6, v5

    iget v7, v4, Landroidx/recyclerview/widget/k$c;->b:I

    add-int/2addr v7, v5

    shl-int/lit8 v8, v7, 0x4

    or-int/2addr v8, v3

    aput v8, p3, v6

    shl-int/lit8 v6, v6, 0x4

    or-int/2addr v6, v3

    aput v6, p4, v7

    add-int/lit8 v5, v5, 0x1

    goto :goto_59

    :cond_70
    iget-boolean v1, p0, Landroidx/recyclerview/widget/k$d;->e:Z

    if-eqz v1, :cond_c5

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_7a
    if-ge v3, v1, :cond_c5

    invoke-virtual {p2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    check-cast v4, Landroidx/recyclerview/widget/k$c;

    :goto_84
    iget v5, v4, Landroidx/recyclerview/widget/k$c;->a:I

    if-ge v2, v5, :cond_c1

    aget v5, p3, v2

    if-nez v5, :cond_be

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v5

    const/4 v6, 0x0

    const/4 v7, 0x0

    :goto_92
    if-ge v6, v5, :cond_be

    invoke-virtual {p2, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroidx/recyclerview/widget/k$c;

    :goto_9a
    iget v9, v8, Landroidx/recyclerview/widget/k$c;->b:I

    if-ge v7, v9, :cond_b8

    aget v9, p4, v7

    if-nez v9, :cond_b5

    invoke-virtual {p1, v2, v7}, Lmh/p$a;->a(II)Z

    move-result v9

    if-eqz v9, :cond_b5

    shl-int/lit8 v5, v7, 0x4

    or-int/lit8 v5, v5, 0x8

    aput v5, p3, v2

    shl-int/lit8 v5, v2, 0x4

    or-int/lit8 v5, v5, 0x8

    aput v5, p4, v7

    goto :goto_be

    :cond_b5
    add-int/lit8 v7, v7, 0x1

    goto :goto_9a

    :cond_b8
    iget v7, v8, Landroidx/recyclerview/widget/k$c;->c:I

    add-int/2addr v7, v9

    add-int/lit8 v6, v6, 0x1

    goto :goto_92

    :cond_be
    :goto_be
    add-int/lit8 v2, v2, 0x1

    goto :goto_84

    :cond_c1
    iget v2, v4, Landroidx/recyclerview/widget/k$c;->c:I

    add-int/2addr v2, v5

    goto :goto_7a

    :cond_c5
    return-void
.end method

.method public static a(Ljava/util/ArrayDeque;IZ)Landroidx/recyclerview/widget/k$e;
    .registers 5

    invoke-virtual {p0}, Ljava/util/ArrayDeque;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_4
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1c

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/recyclerview/widget/k$e;

    iget v1, v0, Landroidx/recyclerview/widget/k$e;->a:I

    if-ne v1, p1, :cond_4

    iget-boolean v1, v0, Landroidx/recyclerview/widget/k$e;->c:Z

    if-ne v1, p2, :cond_4

    invoke-interface {p0}, Ljava/util/Iterator;->remove()V

    goto :goto_1d

    :cond_1c
    const/4 v0, 0x0

    :goto_1d
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_39

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/recyclerview/widget/k$e;

    if-eqz p2, :cond_32

    iget v1, p1, Landroidx/recyclerview/widget/k$e;->b:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p1, Landroidx/recyclerview/widget/k$e;->b:I

    goto :goto_1d

    :cond_32
    iget v1, p1, Landroidx/recyclerview/widget/k$e;->b:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p1, Landroidx/recyclerview/widget/k$e;->b:I

    goto :goto_1d

    :cond_39
    return-object v0
.end method

###### Class androidx.recyclerview.widget.k.e (androidx.recyclerview.widget.k$e)
.class public final Landroidx/recyclerview/widget/k$e;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "e"
.end annotation


# instance fields
.field public final a:I

.field public b:I

.field public final c:Z


# direct methods
.method public constructor <init>(IIZ)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Landroidx/recyclerview/widget/k$e;->a:I

    iput p2, p0, Landroidx/recyclerview/widget/k$e;->b:I

    iput-boolean p3, p0, Landroidx/recyclerview/widget/k$e;->c:Z

    return-void
.end method

###### Class androidx.recyclerview.widget.k.f (androidx.recyclerview.widget.k$f)
.class public final Landroidx/recyclerview/widget/k$f;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "f"
.end annotation


# instance fields
.field public a:I

.field public b:I

.field public c:I

.field public d:I


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()I
    .registers 3

    iget v0, p0, Landroidx/recyclerview/widget/k$f;->d:I

    iget v1, p0, Landroidx/recyclerview/widget/k$f;->c:I

    sub-int/2addr v0, v1

    return v0
.end method

.method public final b()I
    .registers 3

    iget v0, p0, Landroidx/recyclerview/widget/k$f;->b:I

    iget v1, p0, Landroidx/recyclerview/widget/k$f;->a:I

    sub-int/2addr v0, v1

    return v0
.end method

###### Class androidx.recyclerview.widget.k.g (androidx.recyclerview.widget.k$g)
.class public final Landroidx/recyclerview/widget/k$g;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "g"
.end annotation


# instance fields
.field public a:I

.field public b:I

.field public c:I

.field public d:I

.field public e:Z


# virtual methods
.method public final a()I
    .registers 4

    iget v0, p0, Landroidx/recyclerview/widget/k$g;->c:I

    iget v1, p0, Landroidx/recyclerview/widget/k$g;->a:I

    sub-int/2addr v0, v1

    iget v1, p0, Landroidx/recyclerview/widget/k$g;->d:I

    iget v2, p0, Landroidx/recyclerview/widget/k$g;->b:I

    sub-int/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    return v0
.end method
