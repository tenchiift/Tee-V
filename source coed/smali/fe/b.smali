###### Class fe.b (fe.b)
.class public final Lfe/b;
.super Lke/c;


# static fields
.field public static final o:Ljava/math/BigInteger;


# instance fields
.field public final m:Lj$/util/concurrent/ConcurrentHashMap;

.field public final n:Z


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Ljava/math/BigInteger;

    const-string v1, "1628686155461064465348252249725010996177649738666492500572664444461532807739744536029771810659241049343994038053541290419968870563183856865780916376571550372513476957870843322273120879361960335192976656756972171258658400305760429696147778001233984421619267530978084631948434496468785021389956803104620471232008587410372348519229650742022804219634190734272506220018657920136902014393834092648785514548876370028925405557661759399901378816916683122474038734912535425670533237815676134840739565610963796427401855723026687073600445461090736240030247906095053875491225879656640052743394090544036297390104110989318819106653199917493"

    invoke-direct {v0, v1}, Ljava/math/BigInteger;-><init>(Ljava/lang/String;)V

    sput-object v0, Lfe/b;->o:Ljava/math/BigInteger;

    const-string v0, "dlv.isc.org"

    invoke-static {v0}, Lde/a;->b(Ljava/lang/String;)Lde/a;

    return-void
.end method

.method public constructor <init>(Lzd/b;)V
    .registers 4

    invoke-direct {p0, p1}, Lke/c;-><init>(Lk7/c;)V

    new-instance p1, Lj$/util/concurrent/ConcurrentHashMap;

    invoke-direct {p1}, Lj$/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object p1, p0, Lfe/b;->m:Lj$/util/concurrent/ConcurrentHashMap;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lfe/b;->n:Z

    sget-object v0, Lde/a;->j:Lde/a;

    sget-object v1, Lfe/b;->o:Ljava/math/BigInteger;

    invoke-virtual {v1}, Ljava/math/BigInteger;->toByteArray()[B

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lj$/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public static j(Ljava/util/List;)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lle/u<",
            "+",
            "Lle/h;",
            ">;>;)",
            "Ljava/util/List<",
            "Lle/u<",
            "+",
            "Lle/h;",
            ">;>;"
        }
    .end annotation

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-object p0

    :cond_7
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_14
    :goto_14
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2a

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lle/u;

    iget-object v2, v1, Lle/u;->b:Lle/u$b;

    sget-object v3, Lle/u$b;->k:Lle/u$b;

    if-eq v2, v3, :cond_14

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_14

    :cond_2a
    return-object v0
.end method


# virtual methods
.method public final d(Lce/a$a;)Lce/a$a;
    .registers 4

    iget-object v0, p1, Lce/a$a;->p:Lie/a$a;

    if-nez v0, :cond_b

    new-instance v0, Lie/a$a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p1, Lce/a$a;->p:Lie/a$a;

    :cond_b
    iget-object v0, p1, Lce/a$a;->p:Lie/a$a;

    iget-object v1, p0, Lyd/a;->e:Lme/a;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/16 v1, 0x4d0

    iput v1, v0, Lie/a$a;->a:I

    const/4 v1, 0x1

    iput-boolean v1, v0, Lie/a$a;->b:Z

    iput-boolean v1, p1, Lce/a$a;->j:Z

    return-object p1
.end method

.method public final g(Lce/b;)Lee/c;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0, p1}, Lfe/b;->i(Lce/b;)Lfe/c;

    move-result-object p1

    iget-object v0, p1, Lfe/c;->b:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_f

    iget-object p1, p1, Lfe/c;->a:Lee/c;

    return-object p1

    :cond_f
    new-instance p1, Ljava/io/IOException;

    invoke-direct {p1}, Ljava/io/IOException;-><init>()V

    throw p1
.end method

.method public final h(Lce/a;)Ljava/lang/String;
    .registers 5

    iget-object v0, p1, Lce/a;->p:Lie/a;

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    goto :goto_21

    :cond_6
    iget v0, p1, Lce/a;->o:I

    const/4 v2, -0x1

    if-ne v0, v2, :cond_d

    move-object v0, v1

    goto :goto_15

    :cond_d
    iget-object v2, p1, Lce/a;->n:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lle/u;

    :goto_15
    if-nez v0, :cond_19

    move-object v0, v1

    goto :goto_21

    :cond_19
    new-instance v2, Lie/a;

    invoke-direct {v2, v0}, Lie/a;-><init>(Lle/u;)V

    iput-object v2, p1, Lce/a;->p:Lie/a;

    move-object v0, v2

    :goto_21
    if-nez v0, :cond_25

    const/4 v0, 0x0

    goto :goto_27

    :cond_25
    iget-boolean v0, v0, Lie/a;->e:Z

    :goto_27
    if-nez v0, :cond_2c

    const-string p1, "DNSSEC OK (DO) flag not set in response"

    return-object p1

    :cond_2c
    iget-boolean p1, p1, Lce/a;->j:Z

    if-nez p1, :cond_33

    const-string p1, "CHECKING DISABLED (CD) flag not set in response"

    return-object p1

    :cond_33
    return-object v1
.end method

