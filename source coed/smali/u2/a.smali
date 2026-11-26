###### Class u2.a (u2.a)
.class public final Lu2/a;
.super Lu2/c;


# instance fields
.field public final synthetic b:Ll2/j;

.field public final synthetic c:Ljava/util/UUID;


# direct methods
.method public constructor <init>(Ll2/j;Ljava/util/UUID;)V
    .registers 3

    iput-object p1, p0, Lu2/a;->b:Ll2/j;

    iput-object p2, p0, Lu2/a;->c:Ljava/util/UUID;

    invoke-direct {p0}, Lu2/c;-><init>()V

    return-void
.end method


# virtual methods
.method public final b()V
    .registers 4

    iget-object v0, p0, Lu2/a;->b:Ll2/j;

    iget-object v1, v0, Ll2/j;->c:Landroidx/work/impl/WorkDatabase;

    invoke-virtual {v1}, Lv1/g;->c()V

    :try_start_7
    iget-object v2, p0, Lu2/a;->c:Ljava/util/UUID;

    invoke-virtual {v2}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lu2/c;->a(Ll2/j;Ljava/lang/String;)V

    invoke-virtual {v1}, Lv1/g;->h()V
    :try_end_13
    .catchall {:try_start_7 .. :try_end_13} :catchall_20

    invoke-virtual {v1}, Lv1/g;->f()V

    iget-object v1, v0, Ll2/j;->b:Landroidx/work/a;

    iget-object v2, v0, Ll2/j;->c:Landroidx/work/impl/WorkDatabase;

    iget-object v0, v0, Ll2/j;->e:Ljava/util/List;

    invoke-static {v1, v2, v0}, Ll2/e;->a(Landroidx/work/a;Landroidx/work/impl/WorkDatabase;Ljava/util/List;)V

    return-void

    :catchall_20
    move-exception v0

    invoke-virtual {v1}, Lv1/g;->f()V

    throw v0
.end method
