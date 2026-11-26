###### Class qa.a (qa.a)
.class public final Lqa/a;
.super Ljava/lang/Object;

# interfaces
.implements Lqa/d$a;


# static fields
.field public static final f:Lqa/a;


# instance fields
.field public a:La8/d;

.field public b:Ljava/util/Date;

.field public c:Z

.field public d:Lqa/d;

.field public e:Z


# direct methods
.method static constructor <clinit>()V
    .registers 3

    new-instance v0, Lqa/a;

    new-instance v1, Lqa/d;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    new-instance v2, La8/d;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    iput-object v2, v0, Lqa/a;->a:La8/d;

    iput-object v1, v0, Lqa/a;->d:Lqa/d;

    sput-object v0, Lqa/a;->f:Lqa/a;

    return-void
.end method


# virtual methods
.method public final a(Z)V
    .registers 5

    iget-boolean v0, p0, Lqa/a;->e:Z

    if-nez v0, :cond_4a

    if-eqz p1, :cond_4a

    iget-object v0, p0, Lqa/a;->a:La8/d;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    iget-object v1, p0, Lqa/a;->b:Ljava/util/Date;

    if-eqz v1, :cond_1a

    invoke-virtual {v0, v1}, Ljava/util/Date;->after(Ljava/util/Date;)Z

    move-result v1

    if-eqz v1, :cond_4a

    :cond_1a
    iput-object v0, p0, Lqa/a;->b:Ljava/util/Date;

    iget-boolean v0, p0, Lqa/a;->c:Z

    if-eqz v0, :cond_4a

    sget-object v0, Lqa/c;->c:Lqa/c;

    iget-object v0, v0, Lqa/c;->b:Ljava/util/ArrayList;

    invoke-static {v0}, Lj$/util/DesugarCollections;->unmodifiableCollection(Ljava/util/Collection;)Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Loa/l;

    iget-object v1, v1, Loa/l;->e:Lsa/a;

    iget-object v2, p0, Lqa/a;->b:Ljava/util/Date;

    if-eqz v2, :cond_45

    invoke-virtual {v2}, Ljava/util/Date;->clone()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Date;

    goto :goto_46

    :cond_45
    const/4 v2, 0x0

    :goto_46
    invoke-virtual {v1, v2}, Lsa/a;->a(Ljava/util/Date;)V

    goto :goto_2c

    :cond_4a
    iput-boolean p1, p0, Lqa/a;->e:Z

    return-void
.end method
