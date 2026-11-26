###### Class c.b (c.b)
.class public interface abstract Lc/b;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/os/IInterface;


# static fields
.field public static final z:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    const/16 v0, 0x24

    const/16 v1, 0x2e

    const-string v2, "android$support$customtabs$trusted$ITrustedWebActivityService"

    invoke-virtual {v2, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lc/b;->z:Ljava/lang/String;

    return-void
.end method

###### Class c.b.a (c.b$a)
.class public abstract Lc/b$a;
.super Landroid/os/Binder;

# interfaces
.implements Lc/b;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "a"
.end annotation


# virtual methods
.method public final asBinder()Landroid/os/IBinder;
    .registers 1

    return-object p0
.end method

.method public final onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    sget-object v0, Lc/b;->z:Ljava/lang/String;

    const/4 v1, 0x1

    if-lt p1, v1, :cond_d

    const v2, 0xffffff

    if-gt p1, v2, :cond_d

    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    :cond_d
    const v2, 0x5f4e5446

    if-ne p1, v2, :cond_16

    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v1

    :cond_16
    const-string v0, "TrustedWebActivityService has not been properly initialized. Did onCreate() call super.onCreate()?"

    const/4 v2, 0x0

    const-string v3, "android.support.customtabs.trusted.PLATFORM_ID"

    const-string v4, "android.support.customtabs.trusted.PLATFORM_TAG"

    const-string v5, "android.support.customtabs.trusted.NOTIFICATION_SUCCESS"

    const/16 v6, 0x1a

    const-string v7, "android.support.customtabs.trusted.CHANNEL_NAME"

    const/4 v8, 0x0

    packed-switch p1, :pswitch_data_1dc

    :pswitch_27
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p1

    return p1

    :pswitch_2c
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    sget-object p1, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p4

    if-eqz p4, :cond_3b

    invoke-interface {p1, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v2

    :cond_3b
    check-cast v2, Landroid/os/Bundle;

    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p1

    move-object p2, p0

    check-cast p2, Landroidx/browser/trusted/TrustedWebActivityService$a;

    invoke-virtual {p2}, Landroidx/browser/trusted/TrustedWebActivityService$a;->U0()V

    if-nez p1, :cond_4a

    goto :goto_58

    :cond_4a
    sget-object p2, Lc/a;->y:Ljava/lang/String;

    invoke-interface {p1, p2}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object p1

    if-eqz p1, :cond_58

    instance-of p2, p1, Lc/a;

    if-eqz p2, :cond_58

    check-cast p1, Lc/a;

    :cond_58
    :goto_58
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    invoke-virtual {p3, v8}, Landroid/os/Parcel;->writeInt(I)V

    return v1

    :pswitch_5f
    move-object p1, p0

    check-cast p1, Landroidx/browser/trusted/TrustedWebActivityService$a;

    invoke-virtual {p1}, Landroidx/browser/trusted/TrustedWebActivityService$a;->U0()V

    iget-object p1, p1, Landroidx/browser/trusted/TrustedWebActivityService$a;->a:Landroidx/browser/trusted/TrustedWebActivityService;

    invoke-virtual {p1}, Landroidx/browser/trusted/TrustedWebActivityService;->c()I

    move-result p2

    new-instance p4, Landroid/os/Bundle;

    invoke-direct {p4}, Landroid/os/Bundle;-><init>()V

    const/4 v0, -0x1

    if-ne p2, v0, :cond_74

    goto :goto_81

    :cond_74
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-static {p1, p2}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object p1

    const-string p2, "android.support.customtabs.trusted.SMALL_ICON_BITMAP"

    invoke-virtual {p4, p2, p1}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    :goto_81
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeInt(I)V

    invoke-virtual {p4, p3, v1}, Landroid/os/Bundle;->writeToParcel(Landroid/os/Parcel;I)V

    return v1

    :pswitch_8b
    sget-object p1, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p4

    if-eqz p4, :cond_97

    invoke-interface {p1, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v2

    :cond_97
    check-cast v2, Landroid/os/Bundle;

    move-object p1, p0

    check-cast p1, Landroidx/browser/trusted/TrustedWebActivityService$a;

    invoke-virtual {p1}, Landroidx/browser/trusted/TrustedWebActivityService$a;->U0()V

    invoke-static {v2, v7}, Landroidx/lifecycle/s;->i(Landroid/os/Bundle;Ljava/lang/String;)V

    invoke-virtual {v2, v7}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    iget-object p1, p1, Landroidx/browser/trusted/TrustedWebActivityService$a;->a:Landroidx/browser/trusted/TrustedWebActivityService;

    iget-object p4, p1, Landroidx/browser/trusted/TrustedWebActivityService;->a:Landroid/app/NotificationManager;

    if-eqz p4, :cond_da

    new-instance p4, Lh0/q;

    invoke-direct {p4, p1}, Lh0/q;-><init>(Landroid/content/Context;)V

    invoke-virtual {p4}, Lh0/q;->a()Z

    move-result p4

    if-nez p4, :cond_b8

    goto :goto_c8

    :cond_b8
    sget p4, Landroid/os/Build$VERSION;->SDK_INT:I

    if-ge p4, v6, :cond_be

    const/4 v8, 0x1

    goto :goto_c8

    :cond_be
    iget-object p1, p1, Landroidx/browser/trusted/TrustedWebActivityService;->a:Landroid/app/NotificationManager;

    invoke-static {p2}, Landroidx/browser/trusted/TrustedWebActivityService;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lt/b;->b(Landroid/app/NotificationManager;Ljava/lang/String;)Z

    move-result v8

    :goto_c8
    new-instance p1, Landroid/os/Bundle;

    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    invoke-virtual {p1, v5, v8}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeInt(I)V

    invoke-virtual {p1, p3, v1}, Landroid/os/Bundle;->writeToParcel(Landroid/os/Parcel;I)V

    return v1

    :cond_da
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_e0
    move-object p1, p0

    check-cast p1, Landroidx/browser/trusted/TrustedWebActivityService$a;

    invoke-virtual {p1}, Landroidx/browser/trusted/TrustedWebActivityService$a;->U0()V

    iget-object p1, p1, Landroidx/browser/trusted/TrustedWebActivityService$a;->a:Landroidx/browser/trusted/TrustedWebActivityService;

    iget-object p1, p1, Landroidx/browser/trusted/TrustedWebActivityService;->a:Landroid/app/NotificationManager;

    if-eqz p1, :cond_112

    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p4, 0x17

    if-lt p2, p4, :cond_10a

    invoke-static {p1}, Lt/a;->a(Landroid/app/NotificationManager;)[Landroid/os/Parcelable;

    move-result-object p1

    new-instance p2, Landroid/os/Bundle;

    invoke-direct {p2}, Landroid/os/Bundle;-><init>()V

    const-string p4, "android.support.customtabs.trusted.ACTIVE_NOTIFICATIONS"

    invoke-virtual {p2, p4, p1}, Landroid/os/Bundle;->putParcelableArray(Ljava/lang/String;[Landroid/os/Parcelable;)V

    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeInt(I)V

    invoke-virtual {p2, p3, v1}, Landroid/os/Bundle;->writeToParcel(Landroid/os/Parcel;I)V

    return v1

    :cond_10a
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "onGetActiveNotifications cannot be called pre-M."

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_112
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_118
    move-object p1, p0

    check-cast p1, Landroidx/browser/trusted/TrustedWebActivityService$a;

    invoke-virtual {p1}, Landroidx/browser/trusted/TrustedWebActivityService$a;->U0()V

    iget-object p1, p1, Landroidx/browser/trusted/TrustedWebActivityService$a;->a:Landroidx/browser/trusted/TrustedWebActivityService;

    invoke-virtual {p1}, Landroidx/browser/trusted/TrustedWebActivityService;->c()I

    move-result p1

    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    return v1

    :pswitch_12b
    sget-object p1, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p4

    if-eqz p4, :cond_137

    invoke-interface {p1, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v2

    :cond_137
    check-cast v2, Landroid/os/Bundle;

    move-object p1, p0

    check-cast p1, Landroidx/browser/trusted/TrustedWebActivityService$a;

    invoke-virtual {p1}, Landroidx/browser/trusted/TrustedWebActivityService$a;->U0()V

    invoke-static {v2, v4}, Landroidx/lifecycle/s;->i(Landroid/os/Bundle;Ljava/lang/String;)V

    invoke-static {v2, v3}, Landroidx/lifecycle/s;->i(Landroid/os/Bundle;Ljava/lang/String;)V

    invoke-virtual {v2, v4}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v2, v3}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;)I

    move-result p4

    iget-object p1, p1, Landroidx/browser/trusted/TrustedWebActivityService$a;->a:Landroidx/browser/trusted/TrustedWebActivityService;

    iget-object p1, p1, Landroidx/browser/trusted/TrustedWebActivityService;->a:Landroid/app/NotificationManager;

    if-eqz p1, :cond_15a

    invoke-virtual {p1, p2, p4}, Landroid/app/NotificationManager;->cancel(Ljava/lang/String;I)V

    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    :cond_15a
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_160
    sget-object p1, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p4

    if-eqz p4, :cond_16c

    invoke-interface {p1, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v2

    :cond_16c
    check-cast v2, Landroid/os/Bundle;

    move-object p1, p0

    check-cast p1, Landroidx/browser/trusted/TrustedWebActivityService$a;

    invoke-virtual {p1}, Landroidx/browser/trusted/TrustedWebActivityService$a;->U0()V

    invoke-static {v2, v4}, Landroidx/lifecycle/s;->i(Landroid/os/Bundle;Ljava/lang/String;)V

    invoke-static {v2, v3}, Landroidx/lifecycle/s;->i(Landroid/os/Bundle;Ljava/lang/String;)V

    const-string p2, "android.support.customtabs.trusted.NOTIFICATION"

    invoke-static {v2, p2}, Landroidx/lifecycle/s;->i(Landroid/os/Bundle;Ljava/lang/String;)V

    invoke-static {v2, v7}, Landroidx/lifecycle/s;->i(Landroid/os/Bundle;Ljava/lang/String;)V

    invoke-virtual {v2, v4}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {v2, v3}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v2, p2}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p2

    check-cast p2, Landroid/app/Notification;

    invoke-virtual {v2, v7}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget-object p1, p1, Landroidx/browser/trusted/TrustedWebActivityService$a;->a:Landroidx/browser/trusted/TrustedWebActivityService;

    iget-object v4, p1, Landroidx/browser/trusted/TrustedWebActivityService;->a:Landroid/app/NotificationManager;

    if-eqz v4, :cond_1d5

    new-instance v0, Lh0/q;

    invoke-direct {v0, p1}, Lh0/q;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0}, Lh0/q;->a()Z

    move-result v0

    if-nez v0, :cond_1a6

    goto :goto_1c3

    :cond_1a6
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v0, v6, :cond_1bd

    invoke-static {v2}, Landroidx/browser/trusted/TrustedWebActivityService;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v4, p1, Landroidx/browser/trusted/TrustedWebActivityService;->a:Landroid/app/NotificationManager;

    invoke-static {p1, v4, p2, v0, v2}, Lt/b;->a(Landroidx/browser/trusted/TrustedWebActivityService;Landroid/app/NotificationManager;Landroid/app/Notification;Ljava/lang/String;Ljava/lang/String;)Landroid/app/Notification;

    move-result-object p2

    iget-object v2, p1, Landroidx/browser/trusted/TrustedWebActivityService;->a:Landroid/app/NotificationManager;

    invoke-static {v2, v0}, Lt/b;->b(Landroid/app/NotificationManager;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1bd

    goto :goto_1c3

    :cond_1bd
    iget-object p1, p1, Landroidx/browser/trusted/TrustedWebActivityService;->a:Landroid/app/NotificationManager;

    invoke-virtual {p1, p4, v3, p2}, Landroid/app/NotificationManager;->notify(Ljava/lang/String;ILandroid/app/Notification;)V

    const/4 v8, 0x1

    :goto_1c3
    new-instance p1, Landroid/os/Bundle;

    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    invoke-virtual {p1, v5, v8}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeInt(I)V

    invoke-virtual {p1, p3, v1}, Landroid/os/Bundle;->writeToParcel(Landroid/os/Parcel;I)V

    return v1

    :cond_1d5
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    nop

    :pswitch_data_1dc
    .packed-switch 0x2
        :pswitch_160
        :pswitch_12b
        :pswitch_118
        :pswitch_e0
        :pswitch_8b
        :pswitch_5f
        :pswitch_27
        :pswitch_2c
    .end packed-switch
.end method
