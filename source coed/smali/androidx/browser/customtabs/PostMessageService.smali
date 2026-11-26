###### Class androidx.browser.customtabs.PostMessageService (androidx.browser.customtabs.PostMessageService)
.class public Landroidx/browser/customtabs/PostMessageService;
.super Landroid/app/Service;


# instance fields
.field public final a:Landroidx/browser/customtabs/PostMessageService$a;


# direct methods
.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    new-instance v0, Landroidx/browser/customtabs/PostMessageService$a;

    invoke-direct {v0}, Landroid/os/Binder;-><init>()V

    sget-object v1, Lb/f;->x:Ljava/lang/String;

    invoke-virtual {v0, v0, v1}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    iput-object v0, p0, Landroidx/browser/customtabs/PostMessageService;->a:Landroidx/browser/customtabs/PostMessageService$a;

    return-void
.end method


# virtual methods
.method public final onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .registers 2

    iget-object p1, p0, Landroidx/browser/customtabs/PostMessageService;->a:Landroidx/browser/customtabs/PostMessageService$a;

    return-object p1
.end method

###### Class androidx.browser.customtabs.PostMessageService.a (androidx.browser.customtabs.PostMessageService$a)
.class public final Landroidx/browser/customtabs/PostMessageService$a;
.super Lb/f$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation
