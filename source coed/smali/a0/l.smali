###### Class a0.l (a0.l)
.class public La0/l;
.super La0/h;


# instance fields
.field public r0:[La0/h;

.field public s0:I


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, La0/h;-><init>()V

    const/4 v0, 0x4

    new-array v0, v0, [La0/h;

    iput-object v0, p0, La0/l;->r0:[La0/h;

    const/4 v0, 0x0

    iput v0, p0, La0/l;->s0:I

    return-void
.end method


# virtual methods
.method public final R(ILb0/o;Ljava/util/ArrayList;)V
    .registers 9

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_2
    iget v2, p0, La0/l;->s0:I

    if-ge v1, v2, :cond_19

    iget-object v2, p0, La0/l;->r0:[La0/h;

    aget-object v2, v2, v1

    iget-object v3, p2, Lb0/o;->a:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_13

    goto :goto_16

    :cond_13
    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_16
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_19
    :goto_19
    iget v1, p0, La0/l;->s0:I

    if-ge v0, v1, :cond_27

    iget-object v1, p0, La0/l;->r0:[La0/h;

    aget-object v1, v1, v0

    invoke-static {v1, p1, p3, p2}, Lb0/i;->a(La0/h;ILjava/util/ArrayList;Lb0/o;)Lb0/o;

    add-int/lit8 v0, v0, 0x1

    goto :goto_19

    :cond_27
    return-void
.end method

.method public S()V
    .registers 1

    return-void
.end method
