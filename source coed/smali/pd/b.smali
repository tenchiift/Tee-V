###### Class pd.b (pd.b)
.class public final Lpd/b;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public a:Ljava/net/MulticastSocket;


# virtual methods
.method public final a(I[B)V
    .registers 10

    new-instance v0, Lkd/k$a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lkd/k$a;-><init>(I)V

    new-instance v2, Lnd/c;

    const/4 v3, 0x0

    invoke-direct {v2, v0, v3}, Lnd/c;-><init>(Lnd/c$b;Lnd/c;)V

    new-instance v3, Lkd/k;

    invoke-direct {v3, v0, v2}, Lkd/k;-><init>(Lkd/k$a;Lnd/c;)V

    new-instance v0, Ljava/io/ByteArrayInputStream;

    invoke-direct {v0, p2, v1, p1}, Ljava/io/ByteArrayInputStream;-><init>([BII)V

    invoke-virtual {v2, v0}, Lnd/c;->f(Ljava/io/InputStream;)V

    const-string p1, "NT"

    invoke-virtual {v3, p1}, Lkd/k;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "upnp:event"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_29

    goto/16 :goto_12b

    :cond_29
    const-string p1, "NTS"

    invoke-virtual {v3, p1}, Lkd/k;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "upnp:propchange"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_39

    goto/16 :goto_12b

    :cond_39
    const-string p1, "LVL"

    invoke-virtual {v3, p1}, Lkd/k;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_12b

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-nez p1, :cond_49

    goto/16 :goto_12b

    :cond_49
    const-string p1, "SEQ"

    invoke-virtual {v3, p1}, Lkd/k;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_12b

    invoke-static {p1}, Lxc/k;->o(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object p1

    if-eqz p1, :cond_12b

    const-string p1, "SVCID"

    invoke-virtual {v3, p1}, Lkd/k;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_12b

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-nez p1, :cond_67

    goto/16 :goto_12b

    :cond_67
    invoke-static {v3}, Lag/w;->n(Lkd/j;)Lcc/j;

    move-result-object p1

    iget-object p1, p1, Lcc/j;->a:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-nez p1, :cond_77

    goto/16 :goto_12b

    :cond_77
    invoke-virtual {v2}, Lnd/c;->c()Ljava/lang/String;

    move-result-object p1

    sget-object p2, Ldc/u;->a:Ldc/u;

    if-eqz p1, :cond_122

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_87

    goto/16 :goto_122

    :cond_87
    :try_start_87
    invoke-static {p1}, Lsd/d;->a(Ljava/lang/String;)Lorg/w3c/dom/Document;

    move-result-object p1

    invoke-interface {p1}, Lorg/w3c/dom/Document;->getDocumentElement()Lorg/w3c/dom/Element;

    move-result-object p1

    invoke-interface {p1}, Lorg/w3c/dom/Node;->getLocalName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "propertyset"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9d

    goto/16 :goto_122

    :cond_9d
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p1}, Lorg/w3c/dom/Node;->getFirstChild()Lorg/w3c/dom/Node;

    move-result-object p1

    if-eqz p1, :cond_121

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    new-instance v2, Lsd/a;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    iput-object p1, v2, Lsd/a;->a:Lorg/w3c/dom/Node;

    :cond_b4
    :goto_b4
    invoke-virtual {v2}, Lsd/a;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_d1

    invoke-virtual {v2}, Lsd/a;->next()Ljava/lang/Object;

    move-result-object p1

    move-object v3, p1

    check-cast v3, Lorg/w3c/dom/Element;

    invoke-interface {v3}, Lorg/w3c/dom/Node;->getLocalName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "property"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_b4

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_b4

    :cond_d1
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_dc
    if-ge v4, v2, :cond_f9

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v4, v4, 0x1

    check-cast v5, Lorg/w3c/dom/Element;

    invoke-interface {v5}, Lorg/w3c/dom/Node;->getFirstChild()Lorg/w3c/dom/Node;

    move-result-object v5

    if-eqz v5, :cond_f4

    new-instance v6, Lsd/e;

    invoke-direct {v6, v5}, Lsd/e;-><init>(Lorg/w3c/dom/Node;)V

    goto :goto_f5

    :catch_f2
    nop

    goto :goto_122

    :cond_f4
    move-object v6, p2

    :goto_f5
    invoke-static {v6, p1}, Ldc/p;->P(Ljava/lang/Iterable;Ljava/util/Collection;)V

    goto :goto_dc

    :cond_f9
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v1

    :cond_fd
    :goto_fd
    if-ge v3, v1, :cond_121

    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 v3, v3, 0x1

    check-cast v2, Lorg/w3c/dom/Element;

    invoke-interface {v2}, Lorg/w3c/dom/Node;->getLocalName()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_fd

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    if-nez v5, :cond_114

    goto :goto_fd

    :cond_114
    invoke-interface {v2}, Lorg/w3c/dom/Node;->getTextContent()Ljava/lang/String;

    move-result-object v2

    new-instance v5, Lcc/j;

    invoke-direct {v5, v4, v2}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_120
    .catch Ljava/lang/Exception; {:try_start_87 .. :try_end_120} :catch_f2

    goto :goto_fd

    :cond_121
    move-object p2, v0

    :cond_122
    :goto_122
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_129

    goto :goto_12b

    :cond_129
    const/4 p1, 0x0

    throw p1

    :cond_12b
    :goto_12b
    return-void
.end method

.method public final b(Ljava/net/MulticastSocket;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 p1, 0x0

    throw p1
.end method

.method public final run()V
    .registers 2

    const/4 v0, 0x0

    throw v0
.end method
