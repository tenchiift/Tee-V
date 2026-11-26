###### Class ob.a (ob.a)
.class public abstract Lob/a;
.super Ljava/lang/Object;


# instance fields
.field public final synthetic a:I

.field public final b:Landroid/content/Context;

.field public final c:Lkb/c;

.field public final d:Lcom/unity3d/scar/adapter/common/d;

.field public final e:Ljava/lang/Object;

.field public f:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;Lkb/c;Ljava/lang/Object;Lcom/unity3d/scar/adapter/common/d;I)V
    .registers 6

    iput p5, p0, Lob/a;->a:I

    iput-object p1, p0, Lob/a;->b:Landroid/content/Context;

    iput-object p2, p0, Lob/a;->c:Lkb/c;

    iput-object p3, p0, Lob/a;->e:Ljava/lang/Object;

    iput-object p4, p0, Lob/a;->d:Lcom/unity3d/scar/adapter/common/d;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Lkb/b;)V
    .registers 4

    iget v0, p0, Lob/a;->a:I

    packed-switch v0, :pswitch_data_38

    iget-object v0, p0, Lob/a;->e:Ljava/lang/Object;

    check-cast v0, Lrb/a;

    iget-object v1, p0, Lob/a;->c:Lkb/c;

    iget-object v1, v1, Lkb/c;->d:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lrb/a;->b(Ljava/lang/String;)Lcom/google/android/gms/ads/AdRequest;

    move-result-object v0

    if-eqz p1, :cond_1a

    iget-object p1, p0, Lob/a;->f:Ljava/lang/Object;

    check-cast p1, Lah/a;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :cond_1a
    invoke-virtual {p0, v0}, Lob/a;->b(Lcom/google/android/gms/ads/AdRequest;)V

    return-void

    :pswitch_1e
    iget-object v0, p0, Lob/a;->e:Ljava/lang/Object;

    check-cast v0, Lnb/a;

    iget-object v1, p0, Lob/a;->c:Lkb/c;

    iget-object v1, v1, Lkb/c;->d:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lnb/a;->b(Ljava/lang/String;)Lcom/google/android/gms/ads/AdRequest;

    move-result-object v0

    if-eqz p1, :cond_33

    iget-object p1, p0, Lob/a;->f:Ljava/lang/Object;

    check-cast p1, Ld7/j;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :cond_33
    invoke-virtual {p0, v0}, Lob/a;->b(Lcom/google/android/gms/ads/AdRequest;)V

    return-void

    nop

    :pswitch_data_38
    .packed-switch 0x0
        :pswitch_1e
    .end packed-switch
.end method

.method public abstract b(Lcom/google/android/gms/ads/AdRequest;)V
.end method
