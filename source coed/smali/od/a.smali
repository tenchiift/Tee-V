###### Class od.a (od.a)
.class public final Lod/a;
.super Ljava/lang/Object;


# direct methods
.method public static a(Lkd/h;Lld/v$a;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xml/sax/SAXException;,
            Ljavax/xml/parsers/ParserConfigurationException;
        }
    .end annotation

    sget v0, Lkd/g;->a:I

    iget-object v0, p1, Lld/v$a;->a:Ljava/lang/String;

    iget-object v1, p1, Lld/v$a;->n:Lkd/q;

    invoke-interface {v1}, Lkd/q;->c()I

    move-result v1

    invoke-static {v1, v0}, Lkd/g;->b(ILjava/lang/String;)Ljava/net/URL;

    move-result-object v0

    invoke-virtual {p0, v0}, Lkd/h;->b(Ljava/net/URL;)Lkd/l;

    move-result-object v1

    iget-object v1, v1, Lkd/l;->b:Lnd/c;

    invoke-virtual {v1}, Lnd/c;->c()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-eqz v2, :cond_3f

    iget-object v0, p1, Lld/v$a;->n:Lkd/q;

    iput-object v1, p1, Lld/v$a;->b:Ljava/lang/String;

    invoke-static {v1}, Lsd/d;->a(Ljava/lang/String;)Lorg/w3c/dom/Document;

    move-result-object v0

    invoke-interface {v0}, Lorg/w3c/dom/Document;->getDocumentElement()Lorg/w3c/dom/Element;

    move-result-object v0

    const-string v1, "device"

    invoke-static {v1, v0}, Lcom/google/android/gms/common/api/internal/n;->c(Ljava/lang/String;Lorg/w3c/dom/Element;)Lorg/w3c/dom/Element;

    move-result-object v0

    if-eqz v0, :cond_39

    invoke-static {p1, v0}, Lod/a;->c(Lld/v$a;Lorg/w3c/dom/Element;)V

    invoke-static {p0, p1}, Lod/a;->b(Lkd/h;Lld/v$a;)V

    return-void

    :cond_39
    new-instance p0, Ljava/io/IOException;

    invoke-direct {p0}, Ljava/io/IOException;-><init>()V

    throw p0

    :cond_3f
    new-instance p0, Ljava/io/IOException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "download error: "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static b(Lkd/h;Lld/v$a;)V
    .registers 21
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xml/sax/SAXException;,
            Ljavax/xml/parsers/ParserConfigurationException;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v1, Lld/v$a;->j:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v5, 0x0

    :goto_b
    if-ge v5, v3, :cond_39b

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    add-int/lit8 v5, v5, 0x1

    check-cast v6, Lld/x$a;

    iget-object v7, v6, Lld/x$a;->c:Ljava/lang/String;

    if-eqz v7, :cond_393

    const-string v8, "/ssdp/notfound"

    invoke-virtual {v7, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_22

    goto :goto_43

    :cond_22
    iget-object v8, v1, Lld/v$a;->h:Ljava/lang/String;

    if-eqz v8, :cond_27

    goto :goto_29

    :cond_27
    iget-object v8, v1, Lld/v$a;->a:Ljava/lang/String;

    :goto_29
    iget-object v9, v1, Lld/v$a;->n:Lkd/q;

    invoke-interface {v9}, Lkd/q;->c()I

    move-result v9

    invoke-static {v9, v8, v7}, Lkd/g;->a(ILjava/lang/String;Ljava/lang/String;)Ljava/net/URL;

    move-result-object v7

    invoke-virtual {v0, v7}, Lkd/h;->b(Ljava/net/URL;)Lkd/l;

    move-result-object v7

    iget-object v7, v7, Lkd/l;->b:Lnd/c;

    invoke-virtual {v7}, Lnd/c;->c()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v8

    if-nez v8, :cond_49

    :goto_43
    move-object/from16 v16, v2

    move/from16 v18, v3

    goto/16 :goto_38d

    :cond_49
    iput-object v7, v6, Lld/x$a;->f:Ljava/lang/String;

    invoke-static {v7}, Lsd/d;->a(Ljava/lang/String;)Lorg/w3c/dom/Document;

    move-result-object v7

    const-string v8, "action"

    invoke-interface {v7, v8}, Lorg/w3c/dom/Document;->getElementsByTagName(Ljava/lang/String;)Lorg/w3c/dom/NodeList;

    move-result-object v8

    const/4 v9, 0x0

    :goto_56
    invoke-interface {v8}, Lorg/w3c/dom/NodeList;->getLength()I

    move-result v10

    const-string v11, "name"

    if-ge v9, v10, :cond_1e6

    add-int/lit8 v10, v9, 0x1

    invoke-interface {v8, v9}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v9

    check-cast v9, Lorg/w3c/dom/Element;

    new-instance v13, Lld/a$a;

    invoke-direct {v13}, Lld/a$a;-><init>()V

    invoke-interface {v9}, Lorg/w3c/dom/Node;->getFirstChild()Lorg/w3c/dom/Node;

    move-result-object v9

    if-eqz v9, :cond_1d6

    :goto_71
    move-object v14, v9

    :goto_72
    if-eqz v14, :cond_7f

    instance-of v15, v14, Lorg/w3c/dom/Element;

    if-eqz v15, :cond_7a

    move-object v9, v14

    goto :goto_7f

    :cond_7a
    invoke-interface {v14}, Lorg/w3c/dom/Node;->getNextSibling()Lorg/w3c/dom/Node;

    move-result-object v14

    goto :goto_72

    :cond_7f
    :goto_7f
    instance-of v14, v9, Lorg/w3c/dom/Element;

    if-eqz v14, :cond_1d6

    move-object v14, v9

    :goto_84
    if-eqz v14, :cond_91

    instance-of v15, v14, Lorg/w3c/dom/Element;

    if-eqz v15, :cond_8c

    move-object v9, v14

    goto :goto_91

    :cond_8c
    invoke-interface {v14}, Lorg/w3c/dom/Node;->getNextSibling()Lorg/w3c/dom/Node;

    move-result-object v14

    goto :goto_84

    :cond_91
    :goto_91
    instance-of v14, v9, Lorg/w3c/dom/Element;

    if-nez v14, :cond_96

    const/4 v9, 0x0

    :cond_96
    check-cast v9, Lorg/w3c/dom/Element;

    if-eqz v9, :cond_1d0

    invoke-interface {v9}, Lorg/w3c/dom/Node;->getNextSibling()Lorg/w3c/dom/Node;

    move-result-object v14

    invoke-interface {v9}, Lorg/w3c/dom/Node;->getLocalName()Ljava/lang/String;

    move-result-object v15

    if-nez v15, :cond_aa

    :cond_a4
    :goto_a4
    move-object/from16 v16, v2

    move/from16 v18, v3

    goto/16 :goto_1c9

    :cond_aa
    invoke-virtual {v15}, Ljava/lang/String;->hashCode()I

    move-result v4

    const v12, 0x337a8b

    if-eq v4, v12, :cond_1b9

    const v12, 0x20ebdcfb

    if-eq v4, v12, :cond_b9

    goto :goto_a4

    :cond_b9
    const-string v4, "argumentList"

    invoke-virtual {v15, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_a4

    invoke-interface {v9}, Lorg/w3c/dom/Node;->getFirstChild()Lorg/w3c/dom/Node;

    move-result-object v4

    if-eqz v4, :cond_a4

    :goto_c7
    move-object v9, v4

    :goto_c8
    if-eqz v9, :cond_d5

    instance-of v12, v9, Lorg/w3c/dom/Element;

    if-eqz v12, :cond_d0

    move-object v4, v9

    goto :goto_d5

    :cond_d0
    invoke-interface {v9}, Lorg/w3c/dom/Node;->getNextSibling()Lorg/w3c/dom/Node;

    move-result-object v9

    goto :goto_c8

    :cond_d5
    :goto_d5
    instance-of v9, v4, Lorg/w3c/dom/Element;

    if-eqz v9, :cond_a4

    move-object v9, v4

    :goto_da
    if-eqz v9, :cond_e7

    instance-of v12, v9, Lorg/w3c/dom/Element;

    if-eqz v12, :cond_e2

    move-object v4, v9

    goto :goto_e7

    :cond_e2
    invoke-interface {v9}, Lorg/w3c/dom/Node;->getNextSibling()Lorg/w3c/dom/Node;

    move-result-object v9

    goto :goto_da

    :cond_e7
    :goto_e7
    instance-of v9, v4, Lorg/w3c/dom/Element;

    if-nez v9, :cond_ec

    const/4 v4, 0x0

    :cond_ec
    check-cast v4, Lorg/w3c/dom/Element;

    if-eqz v4, :cond_1b3

    invoke-interface {v4}, Lorg/w3c/dom/Node;->getNextSibling()Lorg/w3c/dom/Node;

    move-result-object v9

    invoke-interface {v4}, Lorg/w3c/dom/Node;->getLocalName()Ljava/lang/String;

    move-result-object v12

    const-string v15, "argument"

    invoke-static {v12, v15}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_1a5

    new-instance v12, Lld/f$a;

    invoke-direct {v12}, Lld/f$a;-><init>()V

    invoke-interface {v4}, Lorg/w3c/dom/Node;->getFirstChild()Lorg/w3c/dom/Node;

    move-result-object v4

    if-eqz v4, :cond_19c

    :goto_10b
    move-object v15, v4

    :goto_10c
    if-eqz v15, :cond_11d

    move-object/from16 v16, v2

    instance-of v2, v15, Lorg/w3c/dom/Element;

    if-eqz v2, :cond_116

    move-object v4, v15

    goto :goto_11f

    :cond_116
    invoke-interface {v15}, Lorg/w3c/dom/Node;->getNextSibling()Lorg/w3c/dom/Node;

    move-result-object v15

    move-object/from16 v2, v16

    goto :goto_10c

    :cond_11d
    move-object/from16 v16, v2

    :goto_11f
    instance-of v2, v4, Lorg/w3c/dom/Element;

    if-eqz v2, :cond_196

    move-object v2, v4

    :goto_124
    if-eqz v2, :cond_131

    instance-of v15, v2, Lorg/w3c/dom/Element;

    if-eqz v15, :cond_12c

    move-object v4, v2

    goto :goto_131

    :cond_12c
    invoke-interface {v2}, Lorg/w3c/dom/Node;->getNextSibling()Lorg/w3c/dom/Node;

    move-result-object v2

    goto :goto_124

    :cond_131
    :goto_131
    instance-of v2, v4, Lorg/w3c/dom/Element;

    if-nez v2, :cond_136

    const/4 v4, 0x0

    :cond_136
    check-cast v4, Lorg/w3c/dom/Element;

    if-eqz v4, :cond_190

    invoke-interface {v4}, Lorg/w3c/dom/Node;->getNextSibling()Lorg/w3c/dom/Node;

    move-result-object v2

    invoke-interface {v4}, Lorg/w3c/dom/Node;->getLocalName()Ljava/lang/String;

    move-result-object v15

    invoke-interface {v4}, Lorg/w3c/dom/Node;->getTextContent()Ljava/lang/String;

    move-result-object v4

    move-object/from16 v17, v2

    invoke-virtual {v15}, Ljava/lang/String;->hashCode()I

    move-result v2

    move/from16 v18, v3

    const v3, -0x395ff881

    if-eq v2, v3, :cond_175

    const v3, -0x2e39343e

    if-eq v2, v3, :cond_167

    const v3, 0x337a8b

    if-eq v2, v3, :cond_15e

    goto :goto_188

    :cond_15e
    invoke-virtual {v15, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_188

    iput-object v4, v12, Lld/f$a;->a:Ljava/lang/String;

    goto :goto_188

    :cond_167
    const v3, 0x337a8b

    const-string v2, "relatedStateVariable"

    invoke-virtual {v15, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_188

    iput-object v4, v12, Lld/f$a;->c:Ljava/lang/String;

    goto :goto_188

    :cond_175
    const v3, 0x337a8b

    const-string v2, "direction"

    invoke-virtual {v15, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_188

    const-string v2, "in"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    iput-boolean v2, v12, Lld/f$a;->b:Z

    :cond_188
    :goto_188
    move-object/from16 v2, v16

    move-object/from16 v4, v17

    move/from16 v3, v18

    goto/16 :goto_10b

    :cond_190
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0

    :cond_196
    :goto_196
    move/from16 v18, v3

    const v3, 0x337a8b

    goto :goto_19f

    :cond_19c
    move-object/from16 v16, v2

    goto :goto_196

    :goto_19f
    iget-object v2, v13, Lld/a$a;->c:Ljava/util/ArrayList;

    invoke-virtual {v2, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1ac

    :cond_1a5
    move-object/from16 v16, v2

    move/from16 v18, v3

    const v3, 0x337a8b

    :goto_1ac
    move-object v4, v9

    move-object/from16 v2, v16

    move/from16 v3, v18

    goto/16 :goto_c7

    :cond_1b3
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0

    :cond_1b9
    move-object/from16 v16, v2

    move/from16 v18, v3

    invoke-virtual {v15, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1c9

    invoke-interface {v9}, Lorg/w3c/dom/Node;->getTextContent()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v13, Lld/a$a;->b:Ljava/lang/String;

    :cond_1c9
    :goto_1c9
    move-object v9, v14

    move-object/from16 v2, v16

    move/from16 v3, v18

    goto/16 :goto_71

    :cond_1d0
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0

    :cond_1d6
    move-object/from16 v16, v2

    move/from16 v18, v3

    iget-object v2, v6, Lld/x$a;->g:Ljava/util/ArrayList;

    invoke-virtual {v2, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move v9, v10

    move-object/from16 v2, v16

    move/from16 v3, v18

    goto/16 :goto_56

    :cond_1e6
    move-object/from16 v16, v2

    move/from16 v18, v3

    const-string v2, "stateVariable"

    invoke-interface {v7, v2}, Lorg/w3c/dom/Document;->getElementsByTagName(Ljava/lang/String;)Lorg/w3c/dom/NodeList;

    move-result-object v2

    const/4 v3, 0x0

    :goto_1f1
    invoke-interface {v2}, Lorg/w3c/dom/NodeList;->getLength()I

    move-result v4

    if-ge v3, v4, :cond_38d

    add-int/lit8 v4, v3, 0x1

    invoke-interface {v2, v3}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v3

    check-cast v3, Lorg/w3c/dom/Element;

    new-instance v7, Lld/z$a;

    invoke-direct {v7}, Lld/z$a;-><init>()V

    const-string v8, "sendEvents"

    invoke-interface {v3, v8}, Lorg/w3c/dom/Element;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v9, "no"

    invoke-static {v8, v9}, Lxc/l;->r(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v8

    xor-int/lit8 v8, v8, 0x1

    iput-boolean v8, v7, Lld/z$a;->a:Z

    const-string v8, "multicast"

    invoke-interface {v3, v8}, Lorg/w3c/dom/Element;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v9, "yes"

    invoke-static {v8, v9}, Lxc/l;->r(Ljava/lang/String;Ljava/lang/String;)Z

    invoke-interface {v3}, Lorg/w3c/dom/Node;->getFirstChild()Lorg/w3c/dom/Node;

    move-result-object v3

    iget-object v8, v7, Lld/z$a;->d:Ljava/util/ArrayList;

    if-eqz v3, :cond_364

    :goto_227
    move-object v9, v3

    :goto_228
    if-eqz v9, :cond_235

    instance-of v10, v9, Lorg/w3c/dom/Element;

    if-eqz v10, :cond_230

    move-object v3, v9

    goto :goto_235

    :cond_230
    invoke-interface {v9}, Lorg/w3c/dom/Node;->getNextSibling()Lorg/w3c/dom/Node;

    move-result-object v9

    goto :goto_228

    :cond_235
    :goto_235
    instance-of v9, v3, Lorg/w3c/dom/Element;

    if-eqz v9, :cond_364

    move-object v9, v3

    :goto_23a
    if-eqz v9, :cond_247

    instance-of v10, v9, Lorg/w3c/dom/Element;

    if-eqz v10, :cond_242

    move-object v3, v9

    goto :goto_247

    :cond_242
    invoke-interface {v9}, Lorg/w3c/dom/Node;->getNextSibling()Lorg/w3c/dom/Node;

    move-result-object v9

    goto :goto_23a

    :cond_247
    :goto_247
    instance-of v9, v3, Lorg/w3c/dom/Element;

    if-nez v9, :cond_24c

    const/4 v3, 0x0

    :cond_24c
    check-cast v3, Lorg/w3c/dom/Element;

    if-eqz v3, :cond_35e

    invoke-interface {v3}, Lorg/w3c/dom/Node;->getNextSibling()Lorg/w3c/dom/Node;

    move-result-object v9

    invoke-interface {v3}, Lorg/w3c/dom/Node;->getLocalName()Ljava/lang/String;

    move-result-object v10

    if-nez v10, :cond_25c

    goto/16 :goto_35b

    :cond_25c
    invoke-virtual {v10}, Ljava/lang/String;->hashCode()I

    move-result v12

    sparse-switch v12, :sswitch_data_3b4

    goto/16 :goto_35b

    :sswitch_265
    const-string v12, "dataType"

    invoke-virtual {v10, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_35b

    invoke-interface {v3}, Lorg/w3c/dom/Node;->getTextContent()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v7, Lld/z$a;->c:Ljava/lang/String;

    goto/16 :goto_35b

    :sswitch_275
    const-string v12, "allowedValueList"

    invoke-virtual {v10, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_35b

    invoke-interface {v3}, Lorg/w3c/dom/Node;->getFirstChild()Lorg/w3c/dom/Node;

    move-result-object v3

    if-eqz v3, :cond_35b

    :goto_283
    move-object v10, v3

    :goto_284
    if-eqz v10, :cond_291

    instance-of v12, v10, Lorg/w3c/dom/Element;

    if-eqz v12, :cond_28c

    move-object v3, v10

    goto :goto_291

    :cond_28c
    invoke-interface {v10}, Lorg/w3c/dom/Node;->getNextSibling()Lorg/w3c/dom/Node;

    move-result-object v10

    goto :goto_284

    :cond_291
    :goto_291
    instance-of v10, v3, Lorg/w3c/dom/Element;

    if-eqz v10, :cond_35b

    move-object v10, v3

    :goto_296
    if-eqz v10, :cond_2a3

    instance-of v12, v10, Lorg/w3c/dom/Element;

    if-eqz v12, :cond_29e

    move-object v3, v10

    goto :goto_2a3

    :cond_29e
    invoke-interface {v10}, Lorg/w3c/dom/Node;->getNextSibling()Lorg/w3c/dom/Node;

    move-result-object v10

    goto :goto_296

    :cond_2a3
    :goto_2a3
    instance-of v10, v3, Lorg/w3c/dom/Element;

    if-nez v10, :cond_2a8

    const/4 v3, 0x0

    :cond_2a8
    check-cast v3, Lorg/w3c/dom/Element;

    if-eqz v3, :cond_2c5

    invoke-interface {v3}, Lorg/w3c/dom/Node;->getNextSibling()Lorg/w3c/dom/Node;

    move-result-object v10

    const-string v12, "allowedValue"

    invoke-interface {v3}, Lorg/w3c/dom/Node;->getLocalName()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_2c3

    invoke-interface {v3}, Lorg/w3c/dom/Node;->getTextContent()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v8, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_2c3
    move-object v3, v10

    goto :goto_283

    :cond_2c5
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0

    :sswitch_2cb
    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_35b

    invoke-interface {v3}, Lorg/w3c/dom/Node;->getTextContent()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v7, Lld/z$a;->b:Ljava/lang/String;

    goto/16 :goto_35b

    :sswitch_2d9
    const-string v12, "defaultValue"

    invoke-virtual {v10, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_35b

    invoke-interface {v3}, Lorg/w3c/dom/Node;->getTextContent()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v7, Lld/z$a;->e:Ljava/lang/String;

    goto/16 :goto_35b

    :sswitch_2e9
    const-string v12, "allowedValueRange"

    invoke-virtual {v10, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_35b

    invoke-interface {v3}, Lorg/w3c/dom/Node;->getFirstChild()Lorg/w3c/dom/Node;

    move-result-object v3

    if-eqz v3, :cond_35b

    :goto_2f7
    move-object v10, v3

    :goto_2f8
    if-eqz v10, :cond_305

    instance-of v12, v10, Lorg/w3c/dom/Element;

    if-eqz v12, :cond_300

    move-object v3, v10

    goto :goto_305

    :cond_300
    invoke-interface {v10}, Lorg/w3c/dom/Node;->getNextSibling()Lorg/w3c/dom/Node;

    move-result-object v10

    goto :goto_2f8

    :cond_305
    :goto_305
    instance-of v10, v3, Lorg/w3c/dom/Element;

    if-eqz v10, :cond_35b

    move-object v10, v3

    :goto_30a
    if-eqz v10, :cond_317

    instance-of v12, v10, Lorg/w3c/dom/Element;

    if-eqz v12, :cond_312

    move-object v3, v10

    goto :goto_317

    :cond_312
    invoke-interface {v10}, Lorg/w3c/dom/Node;->getNextSibling()Lorg/w3c/dom/Node;

    move-result-object v10

    goto :goto_30a

    :cond_317
    :goto_317
    instance-of v10, v3, Lorg/w3c/dom/Element;

    if-nez v10, :cond_31c

    const/4 v3, 0x0

    :cond_31c
    check-cast v3, Lorg/w3c/dom/Element;

    if-eqz v3, :cond_355

    invoke-interface {v3}, Lorg/w3c/dom/Node;->getNextSibling()Lorg/w3c/dom/Node;

    move-result-object v10

    invoke-interface {v3}, Lorg/w3c/dom/Node;->getLocalName()Ljava/lang/String;

    move-result-object v12

    invoke-interface {v3}, Lorg/w3c/dom/Node;->getTextContent()Ljava/lang/String;

    invoke-virtual {v12}, Ljava/lang/String;->hashCode()I

    move-result v3

    const v13, 0x3606cc

    if-eq v3, v13, :cond_34d

    const v13, 0x3259b620

    if-eq v3, v13, :cond_346

    const v13, 0x3f73900e

    if-eq v3, v13, :cond_33f

    goto :goto_353

    :cond_33f
    const-string v3, "minimum"

    invoke-virtual {v12, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    goto :goto_353

    :cond_346
    const-string v3, "maximum"

    invoke-virtual {v12, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    goto :goto_353

    :cond_34d
    const-string v3, "step"

    invoke-virtual {v12, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    :goto_353
    move-object v3, v10

    goto :goto_2f7

    :cond_355
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0

    :cond_35b
    :goto_35b
    move-object v3, v9

    goto/16 :goto_227

    :cond_35e
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0

    :cond_364
    iget-object v3, v7, Lld/z$a;->b:Ljava/lang/String;

    if-eqz v3, :cond_385

    iget-object v9, v7, Lld/z$a;->c:Ljava/lang/String;

    if-eqz v9, :cond_37d

    new-instance v9, Lld/z;

    iget-boolean v10, v7, Lld/z$a;->a:Z

    iget-object v7, v7, Lld/z$a;->e:Ljava/lang/String;

    invoke-direct {v9, v8, v10, v3, v7}, Lld/z;-><init>(Ljava/util/List;ZLjava/lang/String;Ljava/lang/String;)V

    iget-object v3, v6, Lld/x$a;->h:Ljava/util/ArrayList;

    invoke-virtual {v3, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move v3, v4

    goto/16 :goto_1f1

    :cond_37d
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "dataType must be set."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_385
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "name must be set."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_38d
    :goto_38d
    move-object/from16 v2, v16

    move/from16 v3, v18

    goto/16 :goto_b

    :cond_393
    new-instance v0, Ljava/io/IOException;

    const-string v1, "scpdUrl is null"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_39b
    iget-object v1, v1, Lld/v$a;->k:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Iterable;

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_3a3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3b3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lld/v$a;

    invoke-static {v0, v2}, Lod/a;->b(Lkd/h;Lld/v$a;)V

    goto :goto_3a3

    :cond_3b3
    return-void

    :sswitch_data_3b4
    .sparse-switch
        -0x6d2d1dec -> :sswitch_2e9
        -0x27497450 -> :sswitch_2d9
        0x337a8b -> :sswitch_2cb
        0x1d8010e7 -> :sswitch_275
        0x6aa30e04 -> :sswitch_265
    .end sparse-switch
.end method

.method public static c(Lld/v$a;Lorg/w3c/dom/Element;)V
    .registers 11

    invoke-interface {p1}, Lorg/w3c/dom/Node;->getFirstChild()Lorg/w3c/dom/Node;

    move-result-object p1

    if-eqz p1, :cond_3b8

    :goto_6
    move-object v0, p1

    :goto_7
    if-eqz v0, :cond_14

    instance-of v1, v0, Lorg/w3c/dom/Element;

    if-eqz v1, :cond_f

    move-object p1, v0

    goto :goto_14

    :cond_f
    invoke-interface {v0}, Lorg/w3c/dom/Node;->getNextSibling()Lorg/w3c/dom/Node;

    move-result-object v0

    goto :goto_7

    :cond_14
    :goto_14
    instance-of v0, p1, Lorg/w3c/dom/Element;

    if-eqz v0, :cond_3b8

    move-object v0, p1

    :goto_19
    if-eqz v0, :cond_26

    instance-of v1, v0, Lorg/w3c/dom/Element;

    if-eqz v1, :cond_21

    move-object p1, v0

    goto :goto_26

    :cond_21
    invoke-interface {v0}, Lorg/w3c/dom/Node;->getNextSibling()Lorg/w3c/dom/Node;

    move-result-object v0

    goto :goto_19

    :cond_26
    :goto_26
    instance-of v0, p1, Lorg/w3c/dom/Element;

    const/4 v1, 0x0

    if-nez v0, :cond_2c

    move-object p1, v1

    :cond_2c
    check-cast p1, Lorg/w3c/dom/Element;

    if-eqz p1, :cond_3b2

    invoke-interface {p1}, Lorg/w3c/dom/Node;->getNextSibling()Lorg/w3c/dom/Node;

    move-result-object v0

    invoke-interface {p1}, Lorg/w3c/dom/Node;->getLocalName()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_3c

    goto/16 :goto_310

    :cond_3c
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v3

    const v4, -0x72f4770d

    if-eq v3, v4, :cond_235

    const v4, -0x2bff8349

    if-eq v3, v4, :cond_c0

    const v4, 0x2e8c2814

    if-eq v3, v4, :cond_51

    goto/16 :goto_310

    :cond_51
    const-string v3, "deviceList"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_310

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p1}, Lorg/w3c/dom/Node;->getFirstChild()Lorg/w3c/dom/Node;

    move-result-object p1

    if-eqz p1, :cond_bc

    :goto_64
    move-object v3, p1

    :goto_65
    if-eqz v3, :cond_72

    instance-of v4, v3, Lorg/w3c/dom/Element;

    if-eqz v4, :cond_6d

    move-object p1, v3

    goto :goto_72

    :cond_6d
    invoke-interface {v3}, Lorg/w3c/dom/Node;->getNextSibling()Lorg/w3c/dom/Node;

    move-result-object v3

    goto :goto_65

    :cond_72
    :goto_72
    instance-of v3, p1, Lorg/w3c/dom/Element;

    if-eqz v3, :cond_bc

    move-object v3, p1

    :goto_77
    if-eqz v3, :cond_84

    instance-of v4, v3, Lorg/w3c/dom/Element;

    if-eqz v4, :cond_7f

    move-object p1, v3

    goto :goto_84

    :cond_7f
    invoke-interface {v3}, Lorg/w3c/dom/Node;->getNextSibling()Lorg/w3c/dom/Node;

    move-result-object v3

    goto :goto_77

    :cond_84
    :goto_84
    instance-of v3, p1, Lorg/w3c/dom/Element;

    if-nez v3, :cond_89

    move-object p1, v1

    :cond_89
    check-cast p1, Lorg/w3c/dom/Element;

    if-eqz p1, :cond_b6

    invoke-interface {p1}, Lorg/w3c/dom/Node;->getNextSibling()Lorg/w3c/dom/Node;

    move-result-object v3

    invoke-interface {p1}, Lorg/w3c/dom/Node;->getLocalName()Ljava/lang/String;

    move-result-object v4

    const-string v5, "device"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_b4

    new-instance v4, Lld/v$a;

    iget-object v5, p0, Lld/v$a;->m:Lld/m;

    iget-object v6, p0, Lld/v$a;->n:Lkd/q;

    invoke-direct {v4, v5, v6}, Lld/v$a;-><init>(Lld/m;Lkd/q;)V

    iget-object v5, p0, Lld/v$a;->b:Ljava/lang/String;

    iput-object v5, v4, Lld/v$a;->b:Ljava/lang/String;

    iget-object v5, p0, Lld/v$a;->h:Ljava/lang/String;

    iput-object v5, v4, Lld/v$a;->h:Ljava/lang/String;

    invoke-static {v4, p1}, Lod/a;->c(Lld/v$a;Lorg/w3c/dom/Element;)V

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_b4
    move-object p1, v3

    goto :goto_64

    :cond_b6
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    throw p0

    :cond_bc
    iput-object v2, p0, Lld/v$a;->k:Ljava/lang/Object;

    goto/16 :goto_3af

    :cond_c0
    const-string v3, "iconList"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_310

    invoke-interface {p1}, Lorg/w3c/dom/Node;->getFirstChild()Lorg/w3c/dom/Node;

    move-result-object p1

    if-eqz p1, :cond_3af

    :goto_ce
    move-object v2, p1

    :goto_cf
    if-eqz v2, :cond_dc

    instance-of v3, v2, Lorg/w3c/dom/Element;

    if-eqz v3, :cond_d7

    move-object p1, v2

    goto :goto_dc

    :cond_d7
    invoke-interface {v2}, Lorg/w3c/dom/Node;->getNextSibling()Lorg/w3c/dom/Node;

    move-result-object v2

    goto :goto_cf

    :cond_dc
    :goto_dc
    instance-of v2, p1, Lorg/w3c/dom/Element;

    if-eqz v2, :cond_3af

    move-object v2, p1

    :goto_e1
    if-eqz v2, :cond_ee

    instance-of v3, v2, Lorg/w3c/dom/Element;

    if-eqz v3, :cond_e9

    move-object p1, v2

    goto :goto_ee

    :cond_e9
    invoke-interface {v2}, Lorg/w3c/dom/Node;->getNextSibling()Lorg/w3c/dom/Node;

    move-result-object v2

    goto :goto_e1

    :cond_ee
    :goto_ee
    instance-of v2, p1, Lorg/w3c/dom/Element;

    if-nez v2, :cond_f3

    move-object p1, v1

    :cond_f3
    check-cast p1, Lorg/w3c/dom/Element;

    if-eqz p1, :cond_22f

    invoke-interface {p1}, Lorg/w3c/dom/Node;->getNextSibling()Lorg/w3c/dom/Node;

    move-result-object v2

    invoke-interface {p1}, Lorg/w3c/dom/Node;->getLocalName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "icon"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_22c

    new-instance v3, Lld/w$a;

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    invoke-interface {p1}, Lorg/w3c/dom/Node;->getFirstChild()Lorg/w3c/dom/Node;

    move-result-object p1

    if-eqz p1, :cond_1af

    :goto_112
    move-object v4, p1

    :goto_113
    if-eqz v4, :cond_120

    instance-of v5, v4, Lorg/w3c/dom/Element;

    if-eqz v5, :cond_11b

    move-object p1, v4

    goto :goto_120

    :cond_11b
    invoke-interface {v4}, Lorg/w3c/dom/Node;->getNextSibling()Lorg/w3c/dom/Node;

    move-result-object v4

    goto :goto_113

    :cond_120
    :goto_120
    instance-of v4, p1, Lorg/w3c/dom/Element;

    if-eqz v4, :cond_1af

    move-object v4, p1

    :goto_125
    if-eqz v4, :cond_132

    instance-of v5, v4, Lorg/w3c/dom/Element;

    if-eqz v5, :cond_12d

    move-object p1, v4

    goto :goto_132

    :cond_12d
    invoke-interface {v4}, Lorg/w3c/dom/Node;->getNextSibling()Lorg/w3c/dom/Node;

    move-result-object v4

    goto :goto_125

    :cond_132
    :goto_132
    instance-of v4, p1, Lorg/w3c/dom/Element;

    if-nez v4, :cond_137

    move-object p1, v1

    :cond_137
    check-cast p1, Lorg/w3c/dom/Element;

    if-eqz p1, :cond_1a9

    invoke-interface {p1}, Lorg/w3c/dom/Node;->getNextSibling()Lorg/w3c/dom/Node;

    move-result-object v4

    invoke-interface {p1}, Lorg/w3c/dom/Node;->getLocalName()Ljava/lang/String;

    move-result-object v5

    invoke-interface {p1}, Lorg/w3c/dom/Node;->getTextContent()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v5}, Ljava/lang/String;->hashCode()I

    move-result v6

    const/4 v7, 0x0

    const/16 v8, 0xa

    sparse-switch v6, :sswitch_data_3ba

    goto :goto_1a6

    :sswitch_152
    const-string v6, "width"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1a6

    invoke-static {v8, p1}, Lxc/k;->n(ILjava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    if-eqz p1, :cond_164

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v7

    :cond_164
    iput v7, v3, Lld/w$a;->c:I

    goto :goto_1a6

    :sswitch_167
    const-string v6, "depth"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1a6

    invoke-static {v8, p1}, Lxc/k;->n(ILjava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    if-eqz p1, :cond_179

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v7

    :cond_179
    iput v7, v3, Lld/w$a;->d:I

    goto :goto_1a6

    :sswitch_17c
    const-string v6, "url"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1a6

    iput-object p1, v3, Lld/w$a;->e:Ljava/lang/String;

    goto :goto_1a6

    :sswitch_187
    const-string v6, "height"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1a6

    invoke-static {v8, p1}, Lxc/k;->n(ILjava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    if-eqz p1, :cond_199

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v7

    :cond_199
    iput v7, v3, Lld/w$a;->b:I

    goto :goto_1a6

    :sswitch_19c
    const-string v6, "mimetype"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1a6

    iput-object p1, v3, Lld/w$a;->a:Ljava/lang/String;

    :cond_1a6
    :goto_1a6
    move-object p1, v4

    goto/16 :goto_112

    :cond_1a9
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    throw p0

    :cond_1af
    iget-object p1, v3, Lld/w$a;->a:Ljava/lang/String;

    if-eqz p1, :cond_224

    iget p1, v3, Lld/w$a;->c:I

    if-lez p1, :cond_20a

    iget v4, v3, Lld/w$a;->b:I

    if-lez v4, :cond_1f0

    iget v5, v3, Lld/w$a;->d:I

    if-lez v5, :cond_1d6

    iget-object v3, v3, Lld/w$a;->e:Ljava/lang/String;

    if-eqz v3, :cond_1ce

    new-instance v5, Lld/w;

    invoke-direct {v5, v4, p1, v3}, Lld/w;-><init>(IILjava/lang/String;)V

    iget-object p1, p0, Lld/v$a;->i:Ljava/util/ArrayList;

    invoke-virtual {p1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_22c

    :cond_1ce
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "url must be set."

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1d6
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "depth must be > 0. actually "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p1, v3, Lld/w$a;->d:I

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1f0
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "height must be > 0. actually "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p1, v3, Lld/w$a;->b:I

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_20a
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "width must be > 0. actually "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p1, v3, Lld/w$a;->c:I

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_224
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "mimetype must be set."

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_22c
    :goto_22c
    move-object p1, v2

    goto/16 :goto_ce

    :cond_22f
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    throw p0

    :cond_235
    const-string v3, "serviceList"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_310

    invoke-interface {p1}, Lorg/w3c/dom/Node;->getFirstChild()Lorg/w3c/dom/Node;

    move-result-object p1

    if-eqz p1, :cond_3af

    :goto_243
    move-object v2, p1

    :goto_244
    if-eqz v2, :cond_251

    instance-of v3, v2, Lorg/w3c/dom/Element;

    if-eqz v3, :cond_24c

    move-object p1, v2

    goto :goto_251

    :cond_24c
    invoke-interface {v2}, Lorg/w3c/dom/Node;->getNextSibling()Lorg/w3c/dom/Node;

    move-result-object v2

    goto :goto_244

    :cond_251
    :goto_251
    instance-of v2, p1, Lorg/w3c/dom/Element;

    if-eqz v2, :cond_3af

    move-object v2, p1

    :goto_256
    if-eqz v2, :cond_263

    instance-of v3, v2, Lorg/w3c/dom/Element;

    if-eqz v3, :cond_25e

    move-object p1, v2

    goto :goto_263

    :cond_25e
    invoke-interface {v2}, Lorg/w3c/dom/Node;->getNextSibling()Lorg/w3c/dom/Node;

    move-result-object v2

    goto :goto_256

    :cond_263
    :goto_263
    instance-of v2, p1, Lorg/w3c/dom/Element;

    if-nez v2, :cond_268

    move-object p1, v1

    :cond_268
    check-cast p1, Lorg/w3c/dom/Element;

    if-eqz p1, :cond_30a

    invoke-interface {p1}, Lorg/w3c/dom/Node;->getNextSibling()Lorg/w3c/dom/Node;

    move-result-object v2

    invoke-interface {p1}, Lorg/w3c/dom/Node;->getLocalName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "service"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_307

    new-instance v3, Lld/x$a;

    invoke-direct {v3}, Lld/x$a;-><init>()V

    invoke-interface {p1}, Lorg/w3c/dom/Node;->getFirstChild()Lorg/w3c/dom/Node;

    move-result-object p1

    if-eqz p1, :cond_302

    :goto_287
    move-object v4, p1

    :goto_288
    if-eqz v4, :cond_295

    instance-of v5, v4, Lorg/w3c/dom/Element;

    if-eqz v5, :cond_290

    move-object p1, v4

    goto :goto_295

    :cond_290
    invoke-interface {v4}, Lorg/w3c/dom/Node;->getNextSibling()Lorg/w3c/dom/Node;

    move-result-object v4

    goto :goto_288

    :cond_295
    :goto_295
    instance-of v4, p1, Lorg/w3c/dom/Element;

    if-eqz v4, :cond_302

    move-object v4, p1

    :goto_29a
    if-eqz v4, :cond_2a7

    instance-of v5, v4, Lorg/w3c/dom/Element;

    if-eqz v5, :cond_2a2

    move-object p1, v4

    goto :goto_2a7

    :cond_2a2
    invoke-interface {v4}, Lorg/w3c/dom/Node;->getNextSibling()Lorg/w3c/dom/Node;

    move-result-object v4

    goto :goto_29a

    :cond_2a7
    :goto_2a7
    instance-of v4, p1, Lorg/w3c/dom/Element;

    if-nez v4, :cond_2ac

    move-object p1, v1

    :cond_2ac
    check-cast p1, Lorg/w3c/dom/Element;

    if-eqz p1, :cond_2fc

    invoke-interface {p1}, Lorg/w3c/dom/Node;->getNextSibling()Lorg/w3c/dom/Node;

    move-result-object v4

    invoke-interface {p1}, Lorg/w3c/dom/Node;->getLocalName()Ljava/lang/String;

    move-result-object v5

    invoke-interface {p1}, Lorg/w3c/dom/Node;->getTextContent()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v5}, Ljava/lang/String;->hashCode()I

    move-result v6

    sparse-switch v6, :sswitch_data_3d0

    goto :goto_2fa

    :sswitch_2c4
    const-string v6, "controlURL"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2fa

    iput-object p1, v3, Lld/x$a;->d:Ljava/lang/String;

    goto :goto_2fa

    :sswitch_2cf
    const-string v6, "eventSubURL"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2fa

    iput-object p1, v3, Lld/x$a;->e:Ljava/lang/String;

    goto :goto_2fa

    :sswitch_2da
    const-string v6, "serviceId"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2fa

    iput-object p1, v3, Lld/x$a;->b:Ljava/lang/String;

    goto :goto_2fa

    :sswitch_2e5
    const-string v6, "SCPDURL"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2fa

    iput-object p1, v3, Lld/x$a;->c:Ljava/lang/String;

    goto :goto_2fa

    :sswitch_2f0
    const-string v6, "serviceType"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2fa

    iput-object p1, v3, Lld/x$a;->a:Ljava/lang/String;

    :cond_2fa
    :goto_2fa
    move-object p1, v4

    goto :goto_287

    :cond_2fc
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    throw p0

    :cond_302
    iget-object p1, p0, Lld/v$a;->j:Ljava/util/ArrayList;

    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_307
    move-object p1, v2

    goto/16 :goto_243

    :cond_30a
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    throw p0

    :cond_310
    :goto_310
    invoke-interface {p1}, Lorg/w3c/dom/Node;->getNamespaceURI()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1}, Lorg/w3c/dom/Node;->getTextContent()Ljava/lang/String;

    move-result-object p1

    iget-object v3, p0, Lld/v$a;->l:Ljava/util/LinkedHashMap;

    if-eqz v1, :cond_31d

    goto :goto_31f

    :cond_31d
    const-string v1, ""

    :goto_31f
    invoke-virtual {v3, v1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map;

    if-eqz v4, :cond_328

    goto :goto_330

    :cond_328
    new-instance v4, Ljava/util/LinkedHashMap;

    invoke-direct {v4}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-interface {v3, v1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_330
    invoke-interface {v4, v2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v1

    sparse-switch v1, :sswitch_data_3e6

    goto/16 :goto_3af

    :sswitch_33c
    const-string p1, "presentationURL"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    goto/16 :goto_3af

    :sswitch_344
    const-string v1, "deviceType"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3af

    iput-object p1, p0, Lld/v$a;->d:Ljava/lang/String;

    goto :goto_3af

    :sswitch_34f
    const-string v1, "URLBase"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3af

    iput-object p1, p0, Lld/v$a;->h:Ljava/lang/String;

    goto :goto_3af

    :sswitch_35a
    const-string v1, "friendlyName"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3af

    iput-object p1, p0, Lld/v$a;->e:Ljava/lang/String;

    goto :goto_3af

    :sswitch_365
    const-string p1, "manufacturerURL"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    goto :goto_3af

    :sswitch_36c
    const-string p1, "modelNumber"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    goto :goto_3af

    :sswitch_373
    const-string p1, "serialNumber"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    goto :goto_3af

    :sswitch_37a
    const-string p1, "UPC"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    goto :goto_3af

    :sswitch_381
    const-string v1, "UDN"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3af

    iput-object p1, p0, Lld/v$a;->c:Ljava/lang/String;

    goto :goto_3af

    :sswitch_38c
    const-string p1, "modelURL"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    goto :goto_3af

    :sswitch_393
    const-string p1, "modelDescription"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    goto :goto_3af

    :sswitch_39a
    const-string v1, "manufacturer"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3af

    iput-object p1, p0, Lld/v$a;->f:Ljava/lang/String;

    goto :goto_3af

    :sswitch_3a5
    const-string v1, "modelName"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3af

    iput-object p1, p0, Lld/v$a;->g:Ljava/lang/String;

    :cond_3af
    :goto_3af
    move-object p1, v0

    goto/16 :goto_6

    :cond_3b2
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    throw p0

    :cond_3b8
    return-void

    nop

    :sswitch_data_3ba
    .sparse-switch
        -0x52eb8692 -> :sswitch_19c
        -0x48c76ed9 -> :sswitch_187
        0x1c56f -> :sswitch_17c
        0x5b0cac3 -> :sswitch_167
        0x6be2dc6 -> :sswitch_152
    .end sparse-switch

    :sswitch_data_3d0
    .sparse-switch
        -0x72f09871 -> :sswitch_2f0
        -0x627e8d75 -> :sswitch_2e5
        -0xb930950 -> :sswitch_2da
        0x6696649 -> :sswitch_2cf
        0x25fe0ad2 -> :sswitch_2c4
    .end sparse-switch

    :sswitch_data_3e6
    .sparse-switch
        -0x77dad2ac -> :sswitch_3a5
        -0x7561dc2f -> :sswitch_39a
        -0x6edc32ed -> :sswitch_393
        -0x24e5ee7a -> :sswitch_38c
        0x1479f -> :sswitch_381
        0x14908 -> :sswitch_37a
        0x4fe7e5d -> :sswitch_373
        0x14a8ffd2 -> :sswitch_36c
        0x18eb47de -> :sswitch_365
        0x1b8889d6 -> :sswitch_35a
        0x20ad84c0 -> :sswitch_34f
        0x2e9006b0 -> :sswitch_344
        0x662dbbf5 -> :sswitch_33c
    .end sparse-switch
.end method
