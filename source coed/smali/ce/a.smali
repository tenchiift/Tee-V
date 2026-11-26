###### Class ce.a (ce.a)
.class public final Lce/a;
.super Ljava/lang/Object;


# static fields
.field public static final w:Ljava/util/logging/Logger;


# instance fields
.field public final a:I

.field public final b:Lce/a$b;

.field public final c:Lce/a$c;

.field public final d:Z

.field public final e:Z

.field public final f:Z

.field public final g:Z

.field public final h:Z

.field public final i:Z

.field public final j:Z

.field public final k:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lce/b;",
            ">;"
        }
    .end annotation
.end field

.field public final l:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lle/u<",
            "+",
            "Lle/h;",
            ">;>;"
        }
    .end annotation
.end field

.field public final m:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lle/u<",
            "+",
            "Lle/h;",
            ">;>;"
        }
    .end annotation
.end field

.field public final n:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lle/u<",
            "+",
            "Lle/h;",
            ">;>;"
        }
    .end annotation
.end field

.field public final o:I

.field public p:Lie/a;

.field public final q:J

.field public r:[B

.field public s:Ljava/lang/String;

.field public t:J

.field public u:Lce/a;

.field public transient v:Ljava/lang/Integer;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-class v0, Lce/a;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/logging/Logger;->getLogger(Ljava/lang/String;)Ljava/util/logging/Logger;

    move-result-object v0

    sput-object v0, Lce/a;->w:Ljava/util/logging/Logger;

    return-void
.end method

.method public constructor <init>(Lce/a$a;)V
    .registers 16

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lce/a;->t:J

    iget v0, p1, Lce/a$a;->a:I

    iput v0, p0, Lce/a;->a:I

    iget-object v0, p1, Lce/a$a;->b:Lce/a$b;

    iput-object v0, p0, Lce/a;->b:Lce/a$b;

    iget-object v0, p1, Lce/a$a;->c:Lce/a$c;

    iput-object v0, p0, Lce/a;->c:Lce/a$c;

    iget-wide v0, p1, Lce/a$a;->k:J

    iput-wide v0, p0, Lce/a;->q:J

    iget-boolean v0, p1, Lce/a$a;->d:Z

    iput-boolean v0, p0, Lce/a;->d:Z

    iget-boolean v0, p1, Lce/a$a;->e:Z

    iput-boolean v0, p0, Lce/a;->e:Z

    iget-boolean v0, p1, Lce/a$a;->f:Z

    iput-boolean v0, p0, Lce/a;->f:Z

    iget-boolean v0, p1, Lce/a$a;->g:Z

    iput-boolean v0, p0, Lce/a;->g:Z

    iget-boolean v0, p1, Lce/a$a;->h:Z

    iput-boolean v0, p0, Lce/a;->h:Z

    iget-boolean v0, p1, Lce/a$a;->i:Z

    iput-boolean v0, p0, Lce/a;->i:Z

    iget-boolean v0, p1, Lce/a$a;->j:Z

    iput-boolean v0, p0, Lce/a;->j:Z

    iget-object v0, p1, Lce/a$a;->l:Ljava/util/ArrayList;

    if-nez v0, :cond_3c

    sget-object v0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    iput-object v0, p0, Lce/a;->k:Ljava/util/List;

    goto :goto_52

    :cond_3c
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p1, Lce/a$a;->l:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iget-object v1, p1, Lce/a$a;->l:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    invoke-static {v0}, Lj$/util/DesugarCollections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lce/a;->k:Ljava/util/List;

    :goto_52
    iget-object v0, p1, Lce/a$a;->m:Ljava/util/ArrayList;

    if-nez v0, :cond_5b

    sget-object v0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    iput-object v0, p0, Lce/a;->l:Ljava/util/List;

    goto :goto_71

    :cond_5b
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p1, Lce/a$a;->m:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iget-object v1, p1, Lce/a$a;->m:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    invoke-static {v0}, Lj$/util/DesugarCollections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lce/a;->l:Ljava/util/List;

    :goto_71
    iget-object v0, p1, Lce/a$a;->n:Ljava/util/ArrayList;

    if-nez v0, :cond_7a

    sget-object v0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    iput-object v0, p0, Lce/a;->m:Ljava/util/List;

    goto :goto_90

    :cond_7a
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p1, Lce/a$a;->n:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iget-object v1, p1, Lce/a$a;->n:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    invoke-static {v0}, Lj$/util/DesugarCollections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lce/a;->m:Ljava/util/List;

    :goto_90
    iget-object v0, p1, Lce/a$a;->o:Ljava/util/ArrayList;

    const/4 v1, 0x0

    if-nez v0, :cond_9e

    iget-object v2, p1, Lce/a$a;->p:Lie/a$a;

    if-nez v2, :cond_9e

    sget-object p1, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    iput-object p1, p0, Lce/a;->n:Ljava/util/List;

    goto :goto_ed

    :cond_9e
    if-eqz v0, :cond_a5

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    goto :goto_a6

    :cond_a5
    const/4 v0, 0x0

    :goto_a6
    iget-object v2, p1, Lce/a$a;->p:Lie/a$a;

    if-eqz v2, :cond_ac

    add-int/lit8 v0, v0, 0x1

    :cond_ac
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2, v0}, Ljava/util/ArrayList;-><init>(I)V

    iget-object v0, p1, Lce/a$a;->o:Ljava/util/ArrayList;

    if-eqz v0, :cond_b8

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    :cond_b8
    iget-object p1, p1, Lce/a$a;->p:Lie/a$a;

    if-eqz p1, :cond_e7

    new-instance v0, Lie/a;

    invoke-direct {v0, p1}, Lie/a;-><init>(Lie/a$a;)V

    iput-object v0, p0, Lce/a;->p:Lie/a;

    iget-object p1, v0, Lie/a;->f:Lle/u;

    if-nez p1, :cond_e2

    iget p1, v0, Lie/a;->c:I

    int-to-long v3, p1

    int-to-long v5, v1

    or-long/2addr v3, v5

    or-long v11, v3, v5

    new-instance v7, Lle/u;

    sget-object v8, Lde/a;->j:Lde/a;

    sget-object v9, Lle/u$b;->i:Lle/u$b;

    new-instance v13, Lle/q;

    iget-object p1, v0, Lie/a;->d:Ljava/util/List;

    invoke-direct {v13, p1}, Lle/q;-><init>(Ljava/util/List;)V

    iget v10, v0, Lie/a;->a:I

    invoke-direct/range {v7 .. v13}, Lle/u;-><init>(Lde/a;Lle/u$b;IJLle/h;)V

    iput-object v7, v0, Lie/a;->f:Lle/u;

    :cond_e2
    iget-object p1, v0, Lie/a;->f:Lle/u;

    invoke-virtual {v2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_e7
    invoke-static {v2}, Lj$/util/DesugarCollections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lce/a;->n:Ljava/util/List;

    :goto_ed
    iget-object p1, p0, Lce/a;->n:Ljava/util/List;

    :goto_ef
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    const/4 v2, -0x1

    if-ge v1, v0, :cond_106

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lle/u;

    iget-object v0, v0, Lle/u;->b:Lle/u$b;

    sget-object v3, Lle/u$b;->i:Lle/u$b;

    if-ne v0, v3, :cond_103

    goto :goto_107

    :cond_103
    add-int/lit8 v1, v1, 0x1

    goto :goto_ef

    :cond_106
    const/4 v1, -0x1

    :goto_107
    iput v1, p0, Lce/a;->o:I

    if-eq v1, v2, :cond_12c

    :goto_10b
    add-int/lit8 v1, v1, 0x1

    iget-object p1, p0, Lce/a;->n:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-ge v1, p1, :cond_12c

    iget-object p1, p0, Lce/a;->n:Ljava/util/List;

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lle/u;

    iget-object p1, p1, Lle/u;->b:Lle/u$b;

    sget-object v0, Lle/u$b;->i:Lle/u$b;

    if-eq p1, v0, :cond_124

    goto :goto_10b

    :cond_124
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "There must be only one OPT pseudo RR in the additional section"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_12c
    return-void
.end method

.method public constructor <init>(Lce/a;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lce/a;->t:J

    const/4 v0, 0x0

    iput v0, p0, Lce/a;->a:I

    iget-boolean v0, p1, Lce/a;->d:Z

    iput-boolean v0, p0, Lce/a;->d:Z

    iget-object v0, p1, Lce/a;->b:Lce/a$b;

    iput-object v0, p0, Lce/a;->b:Lce/a$b;

    iget-boolean v0, p1, Lce/a;->e:Z

    iput-boolean v0, p0, Lce/a;->e:Z

    iget-boolean v0, p1, Lce/a;->f:Z

    iput-boolean v0, p0, Lce/a;->f:Z

    iget-boolean v0, p1, Lce/a;->g:Z

    iput-boolean v0, p0, Lce/a;->g:Z

    iget-boolean v0, p1, Lce/a;->h:Z

    iput-boolean v0, p0, Lce/a;->h:Z

    iget-boolean v0, p1, Lce/a;->i:Z

    iput-boolean v0, p0, Lce/a;->i:Z

    iget-boolean v0, p1, Lce/a;->j:Z

    iput-boolean v0, p0, Lce/a;->j:Z

    iget-object v0, p1, Lce/a;->c:Lce/a$c;

    iput-object v0, p0, Lce/a;->c:Lce/a$c;

    iget-wide v0, p1, Lce/a;->q:J

    iput-wide v0, p0, Lce/a;->q:J

    iget-object v0, p1, Lce/a;->k:Ljava/util/List;

    iput-object v0, p0, Lce/a;->k:Ljava/util/List;

    iget-object v0, p1, Lce/a;->l:Ljava/util/List;

    iput-object v0, p0, Lce/a;->l:Ljava/util/List;

    iget-object v0, p1, Lce/a;->m:Ljava/util/List;

    iput-object v0, p0, Lce/a;->m:Ljava/util/List;

    iget-object v0, p1, Lce/a;->n:Ljava/util/List;

    iput-object v0, p0, Lce/a;->n:Ljava/util/List;

    iget p1, p1, Lce/a;->o:I

    iput p1, p0, Lce/a;->o:I

    return-void
.end method

.method public constructor <init>([B)V
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lce/a;->t:J

    new-instance v0, Ljava/io/ByteArrayInputStream;

    invoke-direct {v0, p1}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    new-instance v1, Ljava/io/DataInputStream;

    invoke-direct {v1, v0}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    invoke-virtual {v1}, Ljava/io/DataInputStream;->readUnsignedShort()I

    move-result v0

    iput v0, p0, Lce/a;->a:I

    invoke-virtual {v1}, Ljava/io/DataInputStream;->readUnsignedShort()I

    move-result v0

    shr-int/lit8 v2, v0, 0xf

    const/4 v3, 0x1

    and-int/2addr v2, v3

    const/4 v4, 0x0

    if-ne v2, v3, :cond_24

    const/4 v2, 0x1

    goto :goto_25

    :cond_24
    const/4 v2, 0x0

    :goto_25
    iput-boolean v2, p0, Lce/a;->d:Z

    shr-int/lit8 v2, v0, 0xb

    const/16 v5, 0xf

    and-int/2addr v2, v5

    sget-object v6, Lce/a$b;->b:Lce/a$b;

    if-ltz v2, :cond_121

    if-gt v2, v5, :cond_121

    sget-object v6, Lce/a$b;->c:[Lce/a$b;

    array-length v7, v6

    if-lt v2, v7, :cond_39

    const/4 v2, 0x0

    goto :goto_3b

    :cond_39
    aget-object v2, v6, v2

    :goto_3b
    iput-object v2, p0, Lce/a;->b:Lce/a$b;

    shr-int/lit8 v2, v0, 0xa

    and-int/2addr v2, v3

    if-ne v2, v3, :cond_44

    const/4 v2, 0x1

    goto :goto_45

    :cond_44
    const/4 v2, 0x0

    :goto_45
    iput-boolean v2, p0, Lce/a;->e:Z

    shr-int/lit8 v2, v0, 0x9

    and-int/2addr v2, v3

    if-ne v2, v3, :cond_4e

    const/4 v2, 0x1

    goto :goto_4f

    :cond_4e
    const/4 v2, 0x0

    :goto_4f
    iput-boolean v2, p0, Lce/a;->f:Z

    shr-int/lit8 v2, v0, 0x8

    and-int/2addr v2, v3

    if-ne v2, v3, :cond_58

    const/4 v2, 0x1

    goto :goto_59

    :cond_58
    const/4 v2, 0x0

    :goto_59
    iput-boolean v2, p0, Lce/a;->g:Z

    shr-int/lit8 v2, v0, 0x7

    and-int/2addr v2, v3

    if-ne v2, v3, :cond_62

    const/4 v2, 0x1

    goto :goto_63

    :cond_62
    const/4 v2, 0x0

    :goto_63
    iput-boolean v2, p0, Lce/a;->h:Z

    shr-int/lit8 v2, v0, 0x5

    and-int/2addr v2, v3

    if-ne v2, v3, :cond_6c

    const/4 v2, 0x1

    goto :goto_6d

    :cond_6c
    const/4 v2, 0x0

    :goto_6d
    iput-boolean v2, p0, Lce/a;->i:Z

    shr-int/lit8 v2, v0, 0x4

    and-int/2addr v2, v3

    if-ne v2, v3, :cond_75

    goto :goto_76

    :cond_75
    const/4 v3, 0x0

    :goto_76
    iput-boolean v3, p0, Lce/a;->j:Z

    and-int/2addr v0, v5

    sget-object v2, Lce/a$c;->b:Lce/a$c;

    if-ltz v0, :cond_11b

    const v2, 0xffff

    if-gt v0, v2, :cond_11b

    sget-object v2, Lce/a$c;->c:Ljava/util/HashMap;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lce/a$c;

    iput-object v0, p0, Lce/a;->c:Lce/a$c;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iput-wide v2, p0, Lce/a;->q:J

    invoke-virtual {v1}, Ljava/io/DataInputStream;->readUnsignedShort()I

    move-result v0

    invoke-virtual {v1}, Ljava/io/DataInputStream;->readUnsignedShort()I

    move-result v2

    invoke-virtual {v1}, Ljava/io/DataInputStream;->readUnsignedShort()I

    move-result v3

    invoke-virtual {v1}, Ljava/io/DataInputStream;->readUnsignedShort()I

    move-result v5

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6, v0}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v6, p0, Lce/a;->k:Ljava/util/List;

    const/4 v6, 0x0

    :goto_ae
    if-ge v6, v0, :cond_bd

    iget-object v7, p0, Lce/a;->k:Ljava/util/List;

    new-instance v8, Lce/b;

    invoke-direct {v8, v1, p1}, Lce/b;-><init>(Ljava/io/DataInputStream;[B)V

    invoke-interface {v7, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v6, v6, 0x1

    goto :goto_ae

    :cond_bd
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, v2}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lce/a;->l:Ljava/util/List;

    const/4 v0, 0x0

    :goto_c5
    if-ge v0, v2, :cond_d3

    iget-object v6, p0, Lce/a;->l:Ljava/util/List;

    invoke-static {v1, p1}, Lle/u;->e(Ljava/io/DataInputStream;[B)Lle/u;

    move-result-object v7

    invoke-interface {v6, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_c5

    :cond_d3
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, v3}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lce/a;->m:Ljava/util/List;

    const/4 v0, 0x0

    :goto_db
    if-ge v0, v3, :cond_e9

    iget-object v2, p0, Lce/a;->m:Ljava/util/List;

    invoke-static {v1, p1}, Lle/u;->e(Ljava/io/DataInputStream;[B)Lle/u;

    move-result-object v6

    invoke-interface {v2, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_db

    :cond_e9
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, v5}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lce/a;->n:Ljava/util/List;

    const/4 v0, 0x0

    :goto_f1
    if-ge v0, v5, :cond_ff

    iget-object v2, p0, Lce/a;->n:Ljava/util/List;

    invoke-static {v1, p1}, Lle/u;->e(Ljava/io/DataInputStream;[B)Lle/u;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_f1

    :cond_ff
    iget-object p1, p0, Lce/a;->n:Ljava/util/List;

    :goto_101
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-ge v4, v0, :cond_117

    invoke-interface {p1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lle/u;

    iget-object v0, v0, Lle/u;->b:Lle/u$b;

    sget-object v1, Lle/u$b;->i:Lle/u$b;

    if-ne v0, v1, :cond_114

    goto :goto_118

    :cond_114
    add-int/lit8 v4, v4, 0x1

    goto :goto_101

    :cond_117
    const/4 v4, -0x1

    :goto_118
    iput v4, p0, Lce/a;->o:I

    return-void

    :cond_11b
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1

    :cond_121
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1
.end method


# virtual methods
.method public final a()Lce/a$a;
    .registers 5

    new-instance v0, Lce/a$a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sget-object v1, Lce/a$b;->b:Lce/a$b;

    iput-object v1, v0, Lce/a$a;->b:Lce/a$b;

    sget-object v1, Lce/a$c;->b:Lce/a$c;

    iget v1, p0, Lce/a;->a:I

    iput v1, v0, Lce/a$a;->a:I

    iget-object v1, p0, Lce/a;->b:Lce/a$b;

    iput-object v1, v0, Lce/a$a;->b:Lce/a$b;

    iget-object v1, p0, Lce/a;->c:Lce/a$c;

    iput-object v1, v0, Lce/a$a;->c:Lce/a$c;

    iget-boolean v1, p0, Lce/a;->d:Z

    iput-boolean v1, v0, Lce/a$a;->d:Z

    iget-boolean v1, p0, Lce/a;->e:Z

    iput-boolean v1, v0, Lce/a$a;->e:Z

    iget-boolean v1, p0, Lce/a;->f:Z

    iput-boolean v1, v0, Lce/a$a;->f:Z

    iget-boolean v1, p0, Lce/a;->g:Z

    iput-boolean v1, v0, Lce/a$a;->g:Z

    iget-boolean v1, p0, Lce/a;->h:Z

    iput-boolean v1, v0, Lce/a$a;->h:Z

    iget-boolean v1, p0, Lce/a;->i:Z

    iput-boolean v1, v0, Lce/a$a;->i:Z

    iget-boolean v1, p0, Lce/a;->j:Z

    iput-boolean v1, v0, Lce/a$a;->j:Z

    iget-wide v1, p0, Lce/a;->q:J

    iput-wide v1, v0, Lce/a$a;->k:J

    new-instance v1, Ljava/util/ArrayList;

    iget-object v2, p0, Lce/a;->k:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    invoke-direct {v1, v3}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v1, v0, Lce/a$a;->l:Ljava/util/ArrayList;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    new-instance v1, Ljava/util/ArrayList;

    iget-object v2, p0, Lce/a;->l:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    invoke-direct {v1, v3}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v1, v0, Lce/a$a;->m:Ljava/util/ArrayList;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    new-instance v1, Ljava/util/ArrayList;

    iget-object v2, p0, Lce/a;->m:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    invoke-direct {v1, v3}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v1, v0, Lce/a$a;->n:Ljava/util/ArrayList;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    new-instance v1, Ljava/util/ArrayList;

    iget-object v2, p0, Lce/a;->n:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    invoke-direct {v1, v3}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v1, v0, Lce/a$a;->o:Ljava/util/ArrayList;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    return-object v0
.end method

.method public final b(Ljava/lang/Class;)Ljava/util/ArrayList;
    .registers 5

    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lce/a;->l:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    invoke-direct {v0, v2}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_f
    :goto_f
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_25

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lle/u;

    invoke-virtual {v2, p1}, Lle/u;->c(Ljava/lang/Class;)Lle/u;

    move-result-object v2

    if-eqz v2, :cond_f

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_f

    :cond_25
    return-object v0
.end method

.method public final c(Lce/b;)Ljava/util/HashSet;
    .registers 9

    iget-object v0, p0, Lce/a;->c:Lce/a$c;

    sget-object v1, Lce/a$c;->b:Lce/a$c;

    if-eq v0, v1, :cond_8

    const/4 p1, 0x0

    return-object p1

    :cond_8
    new-instance v0, Ljava/util/HashSet;

    iget-object v1, p0, Lce/a;->l:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    invoke-direct {v0, v2}, Ljava/util/HashSet;-><init>(I)V

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_17
    :goto_17
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lle/u;

    invoke-virtual {v2, p1}, Lle/u;->d(Lce/b;)Z

    move-result v3

    if-nez v3, :cond_2a

    goto :goto_17

    :cond_2a
    iget-object v3, v2, Lle/u;->f:Lle/h;

    invoke-virtual {v0, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_17

    sget-object v3, Ljava/util/logging/Level;->WARNING:Ljava/util/logging/Level;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "DnsMessage contains duplicate answers. Record: "

    const-string v6, "; DnsMessage: "

    invoke-static {v5, v2, v6, v4}, La9/a;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    sget-object v4, Lce/a;->w:Ljava/util/logging/Logger;

    invoke-virtual {v4, v3, v2}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;)V

    goto :goto_17

    :cond_4a
    return-object v0
.end method

.method public final d()Lce/b;
    .registers 3

    iget-object v0, p0, Lce/a;->k:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lce/b;

    return-object v0
.end method

.method public final e()[B
    .registers 8

    iget-object v0, p0, Lce/a;->r:[B

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    const/16 v1, 0x200

    invoke-direct {v0, v1}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    new-instance v1, Ljava/io/DataOutputStream;

    invoke-direct {v1, v0}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    iget-boolean v2, p0, Lce/a;->d:Z

    const/4 v3, 0x0

    if-eqz v2, :cond_1a

    const v2, 0x8000

    goto :goto_1b

    :cond_1a
    const/4 v2, 0x0

    :goto_1b
    iget-object v4, p0, Lce/a;->b:Lce/a$b;

    if-eqz v4, :cond_24

    iget-byte v4, v4, Lce/a$b;->a:B

    shl-int/lit8 v4, v4, 0xb

    add-int/2addr v2, v4

    :cond_24
    iget-boolean v4, p0, Lce/a;->e:Z

    if-eqz v4, :cond_2a

    add-int/lit16 v2, v2, 0x400

    :cond_2a
    iget-boolean v4, p0, Lce/a;->f:Z

    if-eqz v4, :cond_30

    add-int/lit16 v2, v2, 0x200

    :cond_30
    iget-boolean v4, p0, Lce/a;->g:Z

    if-eqz v4, :cond_36

    add-int/lit16 v2, v2, 0x100

    :cond_36
    iget-boolean v4, p0, Lce/a;->h:Z

    if-eqz v4, :cond_3c

    add-int/lit16 v2, v2, 0x80

    :cond_3c
    iget-boolean v4, p0, Lce/a;->i:Z

    if-eqz v4, :cond_42

    add-int/lit8 v2, v2, 0x20

    :cond_42
    iget-boolean v4, p0, Lce/a;->j:Z

    if-eqz v4, :cond_48

    add-int/lit8 v2, v2, 0x10

    :cond_48
    iget-object v4, p0, Lce/a;->c:Lce/a$c;

    if-eqz v4, :cond_4f

    iget-byte v4, v4, Lce/a$c;->a:B

    add-int/2addr v2, v4

    :cond_4f
    :try_start_4f
    iget v4, p0, Lce/a;->a:I

    int-to-short v4, v4

    invoke-virtual {v1, v4}, Ljava/io/DataOutputStream;->writeShort(I)V

    int-to-short v2, v2

    invoke-virtual {v1, v2}, Ljava/io/DataOutputStream;->writeShort(I)V
    :try_end_59
    .catch Ljava/io/IOException; {:try_start_4f .. :try_end_59} :catch_61

    iget-object v2, p0, Lce/a;->k:Ljava/util/List;

    if-nez v2, :cond_64

    :try_start_5d
    invoke-virtual {v1, v3}, Ljava/io/DataOutputStream;->writeShort(I)V

    goto :goto_6c

    :catch_61
    move-exception v0

    goto/16 :goto_10e

    :cond_64
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v4

    int-to-short v4, v4

    invoke-virtual {v1, v4}, Ljava/io/DataOutputStream;->writeShort(I)V
    :try_end_6c
    .catch Ljava/io/IOException; {:try_start_5d .. :try_end_6c} :catch_61

    :goto_6c
    iget-object v4, p0, Lce/a;->l:Ljava/util/List;

    if-nez v4, :cond_74

    :try_start_70
    invoke-virtual {v1, v3}, Ljava/io/DataOutputStream;->writeShort(I)V

    goto :goto_7c

    :cond_74
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v5

    int-to-short v5, v5

    invoke-virtual {v1, v5}, Ljava/io/DataOutputStream;->writeShort(I)V
    :try_end_7c
    .catch Ljava/io/IOException; {:try_start_70 .. :try_end_7c} :catch_61

    :goto_7c
    iget-object v5, p0, Lce/a;->m:Ljava/util/List;

    if-nez v5, :cond_84

    :try_start_80
    invoke-virtual {v1, v3}, Ljava/io/DataOutputStream;->writeShort(I)V

    goto :goto_8c

    :cond_84
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v6

    int-to-short v6, v6

    invoke-virtual {v1, v6}, Ljava/io/DataOutputStream;->writeShort(I)V
    :try_end_8c
    .catch Ljava/io/IOException; {:try_start_80 .. :try_end_8c} :catch_61

    :goto_8c
    iget-object v6, p0, Lce/a;->n:Ljava/util/List;

    if-nez v6, :cond_94

    :try_start_90
    invoke-virtual {v1, v3}, Ljava/io/DataOutputStream;->writeShort(I)V

    goto :goto_9c

    :cond_94
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v3

    int-to-short v3, v3

    invoke-virtual {v1, v3}, Ljava/io/DataOutputStream;->writeShort(I)V

    :goto_9c
    if-eqz v2, :cond_b6

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_a2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_b6

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lce/b;

    invoke-virtual {v3}, Lce/b;->a()[B

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/io/OutputStream;->write([B)V

    goto :goto_a2

    :cond_b6
    if-eqz v4, :cond_d0

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_bc
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_d0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lle/u;

    invoke-virtual {v3}, Lle/u;->f()[B

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/io/OutputStream;->write([B)V

    goto :goto_bc

    :cond_d0
    if-eqz v5, :cond_ea

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_d6
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_ea

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lle/u;

    invoke-virtual {v3}, Lle/u;->f()[B

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/io/OutputStream;->write([B)V

    goto :goto_d6

    :cond_ea
    if-eqz v6, :cond_104

    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_f0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_104

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lle/u;

    invoke-virtual {v3}, Lle/u;->f()[B

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/io/OutputStream;->write([B)V

    goto :goto_f0

    :cond_104
    invoke-virtual {v1}, Ljava/io/DataOutputStream;->flush()V
    :try_end_107
    .catch Ljava/io/IOException; {:try_start_90 .. :try_end_107} :catch_61

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    iput-object v0, p0, Lce/a;->r:[B

    return-object v0

    :goto_10e
    new-instance v1, Ljava/lang/AssertionError;

    invoke-direct {v1, v0}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw v1
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 3

    instance-of v0, p1, Lce/a;

    if-nez v0, :cond_6

    const/4 p1, 0x0

    return p1

    :cond_6
    if-ne p1, p0, :cond_a

    const/4 p1, 0x1

    return p1

    :cond_a
    check-cast p1, Lce/a;

    invoke-virtual {p1}, Lce/a;->e()[B

    move-result-object p1

    invoke-virtual {p0}, Lce/a;->e()[B

    move-result-object v0

    invoke-static {v0, p1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p1

    return p1
.end method

.method public final hashCode()I
    .registers 2

    iget-object v0, p0, Lce/a;->v:Ljava/lang/Integer;

    if-nez v0, :cond_12

    invoke-virtual {p0}, Lce/a;->e()[B

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->hashCode([B)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lce/a;->v:Ljava/lang/Integer;

    :cond_12
    iget-object v0, p0, Lce/a;->v:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    iget-object v0, p0, Lce/a;->s:Ljava/lang/String;

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "DnsMessage"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lce/a;->a()Lce/a$a;

    move-result-object v1

    invoke-virtual {v1, v0}, Lce/a$a;->a(Ljava/lang/StringBuilder;)V

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lce/a;->s:Ljava/lang/String;

    return-object v0
.end method

###### Class ce.a.C0059a (ce.a$a)
.class public final Lce/a$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public a:I

.field public b:Lce/a$b;

.field public c:Lce/a$c;

.field public d:Z

.field public e:Z

.field public f:Z

.field public g:Z

.field public h:Z

.field public i:Z

.field public j:Z

.field public k:J

.field public l:Ljava/util/ArrayList;

.field public m:Ljava/util/ArrayList;

.field public n:Ljava/util/ArrayList;

.field public o:Ljava/util/ArrayList;

.field public p:Lie/a$a;


# virtual methods
.method public final a(Ljava/lang/StringBuilder;)V
    .registers 9

    const/16 v0, 0x28

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget v0, p0, Lce/a$a;->a:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v0, 0x20

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lce/a$a;->b:Lce/a$b;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lce/a$a;->c:Lce/a$c;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-boolean v0, p0, Lce/a$a;->d:Z

    if-eqz v0, :cond_29

    const-string v0, "resp[qr=1]"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2e

    :cond_29
    const-string v0, "query[qr=0]"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_2e
    iget-boolean v0, p0, Lce/a$a;->e:Z

    if-eqz v0, :cond_37

    const-string v0, " aa"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_37
    iget-boolean v0, p0, Lce/a$a;->f:Z

    if-eqz v0, :cond_40

    const-string v0, " tr"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_40
    iget-boolean v0, p0, Lce/a$a;->g:Z

    if-eqz v0, :cond_49

    const-string v0, " rd"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_49
    iget-boolean v0, p0, Lce/a$a;->h:Z

    if-eqz v0, :cond_52

    const-string v0, " ra"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_52
    iget-boolean v0, p0, Lce/a$a;->i:Z

    if-eqz v0, :cond_5b

    const-string v0, " ad"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_5b
    iget-boolean v0, p0, Lce/a$a;->j:Z

    if-eqz v0, :cond_64

    const-string v0, " cd"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_64
    const-string v0, ")\n"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lce/a$a;->l:Ljava/util/ArrayList;

    const-string v1, "]\n"

    const/4 v2, 0x0

    if-eqz v0, :cond_8b

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v4, 0x0

    :goto_75
    if-ge v4, v3, :cond_8b

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v4, v4, 0x1

    check-cast v5, Lce/b;

    const-string v6, "[Q: "

    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_75

    :cond_8b
    iget-object v0, p0, Lce/a$a;->m:Ljava/util/ArrayList;

    if-eqz v0, :cond_aa

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v4, 0x0

    :goto_94
    if-ge v4, v3, :cond_aa

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v4, v4, 0x1

    check-cast v5, Lle/u;

    const-string v6, "[A: "

    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_94

    :cond_aa
    iget-object v0, p0, Lce/a$a;->n:Ljava/util/ArrayList;

    if-eqz v0, :cond_c9

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v4, 0x0

    :goto_b3
    if-ge v4, v3, :cond_c9

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v4, v4, 0x1

    check-cast v5, Lle/u;

    const-string v6, "[N: "

    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_b3

    :cond_c9
    iget-object v0, p0, Lce/a$a;->o:Ljava/util/ArrayList;

    if-eqz v0, :cond_fe

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    :goto_d1
    if-ge v2, v3, :cond_fe

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v2, v2, 0x1

    check-cast v4, Lle/u;

    const-string v5, "[X: "

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v4, Lle/u;->b:Lle/u$b;

    sget-object v6, Lle/u$b;->i:Lle/u$b;

    if-eq v5, v6, :cond_e8

    const/4 v5, 0x0

    goto :goto_ed

    :cond_e8
    new-instance v5, Lie/a;

    invoke-direct {v5, v4}, Lie/a;-><init>(Lle/u;)V

    :goto_ed
    if-eqz v5, :cond_f7

    invoke-virtual {v5}, Lie/a;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_fa

    :cond_f7
    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    :goto_fa
    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_d1

    :cond_fe
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v0

    const/16 v1, 0xa

    if-ne v0, v1, :cond_115

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->setLength(I)V

    :cond_115
    return-void
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Builder of DnsMessage"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lce/a$a;->a(Ljava/lang/StringBuilder;)V

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class ce.a.b (ce.a$b)
.class public final enum Lce/a$b;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lce/a$b;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum b:Lce/a$b;

.field public static final c:[Lce/a$b;

.field public static final synthetic d:[Lce/a$b;


# instance fields
.field public final a:B


# direct methods
.method static constructor <clinit>()V
    .registers 13

    new-instance v0, Lce/a$b;

    const-string v1, "QUERY"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lce/a$b;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lce/a$b;->b:Lce/a$b;

    new-instance v1, Lce/a$b;

    const-string v3, "INVERSE_QUERY"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lce/a$b;-><init>(Ljava/lang/String;I)V

    new-instance v3, Lce/a$b;

    const-string v5, "STATUS"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lce/a$b;-><init>(Ljava/lang/String;I)V

    new-instance v5, Lce/a$b;

    const-string v7, "UNASSIGNED3"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Lce/a$b;-><init>(Ljava/lang/String;I)V

    new-instance v7, Lce/a$b;

    const-string v9, "NOTIFY"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10}, Lce/a$b;-><init>(Ljava/lang/String;I)V

    new-instance v9, Lce/a$b;

    const-string v11, "UPDATE"

    const/4 v12, 0x5

    invoke-direct {v9, v11, v12}, Lce/a$b;-><init>(Ljava/lang/String;I)V

    const/4 v11, 0x6

    new-array v11, v11, [Lce/a$b;

    aput-object v0, v11, v2

    aput-object v1, v11, v4

    aput-object v3, v11, v6

    aput-object v5, v11, v8

    aput-object v7, v11, v10

    aput-object v9, v11, v12

    sput-object v11, Lce/a$b;->d:[Lce/a$b;

    invoke-static {}, Lce/a$b;->values()[Lce/a$b;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [Lce/a$b;

    sput-object v0, Lce/a$b;->c:[Lce/a$b;

    invoke-static {}, Lce/a$b;->values()[Lce/a$b;

    move-result-object v0

    array-length v1, v0

    :goto_51
    if-ge v2, v1, :cond_68

    aget-object v3, v0, v2

    sget-object v4, Lce/a$b;->c:[Lce/a$b;

    iget-byte v5, v3, Lce/a$b;->a:B

    aget-object v6, v4, v5

    if-nez v6, :cond_62

    aput-object v3, v4, v5

    add-int/lit8 v2, v2, 0x1

    goto :goto_51

    :cond_62
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0

    :cond_68
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    invoke-virtual {p0}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    int-to-byte p1, p1

    iput-byte p1, p0, Lce/a$b;->a:B

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lce/a$b;
    .registers 2

    const-class v0, Lce/a$b;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lce/a$b;

    return-object p0
.end method

.method public static values()[Lce/a$b;
    .registers 1

    sget-object v0, Lce/a$b;->d:[Lce/a$b;

    invoke-virtual {v0}, [Lce/a$b;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lce/a$b;

    return-object v0
.end method

###### Class ce.a.c (ce.a$c)
.class public final enum Lce/a$c;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "c"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lce/a$c;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum b:Lce/a$c;

.field public static final c:Ljava/util/HashMap;

.field public static final synthetic d:[Lce/a$c;


# instance fields
.field public final a:B


# direct methods
.method static constructor <clinit>()V
    .registers 41

    new-instance v0, Lce/a$c;

    const-string v1, "NO_ERROR"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lce/a$c;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lce/a$c;->b:Lce/a$c;

    new-instance v1, Lce/a$c;

    const-string v3, "FORMAT_ERR"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4, v4}, Lce/a$c;-><init>(Ljava/lang/String;II)V

    new-instance v3, Lce/a$c;

    const-string v5, "SERVER_FAIL"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6, v6}, Lce/a$c;-><init>(Ljava/lang/String;II)V

    new-instance v5, Lce/a$c;

    const-string v7, "NX_DOMAIN"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8, v8}, Lce/a$c;-><init>(Ljava/lang/String;II)V

    new-instance v7, Lce/a$c;

    const-string v9, "NO_IMP"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10, v10}, Lce/a$c;-><init>(Ljava/lang/String;II)V

    new-instance v9, Lce/a$c;

    const-string v11, "REFUSED"

    const/4 v12, 0x5

    invoke-direct {v9, v11, v12, v12}, Lce/a$c;-><init>(Ljava/lang/String;II)V

    new-instance v11, Lce/a$c;

    const-string v13, "YXDOMAIN"

    const/4 v14, 0x6

    invoke-direct {v11, v13, v14, v14}, Lce/a$c;-><init>(Ljava/lang/String;II)V

    new-instance v13, Lce/a$c;

    const-string v15, "YXRRSET"

    const/16 v16, 0x0

    const/4 v2, 0x7

    invoke-direct {v13, v15, v2, v2}, Lce/a$c;-><init>(Ljava/lang/String;II)V

    new-instance v15, Lce/a$c;

    const/16 v17, 0x7

    const-string v2, "NXRRSET"

    const/16 v18, 0x1

    const/16 v4, 0x8

    invoke-direct {v15, v2, v4, v4}, Lce/a$c;-><init>(Ljava/lang/String;II)V

    new-instance v2, Lce/a$c;

    const/16 v19, 0x8

    const-string v4, "NOT_AUTH"

    const/16 v20, 0x2

    const/16 v6, 0x9

    invoke-direct {v2, v4, v6, v6}, Lce/a$c;-><init>(Ljava/lang/String;II)V

    new-instance v4, Lce/a$c;

    const/16 v21, 0x9

    const-string v6, "NOT_ZONE"

    const/16 v22, 0x3

    const/16 v8, 0xa

    invoke-direct {v4, v6, v8, v8}, Lce/a$c;-><init>(Ljava/lang/String;II)V

    new-instance v6, Lce/a$c;

    const/16 v23, 0xa

    const-string v8, "BADVERS_BADSIG"

    const/16 v24, 0x4

    const/16 v10, 0xb

    const/16 v25, 0x5

    const/16 v12, 0x10

    invoke-direct {v6, v8, v10, v12}, Lce/a$c;-><init>(Ljava/lang/String;II)V

    new-instance v8, Lce/a$c;

    const/16 v26, 0xb

    const-string v10, "BADKEY"

    const/16 v27, 0x6

    const/16 v14, 0xc

    const/16 v12, 0x11

    invoke-direct {v8, v10, v14, v12}, Lce/a$c;-><init>(Ljava/lang/String;II)V

    new-instance v10, Lce/a$c;

    const/16 v29, 0xc

    const-string v14, "BADTIME"

    const/16 v12, 0xd

    move-object/from16 v31, v0

    const/16 v0, 0x12

    invoke-direct {v10, v14, v12, v0}, Lce/a$c;-><init>(Ljava/lang/String;II)V

    new-instance v14, Lce/a$c;

    const/16 v32, 0xd

    const-string v12, "BADMODE"

    const/16 v0, 0xe

    move-object/from16 v34, v1

    const/16 v1, 0x13

    invoke-direct {v14, v12, v0, v1}, Lce/a$c;-><init>(Ljava/lang/String;II)V

    new-instance v12, Lce/a$c;

    const/16 v35, 0xe

    const/16 v0, 0x14

    const-string v1, "BADNAME"

    move-object/from16 v36, v2

    const/16 v2, 0xf

    invoke-direct {v12, v1, v2, v0}, Lce/a$c;-><init>(Ljava/lang/String;II)V

    new-instance v0, Lce/a$c;

    const-string v1, "BADALG"

    const/16 v37, 0xf

    const/16 v2, 0x15

    move-object/from16 v38, v3

    const/16 v3, 0x10

    invoke-direct {v0, v1, v3, v2}, Lce/a$c;-><init>(Ljava/lang/String;II)V

    new-instance v1, Lce/a$c;

    const-string v2, "BADTRUNC"

    const/16 v3, 0x16

    move-object/from16 v39, v0

    const/16 v0, 0x11

    invoke-direct {v1, v2, v0, v3}, Lce/a$c;-><init>(Ljava/lang/String;II)V

    new-instance v0, Lce/a$c;

    const-string v2, "BADCOOKIE"

    const/16 v3, 0x17

    move-object/from16 v40, v1

    const/16 v1, 0x12

    invoke-direct {v0, v2, v1, v3}, Lce/a$c;-><init>(Ljava/lang/String;II)V

    const/16 v1, 0x13

    new-array v1, v1, [Lce/a$c;

    aput-object v31, v1, v16

    aput-object v34, v1, v18

    aput-object v38, v1, v20

    aput-object v5, v1, v22

    aput-object v7, v1, v24

    aput-object v9, v1, v25

    aput-object v11, v1, v27

    aput-object v13, v1, v17

    aput-object v15, v1, v19

    aput-object v36, v1, v21

    aput-object v4, v1, v23

    aput-object v6, v1, v26

    aput-object v8, v1, v29

    aput-object v10, v1, v32

    aput-object v14, v1, v35

    aput-object v12, v1, v37

    const/16 v28, 0x10

    aput-object v39, v1, v28

    const/16 v30, 0x11

    aput-object v40, v1, v30

    const/16 v33, 0x12

    aput-object v0, v1, v33

    sput-object v1, Lce/a$c;->d:[Lce/a$c;

    new-instance v0, Ljava/util/HashMap;

    invoke-static {}, Lce/a$c;->values()[Lce/a$c;

    move-result-object v1

    array-length v1, v1

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    sput-object v0, Lce/a$c;->c:Ljava/util/HashMap;

    invoke-static {}, Lce/a$c;->values()[Lce/a$c;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_125
    if-ge v2, v1, :cond_137

    aget-object v3, v0, v2

    sget-object v4, Lce/a$c;->c:Ljava/util/HashMap;

    iget-byte v5, v3, Lce/a$c;->a:B

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v5, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v2, v2, 0x1

    goto :goto_125

    :cond_137
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;II)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    int-to-byte p1, p3

    iput-byte p1, p0, Lce/a$c;->a:B

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lce/a$c;
    .registers 2

    const-class v0, Lce/a$c;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lce/a$c;

    return-object p0
.end method

.method public static values()[Lce/a$c;
    .registers 1

    sget-object v0, Lce/a$c;->d:[Lce/a$c;

    invoke-virtual {v0}, [Lce/a$c;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lce/a$c;

    return-object v0
.end method
