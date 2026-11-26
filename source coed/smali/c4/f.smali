###### Class c4.f (c4.f)
.class public final Lc4/f;
.super Ljava/lang/Object;


# instance fields
.field public final a:La5/h;

.field public final b:Ljava/util/ArrayList;

.field public final c:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Object;",
            "Lc4/f$a;",
            ">;"
        }
    .end annotation
.end field

.field public final d:J

.field public final e:J

.field public final f:F

.field public final g:F

.field public h:I

.field public i:J

.field public j:I

.field public k:Z

.field public l:Z


# direct methods
.method public constructor <init>(La5/h;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lc4/f;->a:La5/h;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lc4/f;->b:Ljava/util/ArrayList;

    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lc4/f;->c:Ljava/util/HashMap;

    const/16 p1, 0x3a98

    int-to-long v0, p1

    const-wide/16 v2, 0x3e8

    mul-long v0, v0, v2

    iput-wide v0, p0, Lc4/f;->d:J

    const/16 p1, 0x7530

    int-to-long v0, p1

    mul-long v0, v0, v2

    iput-wide v0, p0, Lc4/f;->e:J

    const p1, 0x3e4ccccd    # 0.2f

    iput p1, p0, Lc4/f;->f:F

    const p1, 0x3f4ccccd    # 0.8f

    iput p1, p0, Lc4/f;->g:F

    return-void
.end method


# virtual methods
.method public final a(ILjava/lang/Object;)V
    .registers 5

    iget-object v0, p0, Lc4/f;->b:Ljava/util/ArrayList;

    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v0, Lc4/f$a;

    invoke-direct {v0, p1}, Lc4/f$a;-><init>(I)V

    iget-object v1, p0, Lc4/f;->c:Ljava/util/HashMap;

    invoke-virtual {v1, p2, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget p2, p0, Lc4/f;->h:I

    add-int/2addr p2, p1

    iput p2, p0, Lc4/f;->h:I

    return-void
.end method

.method public final b()V
    .registers 3

    iget-object v0, p0, Lc4/f;->a:La5/h;

    iget v1, p0, Lc4/f;->h:I

    invoke-virtual {v0, v1}, La5/h;->f(I)V

    return-void
.end method

.method public final c(Ljava/lang/Object;)V
    .registers 3

    iget-object v0, p0, Lc4/f;->b:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    iget-object v0, p0, Lc4/f;->c:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lc4/f$a;

    iget v0, p0, Lc4/f;->h:I

    iget p1, p1, Lc4/f$a;->a:I

    sub-int/2addr v0, p1

    iput v0, p0, Lc4/f;->h:I

    invoke-virtual {p0}, Lc4/f;->e()V

    return-void
.end method

.method public final d(JJLjava/lang/Object;Z)Z
    .registers 14

    const-wide/16 v0, -0x1

    const/4 v2, 0x2

    const/4 v3, 0x1

    const/4 v4, 0x0

    cmp-long v5, p3, v0

    if-nez v5, :cond_b

    :goto_9
    const/4 p1, 0x0

    goto :goto_1d

    :cond_b
    sub-long p1, p3, p1

    iget-wide v0, p0, Lc4/f;->e:J

    cmp-long v6, p1, v0

    if-lez v6, :cond_14

    goto :goto_9

    :cond_14
    iget-wide v0, p0, Lc4/f;->d:J

    cmp-long v6, p1, v0

    if-gez v6, :cond_1c

    const/4 p1, 0x2

    goto :goto_1d

    :cond_1c
    const/4 p1, 0x1

    :goto_1d
    iget-object p2, p0, Lc4/f;->c:Ljava/util/HashMap;

    invoke-virtual {p2, p5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lc4/f$a;

    iget p5, p2, Lc4/f$a;->b:I

    if-ne p5, p1, :cond_36

    iget-wide v0, p2, Lc4/f$a;->d:J

    cmp-long p5, v0, p3

    if-nez p5, :cond_36

    iget-boolean p5, p2, Lc4/f$a;->c:Z

    if-eq p5, p6, :cond_34

    goto :goto_36

    :cond_34
    const/4 p5, 0x0

    goto :goto_37

    :cond_36
    :goto_36
    const/4 p5, 0x1

    :goto_37
    if-eqz p5, :cond_3f

    iput p1, p2, Lc4/f$a;->b:I

    iput-wide p3, p2, Lc4/f$a;->d:J

    iput-boolean p6, p2, Lc4/f$a;->c:Z

    :cond_3f
    iget-object p1, p0, Lc4/f;->a:La5/h;

    invoke-virtual {p1}, La5/h;->a()I

    move-result p1

    int-to-float p1, p1

    iget p2, p0, Lc4/f;->h:I

    int-to-float p2, p2

    div-float/2addr p1, p2

    iget p2, p0, Lc4/f;->g:F

    cmpl-float p2, p1, p2

    if-lez p2, :cond_52

    const/4 v2, 0x0

    goto :goto_5a

    :cond_52
    iget p2, p0, Lc4/f;->f:F

    cmpg-float p1, p1, p2

    if-gez p1, :cond_59

    goto :goto_5a

    :cond_59
    const/4 v2, 0x1

    :goto_5a
    iget p1, p0, Lc4/f;->j:I

    if-eq p1, v2, :cond_60

    const/4 p1, 0x1

    goto :goto_61

    :cond_60
    const/4 p1, 0x0

    :goto_61
    if-eqz p1, :cond_65

    iput v2, p0, Lc4/f;->j:I

    :cond_65
    if-nez p5, :cond_69

    if-eqz p1, :cond_6c

    :cond_69
    invoke-virtual {p0}, Lc4/f;->e()V

    :cond_6c
    if-eqz v5, :cond_75

    iget-wide p1, p0, Lc4/f;->i:J

    cmp-long p5, p3, p1

    if-gtz p5, :cond_75

    return v3

    :cond_75
    return v4
.end method

.method public final e()V
    .registers 13

    iget v0, p0, Lc4/f;->j:I

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_6
    iget-object v5, p0, Lc4/f;->b:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    const-wide/16 v6, -0x1

    const/4 v8, 0x1

    if-ge v2, v5, :cond_34

    iget-object v5, p0, Lc4/f;->c:Ljava/util/HashMap;

    iget-object v9, p0, Lc4/f;->b:Ljava/util/ArrayList;

    invoke-virtual {v9, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {v5, v9}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lc4/f$a;

    iget-boolean v9, v5, Lc4/f$a;->c:Z

    or-int/2addr v3, v9

    iget-wide v9, v5, Lc4/f$a;->d:J

    cmp-long v11, v9, v6

    if-eqz v11, :cond_29

    goto :goto_2a

    :cond_29
    const/4 v8, 0x0

    :goto_2a
    or-int/2addr v4, v8

    iget v5, v5, Lc4/f$a;->b:I

    invoke-static {v0, v5}, Ljava/lang/Math;->max(II)I

    move-result v0

    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    :cond_34
    iget-object v2, p0, Lc4/f;->b:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_4b

    if-nez v3, :cond_40

    if-eqz v4, :cond_4b

    :cond_40
    const/4 v2, 0x2

    if-eq v0, v2, :cond_49

    if-ne v0, v8, :cond_4b

    iget-boolean v0, p0, Lc4/f;->k:Z

    if-eqz v0, :cond_4b

    :cond_49
    const/4 v0, 0x1

    goto :goto_4c

    :cond_4b
    const/4 v0, 0x0

    :goto_4c
    iput-boolean v0, p0, Lc4/f;->k:Z

    if-eqz v0, :cond_71

    iget-boolean v2, p0, Lc4/f;->l:Z

    if-nez v2, :cond_71

    sget-object v0, La5/q;->d:La5/q;

    iget-object v2, v0, La5/q;->a:Ljava/lang/Object;

    monitor-enter v2

    :try_start_59
    iget-object v3, v0, La5/q;->b:Ljava/util/PriorityQueue;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/PriorityQueue;->add(Ljava/lang/Object;)Z

    iget v3, v0, La5/q;->c:I

    invoke-static {v3, v1}, Ljava/lang/Math;->min(II)I

    move-result v3

    iput v3, v0, La5/q;->c:I

    monitor-exit v2
    :try_end_6b
    .catchall {:try_start_59 .. :try_end_6b} :catchall_6e

    iput-boolean v8, p0, Lc4/f;->l:Z

    goto :goto_80

    :catchall_6e
    move-exception v0

    :try_start_6f
    monitor-exit v2
    :try_end_70
    .catchall {:try_start_6f .. :try_end_70} :catchall_6e

    throw v0

    :cond_71
    if-nez v0, :cond_80

    iget-boolean v0, p0, Lc4/f;->l:Z

    if-eqz v0, :cond_80

    if-nez v3, :cond_80

    sget-object v0, La5/q;->d:La5/q;

    invoke-virtual {v0}, La5/q;->a()V

    iput-boolean v1, p0, Lc4/f;->l:Z

    :cond_80
    :goto_80
    iput-wide v6, p0, Lc4/f;->i:J

    iget-boolean v0, p0, Lc4/f;->k:Z

    if-eqz v0, :cond_b1

    :goto_86
    iget-object v0, p0, Lc4/f;->b:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v1, v0, :cond_b1

    iget-object v0, p0, Lc4/f;->b:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    iget-object v2, p0, Lc4/f;->c:Ljava/util/HashMap;

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lc4/f$a;

    iget-wide v2, v0, Lc4/f$a;->d:J

    cmp-long v0, v2, v6

    if-eqz v0, :cond_ae

    iget-wide v4, p0, Lc4/f;->i:J

    cmp-long v0, v4, v6

    if-eqz v0, :cond_ac

    cmp-long v0, v2, v4

    if-gez v0, :cond_ae

    :cond_ac
    iput-wide v2, p0, Lc4/f;->i:J

    :cond_ae
    add-int/lit8 v1, v1, 0x1

    goto :goto_86

    :cond_b1
    return-void
.end method

###### Class c4.f.a (c4.f$a)
.class public final Lc4/f$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field public final a:I

.field public b:I

.field public c:Z

.field public d:J


# direct methods
.method public constructor <init>(I)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lc4/f$a;->a:I

    const/4 p1, 0x0

    iput p1, p0, Lc4/f$a;->b:I

    iput-boolean p1, p0, Lc4/f$a;->c:Z

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lc4/f$a;->d:J

    return-void
.end method
