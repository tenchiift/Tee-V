###### Class u2.b (u2.b)
.class public final Lu2/b;
.super Lu2/c;


# instance fields
.field public final synthetic b:Ll2/j;


# direct methods
.method public constructor <init>(Ll2/j;)V
    .registers 2

    iput-object p1, p0, Lu2/b;->b:Ll2/j;

    invoke-direct {p0}, Lu2/c;-><init>()V

    return-void
.end method


# virtual methods
.method public final b()V
    .registers 7

    iget-object v0, p0, Lu2/b;->b:Ll2/j;

    iget-object v1, v0, Ll2/j;->c:Landroidx/work/impl/WorkDatabase;

    invoke-virtual {v1}, Lv1/g;->c()V

    :try_start_7
    invoke-virtual {v1}, Landroidx/work/impl/WorkDatabase;->n()Lt2/q;

    move-result-object v2

    check-cast v2, Lt2/z;

    invoke-virtual {v2}, Lt2/z;->g()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v4, 0x0

    :goto_16
    if-ge v4, v3, :cond_26

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v4, v4, 0x1

    check-cast v5, Ljava/lang/String;

    invoke-static {v0, v5}, Lu2/c;->a(Ll2/j;Ljava/lang/String;)V

    goto :goto_16

    :catchall_24
    move-exception v0

    goto :goto_2d

    :cond_26
    invoke-virtual {v1}, Lv1/g;->h()V
    :try_end_29
    .catchall {:try_start_7 .. :try_end_29} :catchall_24

    invoke-virtual {v1}, Lv1/g;->f()V

    return-void

    :goto_2d
    invoke-virtual {v1}, Lv1/g;->f()V

    throw v0
.end method
