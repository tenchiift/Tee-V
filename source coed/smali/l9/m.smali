###### Class l9.m (l9.m)
.class public final Ll9/m;
.super Ll9/n$f;


# instance fields
.field public final synthetic c:Ljava/util/ArrayList;

.field public final synthetic d:Landroid/graphics/Matrix;


# direct methods
.method public constructor <init>(Ljava/util/ArrayList;Landroid/graphics/Matrix;)V
    .registers 3

    iput-object p1, p0, Ll9/m;->c:Ljava/util/ArrayList;

    iput-object p2, p0, Ll9/m;->d:Landroid/graphics/Matrix;

    invoke-direct {p0}, Ll9/n$f;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Landroid/graphics/Matrix;Lk9/a;ILandroid/graphics/Canvas;)V
    .registers 9

    iget-object p1, p0, Ll9/m;->c:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_7
    if-ge v1, v0, :cond_17

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 v1, v1, 0x1

    check-cast v2, Ll9/n$f;

    iget-object v3, p0, Ll9/m;->d:Landroid/graphics/Matrix;

    invoke-virtual {v2, v3, p2, p3, p4}, Ll9/n$f;->a(Landroid/graphics/Matrix;Lk9/a;ILandroid/graphics/Canvas;)V

    goto :goto_7

    :cond_17
    return-void
.end method
