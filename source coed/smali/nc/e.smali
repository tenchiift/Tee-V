###### Class nc.e (nc.e)
.class public final Lnc/e;
.super Ljava/lang/Object;

# interfaces
.implements Lwc/h;


# instance fields
.field public final a:Ljava/io/BufferedReader;


# direct methods
.method public constructor <init>(Ljava/io/BufferedReader;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnc/e;->a:Ljava/io/BufferedReader;

    return-void
.end method


# virtual methods
.method public final iterator()Ljava/util/Iterator;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    new-instance v0, Lnc/e$a;

    invoke-direct {v0, p0}, Lnc/e$a;-><init>(Lnc/e;)V

    return-object v0
.end method

###### Class nc.e.a (nc.e$a)
.class public final Lnc/e$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Iterator;
.implements Lqc/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Iterator<",
        "Ljava/lang/String;",
        ">;",
        "Lqc/a;"
    }
.end annotation


# instance fields
.field public a:Ljava/lang/String;

.field public b:Z

.field public final synthetic c:Lnc/e;


# direct methods
.method public constructor <init>(Lnc/e;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnc/e$a;->c:Lnc/e;

    return-void
.end method


# virtual methods
.method public final hasNext()Z
    .registers 3

    iget-object v0, p0, Lnc/e$a;->a:Ljava/lang/String;

    const/4 v1, 0x1

    if-nez v0, :cond_17

    iget-boolean v0, p0, Lnc/e$a;->b:Z

    if-nez v0, :cond_17

    iget-object v0, p0, Lnc/e$a;->c:Lnc/e;

    iget-object v0, v0, Lnc/e;->a:Ljava/io/BufferedReader;

    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lnc/e$a;->a:Ljava/lang/String;

    if-nez v0, :cond_17

    iput-boolean v1, p0, Lnc/e$a;->b:Z

    :cond_17
    iget-object v0, p0, Lnc/e$a;->a:Ljava/lang/String;

    if-eqz v0, :cond_1c

    return v1

    :cond_1c
    const/4 v0, 0x0

    return v0
.end method

.method public final next()Ljava/lang/Object;
    .registers 3

    invoke-virtual {p0}, Lnc/e$a;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_c

    iget-object v0, p0, Lnc/e$a;->a:Ljava/lang/String;

    const/4 v1, 0x0

    iput-object v1, p0, Lnc/e$a;->a:Ljava/lang/String;

    return-object v0

    :cond_c
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
.end method

.method public final remove()V
    .registers 3

    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Operation is not supported for read-only collection"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
