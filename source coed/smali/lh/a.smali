###### Class lh.a (lh.a)
.class public final Llh/a;
.super Ljava/lang/Object;


# instance fields
.field public final a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Llh/a;->a:I

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 3

    instance-of v0, p1, Llh/a;

    if-nez v0, :cond_5

    goto :goto_d

    :cond_5
    check-cast p1, Llh/a;

    iget p1, p1, Llh/a;->a:I

    iget v0, p0, Llh/a;->a:I

    if-eq v0, p1, :cond_f

    :goto_d
    const/4 p1, 0x0

    return p1

    :cond_f
    const/4 p1, 0x1

    return p1
.end method

.method public final hashCode()I
    .registers 2

    iget v0, p0, Llh/a;->a:I

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 4

    const-string v0, "ActivityState(i="

    const-string v1, ")"

    iget v2, p0, Llh/a;->a:I

    invoke-static {v2, v0, v1}, Landroidx/appcompat/widget/q;->d(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
