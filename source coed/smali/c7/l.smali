###### Class c7.l (c7.l)
.class public final Lc7/l;
.super Ljava/lang/Object;


# instance fields
.field public final a:Landroid/net/Uri;

.field public final b:I

.field public final c:[B

.field public final d:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public final e:J

.field public final f:J

.field public final g:Ljava/lang/String;

.field public final h:I


# direct methods
.method public constructor <init>(Landroid/net/Uri;)V
    .registers 8

    const-wide/16 v2, 0x0

    const-wide/16 v4, -0x1

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lc7/l;-><init>(Landroid/net/Uri;JJ)V

    return-void
.end method

.method public constructor <init>(Landroid/net/Uri;I[BLjava/util/Map;JJLjava/lang/String;I)V
    .registers 16

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    const/4 v1, 0x1

    const-wide/16 v2, 0x0

    cmp-long v4, p5, v2

    if-ltz v4, :cond_d

    const/4 v4, 0x1

    goto :goto_e

    :cond_d
    const/4 v4, 0x0

    :goto_e
    invoke-static {v4}, Ld7/a;->b(Z)V

    cmp-long v4, p5, v2

    if-ltz v4, :cond_17

    const/4 v4, 0x1

    goto :goto_18

    :cond_17
    const/4 v4, 0x0

    :goto_18
    invoke-static {v4}, Ld7/a;->b(Z)V

    cmp-long v4, p7, v2

    if-gtz v4, :cond_25

    const-wide/16 v2, -0x1

    cmp-long v4, p7, v2

    if-nez v4, :cond_26

    :cond_25
    const/4 v0, 0x1

    :cond_26
    invoke-static {v0}, Ld7/a;->b(Z)V

    iput-object p1, p0, Lc7/l;->a:Landroid/net/Uri;

    iput p2, p0, Lc7/l;->b:I

    if-eqz p3, :cond_33

    array-length p1, p3

    if-eqz p1, :cond_33

    goto :goto_34

    :cond_33
    const/4 p3, 0x0

    :goto_34
    iput-object p3, p0, Lc7/l;->c:[B

    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1, p4}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    invoke-static {p1}, Lj$/util/DesugarCollections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object p1

    iput-object p1, p0, Lc7/l;->d:Ljava/util/Map;

    iput-wide p5, p0, Lc7/l;->e:J

    iput-wide p7, p0, Lc7/l;->f:J

    iput-object p9, p0, Lc7/l;->g:Ljava/lang/String;

    iput p10, p0, Lc7/l;->h:I

    return-void
.end method

.method public constructor <init>(Landroid/net/Uri;JJ)V
    .registers 17

    sget-object v4, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v2, 0x1

    const/4 v3, 0x0

    move-object v0, p0

    move-object v1, p1

    move-wide v5, p2

    move-wide v7, p4

    invoke-direct/range {v0 .. v10}, Lc7/l;-><init>(Landroid/net/Uri;I[BLjava/util/Map;JJLjava/lang/String;I)V

    return-void
.end method


# virtual methods
.method public final a()Lc7/l$a;
    .registers 4

    new-instance v0, Lc7/l$a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iget-object v1, p0, Lc7/l;->a:Landroid/net/Uri;

    iput-object v1, v0, Lc7/l$a;->a:Landroid/net/Uri;

    iget v1, p0, Lc7/l;->b:I

    iput v1, v0, Lc7/l$a;->b:I

    iget-object v1, p0, Lc7/l;->c:[B

    iput-object v1, v0, Lc7/l$a;->c:[B

    iget-object v1, p0, Lc7/l;->d:Ljava/util/Map;

    iput-object v1, v0, Lc7/l$a;->d:Ljava/util/Map;

    iget-wide v1, p0, Lc7/l;->e:J

    iput-wide v1, v0, Lc7/l$a;->e:J

    iget-wide v1, p0, Lc7/l;->f:J

    iput-wide v1, v0, Lc7/l$a;->f:J

    iget-object v1, p0, Lc7/l;->g:Ljava/lang/String;

    iput-object v1, v0, Lc7/l$a;->g:Ljava/lang/String;

    iget v1, p0, Lc7/l;->h:I

    iput v1, v0, Lc7/l$a;->h:I

    return-object v0
.end method

.method public final b(J)Lc7/l;
    .registers 19

    move-object/from16 v0, p0

    iget-wide v1, v0, Lc7/l;->f:J

    const-wide/16 v3, -0x1

    cmp-long v5, v1, v3

    if-nez v5, :cond_c

    :goto_a
    move-wide v12, v3

    goto :goto_f

    :cond_c
    sub-long v3, v1, p1

    goto :goto_a

    :goto_f
    const-wide/16 v3, 0x0

    cmp-long v5, p1, v3

    if-nez v5, :cond_1a

    cmp-long v3, v1, v12

    if-nez v3, :cond_1a

    return-object v0

    :cond_1a
    new-instance v5, Lc7/l;

    iget-wide v1, v0, Lc7/l;->e:J

    add-long v10, v1, p1

    iget-object v14, v0, Lc7/l;->g:Ljava/lang/String;

    iget v15, v0, Lc7/l;->h:I

    iget-object v6, v0, Lc7/l;->a:Landroid/net/Uri;

    iget v7, v0, Lc7/l;->b:I

    iget-object v8, v0, Lc7/l;->c:[B

    iget-object v9, v0, Lc7/l;->d:Ljava/util/Map;

    invoke-direct/range {v5 .. v15}, Lc7/l;-><init>(Landroid/net/Uri;I[BLjava/util/Map;JJLjava/lang/String;I)V

    return-object v5
.end method

.method public final toString()Ljava/lang/String;
    .registers 5

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "DataSpec["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x1

    iget v2, p0, Lc7/l;->b:I

    if-eq v2, v1, :cond_1e

    const/4 v1, 0x2

    if-eq v2, v1, :cond_1b

    const/4 v1, 0x3

    if-ne v2, v1, :cond_15

    const-string v1, "HEAD"

    goto :goto_20

    :cond_15
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0

    :cond_1b
    const-string v1, "POST"

    goto :goto_20

    :cond_1e
    const-string v1, "GET"

    :goto_20
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lc7/l;->a:Landroid/net/Uri;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, p0, Lc7/l;->e:J

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, p0, Lc7/l;->f:J

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lc7/l;->g:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lc7/l;->h:I

    const-string v2, "]"

    invoke-static {v0, v1, v2}, La0/g;->c(Ljava/lang/StringBuilder;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class c7.l.a (c7.l$a)
.class public final Lc7/l$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public a:Landroid/net/Uri;

.field public b:I

.field public c:[B

.field public d:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public e:J

.field public f:J

.field public g:Ljava/lang/String;

.field public h:I