.method public final i(Lce/b;)Lfe/c;
    .registers 29
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v1, p0

    invoke-super/range {p0 .. p1}, Lyd/a;->g(Lce/b;)Lee/c;

    move-result-object v2

    const/4 v3, 0x0

    if-nez v2, :cond_a

    return-object v3

    :cond_a
    iget-object v4, v2, Lee/c;->a:Lce/a;

    invoke-virtual {v4}, Lce/a;->a()Lce/a$a;

    move-result-object v5

    iget-object v6, v4, Lce/a;->m:Ljava/util/List;

    iget-object v7, v4, Lce/a;->l:Ljava/util/List;

    iget-object v0, v4, Lce/a;->k:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->isEmpty()Z

    move-result v8

    const/4 v9, 0x0

    if-nez v8, :cond_279

    invoke-interface {v0, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Lce/b;

    new-instance v11, Ljava/util/ArrayList;

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v0

    invoke-direct {v11, v0}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v11, v7}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    invoke-virtual {v1, v8, v7, v11}, Lfe/b;->k(Lce/b;Ljava/util/Collection;Ljava/util/ArrayList;)Lfe/b$a;

    move-result-object v12

    iget-object v13, v12, Lfe/b$a;->c:Ljava/util/HashSet;

    invoke-virtual {v13}, Ljava/util/HashSet;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_48

    move-object/from16 v20, v2

    move-object/from16 v22, v4

    move-object/from16 v24, v5

    move-object/from16 v25, v6

    move-object/from16 v23, v7

    goto/16 :goto_273

    :cond_48
    new-instance v14, Ljava/util/HashSet;

    invoke-direct {v14}, Ljava/util/HashSet;-><init>()V

    invoke-virtual {v11}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v15

    const/16 v16, 0x0

    :goto_53
    invoke-interface {v15}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_22b

    invoke-interface {v15}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lle/u;

    const-class v3, Lle/f;

    invoke-virtual {v0, v3}, Lle/u;->c(Ljava/lang/Class;)Lle/u;

    move-result-object v3

    if-nez v3, :cond_69

    const/4 v3, 0x0

    goto :goto_53

    :cond_69
    iget-object v0, v3, Lle/u;->f:Lle/h;

    check-cast v0, Lle/f;

    new-instance v10, Ljava/util/HashSet;

    invoke-direct {v10}, Ljava/util/HashSet;-><init>()V

    new-instance v17, Ljava/util/HashSet;

    invoke-direct/range {v17 .. v17}, Ljava/util/HashSet;-><init>()V

    iget-object v9, v3, Lle/u;->a:Lde/a;

    move-object/from16 v19, v11

    iget-object v11, v1, Lfe/b;->m:Lj$/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v11, v9}, Lj$/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v20

    move-object/from16 v21, v15

    sget-object v15, Lyd/a;->h:Ljava/util/logging/Logger;

    if-eqz v20, :cond_aa

    invoke-virtual {v11, v9}, Lj$/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, [B

    iget-object v0, v0, Lle/f;->g:[B

    invoke-static {v0, v9}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-eqz v0, :cond_96

    goto :goto_9e

    :cond_96
    new-instance v0, Lfe/d$c;

    invoke-direct {v0, v3}, Lfe/d$c;-><init>(Lle/u;)V

    invoke-virtual {v10, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    :goto_9e
    move-object/from16 v20, v2

    move-object/from16 v22, v4

    move-object/from16 v24, v5

    move-object/from16 v25, v6

    move-object/from16 v23, v7

    goto/16 :goto_1ff

    :cond_aa
    invoke-virtual {v9}, Lde/a;->p()Z

    move-result v11

    if-eqz v11, :cond_b9

    new-instance v0, Lfe/d$f;

    invoke-direct {v0}, Lfe/d;-><init>()V

    invoke-virtual {v10, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_9e

    :cond_b9
    sget-object v11, Lle/u$b;->j:Lle/u$b;

    move-object/from16 v20, v2

    new-instance v2, Lce/b;

    sget-object v22, Lle/u$a;->b:Lle/u$a;

    sget-object v22, Lde/a;->j:Lde/a;

    invoke-virtual {v9}, Lde/a;->toString()Ljava/lang/String;

    move-result-object v22

    move-object/from16 v23, v7

    invoke-static/range {v22 .. v22}, Lde/a;->b(Ljava/lang/String;)Lde/a;

    move-result-object v7

    move-object/from16 v22, v4

    const/4 v4, 0x0

    invoke-direct {v2, v7, v11, v4}, Lce/b;-><init>(Lde/a;Lle/u$b;I)V

    invoke-virtual {v1, v2}, Lfe/b;->i(Lce/b;)Lfe/c;

    move-result-object v2

    iget-object v4, v2, Lfe/c;->b:Ljava/util/Set;

    invoke-interface {v10, v4}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    iget-object v4, v2, Lfe/c;->a:Lee/c;

    iget-object v4, v4, Lee/c;->a:Lce/a;

    const-class v7, Lle/g;

    invoke-virtual {v4, v7}, Lce/a;->b(Ljava/lang/Class;)Ljava/util/ArrayList;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v7

    const/4 v11, 0x0

    :goto_eb
    if-ge v11, v7, :cond_115

    invoke-virtual {v4, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v24

    add-int/lit8 v11, v11, 0x1

    move-object/from16 v25, v4

    move-object/from16 v4, v24

    check-cast v4, Lle/u;

    iget-object v4, v4, Lle/u;->f:Lle/h;

    check-cast v4, Lle/g;

    move/from16 v24, v7

    invoke-virtual {v0}, Lle/f;->d()I

    move-result v7

    move/from16 v26, v11

    iget v11, v4, Lle/i;->c:I

    if-ne v7, v11, :cond_10e

    iget-object v2, v2, Lfe/c;->b:Ljava/util/Set;

    move-object/from16 v17, v2

    goto :goto_116

    :cond_10e
    move/from16 v7, v24

    move-object/from16 v4, v25

    move/from16 v11, v26

    goto :goto_eb

    :cond_115
    const/4 v4, 0x0

    :goto_116
    if-nez v4, :cond_132

    invoke-static {v9}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v11, "There is no DS record for \'"

    invoke-direct {v7, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\', server gives empty result"

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v15, v2}, Ljava/util/logging/Logger;->fine(Ljava/lang/String;)V

    :cond_132
    if-eqz v4, :cond_1ed

    iget-object v2, v4, Lle/i;->f:Lae/b$a;

    sget-object v7, Lfe/i;->a:Lge/a;

    iget-object v11, v4, Lle/i;->h:[B

    iget-object v7, v7, Lge/a;->b:Ljava/util/HashMap;

    invoke-virtual {v7, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lfe/a;

    if-nez v7, :cond_153

    new-instance v0, Lfe/d$b;

    iget-byte v2, v4, Lle/i;->g:B

    sget-object v4, Lle/u$b;->j:Lle/u$b;

    invoke-direct {v0, v2, v4, v3}, Lfe/d$b;-><init>(BLle/u$b;Lle/u;)V

    move-object/from16 v24, v5

    move-object/from16 v25, v6

    goto/16 :goto_1e4

    :cond_153
    invoke-virtual {v0}, Lle/h;->b()V

    iget-object v0, v0, Lle/h;->a:[B

    invoke-virtual {v0}, [B->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    invoke-virtual {v9}, Lde/a;->u()V

    iget-object v9, v9, Lde/a;->c:[B

    invoke-virtual {v9}, [B->clone()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, [B

    move-object/from16 v24, v5

    array-length v5, v9

    move/from16 v25, v5

    array-length v5, v0

    add-int v5, v25, v5

    new-array v5, v5, [B

    array-length v1, v9

    move-object/from16 v25, v6

    const/4 v6, 0x0

    invoke-static {v9, v6, v5, v6, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    array-length v1, v9

    array-length v9, v0

    invoke-static {v0, v6, v5, v1, v9}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :try_start_17f
    invoke-interface {v7, v5}, Lfe/a;->a([B)[B

    move-result-object v0
    :try_end_183
    .catch Ljava/lang/Exception; {:try_start_17f .. :try_end_183} :catch_1dd

    invoke-static {v11, v0}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1

    if-nez v1, :cond_1db

    sget v1, Lfe/e$c;->a:I

    new-instance v1, Ljava/math/BigInteger;

    const/4 v2, 0x1

    invoke-direct {v1, v2, v0}, Ljava/math/BigInteger;-><init>(I[B)V

    const/16 v0, 0x10

    invoke-virtual {v1, v0}, Ljava/math/BigInteger;->toString(I)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    iget-object v6, v4, Lle/i;->j:Ljava/lang/String;

    if-nez v6, :cond_1c1

    iget-object v6, v4, Lle/i;->i:Ljava/math/BigInteger;

    if-nez v6, :cond_1b5

    new-instance v6, Ljava/math/BigInteger;

    const/4 v7, 0x1

    invoke-direct {v6, v7, v11}, Ljava/math/BigInteger;-><init>(I[B)V

    iput-object v6, v4, Lle/i;->i:Ljava/math/BigInteger;

    :cond_1b5
    iget-object v6, v4, Lle/i;->i:Ljava/math/BigInteger;

    invoke-virtual {v6, v0}, Ljava/math/BigInteger;->toString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v4, Lle/i;->j:Ljava/lang/String;

    :cond_1c1
    iget-object v0, v4, Lle/i;->j:Ljava/lang/String;

    const-string v2, " does not match. Digest of delegating DNSSEC RR "

    const-string v4, " is \'"

    const-string v6, "Digest for "

    invoke-static {v6, v3, v2, v5, v4}, La0/g;->f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\' while we calculated \'"

    const-string v4, "\'"

    invoke-static {v2, v0, v3, v1, v4}, Landroidx/transition/j;->g(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lfe/e$c;

    invoke-direct {v1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_1db
    const/4 v0, 0x0

    goto :goto_1e4

    :catch_1dd
    move-exception v0

    new-instance v1, Lfe/d$a;

    invoke-direct {v1, v2, v3, v0}, Lfe/d$a;-><init>(Lae/b$a;Lle/u;Ljava/lang/Exception;)V

    move-object v0, v1

    :goto_1e4
    if-eqz v0, :cond_1ea

    invoke-virtual {v10, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_1ff

    :cond_1ea
    move-object/from16 v10, v17

    goto :goto_1ff

    :cond_1ed
    move-object/from16 v24, v5

    move-object/from16 v25, v6

    invoke-virtual {v10}, Ljava/util/HashSet;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1ff

    new-instance v0, Lfe/d$i;

    invoke-direct {v0, v9}, Lfe/d$i;-><init>(Lde/a;)V

    invoke-virtual {v10, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    :cond_1ff
    :goto_1ff
    invoke-interface {v10}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_208

    const/16 v16, 0x1

    goto :goto_20b

    :cond_208
    invoke-interface {v14, v10}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    :goto_20b
    iget-boolean v0, v12, Lfe/b$a;->b:Z

    if-nez v0, :cond_214

    const-string v0, "SEP key is not self-signed."

    invoke-virtual {v15, v0}, Ljava/util/logging/Logger;->finer(Ljava/lang/String;)V

    :cond_214
    invoke-interface/range {v21 .. v21}, Ljava/util/Iterator;->remove()V

    move-object/from16 v1, p0

    move-object/from16 v11, v19

    move-object/from16 v2, v20

    move-object/from16 v15, v21

    move-object/from16 v4, v22

    move-object/from16 v7, v23

    move-object/from16 v5, v24

    move-object/from16 v6, v25

    const/4 v3, 0x0

    const/4 v9, 0x0

    goto/16 :goto_53

    :cond_22b
    move-object/from16 v20, v2

    move-object/from16 v22, v4

    move-object/from16 v24, v5

    move-object/from16 v25, v6

    move-object/from16 v23, v7

    move-object/from16 v19, v11

    iget-boolean v0, v12, Lfe/b$a;->b:Z

    if-eqz v0, :cond_240

    if-nez v16, :cond_240

    invoke-interface {v13, v14}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    :cond_240
    iget-boolean v0, v12, Lfe/b$a;->a:Z

    if-eqz v0, :cond_252

    iget-boolean v0, v12, Lfe/b$a;->b:Z

    if-nez v0, :cond_252

    new-instance v0, Lfe/d$g;

    iget-object v1, v8, Lce/b;->a:Lde/a;

    invoke-direct {v0, v1}, Lfe/d$g;-><init>(Lde/a;)V

    invoke-virtual {v13, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    :cond_252
    invoke-virtual/range {v19 .. v19}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_273

    invoke-virtual/range {v19 .. v19}, Ljava/util/ArrayList;->size()I

    move-result v0

    invoke-interface/range {v23 .. v23}, Ljava/util/List;->size()I

    move-result v1

    if-ne v0, v1, :cond_26b

    new-instance v0, Lfe/d$h;

    invoke-direct {v0, v8}, Lfe/d$h;-><init>(Lce/b;)V

    invoke-virtual {v13, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_273

    :cond_26b
    new-instance v0, Lfe/e;

    const-string v1, "Only some records are signed!"

    invoke-direct {v0, v8, v1}, Lfe/e;-><init>(Lce/b;Ljava/lang/String;)V

    throw v0

    :cond_273
    :goto_273
    move-object/from16 v4, p0

    move-object/from16 v2, v25

    goto/16 :goto_42d

    :cond_279
    move-object/from16 v20, v2

    move-object/from16 v22, v4

    move-object/from16 v24, v5

    move-object/from16 v25, v6

    move-object/from16 v23, v7

    new-instance v13, Ljava/util/HashSet;

    invoke-direct {v13}, Ljava/util/HashSet;-><init>()V

    const/4 v4, 0x0

    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lce/b;

    invoke-interface/range {v25 .. v25}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_293
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2a8

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lle/u;

    iget-object v3, v2, Lle/u;->b:Lle/u$b;

    sget-object v4, Lle/u$b;->g:Lle/u$b;

    if-ne v3, v4, :cond_293

    iget-object v1, v2, Lle/u;->a:Lde/a;

    goto :goto_2a9

    :cond_2a8
    const/4 v1, 0x0

    :goto_2a9
    if-eqz v1, :cond_492

    invoke-interface/range {v25 .. v25}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_2b1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3e2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lle/u;

    iget-object v6, v5, Lle/u;->b:Lle/u$b;

    invoke-virtual {v6}, Ljava/lang/Enum;->ordinal()I

    move-result v6

    const/16 v7, 0x2f

    if-eq v6, v7, :cond_3a3

    const/16 v7, 0x32

    if-eq v6, v7, :cond_2cc

    goto :goto_2b1

    :cond_2cc
    const-class v4, Lle/m;

    invoke-virtual {v5, v4}, Lle/u;->a(Ljava/lang/Class;)Lle/u;

    move-result-object v4

    sget-object v5, Lfe/i;->a:Lge/a;

    iget-object v5, v4, Lle/u;->f:Lle/h;

    iget-object v6, v4, Lle/u;->a:Lde/a;

    check-cast v5, Lle/m;

    sget-object v7, Lfe/i;->a:Lge/a;

    iget-object v8, v5, Lle/m;->c:Lle/m$a;

    iget-object v7, v7, Lge/a;->d:Ljava/util/HashMap;

    invoke-virtual {v7, v8}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lfe/a;

    if-nez v7, :cond_2f6

    new-instance v6, Lfe/d$b;

    iget-byte v5, v5, Lle/m;->d:B

    sget-object v7, Lle/u$b;->m:Lle/u$b;

    invoke-direct {v6, v5, v7, v4}, Lfe/d$b;-><init>(BLle/u$b;Lle/u;)V

    :goto_2f1
    const/4 v10, 0x1

    const/16 v18, 0x0

    goto/16 :goto_3d8

    :cond_2f6
    iget-object v8, v0, Lce/b;->a:Lde/a;

    iget v9, v5, Lle/m;->f:I

    iget-object v10, v5, Lle/m;->g:[B

    invoke-virtual {v10}, [B->clone()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, [B

    invoke-virtual {v8}, Lde/a;->u()V

    iget-object v8, v8, Lde/a;->c:[B

    invoke-virtual {v8}, [B->clone()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [B

    :goto_30d
    add-int/lit8 v11, v9, -0x1

    if-ltz v9, :cond_326

    array-length v9, v8

    array-length v12, v10

    add-int/2addr v9, v12

    new-array v9, v9, [B

    array-length v12, v8

    const/4 v14, 0x0

    invoke-static {v8, v14, v9, v14, v12}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    array-length v8, v8

    array-length v12, v10

    invoke-static {v10, v14, v9, v8, v12}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    invoke-interface {v7, v9}, Lfe/a;->a([B)[B

    move-result-object v8

    move v9, v11

    goto :goto_30d

    :cond_326
    invoke-static {v8}, Lne/a;->a([B)Ljava/lang/String;

    move-result-object v7

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, "."

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lde/a;->b(Ljava/lang/String;)Lde/a;

    move-result-object v8

    invoke-virtual {v6, v8}, Lde/a;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_35e

    iget-object v5, v5, Lle/m;->j:Ljava/util/ArrayList;

    iget-object v6, v0, Lce/b;->b:Lle/u$b;

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_35c

    new-instance v6, Lfe/d$d;

    invoke-direct {v6, v0, v4}, Lfe/d$d;-><init>(Lce/b;Lle/u;)V

    goto :goto_2f1

    :cond_35c
    const/4 v6, 0x0

    goto :goto_2f1

    :cond_35e
    iget-object v8, v6, Lde/a;->d:Ljava/lang/String;

    if-eqz v8, :cond_366

    const/4 v10, 0x1

    const/16 v18, 0x0

    goto :goto_37b

    :cond_366
    iget-object v8, v6, Lde/a;->a:Ljava/lang/String;

    const-string v9, "[.\u3002\uff0e\uff61]"

    const/4 v10, 0x2

    invoke-virtual {v8, v9, v10}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v8

    const/16 v18, 0x0

    aget-object v9, v8, v18

    iput-object v9, v6, Lde/a;->d:Ljava/lang/String;

    array-length v9, v8

    const/4 v10, 0x1

    if-le v9, v10, :cond_37b

    aget-object v8, v8, v10

    :cond_37b
    :goto_37b
    iget-object v6, v6, Lde/a;->d:Ljava/lang/String;

    iget-object v5, v5, Lle/m;->h:[B

    invoke-virtual {v5}, [B->clone()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [B

    invoke-static {v5}, Lne/a;->a([B)Ljava/lang/String;

    move-result-object v5

    invoke-static {v7}, Lde/a;->b(Ljava/lang/String;)Lde/a;

    move-result-object v7

    invoke-static {v6}, Lde/a;->b(Ljava/lang/String;)Lde/a;

    move-result-object v6

    invoke-static {v5}, Lde/a;->b(Ljava/lang/String;)Lde/a;

    move-result-object v5

    invoke-static {v7, v6, v5}, Lfe/i;->a(Lde/a;Lde/a;Lde/a;)Z

    move-result v5

    if-eqz v5, :cond_39d

    :goto_39b
    const/4 v6, 0x0

    goto :goto_3d8

    :cond_39d
    new-instance v6, Lfe/d$d;

    invoke-direct {v6, v0, v4}, Lfe/d$d;-><init>(Lce/b;Lle/u;)V

    goto :goto_3d8

    :cond_3a3
    const/4 v10, 0x1

    const/16 v18, 0x0

    const-class v4, Lle/o;

    invoke-virtual {v5, v4}, Lle/u;->a(Ljava/lang/Class;)Lle/u;

    move-result-object v4

    sget-object v5, Lfe/i;->a:Lge/a;

    iget-object v5, v4, Lle/u;->f:Lle/h;

    check-cast v5, Lle/o;

    iget-object v6, v4, Lle/u;->a:Lde/a;

    iget-object v7, v0, Lce/b;->a:Lde/a;

    invoke-virtual {v6, v7}, Lde/a;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_3c7

    iget-object v7, v5, Lle/o;->e:Ljava/util/List;

    iget-object v8, v0, Lce/b;->b:Lle/u$b;

    invoke-interface {v7, v8}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_3c7

    goto :goto_39b

    :cond_3c7
    iget-object v7, v0, Lce/b;->a:Lde/a;

    iget-object v5, v5, Lle/o;->c:Lde/a;

    invoke-static {v7, v6, v5}, Lfe/i;->a(Lde/a;Lde/a;Lde/a;)Z

    move-result v5

    if-eqz v5, :cond_3d2

    goto :goto_39b

    :cond_3d2
    new-instance v5, Lfe/d$d;

    invoke-direct {v5, v0, v4}, Lfe/d$d;-><init>(Lce/b;Lle/u;)V

    move-object v6, v5

    :goto_3d8
    if-eqz v6, :cond_3de

    invoke-virtual {v13, v6}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_3df

    :cond_3de
    const/4 v3, 0x1

    :goto_3df
    const/4 v4, 0x1

    goto/16 :goto_2b1

    :cond_3e2
    if-eqz v4, :cond_3ef

    if-eqz v3, :cond_3e7

    goto :goto_3ef

    :cond_3e7
    new-instance v1, Lfe/e;

    const-string v2, "Invalid NSEC!"

    invoke-direct {v1, v0, v2}, Lfe/e;-><init>(Lce/b;Ljava/lang/String;)V

    throw v1

    :cond_3ef
    :goto_3ef
    new-instance v1, Ljava/util/ArrayList;

    invoke-interface/range {v25 .. v25}, Ljava/util/List;->size()I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    move-object/from16 v2, v25

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    move-object/from16 v4, p0

    invoke-virtual {v4, v0, v2, v1}, Lfe/b;->k(Lce/b;Ljava/util/Collection;Ljava/util/ArrayList;)Lfe/b$a;

    move-result-object v5

    iget-object v5, v5, Lfe/b$a;->c:Ljava/util/HashSet;

    if-eqz v3, :cond_411

    invoke-virtual {v5}, Ljava/util/HashSet;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_411

    invoke-virtual {v13}, Ljava/util/HashSet;->clear()V

    goto :goto_414

    :cond_411
    invoke-interface {v13, v5}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    :goto_414
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_42d

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    if-ne v1, v3, :cond_425

    goto :goto_42d

    :cond_425
    new-instance v1, Lfe/e;

    const-string v2, "Only some resource records from the authority section are signed!"

    invoke-direct {v1, v0, v2}, Lfe/e;-><init>(Lce/b;Ljava/lang/String;)V

    throw v1

    :cond_42d
    :goto_42d
    invoke-interface {v13}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    move-object/from16 v1, v24

    iput-boolean v0, v1, Lce/a$a;->i:Z

    move-object/from16 v3, v22

    iget-object v0, v3, Lce/a;->n:Ljava/util/List;

    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    const-class v5, Lle/s;

    move-object/from16 v6, v23

    invoke-static {v3, v5, v6}, Lle/u;->b(Ljava/util/AbstractCollection;Ljava/lang/Class;Ljava/util/Collection;)V

    invoke-static {v3, v5, v2}, Lle/u;->b(Ljava/util/AbstractCollection;Ljava/lang/Class;Ljava/util/Collection;)V

    invoke-static {v3, v5, v0}, Lle/u;->b(Ljava/util/AbstractCollection;Ljava/lang/Class;Ljava/util/Collection;)V

    iget-boolean v5, v4, Lfe/b;->n:Z

    if-eqz v5, :cond_485

    invoke-static {v6}, Lfe/b;->j(Ljava/util/List;)Ljava/util/List;

    move-result-object v5

    new-instance v6, Ljava/util/ArrayList;

    invoke-interface {v5}, Ljava/util/Collection;->size()I

    move-result v7

    invoke-direct {v6, v7}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v6, v1, Lce/a$a;->m:Ljava/util/ArrayList;

    invoke-virtual {v6, v5}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    invoke-static {v2}, Lfe/b;->j(Ljava/util/List;)Ljava/util/List;

    move-result-object v2

    new-instance v5, Ljava/util/ArrayList;

    invoke-interface {v2}, Ljava/util/Collection;->size()I

    move-result v6

    invoke-direct {v5, v6}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v5, v1, Lce/a$a;->n:Ljava/util/ArrayList;

    invoke-virtual {v5, v2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    invoke-static {v0}, Lfe/b;->j(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    new-instance v2, Ljava/util/ArrayList;

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v5

    invoke-direct {v2, v5}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v2, v1, Lce/a$a;->o:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    :cond_485
    new-instance v0, Lfe/c;

    new-instance v2, Lce/a;

    invoke-direct {v2, v1}, Lce/a;-><init>(Lce/a$a;)V

    move-object/from16 v1, v20

    invoke-direct {v0, v1, v3, v13}, Lfe/c;-><init>(Lee/c;Ljava/util/HashSet;Ljava/util/HashSet;)V

    return-object v0

    :cond_492
    move-object/from16 v4, p0

    new-instance v0, Lfe/e$a;

    const-string v1, "Autority does not contain SOA"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final k(Lce/b;Ljava/util/Collection;Ljava/util/ArrayList;)Lfe/b$a;
    .registers 40
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p1

    move-object/from16 v1, p3

    new-instance v2, Ljava/util/Date;

    invoke-direct {v2}, Ljava/util/Date;-><init>()V

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    new-instance v4, Lfe/b$a;

    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    const/4 v5, 0x0

    iput-boolean v5, v4, Lfe/b$a;->a:Z

    iput-boolean v5, v4, Lfe/b$a;->b:Z

    new-instance v6, Ljava/util/HashSet;

    invoke-direct {v6}, Ljava/util/HashSet;-><init>()V

    iput-object v6, v4, Lfe/b$a;->c:Ljava/util/HashSet;

    new-instance v6, Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v7

    invoke-direct {v6, v7}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v7

    const/4 v8, 0x0

    :goto_2d
    if-ge v8, v7, :cond_5d

    invoke-virtual {v1, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    add-int/lit8 v8, v8, 0x1

    check-cast v9, Lle/u;

    const-class v10, Lle/s;

    invoke-virtual {v9, v10}, Lle/u;->c(Ljava/lang/Class;)Lle/u;

    move-result-object v9

    if-nez v9, :cond_40

    goto :goto_2d

    :cond_40
    iget-object v10, v9, Lle/u;->f:Lle/h;

    check-cast v10, Lle/s;

    iget-object v11, v10, Lle/s;->h:Ljava/util/Date;

    invoke-virtual {v11, v2}, Ljava/util/Date;->compareTo(Ljava/util/Date;)I

    move-result v11

    if-ltz v11, :cond_59

    iget-object v11, v10, Lle/s;->i:Ljava/util/Date;

    invoke-virtual {v11, v2}, Ljava/util/Date;->compareTo(Ljava/util/Date;)I

    move-result v11

    if-lez v11, :cond_55

    goto :goto_59

    :cond_55
    invoke-virtual {v6, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2d

    :cond_59
    :goto_59
    invoke-virtual {v3, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2d

    :cond_5d
    invoke-virtual {v6}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_7f

    invoke-virtual {v3}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_74

    iget-object v1, v4, Lfe/b$a;->c:Ljava/util/HashSet;

    new-instance v2, Lfe/d$e;

    invoke-direct {v2, v0, v3}, Lfe/d$e;-><init>(Lce/b;Ljava/util/ArrayList;)V

    invoke-virtual {v1, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    return-object v4

    :cond_74
    iget-object v1, v4, Lfe/b$a;->c:Ljava/util/HashSet;

    new-instance v2, Lfe/d$h;

    invoke-direct {v2, v0}, Lfe/d$h;-><init>(Lce/b;)V

    invoke-virtual {v1, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    return-object v4

    :cond_7f
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    :goto_84
    if-ge v3, v2, :cond_3b6

    invoke-virtual {v6, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    add-int/lit8 v3, v3, 0x1

    check-cast v7, Lle/u;

    iget-object v8, v7, Lle/u;->f:Lle/h;

    iget-object v9, v7, Lle/u;->a:Lde/a;

    check-cast v8, Lle/s;

    new-instance v10, Ljava/util/ArrayList;

    invoke-interface/range {p2 .. p2}, Ljava/util/Collection;->size()I

    move-result v11

    invoke-direct {v10, v11}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface/range {p2 .. p2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :cond_a1
    :goto_a1
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_bf

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lle/u;

    iget-object v13, v12, Lle/u;->b:Lle/u$b;

    iget-object v14, v8, Lle/s;->c:Lle/u$b;

    if-ne v13, v14, :cond_a1

    iget-object v13, v12, Lle/u;->a:Lde/a;

    invoke-virtual {v13, v9}, Lde/a;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_a1

    invoke-virtual {v10, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_a1

    :cond_bf
    new-instance v11, Ljava/util/HashSet;

    invoke-direct {v11}, Ljava/util/HashSet;-><init>()V

    iget-object v12, v8, Lle/s;->c:Lle/u$b;

    iget v13, v8, Lle/s;->j:I

    iget-object v14, v8, Lle/s;->k:Lde/a;

    sget-object v15, Lle/u$b;->l:Lle/u$b;

    const-class v5, Lle/f;

    move/from16 v16, v2

    const/16 v17, 0x0

    if-ne v12, v15, :cond_113

    new-instance v15, Ljava/util/ArrayList;

    const/16 v18, 0x1

    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-direct {v15, v2}, Ljava/util/ArrayList;-><init>(I)V

    invoke-static {v15, v5, v10}, Lle/u;->b(Ljava/util/AbstractCollection;Ljava/lang/Class;Ljava/util/Collection;)V

    invoke-virtual {v15}, Ljava/util/ArrayList;->size()I

    move-result v2

    move/from16 v19, v3

    const/4 v3, 0x0

    :goto_e9
    if-ge v3, v2, :cond_10d

    invoke-virtual {v15, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v20

    add-int/lit8 v3, v3, 0x1

    move/from16 v21, v2

    move-object/from16 v2, v20

    check-cast v2, Lle/u;

    move/from16 v20, v3

    iget-object v3, v2, Lle/u;->f:Lle/h;

    check-cast v3, Lle/f;

    invoke-virtual {v3}, Lle/f;->d()I

    move-result v3

    if-ne v3, v13, :cond_108

    iget-object v2, v2, Lle/u;->f:Lle/h;

    check-cast v2, Lle/f;

    goto :goto_10f

    :cond_108
    move/from16 v3, v20

    move/from16 v2, v21

    goto :goto_e9

    :cond_10d
    move-object/from16 v2, v17

    :goto_10f
    move-object/from16 v20, v6

    goto/16 :goto_187

    :cond_113
    move/from16 v19, v3

    const/16 v18, 0x1

    iget-object v2, v0, Lce/b;->b:Lle/u$b;

    iget-object v3, v0, Lce/b;->a:Lde/a;

    move-object/from16 v20, v6

    sget-object v6, Lle/u$b;->j:Lle/u$b;

    if-ne v2, v6, :cond_139

    invoke-virtual {v14, v3}, Lde/a;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_139

    new-instance v2, Lfe/d$i;

    invoke-direct {v2, v3}, Lfe/d$i;-><init>(Lde/a;)V

    invoke-virtual {v11, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-object/from16 v23, v7

    move-object/from16 v25, v9

    move-object/from16 v34, v10

    move/from16 v26, v13

    goto/16 :goto_296

    :cond_139
    new-instance v2, Lce/b;

    sget-object v3, Lle/u$a;->b:Lle/u$a;

    sget-object v3, Lde/a;->j:Lde/a;

    invoke-virtual {v14}, Lde/a;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lde/a;->b(Ljava/lang/String;)Lde/a;

    move-result-object v3

    const/4 v6, 0x0

    invoke-direct {v2, v3, v15, v6}, Lce/b;-><init>(Lde/a;Lle/u$b;I)V

    move-object/from16 v3, p0

    invoke-virtual {v3, v2}, Lfe/b;->i(Lce/b;)Lfe/c;

    move-result-object v2

    iget-object v6, v2, Lfe/c;->b:Ljava/util/Set;

    invoke-interface {v11, v6}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    iget-object v2, v2, Lfe/c;->a:Lee/c;

    iget-object v2, v2, Lee/c;->a:Lce/a;

    invoke-virtual {v2, v5}, Lce/a;->b(Ljava/lang/Class;)Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v6

    const/4 v15, 0x0

    :goto_163
    if-ge v15, v6, :cond_185

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v21

    add-int/lit8 v15, v15, 0x1

    move-object/from16 v22, v2

    move-object/from16 v2, v21

    check-cast v2, Lle/u;

    iget-object v3, v2, Lle/u;->f:Lle/h;

    check-cast v3, Lle/f;

    invoke-virtual {v3}, Lle/f;->d()I

    move-result v3

    if-ne v3, v13, :cond_180

    iget-object v2, v2, Lle/u;->f:Lle/h;

    check-cast v2, Lle/f;

    goto :goto_187

    :cond_180
    move-object/from16 v3, p0

    move-object/from16 v2, v22

    goto :goto_163

    :cond_185
    move-object/from16 v2, v17

    :goto_187
    const-string v3, " "

    if-eqz v2, :cond_38f

    sget-object v6, Lfe/i;->a:Lge/a;

    iget-object v15, v8, Lle/s;->d:Lae/b$b;

    iget-object v6, v6, Lge/a;->c:Ljava/util/HashMap;

    invoke-virtual {v6, v15}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lfe/g;

    if-nez v6, :cond_1b3

    new-instance v2, Lfe/d$b;

    iget-byte v3, v8, Lle/s;->e:B

    sget-object v6, Lle/u$b;->k:Lle/u$b;

    const/4 v8, 0x0

    invoke-virtual {v10, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lle/u;

    invoke-direct {v2, v3, v6, v15}, Lfe/d$b;-><init>(BLle/u$b;Lle/u;)V

    move-object/from16 v23, v7

    move-object/from16 v25, v9

    move-object/from16 v34, v10

    move/from16 v26, v13

    goto/16 :goto_291

    :cond_1b3
    new-instance v15, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v15}, Ljava/io/ByteArrayOutputStream;-><init>()V

    move-object/from16 v21, v3

    new-instance v3, Ljava/io/DataOutputStream;

    invoke-direct {v3, v15}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    :try_start_1bf
    invoke-virtual {v8, v3}, Lle/s;->c(Ljava/io/DataOutputStream;)V

    move-object/from16 v22, v15

    iget-byte v15, v8, Lle/s;->f:B

    move-object/from16 v23, v7

    const/4 v7, 0x0

    invoke-virtual {v10, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v24

    move-object/from16 v7, v24

    check-cast v7, Lle/u;

    iget-object v7, v7, Lle/u;->a:Lde/a;

    invoke-virtual {v7}, Lde/a;->p()Z

    move-result v24

    if-nez v24, :cond_211

    invoke-virtual {v7}, Lde/a;->k()I

    move-result v1

    if-lt v1, v15, :cond_216

    invoke-virtual {v7}, Lde/a;->k()I

    move-result v1

    if-le v1, v15, :cond_211

    sget-object v1, Lbe/b;->e:Lbe/b;

    invoke-virtual {v7, v15}, Lde/a;->y(I)Lde/a;

    move-result-object v7

    invoke-virtual {v7}, Lde/a;->v()V

    iget-object v15, v7, Lde/a;->f:[Lbe/b;

    move-object/from16 v24, v1

    array-length v1, v15

    add-int/lit8 v1, v1, 0x1

    new-array v1, v1, [Lbe/b;

    move-object/from16 v25, v9

    array-length v9, v15

    move/from16 v26, v13

    const/4 v13, 0x0

    invoke-static {v15, v13, v1, v13, v9}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v7, v7, Lde/a;->f:[Lbe/b;

    array-length v7, v7

    aput-object v24, v1, v7

    new-instance v7, Lde/a;

    const/4 v9, 0x1

    invoke-direct {v7, v1, v9}, Lde/a;-><init>([Lbe/b;Z)V

    :goto_20b
    move-object/from16 v28, v7

    goto :goto_21e

    :catch_20e
    move-exception v0

    goto/16 :goto_389

    :cond_211
    move-object/from16 v25, v9

    move/from16 v26, v13

    goto :goto_20b

    :cond_216
    new-instance v0, Lfe/e;

    const-string v1, "Invalid RRsig record"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :goto_21e
    new-instance v1, Ljava/util/ArrayList;

    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    move-result v7

    invoke-direct {v1, v7}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    move-result v7

    const/4 v9, 0x0

    :goto_22c
    if-ge v9, v7, :cond_25f

    invoke-virtual {v10, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v13

    add-int/lit8 v9, v9, 0x1

    check-cast v13, Lle/u;

    new-instance v27, Lle/u;

    iget-object v15, v13, Lle/u;->b:Lle/u$b;

    move/from16 v24, v7

    iget v7, v13, Lle/u;->d:I

    move/from16 v35, v9

    move-object/from16 v34, v10

    iget-wide v9, v8, Lle/s;->g:J

    iget-object v13, v13, Lle/u;->f:Lle/h;

    move/from16 v30, v7

    move-wide/from16 v31, v9

    move-object/from16 v33, v13

    move-object/from16 v29, v15

    invoke-direct/range {v27 .. v33}, Lle/u;-><init>(Lde/a;Lle/u$b;IJLle/h;)V

    invoke-virtual/range {v27 .. v27}, Lle/u;->f()[B

    move-result-object v7

    invoke-virtual {v1, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move/from16 v7, v24

    move-object/from16 v10, v34

    move/from16 v9, v35

    goto :goto_22c

    :cond_25f
    move-object/from16 v34, v10

    invoke-virtual/range {v28 .. v28}, Lde/a;->x()I

    move-result v7

    add-int/lit8 v7, v7, 0xa

    new-instance v9, Lfe/h;

    invoke-direct {v9, v7}, Lfe/h;-><init>(I)V

    invoke-static {v1, v9}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v7

    const/4 v9, 0x0

    :goto_274
    if-ge v9, v7, :cond_282

    invoke-virtual {v1, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    add-int/lit8 v9, v9, 0x1

    check-cast v10, [B

    invoke-virtual {v3, v10}, Ljava/io/OutputStream;->write([B)V

    goto :goto_274

    :cond_282
    invoke-virtual {v3}, Ljava/io/DataOutputStream;->flush()V
    :try_end_285
    .catch Ljava/io/IOException; {:try_start_1bf .. :try_end_285} :catch_20e

    invoke-virtual/range {v22 .. v22}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1

    invoke-interface {v6, v1, v8, v2}, Lfe/g;->a([BLle/s;Lle/f;)Z

    move-result v1

    if-eqz v1, :cond_347

    move-object/from16 v2, v17

    :goto_291
    if-eqz v2, :cond_296

    invoke-virtual {v11, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    :cond_296
    :goto_296
    iget-object v1, v4, Lfe/b$a;->c:Ljava/util/HashSet;

    invoke-interface {v1, v11}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    iget-object v1, v0, Lce/b;->a:Lde/a;

    invoke-virtual {v1, v14}, Lde/a;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2d3

    sget-object v1, Lle/u$b;->l:Lle/u$b;

    if-ne v12, v1, :cond_2d3

    invoke-virtual/range {v34 .. v34}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2ab
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2d0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lle/u;

    invoke-virtual {v2, v5}, Lle/u;->c(Ljava/lang/Class;)Lle/u;

    move-result-object v2

    iget-object v2, v2, Lle/u;->f:Lle/h;

    check-cast v2, Lle/f;

    invoke-interface {v1}, Ljava/util/Iterator;->remove()V

    invoke-virtual {v2}, Lle/f;->d()I

    move-result v2

    move/from16 v3, v26

    const/4 v9, 0x1

    if-ne v2, v3, :cond_2cd

    iput-boolean v9, v4, Lfe/b$a;->b:Z

    :cond_2cd
    move/from16 v26, v3

    goto :goto_2ab

    :cond_2d0
    const/4 v9, 0x1

    iput-boolean v9, v4, Lfe/b$a;->a:Z

    :cond_2d3
    move-object/from16 v1, v25

    iget-object v2, v1, Lde/a;->a:Ljava/lang/String;

    iget-object v3, v14, Lde/a;->a:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2e4

    :cond_2df
    :goto_2df
    move-object/from16 v1, p3

    move-object/from16 v2, v34

    goto :goto_337

    :cond_2e4
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_2eb

    goto :goto_2df

    :cond_2eb
    const-string v5, "\\."

    invoke-virtual {v2, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    array-length v5, v3

    array-length v6, v2

    if-le v5, v6, :cond_2fa

    goto :goto_30c

    :cond_2fa
    const/4 v5, 0x1

    :goto_2fb
    array-length v6, v3

    if-gt v5, v6, :cond_2df

    array-length v6, v3

    sub-int/2addr v6, v5

    aget-object v6, v3, v6

    array-length v7, v2

    sub-int/2addr v7, v5

    aget-object v7, v2, v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_334

    :goto_30c
    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v14}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "Records at "

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " are cross-signed with a key from "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lyd/a;->h:Ljava/util/logging/Logger;

    invoke-virtual {v2, v1}, Ljava/util/logging/Logger;->finer(Ljava/lang/String;)V

    move-object/from16 v1, p3

    :goto_331
    move-object/from16 v7, v23

    goto :goto_33b

    :cond_334
    add-int/lit8 v5, v5, 0x1

    goto :goto_2fb

    :goto_337
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->removeAll(Ljava/util/Collection;)Z

    goto :goto_331

    :goto_33b
    invoke-virtual {v1, v7}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    move/from16 v2, v16

    move/from16 v3, v19

    move-object/from16 v6, v20

    const/4 v5, 0x0

    goto/16 :goto_84

    :cond_347
    move-object/from16 v2, v34

    new-instance v0, Lfe/e;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v13, 0x0

    invoke-virtual {v2, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lle/u;

    iget-object v3, v3, Lle/u;->b:Lle/u$b;

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v9, 0x1

    if-le v2, v9, :cond_366

    const-string v2, "s"

    goto :goto_368

    :cond_366
    const-string v2, ""

    :goto_368
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Validation of "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-object/from16 v1, v21

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " record"

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " failed: Signature is invalid."

    invoke-static {v4, v2, v1}, La0/a;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :goto_389
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    :cond_38f
    move-object v1, v3

    move-object v2, v10

    new-instance v3, Lfe/e;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-static {v12}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " record(s) are signed using an unknown key."

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v3, v0, v1}, Lfe/e;-><init>(Lce/b;Ljava/lang/String;)V

    throw v3

    :cond_3b6
    return-object v4
.end method

###### Class fe.b.a (fe.b$a)
.class public final Lfe/b$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public a:Z

.field public b:Z

.field public c:Ljava/util/HashSet;
