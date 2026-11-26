###### Class b0.o (b0.o)
.class public final Lb0/o;
.super Ljava/lang/Object;


# static fields
.field public static f:I


# instance fields
.field public a:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "La0/h;",
            ">;"
        }
    .end annotation
.end field

.field public b:I

.field public c:I

.field public d:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lb0/o$a;",
            ">;"
        }
    .end annotation
.end field

.field public e:I


# virtual methods
.method public final a(Ljava/util/ArrayList;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lb0/o;",
            ">;)V"
        }
    .end annotation

    iget-object v0, p0, Lb0/o;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    iget v1, p0, Lb0/o;->e:I

    const/4 v2, -0x1

    if-eq v1, v2, :cond_28

    if-lez v0, :cond_28

    const/4 v1, 0x0

    :goto_e
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_28

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lb0/o;

    iget v3, p0, Lb0/o;->e:I

    iget v4, v2, Lb0/o;->b:I

    if-ne v3, v4, :cond_25

    iget v3, p0, Lb0/o;->c:I

    invoke-virtual {p0, v3, v2}, Lb0/o;->c(ILb0/o;)V

    :cond_25
    add-int/lit8 v1, v1, 0x1

    goto :goto_e

    :cond_28
    if-nez v0, :cond_2d

    invoke-virtual {p1, p0}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    :cond_2d
    return-void
.end method

.method public final b(Ly/d;I)I
    .registers 11

    iget-object v0, p0, Lb0/o;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, La0/h;

    iget-object v1, v1, La0/h;->V:La0/h;

    check-cast v1, La0/i;

    invoke-virtual {p1}, Ly/d;->t()V

    invoke-virtual {v1, p1, v2}, La0/h;->b(Ly/d;Z)V

    const/4 v3, 0x0

    :goto_1b
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v3, v4, :cond_2d

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, La0/h;

    invoke-virtual {v4, p1, v2}, La0/h;->b(Ly/d;Z)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_1b

    :cond_2d
    if-nez p2, :cond_36

    iget v3, v1, La0/i;->A0:I

    if-lez v3, :cond_36

    invoke-static {v1, p1, v0, v2}, La0/c;->a(La0/i;Ly/d;Ljava/util/ArrayList;I)V

    :cond_36
    const/4 v3, 0x1

    if-ne p2, v3, :cond_40

    iget v4, v1, La0/i;->B0:I

    if-lez v4, :cond_40

    invoke-static {v1, p1, v0, v3}, La0/c;->a(La0/i;Ly/d;Ljava/util/ArrayList;I)V

    :cond_40
    :try_start_40
    invoke-virtual {p1}, Ly/d;->p()V
    :try_end_43
    .catch Ljava/lang/Exception; {:try_start_40 .. :try_end_43} :catch_44

    goto :goto_82

    :catch_44
    move-exception v3

    sget-object v4, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "\n"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v3

    invoke-static {v3}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    const-string v6, "["

    const-string v7, "   at "

    invoke-virtual {v3, v6, v7}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    const-string v6, ","

    const-string v7, "\n   at"

    invoke-virtual {v3, v6, v7}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    const-string v6, "]"

    const-string v7, ""

    invoke-virtual {v3, v6, v7}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    :goto_82
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, p0, Lb0/o;->d:Ljava/util/ArrayList;

    :goto_89
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_c0

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, La0/h;

    new-instance v4, Lb0/o$a;

    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    new-instance v5, Ljava/lang/ref/WeakReference;

    invoke-direct {v5, v3}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iget-object v5, v3, La0/h;->J:La0/e;

    invoke-static {v5}, Ly/d;->n(Ljava/lang/Object;)I

    iget-object v5, v3, La0/h;->K:La0/e;

    invoke-static {v5}, Ly/d;->n(Ljava/lang/Object;)I

    iget-object v5, v3, La0/h;->L:La0/e;

    invoke-static {v5}, Ly/d;->n(Ljava/lang/Object;)I

    iget-object v5, v3, La0/h;->M:La0/e;

    invoke-static {v5}, Ly/d;->n(Ljava/lang/Object;)I

    iget-object v3, v3, La0/h;->N:La0/e;

    invoke-static {v3}, Ly/d;->n(Ljava/lang/Object;)I

    iget-object v3, p0, Lb0/o;->d:Ljava/util/ArrayList;

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_89

    :cond_c0
    if-nez p2, :cond_d3

    iget-object p2, v1, La0/h;->J:La0/e;

    invoke-static {p2}, Ly/d;->n(Ljava/lang/Object;)I

    move-result p2

    iget-object v0, v1, La0/h;->L:La0/e;

    invoke-static {v0}, Ly/d;->n(Ljava/lang/Object;)I

    move-result v0

    invoke-virtual {p1}, Ly/d;->t()V

    :goto_d1
    sub-int/2addr v0, p2

    goto :goto_e3

    :cond_d3
    iget-object p2, v1, La0/h;->K:La0/e;

    invoke-static {p2}, Ly/d;->n(Ljava/lang/Object;)I

    move-result p2

    iget-object v0, v1, La0/h;->M:La0/e;

    invoke-static {v0}, Ly/d;->n(Ljava/lang/Object;)I

    move-result v0

    invoke-virtual {p1}, Ly/d;->t()V

    goto :goto_d1

    :goto_e3
    return v0
.end method

.method public final c(ILb0/o;)V
    .registers 10

    iget v0, p2, Lb0/o;->b:I

    iget-object v1, p0, Lb0/o;->a:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    :goto_9
    if-ge v3, v2, :cond_27

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    check-cast v4, La0/h;

    iget-object v5, p2, Lb0/o;->a:Ljava/util/ArrayList;

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1c

    goto :goto_1f

    :cond_1c
    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_1f
    if-nez p1, :cond_24

    iput v0, v4, La0/h;->p0:I

    goto :goto_9

    :cond_24
    iput v0, v4, La0/h;->q0:I

    goto :goto_9

    :cond_27
    iput v0, p0, Lb0/o;->e:I

    return-void
.end method

.method public final toString()Ljava/lang/String;
    .registers 7

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, p0, Lb0/o;->c:I

    if-nez v1, :cond_c

    const-string v1, "Horizontal"

    goto :goto_1a

    :cond_c
    const/4 v2, 0x1

    if-ne v1, v2, :cond_12

    const-string v1, "Vertical"

    goto :goto_1a

    :cond_12
    const/4 v2, 0x2

    if-ne v1, v2, :cond_18

    const-string v1, "Both"

    goto :goto_1a

    :cond_18
    const-string v1, "Unknown"

    :goto_1a
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " ["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lb0/o;->b:I

    const-string v2, "] <"

    invoke-static {v0, v1, v2}, La0/g;->c(Ljava/lang/StringBuilder;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lb0/o;->a:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    :goto_31
    if-ge v3, v2, :cond_4b

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    check-cast v4, La0/h;

    const-string v5, " "

    invoke-static {v0, v5}, Landroidx/appcompat/app/t;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v4, v4, La0/h;->j0:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_31

    :cond_4b
    const-string v1, " >"

    invoke-static {v0, v1}, La9/a;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class b0.o.a (b0.o$a)
.class public final Lb0/o$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation
