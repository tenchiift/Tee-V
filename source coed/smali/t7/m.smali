###### Class t7.m (t7.m)
.class public final Lt7/m;
.super Lt7/o;


# instance fields
.field public final synthetic a:Landroid/content/Intent;

.field public final synthetic b:Lcom/google/android/gms/common/api/GoogleApiActivity;


# direct methods
.method public constructor <init>(Landroid/content/Intent;Lcom/google/android/gms/common/api/GoogleApiActivity;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lt7/m;->a:Landroid/content/Intent;

    iput-object p2, p0, Lt7/m;->b:Lcom/google/android/gms/common/api/GoogleApiActivity;

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 4

    iget-object v0, p0, Lt7/m;->a:Landroid/content/Intent;

    if-eqz v0, :cond_a

    iget-object v1, p0, Lt7/m;->b:Lcom/google/android/gms/common/api/GoogleApiActivity;

    const/4 v2, 0x2

    invoke-virtual {v1, v0, v2}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V

    :cond_a
    return-void
.end method
