###### Class ha.c (ha.c)
.class public final Lha/c;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lcom/huawei/opendevice/open/BaseWebActivity;


# direct methods
.method public constructor <init>(Lcom/huawei/opendevice/open/BaseWebActivity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lha/c;->a:Lcom/huawei/opendevice/open/BaseWebActivity;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    iget-object v0, p0, Lha/c;->a:Lcom/huawei/opendevice/open/BaseWebActivity;

    invoke-virtual {v0}, Lcom/huawei/opendevice/open/BaseWebActivity;->b()V

    return-void
.end method
