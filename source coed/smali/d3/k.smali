###### Class d3.k (d3.k)
.class public final Ld3/k;
.super Ljava/lang/Object;

# interfaces
.implements Ld3/i$a;


# instance fields
.field public final a:Lh3/g;

.field public final b:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ld3/i;",
            ">;"
        }
    .end annotation
.end field

.field public final c:I

.field public final d:Lh3/g;

.field public final e:Li3/g;

.field public final f:Ly2/c;

.field public final g:Z


# direct methods
.method public constructor <init>(Lh3/g;Ljava/util/List;ILh3/g;Li3/g;Ly2/c;Z)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lh3/g;",
            "Ljava/util/List<",
            "+",
            "Ld3/i;",
            ">;I",
            "Lh3/g;",
            "Li3/g;",
            "Ly2/c;",
            "Z)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ld3/k;->a:Lh3/g;

    iput-object p2, p0, Ld3/k;->b:Ljava/util/List;

    iput p3, p0, Ld3/k;->c:I

    iput-object p4, p0, Ld3/k;->d:Lh3/g;

    iput-object p5, p0, Ld3/k;->e:Li3/g;

    iput-object p6, p0, Ld3/k;->f:Ly2/c;

    iput-boolean p7, p0, Ld3/k;->g:Z

    return-void
.end method


# virtual methods
.method public final a()Lh3/g;
    .registers 2

    iget-object v0, p0, Ld3/k;->d:Lh3/g;

    return-object v0
.end method

.method public final b(Lh3/g;Ld3/i;)V
    .registers 7

    iget-object v0, p1, Lh3/g;->a:Landroid/content/Context;

    iget-object v1, p0, Ld3/k;->a:Lh3/g;

    iget-object v2, v1, Lh3/g;->a:Landroid/content/Context;

    const-string v3, "Interceptor \'"

    if-ne v0, v2, :cond_8f

    iget-object v0, p1, Lh3/g;->b:Ljava/lang/Object;

    sget-object v2, Lh3/i;->a:Lh3/i;

    if-eq v0, v2, :cond_74

    iget-object v0, p1, Lh3/g;->c:Lj3/b;

    iget-object v2, v1, Lh3/g;->c:Lj3/b;

    if-ne v0, v2, :cond_59

    iget-object v0, p1, Lh3/g;->s:Landroidx/lifecycle/k;

    iget-object v2, v1, Lh3/g;->s:Landroidx/lifecycle/k;

    if-ne v0, v2, :cond_3e

    iget-object p1, p1, Lh3/g;->t:Li3/h;

    iget-object v0, v1, Lh3/g;->t:Li3/h;

    if-ne p1, v0, :cond_23

    return-void

    :cond_23
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p2, "\' cannot modify the request\'s size resolver. Use `Interceptor.Chain.withSize` instead."

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/IllegalStateException;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p2

    :cond_3e
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p2, "\' cannot modify the request\'s lifecycle."

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/IllegalStateException;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p2

    :cond_59
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p2, "\' cannot modify the request\'s target."

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/IllegalStateException;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p2

    :cond_74
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p2, "\' cannot set the request\'s data to null."

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/IllegalStateException;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p2

    :cond_8f
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p2, "\' cannot modify the request\'s context."

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/IllegalStateException;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public final c(Lh3/g;Lic/c;)Ljava/lang/Object;
    .registers 14

    instance-of v0, p2, Ld3/j;

    if-eqz v0, :cond_13

    move-object v0, p2

    check-cast v0, Ld3/j;

    iget v1, v0, Ld3/j;->e:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_13

    sub-int/2addr v1, v2

    iput v1, v0, Ld3/j;->e:I

    goto :goto_18

    :cond_13
    new-instance v0, Ld3/j;

    invoke-direct {v0, p0, p2}, Ld3/j;-><init>(Ld3/k;Lic/c;)V

    :goto_18
    iget-object p2, v0, Ld3/j;->c:Ljava/lang/Object;

    iget v1, v0, Ld3/j;->e:I

    const/4 v2, 0x1

    if-eqz v1, :cond_31

    if-ne v1, v2, :cond_29

    iget-object p1, v0, Ld3/j;->b:Ld3/i;

    iget-object v0, v0, Ld3/j;->a:Ld3/k;

    invoke-static {p2}, Lcc/l;->a(Ljava/lang/Object;)V

    goto :goto_70

    :cond_29
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_31
    invoke-static {p2}, Lcc/l;->a(Ljava/lang/Object;)V

    iget-object p2, p0, Ld3/k;->b:Ljava/util/List;

    iget v1, p0, Ld3/k;->c:I

    if-lez v1, :cond_45

    add-int/lit8 v3, v1, -0x1

    invoke-interface {p2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ld3/i;

    invoke-virtual {p0, p1, v3}, Ld3/k;->b(Lh3/g;Ld3/i;)V

    :cond_45
    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ld3/i;

    add-int/lit8 v6, v1, 0x1

    new-instance v3, Ld3/k;

    iget-object v9, p0, Ld3/k;->f:Ly2/c;

    iget-boolean v10, p0, Ld3/k;->g:Z

    iget-object v4, p0, Ld3/k;->a:Lh3/g;

    iget-object v5, p0, Ld3/k;->b:Ljava/util/List;

    iget-object v8, p0, Ld3/k;->e:Li3/g;

    move-object v7, p1

    invoke-direct/range {v3 .. v10}, Ld3/k;-><init>(Lh3/g;Ljava/util/List;ILh3/g;Li3/g;Ly2/c;Z)V

    iput-object p0, v0, Ld3/j;->a:Ld3/k;

    iput-object p2, v0, Ld3/j;->b:Ld3/i;

    iput v2, v0, Ld3/j;->e:I

    invoke-interface {p2, v3, v0}, Ld3/i;->a(Ld3/k;Lgc/d;)Ljava/lang/Object;

    move-result-object p1

    sget-object v0, Lhc/a;->a:Lhc/a;

    if-ne p1, v0, :cond_6c

    return-object v0

    :cond_6c
    move-object v0, p2

    move-object p2, p1

    move-object p1, v0

    move-object v0, p0

    :goto_70
    check-cast p2, Lh3/h;

    invoke-virtual {p2}, Lh3/h;->b()Lh3/g;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Ld3/k;->b(Lh3/g;Ld3/i;)V

    return-object p2
.end method
