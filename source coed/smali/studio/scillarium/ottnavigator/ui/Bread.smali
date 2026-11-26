###### Class studio.scillarium.ottnavigator.ui.Bread (studio.scillarium.ottnavigator.ui.Bread)
.class public final Lstudio/scillarium/ottnavigator/ui/Bread;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/io/Serializable;
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lstudio/scillarium/ottnavigator/ui/Bread;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lstudio/scillarium/ottnavigator/ui/Bread$a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lstudio/scillarium/ottnavigator/ui/Bread;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/ui/Bread;->a:Ljava/lang/String;

    iput-object p2, p0, Lstudio/scillarium/ottnavigator/ui/Bread;->b:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final G()Lng/c;
    .registers 5

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->e:Lah/i0;

    const/4 v1, 0x0

    const/4 v2, 0x2

    iget-object v3, p0, Lstudio/scillarium/ottnavigator/ui/Bread;->a:Ljava/lang/String;

    invoke-static {v0, v3, v1, v2}, Lah/i0;->g(Lah/i0;Ljava/lang/String;Ljava/lang/String;I)Lng/c;

    move-result-object v0

    return-object v0
.end method

.method public final describeContents()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 6

    const-string v0, "/"

    const-string v1, "}"

    const-string v2, "Bread{"

    iget-object v3, p0, Lstudio/scillarium/ottnavigator/ui/Bread;->a:Ljava/lang/String;

    iget-object v4, p0, Lstudio/scillarium/ottnavigator/ui/Bread;->b:Ljava/lang/String;

    invoke-static {v2, v3, v0, v4, v1}, Landroidx/mediarouter/media/x;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .registers 3

    iget-object p2, p0, Lstudio/scillarium/ottnavigator/ui/Bread;->a:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object p2, p0, Lstudio/scillarium/ottnavigator/ui/Bread;->b:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return-void
.end method

###### Class studio.scillarium.ottnavigator.ui.Bread.a (studio.scillarium.ottnavigator.ui.Bread$a)
.class public final Lstudio/scillarium/ottnavigator/ui/Bread$a;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Lstudio/scillarium/ottnavigator/ui/Bread;",
        ">;"
    }
.end annotation


# virtual methods
.method public final createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 4

    new-instance v0, Lstudio/scillarium/ottnavigator/ui/Bread;

    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Lstudio/scillarium/ottnavigator/ui/Bread;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public final newArray(I)[Ljava/lang/Object;
    .registers 2

    new-array p1, p1, [Lstudio/scillarium/ottnavigator/ui/Bread;

    return-object p1
.end method

###### Class studio.scillarium.ottnavigator.ui.Bread.b (studio.scillarium.ottnavigator.ui.Bread$b)
.class public final Lstudio/scillarium/ottnavigator/ui/Bread$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation


# direct methods
.method public static a(Lng/e;Lstudio/scillarium/ottnavigator/ui/Bread;)Lstudio/scillarium/ottnavigator/ui/Bread;
    .registers 5

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->i:Lah/v1;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p0}, Lah/v1;->h(Lng/e;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2e

    if-eqz p1, :cond_16

    iget-object p1, p1, Lstudio/scillarium/ottnavigator/ui/Bread;->a:Ljava/lang/String;

    goto :goto_17

    :cond_16
    move-object p1, v1

    :goto_17
    sget-object v0, Lng/b;->a:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lng/c;

    iget-object v2, v2, Lng/c;->c:Ljava/lang/String;

    invoke-static {p1, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2e

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lng/c;

    goto :goto_30

    :cond_2e
    iget-object p1, p0, Lng/e;->f:Lng/c;

    :goto_30
    new-instance v0, Lstudio/scillarium/ottnavigator/ui/Bread;

    if-eqz p1, :cond_37

    iget-object v1, p1, Lng/c;->c:Ljava/lang/String;

    goto :goto_3d

    :cond_37
    iget-object p1, p0, Lng/e;->f:Lng/c;

    if-eqz p1, :cond_3d

    iget-object v1, p1, Lng/c;->c:Ljava/lang/String;

    :cond_3d
    :goto_3d
    iget-object p0, p0, Lng/e;->a:Ljava/lang/String;

    invoke-direct {v0, v1, p0}, Lstudio/scillarium/ottnavigator/ui/Bread;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method
