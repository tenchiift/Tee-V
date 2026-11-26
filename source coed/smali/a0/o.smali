###### Class a0.o (a0.o)
.class public La0/o;
.super La0/l;


# instance fields
.field public A0:I

.field public B0:I

.field public final C0:Lb0/b$a;

.field public D0:Lb0/b$b;

.field public t0:I

.field public u0:I

.field public v0:I

.field public w0:I

.field public x0:I

.field public y0:I

.field public z0:Z


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, La0/l;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, La0/o;->t0:I

    iput v0, p0, La0/o;->u0:I

    iput v0, p0, La0/o;->v0:I

    iput v0, p0, La0/o;->w0:I

    iput v0, p0, La0/o;->x0:I

    iput v0, p0, La0/o;->y0:I

    iput-boolean v0, p0, La0/o;->z0:Z

    iput v0, p0, La0/o;->A0:I

    iput v0, p0, La0/o;->B0:I

    new-instance v0, Lb0/b$a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, La0/o;->C0:Lb0/b$a;

    const/4 v0, 0x0

    iput-object v0, p0, La0/o;->D0:Lb0/b$b;

    return-void
.end method


# virtual methods
.method public final S()V
    .registers 4

    const/4 v0, 0x0

    :goto_1
    iget v1, p0, La0/l;->s0:I

    if-ge v0, v1, :cond_11

    iget-object v1, p0, La0/l;->r0:[La0/h;

    aget-object v1, v1, v0

    if-eqz v1, :cond_e

    const/4 v2, 0x1

    iput-boolean v2, v1, La0/h;->G:Z

    :cond_e
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_11
    return-void
.end method

.method public T(IIII)V
    .registers 5

    return-void
.end method

.method public final U(La0/h;La0/h$a;ILa0/h$a;I)V
    .registers 8

    :goto_0
    iget-object v0, p0, La0/o;->D0:Lb0/b$b;

    if-nez v0, :cond_f

    iget-object v1, p0, La0/h;->V:La0/h;

    if-eqz v1, :cond_f

    check-cast v1, La0/i;

    iget-object v0, v1, La0/i;->v0:Lb0/b$b;

    iput-object v0, p0, La0/o;->D0:Lb0/b$b;

    goto :goto_0

    :cond_f
    iget-object v1, p0, La0/o;->C0:Lb0/b$a;

    iput-object p2, v1, Lb0/b$a;->a:La0/h$a;

    iput-object p4, v1, Lb0/b$a;->b:La0/h$a;

    iput p3, v1, Lb0/b$a;->c:I

    iput p5, v1, Lb0/b$a;->d:I

    check-cast v0, Landroidx/constraintlayout/widget/ConstraintLayout$b;

    invoke-virtual {v0, p1, v1}, Landroidx/constraintlayout/widget/ConstraintLayout$b;->b(La0/h;Lb0/b$a;)V

    iget p2, v1, Lb0/b$a;->e:I

    invoke-virtual {p1, p2}, La0/h;->O(I)V

    iget p2, v1, Lb0/b$a;->f:I

    invoke-virtual {p1, p2}, La0/h;->L(I)V

    iget-boolean p2, v1, Lb0/b$a;->h:Z

    iput-boolean p2, p1, La0/h;->E:Z

    iget p2, v1, Lb0/b$a;->g:I

    invoke-virtual {p1, p2}, La0/h;->I(I)V

    return-void
.end method
