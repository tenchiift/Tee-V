###### Class gh.o (gh.o)
.class public final Lgh/o;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lpc/l;

.field public final synthetic b:I

.field public final synthetic c:I

.field public final synthetic d:Log/a0$a;


# direct methods
.method public constructor <init>(Lpc/l;IILog/a0$a;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lgh/o;->a:Lpc/l;

    iput p2, p0, Lgh/o;->b:I

    iput p3, p0, Lgh/o;->c:I

    iput-object p4, p0, Lgh/o;->d:Log/a0$a;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 8

    const-string v0, "\u0394 "

    :try_start_2
    iget-object v1, p0, Lgh/o;->a:Lpc/l;

    if-eqz v1, :cond_34

    iget v2, p0, Lgh/o;->b:I

    iget v3, p0, Lgh/o;->c:I

    if-lez v3, :cond_11

    const-string v4, "+"

    goto :goto_13

    :catch_f
    move-exception v0

    goto :goto_35

    :cond_11
    const-string v4, "-"

    :goto_13
    iget-object v5, p0, Lgh/o;->d:Log/a0$a;

    iget-object v5, v5, Log/a0$a;->d:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " channels  "

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_34
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_34} :catch_f

    :cond_34
    return-void

    :goto_35
    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method
