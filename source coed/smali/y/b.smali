###### Class y.b (y.b)
.class public Ly/b;
.super Ljava/lang/Object;

# interfaces
.implements Ly/d$a;


# instance fields
.field public a:Ly/f;

.field public b:F

.field public final c:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ly/f;",
            ">;"
        }
    .end annotation
.end field

.field public final d:Ly/b$a;

.field public e:Z


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Ly/b;->a:Ly/f;

    const/4 v0, 0x0

    iput v0, p0, Ly/b;->b:F

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ly/b;->c:Ljava/util/ArrayList;

    const/4 v0, 0x0

    iput-boolean v0, p0, Ly/b;->e:Z

    return-void
.end method

.method public constructor <init>(Ly/c;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Ly/b;->a:Ly/f;

    const/4 v0, 0x0

    iput v0, p0, Ly/b;->b:F

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ly/b;->c:Ljava/util/ArrayList;

    const/4 v0, 0x0

    iput-boolean v0, p0, Ly/b;->e:Z

    new-instance v0, Ly/a;

    invoke-direct {v0, p0, p1}, Ly/a;-><init>(Ly/b;Ly/c;)V

    iput-object v0, p0, Ly/b;->d:Ly/b$a;

    return-void
.end method


# virtual methods
.method public a([Z)Ly/f;
    .registers 3

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Ly/b;->f([ZLy/f;)Ly/f;

    move-result-object p1

    return-object p1
.end method

.method public final b(Ly/d;I)V
    .registers 6

    invoke-virtual {p1, p2}, Ly/d;->j(I)Ly/f;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    iget-object v2, p0, Ly/b;->d:Ly/b$a;

    invoke-interface {v2, v0, v1}, Ly/b$a;->j(Ly/f;F)V

    invoke-virtual {p1, p2}, Ly/d;->j(I)Ly/f;

    move-result-object p1

    const/high16 p2, -0x40800000    # -1.0f

    iget-object v0, p0, Ly/b;->d:Ly/b$a;

    invoke-interface {v0, p1, p2}, Ly/b$a;->j(Ly/f;F)V

    return-void
.end method

.method public final c(Ly/f;Ly/f;Ly/f;I)V
    .registers 7

    const/4 v0, 0x0

    if-eqz p4, :cond_b

    if-gez p4, :cond_8

    mul-int/lit8 p4, p4, -0x1

    const/4 v0, 0x1

    :cond_8
    int-to-float p4, p4

    iput p4, p0, Ly/b;->b:F

    :cond_b
    const/high16 p4, 0x3f800000    # 1.0f

    const/high16 v1, -0x40800000    # -1.0f

    if-nez v0, :cond_21

    iget-object v0, p0, Ly/b;->d:Ly/b$a;

    invoke-interface {v0, p1, v1}, Ly/b$a;->j(Ly/f;F)V

    iget-object p1, p0, Ly/b;->d:Ly/b$a;

    invoke-interface {p1, p2, p4}, Ly/b$a;->j(Ly/f;F)V

    iget-object p1, p0, Ly/b;->d:Ly/b$a;

    invoke-interface {p1, p3, p4}, Ly/b$a;->j(Ly/f;F)V

    return-void

    :cond_21
    iget-object v0, p0, Ly/b;->d:Ly/b$a;

    invoke-interface {v0, p1, p4}, Ly/b$a;->j(Ly/f;F)V

    iget-object p1, p0, Ly/b;->d:Ly/b$a;

    invoke-interface {p1, p2, v1}, Ly/b$a;->j(Ly/f;F)V

    iget-object p1, p0, Ly/b;->d:Ly/b$a;

    invoke-interface {p1, p3, v1}, Ly/b$a;->j(Ly/f;F)V

    return-void
.end method

.method public final d(Ly/f;Ly/f;Ly/f;I)V
    .registers 7

    const/4 v0, 0x0

    if-eqz p4, :cond_b

    if-gez p4, :cond_8

    mul-int/lit8 p4, p4, -0x1

    const/4 v0, 0x1

    :cond_8
    int-to-float p4, p4

    iput p4, p0, Ly/b;->b:F

    :cond_b
    const/high16 p4, 0x3f800000    # 1.0f

    const/high16 v1, -0x40800000    # -1.0f

    if-nez v0, :cond_21

    iget-object v0, p0, Ly/b;->d:Ly/b$a;

    invoke-interface {v0, p1, v1}, Ly/b$a;->j(Ly/f;F)V

    iget-object p1, p0, Ly/b;->d:Ly/b$a;

    invoke-interface {p1, p2, p4}, Ly/b$a;->j(Ly/f;F)V

    iget-object p1, p0, Ly/b;->d:Ly/b$a;

    invoke-interface {p1, p3, v1}, Ly/b$a;->j(Ly/f;F)V

    return-void

    :cond_21
    iget-object v0, p0, Ly/b;->d:Ly/b$a;

    invoke-interface {v0, p1, p4}, Ly/b$a;->j(Ly/f;F)V

    iget-object p1, p0, Ly/b;->d:Ly/b$a;

    invoke-interface {p1, p2, v1}, Ly/b$a;->j(Ly/f;F)V

    iget-object p1, p0, Ly/b;->d:Ly/b$a;

    invoke-interface {p1, p3, p4}, Ly/b$a;->j(Ly/f;F)V

    return-void
.end method

.method public e()Z
    .registers 3

    iget-object v0, p0, Ly/b;->a:Ly/f;

    if-nez v0, :cond_15

    iget v0, p0, Ly/b;->b:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-nez v0, :cond_15

    iget-object v0, p0, Ly/b;->d:Ly/b$a;

    invoke-interface {v0}, Ly/b$a;->h()I

    move-result v0

    if-nez v0, :cond_15

    const/4 v0, 0x1

    return v0

    :cond_15
    const/4 v0, 0x0

    return v0
.end method

.method public final f([ZLy/f;)Ly/f;
    .registers 12

    iget-object v0, p0, Ly/b;->d:Ly/b$a;

    invoke-interface {v0}, Ly/b$a;->h()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_a
    if-ge v3, v0, :cond_39

    iget-object v5, p0, Ly/b;->d:Ly/b$a;

    invoke-interface {v5, v3}, Ly/b$a;->i(I)F

    move-result v5

    cmpg-float v6, v5, v1

    if-gez v6, :cond_36

    iget-object v6, p0, Ly/b;->d:Ly/b$a;

    invoke-interface {v6, v3}, Ly/b$a;->e(I)Ly/f;

    move-result-object v6

    if-eqz p1, :cond_24

    iget v7, v6, Ly/f;->b:I

    aget-boolean v7, p1, v7

    if-nez v7, :cond_36

    :cond_24
    if-eq v6, p2, :cond_36

    iget-object v7, v6, Ly/f;->i:Ly/f$a;

    sget-object v8, Ly/f$a;->b:Ly/f$a;

    if-eq v7, v8, :cond_30

    sget-object v8, Ly/f$a;->c:Ly/f$a;

    if-ne v7, v8, :cond_36

    :cond_30
    cmpg-float v7, v5, v4

    if-gez v7, :cond_36

    move v4, v5

    move-object v2, v6

    :cond_36
    add-int/lit8 v3, v3, 0x1

    goto :goto_a

    :cond_39
    return-object v2
.end method

.method public final g(Ly/f;)V
    .registers 5

    iget-object v0, p0, Ly/b;->a:Ly/f;

    const/high16 v1, -0x40800000    # -1.0f

    if-eqz v0, :cond_13

    iget-object v2, p0, Ly/b;->d:Ly/b$a;

    invoke-interface {v2, v0, v1}, Ly/b$a;->j(Ly/f;F)V

    iget-object v0, p0, Ly/b;->a:Ly/f;

    const/4 v2, -0x1

    iput v2, v0, Ly/f;->c:I

    const/4 v0, 0x0

    iput-object v0, p0, Ly/b;->a:Ly/f;

    :cond_13
    iget-object v0, p0, Ly/b;->d:Ly/b$a;

    const/4 v2, 0x1

    invoke-interface {v0, p1, v2}, Ly/b$a;->b(Ly/f;Z)F

    move-result v0

    mul-float v0, v0, v1

    iput-object p1, p0, Ly/b;->a:Ly/f;

    const/high16 p1, 0x3f800000    # 1.0f

    cmpl-float p1, v0, p1

    if-nez p1, :cond_25

    return-void

    :cond_25
    iget p1, p0, Ly/b;->b:F

    div-float/2addr p1, v0

    iput p1, p0, Ly/b;->b:F

    iget-object p1, p0, Ly/b;->d:Ly/b$a;

    invoke-interface {p1, v0}, Ly/b$a;->k(F)V

    return-void
.end method

.method public final h(Ly/d;Ly/f;Z)V
    .registers 7

    iget-boolean v0, p2, Ly/f;->f:Z

    if-nez v0, :cond_5

    goto :goto_2b

    :cond_5
    iget-object v0, p0, Ly/b;->d:Ly/b$a;

    invoke-interface {v0, p2}, Ly/b$a;->g(Ly/f;)F

    move-result v0

    iget v1, p0, Ly/b;->b:F

    iget v2, p2, Ly/f;->e:F

    mul-float v2, v2, v0

    add-float/2addr v2, v1

    iput v2, p0, Ly/b;->b:F

    iget-object v0, p0, Ly/b;->d:Ly/b$a;

    invoke-interface {v0, p2, p3}, Ly/b$a;->b(Ly/f;Z)F

    if-eqz p3, :cond_1e

    invoke-virtual {p2, p0}, Ly/f;->b(Ly/b;)V

    :cond_1e
    iget-object p2, p0, Ly/b;->d:Ly/b$a;

    invoke-interface {p2}, Ly/b$a;->h()I

    move-result p2

    if-nez p2, :cond_2b

    const/4 p2, 0x1

    iput-boolean p2, p0, Ly/b;->e:Z

    iput-boolean p2, p1, Ly/d;->b:Z

    :cond_2b
    :goto_2b
    return-void
.end method

.method public i(Ly/d;Ly/b;Z)V
    .registers 7

    iget-object v0, p0, Ly/b;->d:Ly/b$a;

    invoke-interface {v0, p2, p3}, Ly/b$a;->d(Ly/b;Z)F

    move-result v0

    iget v1, p0, Ly/b;->b:F

    iget v2, p2, Ly/b;->b:F

    mul-float v2, v2, v0

    add-float/2addr v2, v1

    iput v2, p0, Ly/b;->b:F

    if-eqz p3, :cond_16

    iget-object p2, p2, Ly/b;->a:Ly/f;

    invoke-virtual {p2, p0}, Ly/f;->b(Ly/b;)V

    :cond_16
    iget-object p2, p0, Ly/b;->a:Ly/f;

    if-eqz p2, :cond_27

    iget-object p2, p0, Ly/b;->d:Ly/b$a;

    invoke-interface {p2}, Ly/b$a;->h()I

    move-result p2

    if-nez p2, :cond_27

    const/4 p2, 0x1

    iput-boolean p2, p0, Ly/b;->e:Z

    iput-boolean p2, p1, Ly/d;->b:Z

    :cond_27
    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 11

    iget-object v0, p0, Ly/b;->a:Ly/f;

    if-nez v0, :cond_7

    const-string v0, "0"

    goto :goto_17

    :cond_7
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, ""

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Ly/b;->a:Ly/f;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_17
    const-string v1, " = "

    invoke-static {v0, v1}, La9/a;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget v1, p0, Ly/b;->b:F

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x0

    cmpl-float v1, v1, v4

    if-eqz v1, :cond_35

    invoke-static {v0}, Landroidx/appcompat/app/q;->d(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Ly/b;->b:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    goto :goto_36

    :cond_35
    const/4 v1, 0x0

    :goto_36
    iget-object v5, p0, Ly/b;->d:Ly/b$a;

    invoke-interface {v5}, Ly/b$a;->h()I

    move-result v5

    :goto_3c
    if-ge v2, v5, :cond_9d

    iget-object v6, p0, Ly/b;->d:Ly/b$a;

    invoke-interface {v6, v2}, Ly/b$a;->e(I)Ly/f;

    move-result-object v6

    if-nez v6, :cond_47

    goto :goto_9a

    :cond_47
    iget-object v7, p0, Ly/b;->d:Ly/b$a;

    invoke-interface {v7, v2}, Ly/b$a;->i(I)F

    move-result v7

    cmpl-float v8, v7, v4

    if-nez v8, :cond_52

    goto :goto_9a

    :cond_52
    invoke-virtual {v6}, Ly/f;->toString()Ljava/lang/String;

    move-result-object v6

    const/high16 v9, -0x40800000    # -1.0f

    if-nez v1, :cond_67

    cmpg-float v1, v7, v4

    if-gez v1, :cond_77

    const-string v1, "- "

    invoke-static {v0, v1}, La9/a;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_64
    mul-float v7, v7, v9

    goto :goto_77

    :cond_67
    if-lez v8, :cond_70

    const-string v1, " + "

    invoke-static {v0, v1}, La9/a;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_77

    :cond_70
    const-string v1, " - "

    invoke-static {v0, v1}, La9/a;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_64

    :cond_77
    :goto_77
    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v1, v7, v1

    if-nez v1, :cond_82

    invoke-static {v0, v6}, La9/a;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_99

    :cond_82
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v0, " "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_99
    const/4 v1, 0x1

    :goto_9a
    add-int/lit8 v2, v2, 0x1

    goto :goto_3c

    :cond_9d
    if-nez v1, :cond_a5

    const-string v1, "0.0"

    invoke-static {v0, v1}, La9/a;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_a5
    return-object v0
.end method

###### Class y.b.a (y.b$a)
.class public interface abstract Ly/b$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "a"
.end annotation


# virtual methods
.method public abstract a(Ly/f;)Z
.end method

.method public abstract b(Ly/f;Z)F
.end method

.method public abstract c(Ly/f;FZ)V
.end method

.method public abstract clear()V
.end method

.method public abstract d(Ly/b;Z)F
.end method

.method public abstract e(I)Ly/f;
.end method

.method public abstract f()V
.end method

.method public abstract g(Ly/f;)F
.end method

.method public abstract h()I
.end method

.method public abstract i(I)F
.end method

.method public abstract j(Ly/f;F)V
.end method

.method public abstract k(F)V
.end method
