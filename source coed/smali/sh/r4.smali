###### Class sh.r4 (sh.r4)
.class public final Lsh/r4;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lsh/q4;

.field public final synthetic b:Landroid/content/Intent;


# direct methods
.method public constructor <init>(Lsh/q4;Landroid/content/Intent;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/r4;->a:Lsh/q4;

    iput-object p2, p0, Lsh/r4;->b:Landroid/content/Intent;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    :try_start_0
    iget-object v0, p0, Lsh/r4;->a:Lsh/q4;

    invoke-virtual {v0}, Lsh/q4;->d()Landroid/speech/SpeechRecognizer;

    move-result-object v0

    iget-object v1, p0, Lsh/r4;->b:Landroid/content/Intent;

    invoke-virtual {v0, v1}, Landroid/speech/SpeechRecognizer;->startListening(Landroid/content/Intent;)V
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_b} :catch_c

    return-void

    :catch_c
    move-exception v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method
