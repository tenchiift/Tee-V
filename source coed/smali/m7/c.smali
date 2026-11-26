###### Class m7.c (m7.c)
.class public final Lm7/c;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic a:Lm7/b;


# direct methods
.method public constructor <init>(Lm7/b;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lm7/c;->a:Lm7/b;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 5

    check-cast p1, Landroid/widget/ImageView;

    iget-object p1, p0, Lm7/c;->a:Lm7/b;

    iget-object p1, p1, Lm7/b;->a:Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lj7/b;->c(Landroid/content/Context;)Lj7/b;

    move-result-object p1

    invoke-virtual {p1}, Lj7/b;->b()Lj7/g;

    move-result-object p1

    invoke-virtual {p1}, Lj7/g;->c()Lj7/c;

    move-result-object p1

    if-eqz p1, :cond_4d

    invoke-virtual {p1}, Lj7/f;->c()Z

    move-result v0

    if-nez v0, :cond_1f

    goto :goto_4d

    :cond_1f
    const/4 v0, 0x0

    const/4 v1, 0x1

    :try_start_21
    const-string v2, "Must be called from the main thread."

    invoke-static {v2}, Lt7/g;->b(Ljava/lang/String;)V

    iget-object v2, p1, Lj7/c;->h:Li7/c0;

    if-eqz v2, :cond_33

    invoke-virtual {v2}, Li7/c0;->g()V

    iget-boolean v2, v2, Li7/c0;->v:Z

    if-eqz v2, :cond_33

    const/4 v2, 0x1

    goto :goto_34

    :cond_33
    const/4 v2, 0x0

    :goto_34
    xor-int/2addr v2, v1

    invoke-virtual {p1, v2}, Lj7/c;->j(Z)V
    :try_end_38
    .catch Ljava/io/IOException; {:try_start_21 .. :try_end_38} :catch_3b
    .catch Ljava/lang/IllegalArgumentException; {:try_start_21 .. :try_end_38} :catch_39

    return-void

    :catch_39
    move-exception p1

    goto :goto_3c

    :catch_3b
    move-exception p1

    :goto_3c
    sget-object v2, Lm7/b;->h:Lo7/b;

    new-array v1, v1, [Ljava/lang/Object;

    aput-object p1, v1, v0

    iget-object p1, v2, Lo7/b;->a:Ljava/lang/String;

    const-string v0, "Unable to call CastSession.setMute(boolean)."

    invoke-virtual {v2, v0, v1}, Lo7/b;->d(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4d
    :goto_4d
    return-void
.end method
