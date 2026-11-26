###### Class sh.v2 (sh.v2)
.class public final Lsh/v2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lsh/r2;

.field public final synthetic b:Ljava/util/List;


# direct methods
.method public constructor <init>(Lsh/r2;Ljava/util/List;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/v2;->a:Lsh/r2;

    iput-object p2, p0, Lsh/v2;->b:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 10

    iget-object v0, p0, Lsh/v2;->b:Ljava/util/List;

    iget-object v1, p0, Lsh/v2;->a:Lsh/r2;

    iget-object v2, v1, Lsh/r2;->h:Lsh/r2$c;

    :try_start_6
    move-object v3, v0

    check-cast v3, Ljava/lang/Iterable;

    const-string v4, "; "

    const/4 v7, 0x0

    const/16 v8, 0x3e

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-static/range {v3 .. v8}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Lsh/r2$c;->d:Ljava/lang/String;

    iget-object v3, v2, Lsh/r2$c;->e:Landroid/widget/TextView;

    iget-object v2, v2, Lsh/r2$c;->d:Ljava/lang/String;

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Lsh/r2;->d(Ljava/util/List;Z)V
    :try_end_21
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_21} :catch_22

    return-void

    :catch_22
    move-exception v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method
