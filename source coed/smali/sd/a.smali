###### Class sd.a (sd.a)
.class public final Lsd/a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Iterator;
.implements Lqc/a;


# instance fields
.field public a:Lorg/w3c/dom/Node;


# virtual methods
.method public final hasNext()Z
    .registers 3

    iget-object v0, p0, Lsd/a;->a:Lorg/w3c/dom/Node;

    :goto_2
    if-eqz v0, :cond_10

    instance-of v1, v0, Lorg/w3c/dom/Element;

    if-eqz v1, :cond_b

    iput-object v0, p0, Lsd/a;->a:Lorg/w3c/dom/Node;

    goto :goto_10

    :cond_b
    invoke-interface {v0}, Lorg/w3c/dom/Node;->getNextSibling()Lorg/w3c/dom/Node;

    move-result-object v0

    goto :goto_2

    :cond_10
    :goto_10
    iget-object v0, p0, Lsd/a;->a:Lorg/w3c/dom/Node;

    instance-of v0, v0, Lorg/w3c/dom/Element;

    return v0
.end method

.method public final next()Ljava/lang/Object;
    .registers 3

    iget-object v0, p0, Lsd/a;->a:Lorg/w3c/dom/Node;

    :goto_2
    if-eqz v0, :cond_10

    instance-of v1, v0, Lorg/w3c/dom/Element;

    if-eqz v1, :cond_b

    iput-object v0, p0, Lsd/a;->a:Lorg/w3c/dom/Node;

    goto :goto_10

    :cond_b
    invoke-interface {v0}, Lorg/w3c/dom/Node;->getNextSibling()Lorg/w3c/dom/Node;

    move-result-object v0

    goto :goto_2

    :cond_10
    :goto_10
    iget-object v0, p0, Lsd/a;->a:Lorg/w3c/dom/Node;

    instance-of v1, v0, Lorg/w3c/dom/Element;

    if-nez v1, :cond_17

    const/4 v0, 0x0

    :cond_17
    check-cast v0, Lorg/w3c/dom/Element;

    if-eqz v0, :cond_22

    invoke-interface {v0}, Lorg/w3c/dom/Node;->getNextSibling()Lorg/w3c/dom/Node;

    move-result-object v1

    iput-object v1, p0, Lsd/a;->a:Lorg/w3c/dom/Node;

    return-object v0

    :cond_22
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
.end method

.method public final remove()V
    .registers 3

    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Operation is not supported for read-only collection"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
