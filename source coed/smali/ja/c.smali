###### Class ja.c (ja.c)
.class public final Lja/c;
.super Ljava/lang/Object;


# static fields
.field public static final a:Ljava/util/regex/Pattern;

.field public static final b:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 15

    const-string v0, "^(25[0-5]|2[0-4]\\d|[0-1]?\\d?\\d)(\\.(25[0-5]|2[0-4]\\d|[0-1]?\\d?\\d)){3}$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lja/c;->a:Ljava/util/regex/Pattern;

    const-string v13, "or"

    const-string v14, "org"

    const-string v1, "ac"

    const-string v2, "co"

    const-string v3, "com"

    const-string v4, "ed"

    const-string v5, "edu"

    const-string v6, "go"

    const-string v7, "gouv"

    const-string v8, "gov"

    const-string v9, "info"

    const-string v10, "lg"

    const-string v11, "ne"

    const-string v12, "net"

    filled-new-array/range {v1 .. v14}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lja/c;->b:[Ljava/lang/String;

    invoke-static {v0}, Ljava/util/Arrays;->sort([Ljava/lang/Object;)V

    return-void
.end method

.method public static final a(Ljava/lang/String;Ljava/security/cert/X509Certificate;)V
    .registers 22
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/net/ssl/SSLException;
        }
    .end annotation

    move-object/from16 v1, p0

    new-instance v0, Lja/b;

    invoke-virtual/range {p1 .. p1}, Ljava/security/cert/X509Certificate;->getSubjectX500Principal()Ljavax/security/auth/x500/X500Principal;

    move-result-object v2

    invoke-direct {v0, v2}, Lja/b;-><init>(Ljavax/security/auth/x500/X500Principal;)V

    const/4 v2, 0x0

    iput v2, v0, Lja/b;->c:I

    iput v2, v0, Lja/b;->d:I

    iput v2, v0, Lja/b;->e:I

    iput v2, v0, Lja/b;->f:I

    iget-object v3, v0, Lja/b;->a:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->toCharArray()[C

    move-result-object v4

    iput-object v4, v0, Lja/b;->g:[C

    sget-object v4, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    invoke-virtual {v0}, Lja/b;->c()Ljava/lang/String;

    move-result-object v5

    const-string v6, ""

    if-nez v5, :cond_2c

    :cond_26
    const/16 v16, 0x1

    const/16 v17, 0x2

    goto/16 :goto_212

    :cond_2c
    :goto_2c
    iget v9, v0, Lja/b;->c:I

    iget v10, v0, Lja/b;->b:I

    if-ge v9, v10, :cond_26

    iget-object v11, v0, Lja/b;->g:[C

    aget-char v11, v11, v9

    const-string v12, "Unexpected end of DN: "

    const/16 v13, 0x5c

    const/16 v14, 0x22

    const/16 v15, 0x20

    const/16 v16, 0x1

    const/16 v8, 0x3b

    const/16 v17, 0x2

    const/16 v7, 0x2c

    const/16 v2, 0x2b

    if-eq v11, v14, :cond_16c

    const/16 v14, 0x23

    if-eq v11, v14, :cond_e8

    if-eq v11, v2, :cond_e5

    if-eq v11, v7, :cond_e5

    if-eq v11, v8, :cond_e5

    iput v9, v0, Lja/b;->d:I

    iput v9, v0, Lja/b;->e:I

    :goto_58
    iget v9, v0, Lja/b;->c:I

    if-lt v9, v10, :cond_6a

    new-instance v9, Ljava/lang/String;

    iget-object v11, v0, Lja/b;->g:[C

    iget v12, v0, Lja/b;->d:I

    iget v13, v0, Lja/b;->e:I

    sub-int/2addr v13, v12

    invoke-direct {v9, v11, v12, v13}, Ljava/lang/String;-><init>([CII)V

    goto/16 :goto_19d

    :cond_6a
    iget-object v11, v0, Lja/b;->g:[C

    aget-char v12, v11, v9

    if-eq v12, v15, :cond_a6

    if-eq v12, v8, :cond_9a

    if-eq v12, v13, :cond_87

    if-eq v12, v2, :cond_9a

    if-eq v12, v7, :cond_9a

    iget v14, v0, Lja/b;->e:I

    add-int/lit8 v13, v14, 0x1

    iput v13, v0, Lja/b;->e:I

    aput-char v12, v11, v14

    add-int/lit8 v9, v9, 0x1

    iput v9, v0, Lja/b;->c:I

    :cond_84
    :goto_84
    const/16 v13, 0x5c

    goto :goto_58

    :cond_87
    iget v9, v0, Lja/b;->e:I

    add-int/lit8 v12, v9, 0x1

    iput v12, v0, Lja/b;->e:I

    invoke-virtual {v0}, Lja/b;->b()C

    move-result v12

    aput-char v12, v11, v9

    iget v9, v0, Lja/b;->c:I

    add-int/lit8 v9, v9, 0x1

    iput v9, v0, Lja/b;->c:I

    goto :goto_84

    :cond_9a
    new-instance v9, Ljava/lang/String;

    iget v12, v0, Lja/b;->d:I

    iget v13, v0, Lja/b;->e:I

    sub-int/2addr v13, v12

    invoke-direct {v9, v11, v12, v13}, Ljava/lang/String;-><init>([CII)V

    goto/16 :goto_19d

    :cond_a6
    iget v12, v0, Lja/b;->e:I

    iput v12, v0, Lja/b;->f:I

    add-int/lit8 v9, v9, 0x1

    iput v9, v0, Lja/b;->c:I

    add-int/lit8 v9, v12, 0x1

    iput v9, v0, Lja/b;->e:I

    aput-char v15, v11, v12

    :goto_b4
    iget v9, v0, Lja/b;->c:I

    if-ge v9, v10, :cond_cb

    iget-object v11, v0, Lja/b;->g:[C

    aget-char v12, v11, v9

    if-ne v12, v15, :cond_cb

    iget v12, v0, Lja/b;->e:I

    add-int/lit8 v13, v12, 0x1

    iput v13, v0, Lja/b;->e:I

    aput-char v15, v11, v12

    add-int/lit8 v9, v9, 0x1

    iput v9, v0, Lja/b;->c:I

    goto :goto_b4

    :cond_cb
    if-eq v9, v10, :cond_d7

    iget-object v11, v0, Lja/b;->g:[C

    aget-char v9, v11, v9

    if-eq v9, v7, :cond_d7

    if-eq v9, v2, :cond_d7

    if-ne v9, v8, :cond_84

    :cond_d7
    new-instance v9, Ljava/lang/String;

    iget-object v11, v0, Lja/b;->g:[C

    iget v12, v0, Lja/b;->d:I

    iget v13, v0, Lja/b;->f:I

    sub-int/2addr v13, v12

    invoke-direct {v9, v11, v12, v13}, Ljava/lang/String;-><init>([CII)V

    goto/16 :goto_19d

    :cond_e5
    move-object v9, v6

    goto/16 :goto_19d

    :cond_e8
    add-int/lit8 v11, v9, 0x4

    if-ge v11, v10, :cond_162

    iput v9, v0, Lja/b;->d:I

    add-int/lit8 v9, v9, 0x1

    iput v9, v0, Lja/b;->c:I

    :goto_f2
    iget v9, v0, Lja/b;->c:I

    if-eq v9, v10, :cond_12a

    iget-object v11, v0, Lja/b;->g:[C

    aget-char v13, v11, v9

    if-eq v13, v2, :cond_12a

    if-eq v13, v7, :cond_12a

    if-ne v13, v8, :cond_101

    goto :goto_12a

    :cond_101
    if-ne v13, v15, :cond_118

    iput v9, v0, Lja/b;->e:I

    add-int/lit8 v9, v9, 0x1

    iput v9, v0, Lja/b;->c:I

    :goto_109
    iget v9, v0, Lja/b;->c:I

    if-ge v9, v10, :cond_12c

    iget-object v11, v0, Lja/b;->g:[C

    aget-char v11, v11, v9

    if-ne v11, v15, :cond_12c

    add-int/lit8 v9, v9, 0x1

    iput v9, v0, Lja/b;->c:I

    goto :goto_109

    :cond_118
    const/16 v14, 0x41

    if-lt v13, v14, :cond_125

    const/16 v14, 0x46

    if-gt v13, v14, :cond_125

    add-int/lit8 v13, v13, 0x20

    int-to-char v13, v13

    aput-char v13, v11, v9

    :cond_125
    add-int/lit8 v9, v9, 0x1

    iput v9, v0, Lja/b;->c:I

    goto :goto_f2

    :cond_12a
    :goto_12a
    iput v9, v0, Lja/b;->e:I

    :cond_12c
    iget v9, v0, Lja/b;->e:I

    iget v11, v0, Lja/b;->d:I

    sub-int/2addr v9, v11

    const/4 v13, 0x5

    if-lt v9, v13, :cond_158

    and-int/lit8 v13, v9, 0x1

    if-eqz v13, :cond_158

    div-int/lit8 v12, v9, 0x2

    new-array v13, v12, [B

    add-int/lit8 v11, v11, 0x1

    const/4 v14, 0x0

    :goto_13f
    if-ge v14, v12, :cond_14d

    invoke-virtual {v0, v11}, Lja/b;->a(I)I

    move-result v15

    int-to-byte v15, v15

    aput-byte v15, v13, v14

    add-int/lit8 v11, v11, 0x2

    add-int/lit8 v14, v14, 0x1

    goto :goto_13f

    :cond_14d
    new-instance v11, Ljava/lang/String;

    iget-object v12, v0, Lja/b;->g:[C

    iget v13, v0, Lja/b;->d:I

    invoke-direct {v11, v12, v13, v9}, Ljava/lang/String;-><init>([CII)V

    move-object v9, v11

    goto :goto_19d

    :cond_158
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-virtual {v12, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_162
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-virtual {v12, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_16c
    add-int/lit8 v9, v9, 0x1

    iput v9, v0, Lja/b;->c:I

    iput v9, v0, Lja/b;->d:I

    iput v9, v0, Lja/b;->e:I

    :goto_174
    iget v9, v0, Lja/b;->c:I

    if-eq v9, v10, :cond_208

    iget-object v11, v0, Lja/b;->g:[C

    aget-char v13, v11, v9

    if-ne v13, v14, :cond_1e7

    add-int/lit8 v9, v9, 0x1

    iput v9, v0, Lja/b;->c:I

    :goto_182
    iget v9, v0, Lja/b;->c:I

    if-ge v9, v10, :cond_191

    iget-object v11, v0, Lja/b;->g:[C

    aget-char v11, v11, v9

    if-ne v11, v15, :cond_191

    add-int/lit8 v9, v9, 0x1

    iput v9, v0, Lja/b;->c:I

    goto :goto_182

    :cond_191
    new-instance v9, Ljava/lang/String;

    iget-object v11, v0, Lja/b;->g:[C

    iget v12, v0, Lja/b;->d:I

    iget v13, v0, Lja/b;->e:I

    sub-int/2addr v13, v12

    invoke-direct {v9, v11, v12, v13}, Ljava/lang/String;-><init>([CII)V

    :goto_19d
    const-string v11, "cn"

    invoke-virtual {v11, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1b3

    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_1b0

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    :cond_1b0
    invoke-interface {v4, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1b3
    iget v5, v0, Lja/b;->c:I

    if-lt v5, v10, :cond_1b8

    goto :goto_212

    :cond_1b8
    iget-object v9, v0, Lja/b;->g:[C

    aget-char v9, v9, v5

    const-string v10, "Malformed DN: "

    if-eq v9, v7, :cond_1d0

    if-ne v9, v8, :cond_1c3

    goto :goto_1d0

    :cond_1c3
    if-ne v9, v2, :cond_1c6

    goto :goto_1d0

    :cond_1c6
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-virtual {v10, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1d0
    :goto_1d0
    add-int/lit8 v5, v5, 0x1

    iput v5, v0, Lja/b;->c:I

    invoke-virtual {v0}, Lja/b;->c()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_1dd

    const/4 v2, 0x0

    goto/16 :goto_2c

    :cond_1dd
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-virtual {v10, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1e7
    const/16 v9, 0x5c

    if-ne v13, v9, :cond_1f4

    iget v13, v0, Lja/b;->e:I

    invoke-virtual {v0}, Lja/b;->b()C

    move-result v19

    aput-char v19, v11, v13

    goto :goto_1f8

    :cond_1f4
    iget v2, v0, Lja/b;->e:I

    aput-char v13, v11, v2

    :goto_1f8
    iget v2, v0, Lja/b;->c:I

    add-int/lit8 v2, v2, 0x1

    iput v2, v0, Lja/b;->c:I

    iget v2, v0, Lja/b;->e:I

    add-int/lit8 v2, v2, 0x1

    iput v2, v0, Lja/b;->e:I

    const/16 v2, 0x2b

    goto/16 :goto_174

    :cond_208
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-virtual {v12, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :goto_212
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v0

    const/4 v2, 0x0

    if-nez v0, :cond_224

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [Ljava/lang/String;

    invoke-interface {v4, v0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-object v3, v0

    goto :goto_225

    :cond_224
    move-object v3, v2

    :goto_225
    new-instance v4, Ljava/util/LinkedList;

    invoke-direct {v4}, Ljava/util/LinkedList;-><init>()V

    :try_start_22a
    invoke-virtual/range {p1 .. p1}, Ljava/security/cert/X509Certificate;->getSubjectAlternativeNames()Ljava/util/Collection;

    move-result-object v0
    :try_end_22e
    .catch Ljava/security/cert/CertificateParsingException; {:try_start_22a .. :try_end_22e} :catch_22f

    goto :goto_23c

    :catch_22f
    move-exception v0

    const-string v5, "SecurityComp10105308: "

    invoke-virtual {v5, v6}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "Error parsing certificate."

    invoke-static {v5, v6, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move-object v0, v2

    :goto_23c
    if-eqz v0, :cond_26b

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_242
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_26b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    const/4 v6, 0x0

    invoke-interface {v5, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v6

    const/4 v7, 0x2

    if-ne v6, v7, :cond_266

    const/4 v6, 0x1

    invoke-interface {v5, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    :cond_266
    const/16 v16, 0x1

    const/16 v17, 0x2

    goto :goto_242

    :cond_26b
    invoke-virtual {v4}, Ljava/util/AbstractCollection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_27a

    invoke-virtual {v4}, Ljava/util/LinkedList;->size()I

    move-result v0

    new-array v2, v0, [Ljava/lang/String;

    invoke-virtual {v4, v2}, Ljava/util/LinkedList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    :cond_27a
    invoke-static {v3}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    invoke-static {v2}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    if-eqz v3, :cond_294

    array-length v4, v3

    if-lez v4, :cond_294

    const/16 v18, 0x0

    aget-object v3, v3, v18

    if-eqz v3, :cond_296

    invoke-virtual {v0, v3}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    goto :goto_296

    :cond_294
    const/16 v18, 0x0

    :cond_296
    :goto_296
    if-eqz v2, :cond_2a6

    array-length v3, v2

    const/4 v6, 0x0

    :goto_29a
    if-ge v6, v3, :cond_2a6

    aget-object v4, v2, v6

    if-eqz v4, :cond_2a3

    invoke-virtual {v0, v4}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    :cond_2a3
    add-int/lit8 v6, v6, 0x1

    goto :goto_29a

    :cond_2a6
    invoke-virtual {v0}, Ljava/util/AbstractCollection;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_38b

    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    sget-object v4, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {v3, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Ljava/util/AbstractCollection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v6, 0x0

    :cond_2c0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_36c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    sget-object v5, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {v4, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    const-string v5, " <"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const/16 v5, 0x3e

    invoke-virtual {v2, v5}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2ea

    const-string v5, " OR"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :cond_2ea
    const-string v5, "*."

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_363

    const/16 v5, 0x2e

    const/4 v7, 0x2

    invoke-virtual {v4, v5, v7}, Ljava/lang/String;->indexOf(II)I

    move-result v6

    const/4 v7, -0x1

    if-eq v6, v7, :cond_363

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v6

    const/4 v7, 0x7

    if-lt v6, v7, :cond_31f

    const/16 v7, 0x9

    if-gt v6, v7, :cond_31f

    add-int/lit8 v6, v6, -0x3

    invoke-virtual {v4, v6}, Ljava/lang/String;->charAt(I)C

    move-result v7

    if-ne v7, v5, :cond_31f

    const/4 v7, 0x2

    invoke-virtual {v4, v7, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    sget-object v8, Lja/c;->b:[Ljava/lang/String;

    invoke-static {v8, v6}, Ljava/util/Arrays;->binarySearch([Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v6

    if-gez v6, :cond_31d

    goto :goto_320

    :cond_31d
    :goto_31d
    const/4 v8, 0x1

    goto :goto_365

    :cond_31f
    const/4 v7, 0x2

    :goto_320
    sget-object v6, Lja/c;->a:Ljava/util/regex/Pattern;

    invoke-virtual {v6, v1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v6

    invoke-virtual {v6}, Ljava/util/regex/Matcher;->matches()Z

    move-result v6

    if-nez v6, :cond_31d

    const/4 v8, 0x1

    invoke-virtual {v4, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_36a

    const/4 v6, 0x0

    const/4 v9, 0x0

    :goto_339
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v10

    if-ge v6, v10, :cond_34a

    invoke-virtual {v3, v6}, Ljava/lang/String;->charAt(I)C

    move-result v10

    if-ne v10, v5, :cond_347

    add-int/lit8 v9, v9, 0x1

    :cond_347
    add-int/lit8 v6, v6, 0x1

    goto :goto_339

    :cond_34a
    const/4 v6, 0x0

    const/4 v10, 0x0

    :goto_34c
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v11

    if-ge v6, v11, :cond_35d

    invoke-virtual {v4, v6}, Ljava/lang/String;->charAt(I)C

    move-result v11

    if-ne v11, v5, :cond_35a

    add-int/lit8 v10, v10, 0x1

    :cond_35a
    add-int/lit8 v6, v6, 0x1

    goto :goto_34c

    :cond_35d
    if-ne v9, v10, :cond_361

    const/4 v6, 0x1

    goto :goto_36a

    :cond_361
    const/4 v6, 0x0

    goto :goto_36a

    :cond_363
    const/4 v7, 0x2

    goto :goto_31d

    :goto_365
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    move v6, v4

    :cond_36a
    :goto_36a
    if-eqz v6, :cond_2c0

    :cond_36c
    if-eqz v6, :cond_36f

    return-void

    :cond_36f
    new-instance v0, Ljavax/net/ssl/SSLException;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "hostname in certificate didn\'t match: <"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "> !="

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljavax/net/ssl/SSLException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_38b
    const-string v0, "Certificate for <"

    const-string v2, "> doesn\'t contain CN or DNS subjectAlt"

    invoke-static {v0, v1, v2}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljavax/net/ssl/SSLException;

    invoke-direct {v1, v0}, Ljavax/net/ssl/SSLException;-><init>(Ljava/lang/String;)V

    throw v1
.end method
