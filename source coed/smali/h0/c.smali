###### Class h0.c (h0.c)
.class public final Lh0/c;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Landroid/app/Application;

.field public final synthetic b:Lh0/e$a;


# direct methods
.method public constructor <init>(Landroid/app/Application;Lh0/e$a;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lh0/c;->a:Landroid/app/Application;

    iput-object p2, p0, Lh0/c;->b:Lh0/e$a;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Lh0/c;->a:Landroid/app/Application;

    iget-object v1, p0, Lh0/c;->b:Lh0/e$a;

    invoke-virtual {v0, v1}, Landroid/app/Application;->unregisterActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    return-void
.end method
