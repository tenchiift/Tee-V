###### Class androidx.appcompat.app.AppLocalesMetadataHolderService (androidx.appcompat.app.AppLocalesMetadataHolderService)
.class public final Landroidx/appcompat/app/AppLocalesMetadataHolderService;
.super Landroid/app/Service;


# static fields
.field public static final synthetic a:I


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    return-void
.end method


# virtual methods
.method public final onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .registers 2

    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method

###### Class androidx.appcompat.app.AppLocalesMetadataHolderService.a (androidx.appcompat.app.AppLocalesMetadataHolderService$a)
.class public final Landroidx/appcompat/app/AppLocalesMetadataHolderService$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# direct methods
.method public static a()I
    .registers 1

    const/16 v0, 0x200

    return v0
.end method
