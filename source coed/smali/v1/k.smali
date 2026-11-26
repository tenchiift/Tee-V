###### Class v1.k (v1.k)
.class public abstract Lv1/k;
.super Ljava/lang/Object;


# instance fields
.field public final a:Ljava/util/concurrent/atomic/AtomicBoolean;

.field public final b:Lv1/g;

.field public volatile c:La2/e;


# direct methods
.method public constructor <init>(Lv1/g;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lv1/k;->a:Ljava/util/concurrent/atomic/AtomicBoolean;

    iput-object p1, p0, Lv1/k;->b:Lv1/g;

    return-void
.end method


# virtual methods
.method public final a()La2/e;
    .registers 4

    iget-object v0, p0, Lv1/k;->b:Lv1/g;

    invoke-virtual {v0}, Lv1/g;->a()V

    iget-object v0, p0, Lv1/k;->a:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-eqz v0, :cond_37

    iget-object v0, p0, Lv1/k;->c:La2/e;

    if-nez v0, :cond_34

    invoke-virtual {p0}, Lv1/k;->b()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lv1/k;->b:Lv1/g;

    invoke-virtual {v1}, Lv1/g;->a()V

    invoke-virtual {v1}, Lv1/g;->b()V

    iget-object v1, v1, Lv1/g;->c:Lz1/b;

    invoke-interface {v1}, Lz1/b;->I()Lz1/a;

    move-result-object v1

    check-cast v1, La2/a;

    new-instance v2, La2/e;

    iget-object v1, v1, La2/a;->a:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v1, v0}, Landroid/database/sqlite/SQLiteDatabase;->compileStatement(Ljava/lang/String;)Landroid/database/sqlite/SQLiteStatement;

    move-result-object v0

    invoke-direct {v2, v0}, La2/e;-><init>(Landroid/database/sqlite/SQLiteStatement;)V

    iput-object v2, p0, Lv1/k;->c:La2/e;

    :cond_34
    iget-object v0, p0, Lv1/k;->c:La2/e;

    return-object v0

    :cond_37
    invoke-virtual {p0}, Lv1/k;->b()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lv1/k;->b:Lv1/g;

    invoke-virtual {v1}, Lv1/g;->a()V

    invoke-virtual {v1}, Lv1/g;->b()V

    iget-object v1, v1, Lv1/g;->c:Lz1/b;

    invoke-interface {v1}, Lz1/b;->I()Lz1/a;

    move-result-object v1

    check-cast v1, La2/a;

    new-instance v2, La2/e;

    iget-object v1, v1, La2/a;->a:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v1, v0}, Landroid/database/sqlite/SQLiteDatabase;->compileStatement(Ljava/lang/String;)Landroid/database/sqlite/SQLiteStatement;

    move-result-object v0

    invoke-direct {v2, v0}, La2/e;-><init>(Landroid/database/sqlite/SQLiteStatement;)V

    return-object v2
.end method

.method public abstract b()Ljava/lang/String;
.end method

.method public final c(La2/e;)V
    .registers 3

    iget-object v0, p0, Lv1/k;->c:La2/e;

    if-ne p1, v0, :cond_a

    iget-object p1, p0, Lv1/k;->a:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    :cond_a
    return-void
.end method
