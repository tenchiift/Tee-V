###### Class zf.d (zf.d)
.class public final Lzf/d;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Z

.field public final synthetic b:Lpc/l;

.field public final synthetic c:Ljava/lang/String;

.field public final synthetic d:Lpc/p;

.field public final synthetic e:I


# direct methods
.method public constructor <init>(ZLpc/l;Ljava/lang/String;Lpc/p;I)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lzf/d;->a:Z

    iput-object p2, p0, Lzf/d;->b:Lpc/l;

    iput-object p3, p0, Lzf/d;->c:Ljava/lang/String;

    iput-object p4, p0, Lzf/d;->d:Lpc/p;

    iput p5, p0, Lzf/d;->e:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    :try_start_0
    iget-boolean v0, p0, Lzf/d;->a:Z
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_2} :catch_c

    iget-object v1, p0, Lzf/d;->c:Ljava/lang/String;

    if-eqz v0, :cond_e

    :try_start_6
    iget-object v0, p0, Lzf/d;->b:Lpc/l;

    invoke-interface {v0, v1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :catch_c
    move-exception v0

    goto :goto_1a

    :cond_e
    iget-object v0, p0, Lzf/d;->d:Lpc/p;

    iget v2, p0, Lzf/d;->e:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2, v1}, Lpc/p;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_19
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_19} :catch_c

    return-void

    :goto_1a
    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method
