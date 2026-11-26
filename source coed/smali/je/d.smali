###### Class je.d (je.d)
.class public final Lje/d;
.super Ljava/lang/Object;


# instance fields
.field public final a:Lce/b;

.field public final b:Lce/a$c;

.field public final c:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "TD;>;"
        }
    .end annotation
.end field

.field public final d:Z

.field public final e:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lfe/d;",
            ">;"
        }
    .end annotation
.end field

.field public final f:Lce/a;

.field public g:Lje/b;


# direct methods
.method public constructor <init>(Lce/b;Lee/c;Ljava/util/Set;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lce/b;",
            "Lee/c;",
            "Ljava/util/Set<",
            "Lfe/d;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lyd/c$d;
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p2, :cond_36

    iget-object p2, p2, Lee/c;->a:Lce/a;

    iput-object p1, p0, Lje/d;->a:Lce/b;

    iget-object v0, p2, Lce/a;->c:Lce/a$c;

    iput-object v0, p0, Lje/d;->b:Lce/a$c;

    iput-object p2, p0, Lje/d;->f:Lce/a;

    invoke-virtual {p2, p1}, Lce/a;->c(Lce/b;)Ljava/util/HashSet;

    move-result-object p1

    if-nez p1, :cond_1a

    sget-object p1, Ljava/util/Collections;->EMPTY_SET:Ljava/util/Set;

    iput-object p1, p0, Lje/d;->c:Ljava/util/Set;

    goto :goto_20

    :cond_1a
    invoke-static {p1}, Lj$/util/DesugarCollections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object p1

    iput-object p1, p0, Lje/d;->c:Ljava/util/Set;

    :goto_20
    if-nez p3, :cond_29

    const/4 p1, 0x0

    iput-object p1, p0, Lje/d;->e:Ljava/util/Set;

    const/4 p1, 0x0

    iput-boolean p1, p0, Lje/d;->d:Z

    return-void

    :cond_29
    invoke-static {p3}, Lj$/util/DesugarCollections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object p1

    iput-object p1, p0, Lje/d;->e:Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Set;->isEmpty()Z

    move-result p1

    iput-boolean p1, p0, Lje/d;->d:Z

    return-void

    :cond_36
    new-instance p2, Lyd/c$d;

    sget-object p3, Lce/a;->w:Ljava/util/logging/Logger;

    new-instance p3, Lce/a$a;

    invoke-direct {p3}, Ljava/lang/Object;-><init>()V

    sget-object v0, Lce/a$b;->b:Lce/a$b;

    iput-object v0, p3, Lce/a$a;->b:Lce/a$b;

    sget-object v0, Lce/a$c;->b:Lce/a$c;

    iput-object v0, p3, Lce/a$a;->c:Lce/a$c;

    const-wide/16 v0, -0x1

    iput-wide v0, p3, Lce/a$a;->k:J

    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p3, Lce/a$a;->l:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance p1, Lce/a;

    invoke-direct {p1, p3}, Lce/a;-><init>(Lce/a$a;)V

    const-string p1, "The request yielded a \'null\' result while resolving."

    invoke-direct {p2, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p2
.end method


# virtual methods
.method public final a()Ljava/util/Set;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "TD;>;"
        }
    .end annotation

    sget-object v0, Lce/a$c;->b:Lce/a$c;

    iget-object v1, p0, Lje/d;->b:Lce/a$c;

    if-ne v1, v0, :cond_8

    const/4 v0, 0x0

    goto :goto_27

    :cond_8
    iget-object v0, p0, Lje/d;->g:Lje/b;

    if-nez v0, :cond_25

    new-instance v0, Lje/b;

    iget-object v2, p0, Lje/d;->a:Lce/b;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "Asking for "

    const-string v4, " yielded an error response "

    invoke-static {v3, v2, v4, v1}, La9/a;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lje/d;->g:Lje/b;

    :cond_25
    iget-object v0, p0, Lje/d;->g:Lje/b;

    :goto_27
    if-nez v0, :cond_2c

    iget-object v0, p0, Lje/d;->c:Ljava/util/Set;

    return-object v0

    :cond_2c
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Can not perform operation because the DNS resolution was unsuccessful"

    invoke-direct {v1, v2, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method public final toString()Ljava/lang/String;
    .registers 5

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-class v1, Lje/d;

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\nQuestion: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lje/d;->a:Lce/b;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "\nResponse Code: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lje/d;->b:Lce/a$c;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v2, 0xa

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    sget-object v3, Lce/a$c;->b:Lce/a$c;

    if-ne v1, v3, :cond_4b

    iget-boolean v1, p0, Lje/d;->d:Z

    if-eqz v1, :cond_34

    const-string v1, "Results verified via DNSSEC\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_34
    iget-object v1, p0, Lje/d;->e:Ljava/util/Set;

    if-eqz v1, :cond_44

    invoke-interface {v1}, Ljava/util/Set;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_44

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_44
    iget-object v1, p0, Lje/d;->f:Lce/a;

    iget-object v1, v1, Lce/a;->l:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    :cond_4b
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
