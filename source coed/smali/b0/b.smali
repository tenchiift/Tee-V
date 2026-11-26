###### Class b0.b (b0.b)
.class public final Lb0/b;
.super Ljava/lang/Object;


# instance fields
.field public final a:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "La0/h;",
            ">;"
        }
    .end annotation
.end field

.field public final b:Lb0/b$a;

.field public final c:La0/i;


# direct methods
.method public constructor <init>(La0/i;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lb0/b;->a:Ljava/util/ArrayList;

    new-instance v0, Lb0/b$a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lb0/b;->b:Lb0/b$a;

    iput-object p1, p0, Lb0/b;->c:La0/i;

    return-void
.end method


# virtual methods
.method public final a(ILa0/h;Lb0/b$b;)Z
    .registers 11

    iget-object v0, p2, La0/h;->U:[La0/h$a;

    iget-object v1, p2, La0/h;->t:[I

    const/4 v2, 0x0

    aget-object v3, v0, v2

    iget-object v4, p0, Lb0/b;->b:Lb0/b$a;

    iput-object v3, v4, Lb0/b$a;->a:La0/h$a;

    const/4 v3, 0x1

    aget-object v0, v0, v3

    iput-object v0, v4, Lb0/b$a;->b:La0/h$a;

    invoke-virtual {p2}, La0/h;->q()I

    move-result v0

    iput v0, v4, Lb0/b$a;->c:I

    invoke-virtual {p2}, La0/h;->k()I

    move-result v0

    iput v0, v4, Lb0/b$a;->d:I

    iput-boolean v2, v4, Lb0/b$a;->i:Z

    iput p1, v4, Lb0/b$a;->j:I

    iget-object p1, v4, Lb0/b$a;->a:La0/h$a;

    sget-object v0, La0/h$a;->c:La0/h$a;

    if-ne p1, v0, :cond_28

    const/4 p1, 0x1

    goto :goto_29

    :cond_28
    const/4 p1, 0x0

    :goto_29
    iget-object v5, v4, Lb0/b$a;->b:La0/h$a;

    if-ne v5, v0, :cond_2f

    const/4 v0, 0x1

    goto :goto_30

    :cond_2f
    const/4 v0, 0x0

    :goto_30
    const/4 v5, 0x0

    if-eqz p1, :cond_3b

    iget p1, p2, La0/h;->Y:F

    cmpl-float p1, p1, v5

    if-lez p1, :cond_3b

    const/4 p1, 0x1

    goto :goto_3c

    :cond_3b
    const/4 p1, 0x0

    :goto_3c
    if-eqz v0, :cond_46

    iget v0, p2, La0/h;->Y:F

    cmpl-float v0, v0, v5

    if-lez v0, :cond_46

    const/4 v0, 0x1

    goto :goto_47

    :cond_46
    const/4 v0, 0x0

    :goto_47
    sget-object v5, La0/h$a;->a:La0/h$a;

    const/4 v6, 0x4

    if-eqz p1, :cond_52

    aget p1, v1, v2

    if-ne p1, v6, :cond_52

    iput-object v5, v4, Lb0/b$a;->a:La0/h$a;

    :cond_52
    if-eqz v0, :cond_5a

    aget p1, v1, v3

    if-ne p1, v6, :cond_5a

    iput-object v5, v4, Lb0/b$a;->b:La0/h$a;

    :cond_5a
    check-cast p3, Landroidx/constraintlayout/widget/ConstraintLayout$b;

    invoke-virtual {p3, p2, v4}, Landroidx/constraintlayout/widget/ConstraintLayout$b;->b(La0/h;Lb0/b$a;)V

    iget p1, v4, Lb0/b$a;->e:I

    invoke-virtual {p2, p1}, La0/h;->O(I)V

    iget p1, v4, Lb0/b$a;->f:I

    invoke-virtual {p2, p1}, La0/h;->L(I)V

    iget-boolean p1, v4, Lb0/b$a;->h:Z

    iput-boolean p1, p2, La0/h;->E:Z

    iget p1, v4, Lb0/b$a;->g:I

    invoke-virtual {p2, p1}, La0/h;->I(I)V

    iput v2, v4, Lb0/b$a;->j:I

    iget-boolean p1, v4, Lb0/b$a;->i:Z

    return p1
.end method

.method public final b(La0/i;III)V
    .registers 8

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget v0, p1, La0/h;->d0:I

    iget v1, p1, La0/h;->e0:I

    const/4 v2, 0x0

    iput v2, p1, La0/h;->d0:I

    iput v2, p1, La0/h;->e0:I

    invoke-virtual {p1, p3}, La0/h;->O(I)V

    invoke-virtual {p1, p4}, La0/h;->L(I)V

    if-gez v0, :cond_17

    iput v2, p1, La0/h;->d0:I

    goto :goto_19

    :cond_17
    iput v0, p1, La0/h;->d0:I

    :goto_19
    if-gez v1, :cond_1e

    iput v2, p1, La0/h;->e0:I

    goto :goto_20

    :cond_1e
    iput v1, p1, La0/h;->e0:I

    :goto_20
    iget-object p1, p0, Lb0/b;->c:La0/i;

    iput p2, p1, La0/i;->u0:I

    invoke-virtual {p1}, La0/i;->R()V

    return-void
.end method

.method public final c(La0/i;)V
    .registers 11

    iget-object v0, p0, Lb0/b;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v1, p1, La0/p;->r0:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_d
    const/4 v4, 0x1

    if-ge v3, v1, :cond_2a

    iget-object v5, p1, La0/p;->r0:Ljava/util/ArrayList;

    invoke-virtual {v5, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, La0/h;

    iget-object v6, v5, La0/h;->U:[La0/h$a;

    aget-object v7, v6, v2

    sget-object v8, La0/h$a;->c:La0/h$a;

    if-eq v7, v8, :cond_24

    aget-object v4, v6, v4

    if-ne v4, v8, :cond_27

    :cond_24
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_27
    add-int/lit8 v3, v3, 0x1

    goto :goto_d

    :cond_2a
    iget-object p1, p1, La0/i;->t0:Lb0/e;

    iput-boolean v4, p1, Lb0/e;->b:Z

    return-void
.end method

###### Class b0.b.a (b0.b$a)
.class public final Lb0/b$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field public a:La0/h$a;

.field public b:La0/h$a;

.field public c:I

.field public d:I

.field public e:I

.field public f:I

.field public g:I

.field public h:Z

.field public i:Z

.field public j:I

###### Class b0.b.InterfaceC0047b (b0.b$b)
.class public interface abstract Lb0/b$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "b"
.end annotation
