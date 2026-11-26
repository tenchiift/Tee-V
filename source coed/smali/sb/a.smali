###### Class sb.a (sb.a)
.class public final Lsb/a;
.super Lob/a;


# instance fields
.field public final g:Landroid/widget/RelativeLayout;

.field public final h:I

.field public final i:I

.field public final j:Lcom/google/android/gms/ads/AdView;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/widget/RelativeLayout;Lrb/a;Lkb/c;IILcom/unity3d/scar/adapter/common/d;)V
    .registers 14

    const/4 v5, 0x1

    move-object v0, p0

    move-object v1, p1

    move-object v3, p3

    move-object v2, p4

    move-object v4, p7

    invoke-direct/range {v0 .. v5}, Lob/a;-><init>(Landroid/content/Context;Lkb/c;Ljava/lang/Object;Lcom/unity3d/scar/adapter/common/d;I)V

    iput-object p2, v0, Lsb/a;->g:Landroid/widget/RelativeLayout;

    iput p5, v0, Lsb/a;->h:I

    iput p6, v0, Lsb/a;->i:I

    new-instance p1, Lcom/google/android/gms/ads/AdView;

    invoke-direct {p1, v1}, Lcom/google/android/gms/ads/AdView;-><init>(Landroid/content/Context;)V

    iput-object p1, v0, Lsb/a;->j:Lcom/google/android/gms/ads/AdView;

    new-instance p1, Lsb/b;

    invoke-direct {p1}, Lsb/b;-><init>()V

    iput-object p1, v0, Lob/a;->f:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final b(Lcom/google/android/gms/ads/AdRequest;)V
    .registers 6

    iget-object v0, p0, Lsb/a;->g:Landroid/widget/RelativeLayout;

    if-eqz v0, :cond_34

    iget-object v1, p0, Lsb/a;->j:Lcom/google/android/gms/ads/AdView;

    if-eqz v1, :cond_34

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    iget-object v0, p0, Lsb/a;->j:Lcom/google/android/gms/ads/AdView;

    new-instance v1, Lcom/google/android/gms/ads/AdSize;

    iget v2, p0, Lsb/a;->h:I

    iget v3, p0, Lsb/a;->i:I

    invoke-direct {v1, v2, v3}, Lcom/google/android/gms/ads/AdSize;-><init>(II)V

    invoke-virtual {v0, v1}, Lcom/google/android/gms/ads/AdView;->setAdSize(Lcom/google/android/gms/ads/AdSize;)V

    iget-object v0, p0, Lsb/a;->j:Lcom/google/android/gms/ads/AdView;

    iget-object v1, p0, Lob/a;->c:Lkb/c;

    iget-object v1, v1, Lkb/c;->c:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/google/android/gms/ads/AdView;->setAdUnitId(Ljava/lang/String;)V

    iget-object v0, p0, Lsb/a;->j:Lcom/google/android/gms/ads/AdView;

    iget-object v1, p0, Lob/a;->f:Ljava/lang/Object;

    check-cast v1, Lah/a;

    check-cast v1, Lsb/b;

    iget-object v1, v1, Lsb/b;->a:Lsb/b$a;

    invoke-virtual {v0, v1}, Lcom/google/android/gms/ads/AdView;->setAdListener(Lcom/google/android/gms/ads/AdListener;)V

    iget-object v0, p0, Lsb/a;->j:Lcom/google/android/gms/ads/AdView;

    invoke-static {}, Lcom/TryRoom;->DianePie()V

    :cond_34
    return-void
.end method
