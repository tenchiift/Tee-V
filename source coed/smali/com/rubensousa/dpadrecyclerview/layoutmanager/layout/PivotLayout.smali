###### Class com.rubensousa.dpadrecyclerview.layoutmanager.layout.PivotLayout (com.rubensousa.dpadrecyclerview.layoutmanager.layout.PivotLayout)
.class public final Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout;
.super Ljava/lang/Object;


# instance fields
.field public final a:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

.field public final b:Lbb/b;

.field public final c:Lab/c;

.field public final d:Lab/e;

.field public final e:Lhb/b;

.field public final f:Ldb/b;

.field public final g:Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout$a;

.field public final h:Ljava/util/ArrayList;

.field public i:Ldb/h;

.field public final j:Ljava/util/ArrayList;

.field public k:Ljava/lang/Integer;

.field public l:Z


# direct methods
.method public constructor <init>(Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;Lbb/b;Lab/c;Lab/e;Lhb/b;Ldb/b;)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout;->a:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    iput-object p2, p0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout;->b:Lbb/b;

    iput-object p3, p0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout;->c:Lab/c;

    iput-object p4, p0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout;->d:Lab/e;

    iput-object p5, p0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout;->e:Lhb/b;

    iput-object p6, p0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout;->f:Ldb/b;

    new-instance p4, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout$a;

    invoke-direct {p4, p0}, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout$a;-><init>(Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout;)V

    iput-object p4, p0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout;->g:Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout$a;

    new-instance p5, Ljava/util/ArrayList;

    invoke-direct {p5}, Ljava/util/ArrayList;-><init>()V

    iput-object p5, p0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout;->h:Ljava/util/ArrayList;

    iget p3, p3, Lab/c;->b:I

    const/4 p5, 0x1

    if-le p3, p5, :cond_28

    new-instance p3, Leb/a;

    invoke-direct {p3, p1, p6, p2, p4}, Leb/a;-><init>(Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;Ldb/b;Lbb/b;Ldb/f;)V

    goto :goto_2d

    :cond_28
    new-instance p3, Lfb/a;

    invoke-direct {p3, p1, p6, p2, p4}, Lfb/a;-><init>(Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;Ldb/b;Lbb/b;Ldb/f;)V

    :goto_2d
    iput-object p3, p0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout;->i:Ldb/h;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout;->j:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public final a(Landroid/os/Parcelable;)V
    .registers 7

    instance-of v0, p1, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout$SavedState;

    if-eqz v0, :cond_2b

    check-cast p1, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout$SavedState;

    iget v0, p1, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout$SavedState;->a:I

    const/4 v1, 0x0

    iget-object v2, p0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout;->d:Lab/e;

    invoke-virtual {v2, v0, v1}, Lab/e;->f(II)Z

    iget-boolean v1, p1, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout$SavedState;->b:Z

    iget-boolean v3, p1, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout$SavedState;->c:Z

    iget-object v4, p0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout;->f:Ldb/b;

    iput-boolean v1, v4, Ldb/b;->j:Z

    iput-boolean v3, v4, Ldb/b;->i:Z

    iget-object v1, v4, Ldb/b;->b:Lab/c;

    iget-object p1, p1, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout$SavedState;->d:Lza/a;

    iput-object p1, v1, Lab/c;->d:Lza/a;

    sget-object p1, Lza/a;->a:Lza/a;

    const/4 p1, -0x1

    if-eq v0, p1, :cond_2b

    const/4 p1, 0x1

    iput-boolean p1, v2, Lab/e;->h:Z

    iget-object p1, p0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout;->a:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView$o;->A0()V

    :cond_2b
    return-void
.end method

.method public final b()Landroid/os/Parcelable;
    .registers 6

    new-instance v0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout$SavedState;

    iget-object v1, p0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout;->d:Lab/e;

    iget v1, v1, Lab/e;->d:I

    iget-object v2, p0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout;->f:Ldb/b;

    iget-boolean v3, v2, Ldb/b;->j:Z

    iget-boolean v4, v2, Ldb/b;->i:Z

    iget-object v2, v2, Ldb/b;->b:Lab/c;

    iget-object v2, v2, Lab/c;->d:Lza/a;

    invoke-direct {v0, v1, v3, v4, v2}, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout$SavedState;-><init>(IZZLza/a;)V

    return-object v0
.end method

.method public final c()V
    .registers 5

    iget-object v0, p0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout;->i:Ldb/h;

    iget-object v1, v0, Ldb/h;->a:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    invoke-virtual {v1}, Landroidx/recyclerview/widget/RecyclerView$o;->w()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    :goto_a
    if-ltz v2, :cond_14

    iget-object v3, v1, Landroidx/recyclerview/widget/RecyclerView$o;->a:Landroidx/recyclerview/widget/d;

    invoke-virtual {v3, v2}, Landroidx/recyclerview/widget/d;->j(I)V

    add-int/lit8 v2, v2, -0x1

    goto :goto_a

    :cond_14
    iget-object v0, v0, Ldb/h;->h:Ldb/d;

    invoke-virtual {v0}, Ldb/d;->a()V

    return-void
.end method

.method public final d(ILandroidx/recyclerview/widget/RecyclerView$v;Landroidx/recyclerview/widget/RecyclerView$z;)I
    .registers 8

    invoke-virtual {p3}, Landroidx/recyclerview/widget/RecyclerView$z;->b()I

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_4d

    if-eqz p1, :cond_4d

    iget-object v0, p0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout;->c:Lab/c;

    iget-boolean v0, v0, Lab/c;->s:Z

    if-nez v0, :cond_10

    goto :goto_4d

    :cond_10
    iget-object v0, p0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout;->b:Lbb/b;

    iget-object v0, v0, Lbb/b;->e:Lbb/c;

    iget v2, v0, Lbb/c;->b:I

    iget v0, v0, Lbb/c;->a:I

    if-lez p1, :cond_31

    invoke-static {v2}, Lbb/c;->c(I)Z

    move-result v0

    if-eqz v0, :cond_21

    goto :goto_46

    :cond_21
    invoke-static {p1}, Ljava/lang/Integer;->signum(I)I

    move-result v0

    invoke-static {v2}, Ljava/lang/Integer;->signum(I)I

    move-result v3

    if-eq v0, v3, :cond_2d

    :goto_2b
    const/4 p1, 0x0

    goto :goto_46

    :cond_2d
    if-le p1, v2, :cond_46

    move p1, v2

    goto :goto_46

    :cond_31
    invoke-static {p1}, Ljava/lang/Integer;->signum(I)I

    move-result v2

    invoke-static {v0}, Ljava/lang/Integer;->signum(I)I

    move-result v3

    if-eq v2, v3, :cond_3c

    goto :goto_2b

    :cond_3c
    invoke-static {v0}, Lbb/c;->c(I)Z

    move-result v1

    if-eqz v1, :cond_43

    goto :goto_46

    :cond_43
    if-ge p1, v0, :cond_46

    move p1, v0

    :cond_46
    :goto_46
    iget-object v0, p0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout;->i:Ldb/h;

    const/4 v1, 0x1

    invoke-virtual {v0, p1, p2, p3, v1}, Ldb/h;->j(ILandroidx/recyclerview/widget/RecyclerView$v;Landroidx/recyclerview/widget/RecyclerView$z;Z)V

    return p1

    :cond_4d
    :goto_4d
    return v1
.end method

###### Class com.rubensousa.dpadrecyclerview.layoutmanager.layout.PivotLayout.SavedState (com.rubensousa.dpadrecyclerview.layoutmanager.layout.PivotLayout$SavedState)
.class final Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout$SavedState;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "SavedState"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout$SavedState$a;
    }
.end annotation


# static fields
.field public static final CREATOR:Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout$SavedState$a;


# instance fields
.field public final a:I

.field public final b:Z

.field public final c:Z

.field public final d:Lza/a;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout$SavedState$a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout$SavedState;->CREATOR:Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout$SavedState$a;

    return-void
.end method

.method public constructor <init>(IZZLza/a;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout$SavedState;->a:I

    iput-boolean p2, p0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout$SavedState;->b:Z

    iput-boolean p3, p0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout$SavedState;->c:Z

    iput-object p4, p0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout$SavedState;->d:Lza/a;

    return-void
.end method


# virtual methods
.method public final describeContents()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout$SavedState;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout$SavedState;

    iget v1, p0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout$SavedState;->a:I

    iget v3, p1, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout$SavedState;->a:I

    if-eq v1, v3, :cond_13

    return v2

    :cond_13
    iget-boolean v1, p0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout$SavedState;->b:Z

    iget-boolean v3, p1, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout$SavedState;->b:Z

    if-eq v1, v3, :cond_1a

    return v2

    :cond_1a
    iget-boolean v1, p0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout$SavedState;->c:Z

    iget-boolean v3, p1, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout$SavedState;->c:Z

    if-eq v1, v3, :cond_21

    return v2

    :cond_21
    iget-object v1, p0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout$SavedState;->d:Lza/a;

    iget-object p1, p1, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout$SavedState;->d:Lza/a;

    if-eq v1, p1, :cond_28

    return v2

    :cond_28
    return v0
.end method

.method public final hashCode()I
    .registers 5

    iget v0, p0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout$SavedState;->a:I

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v1, p0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout$SavedState;->b:Z

    const/16 v2, 0x4d5

    const/16 v3, 0x4cf

    if-eqz v1, :cond_f

    const/16 v1, 0x4cf

    goto :goto_11

    :cond_f
    const/16 v1, 0x4d5

    :goto_11
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v1, p0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout$SavedState;->c:Z

    if-eqz v1, :cond_1a

    const/16 v2, 0x4cf

    :cond_1a
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout$SavedState;->d:Lza/a;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    return v1
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "SavedState(selectedPosition="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout$SavedState;->a:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", isLoopingStart="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout$SavedState;->b:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", isLoopingAllowed="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout$SavedState;->c:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", loopDirection="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout$SavedState;->d:Lza/a;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .registers 3

    iget p2, p0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout$SavedState;->a:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    iget-boolean p2, p0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout$SavedState;->b:Z

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByte(B)V

    iget-boolean p2, p0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout$SavedState;->c:Z

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByte(B)V

    iget-object p2, p0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout$SavedState;->d:Lza/a;

    invoke-virtual {p2}, Ljava/lang/Enum;->ordinal()I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    return-void
.end method

###### Class com.rubensousa.dpadrecyclerview.layoutmanager.layout.PivotLayout.SavedState.a (com.rubensousa.dpadrecyclerview.layoutmanager.layout.PivotLayout$SavedState$a)
.class public final Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout$SavedState$a;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout$SavedState;",
        ">;"
    }
.end annotation


# virtual methods
.method public final createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 8

    new-instance v0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout$SavedState;

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-ne v2, v4, :cond_10

    const/4 v2, 0x1

    goto :goto_11

    :cond_10
    const/4 v2, 0x0

    :goto_11
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v5

    if-ne v5, v4, :cond_18

    const/4 v3, 0x1

    :cond_18
    sget-object v4, Lza/a;->d:Ljc/a;

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result p1

    invoke-virtual {v4, p1}, Ljc/a;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lza/a;

    invoke-direct {v0, v1, v2, v3, p1}, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout$SavedState;-><init>(IZZLza/a;)V

    return-object v0
.end method

.method public final newArray(I)[Ljava/lang/Object;
    .registers 2

    new-array p1, p1, [Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout$SavedState;

    return-object p1
.end method

###### Class com.rubensousa.dpadrecyclerview.layoutmanager.layout.PivotLayout.a (com.rubensousa.dpadrecyclerview.layoutmanager.layout.PivotLayout$a)
.class public final Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout$a;
.super Ljava/lang/Object;

# interfaces
.implements Ldb/f;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "a"
.end annotation


# instance fields
.field public final synthetic a:Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout;


# direct methods
.method public constructor <init>(Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout$a;->a:Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout;

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 7

    iget-object v0, p0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout$a;->a:Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout;

    iget-object v0, v0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout;->e:Lhb/b;

    iget-object v0, v0, Lhb/b;->k:Lhb/f;

    if-eqz v0, :cond_38

    iget-object v1, v0, Lhb/f;->v:Lhb/f$a;

    iget-object v2, v0, Lhb/f;->t:Lab/e;

    iget-object v3, v0, Lhb/a;->q:Ldb/b;

    iget-object v3, v3, Ldb/b;->b:Lab/c;

    iget v3, v3, Lab/c;->b:I

    const/4 v4, 0x1

    if-le v3, v4, :cond_38

    iget v3, v2, Lab/e;->d:I

    iget-object v5, v0, Lhb/f;->s:Lcb/i;

    invoke-virtual {v0, v3, v5, v4}, Lhb/f;->o(ILcb/i;Z)Landroid/view/View;

    move-result-object v3

    if-eqz v3, :cond_29

    invoke-static {v3}, Ldb/b;->b(Landroid/view/View;)I

    move-result v4

    invoke-interface {v1, v4}, Lhb/f$a;->c(I)V

    invoke-interface {v1, v3}, Lhb/f$a;->d(Landroid/view/View;)V

    :cond_29
    iget-object v1, v0, Lhb/f;->w:Lhb/c;

    invoke-virtual {v1}, Lhb/c;->c()Z

    move-result v1

    if-eqz v1, :cond_38

    iget v1, v2, Lab/e;->d:I

    iput v1, v0, Landroidx/recyclerview/widget/RecyclerView$y;->a:I

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView$y;->f()V

    :cond_38
    return-void
.end method

.method public final b(Landroid/view/View;)V
    .registers 7

    iget-object v0, p0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout$a;->a:Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout;

    iget-object v0, v0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout;->e:Lhb/b;

    iget-object v0, v0, Lhb/b;->k:Lhb/f;

    if-eqz v0, :cond_62

    iget-object v1, v0, Lhb/f;->w:Lhb/c;

    iget-object v2, v0, Lhb/a;->q:Ldb/b;

    iget-object v3, v2, Ldb/b;->b:Lab/c;

    iget v3, v3, Lab/c;->b:I

    const/4 v4, 0x1

    if-le v3, v4, :cond_14

    goto :goto_62

    :cond_14
    invoke-virtual {v1}, Lhb/c;->b()Z

    move-result v3

    if-nez v3, :cond_1b

    goto :goto_62

    :cond_1b
    invoke-virtual {v2, p1}, Ldb/b;->e(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView$d0;

    move-result-object v2

    if-nez v2, :cond_22

    goto :goto_62

    :cond_22
    invoke-virtual {v2}, Landroidx/recyclerview/widget/RecyclerView$d0;->getAbsoluteAdapterPosition()I

    move-result v2

    invoke-static {p1}, Ldb/b;->l(Landroid/view/View;)Z

    move-result p1

    if-eqz p1, :cond_62

    const/4 p1, -0x1

    if-eq v2, p1, :cond_62

    iget-object p1, v0, Lhb/f;->t:Lab/e;

    iget p1, p1, Lab/e;->d:I

    if-eq v2, p1, :cond_57

    iget-object v3, v1, Lhb/c;->b:Ldb/b;

    iget-boolean v4, v3, Ldb/b;->i:Z

    if-eqz v4, :cond_3c

    goto :goto_57

    :cond_3c
    invoke-virtual {v3}, Ldb/b;->m()Z

    move-result v3

    if-nez v3, :cond_4d

    iget v3, v1, Lhb/c;->c:I

    if-gez v3, :cond_48

    if-lt v2, p1, :cond_57

    :cond_48
    if-lez v3, :cond_62

    if-le v2, p1, :cond_62

    goto :goto_57

    :cond_4d
    iget v3, v1, Lhb/c;->c:I

    if-gez v3, :cond_53

    if-gt v2, p1, :cond_57

    :cond_53
    if-lez v3, :cond_62

    if-ge v2, p1, :cond_62

    :cond_57
    :goto_57
    invoke-virtual {v1}, Lhb/c;->a()Z

    move-result p1

    if-eqz p1, :cond_62

    iget-object p1, v0, Lhb/f;->v:Lhb/f$a;

    invoke-interface {p1, v2}, Lhb/f$a;->c(I)V

    :cond_62
    :goto_62
    return-void
.end method

.method public final c(Landroid/view/View;)V
    .registers 10

    iget-object v0, p0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout$a;->a:Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout;

    iget-object v1, v0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout;->h:Ljava/util/ArrayList;

    iget-object v2, v0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout;->e:Lhb/b;

    iget-object v3, v2, Lhb/b;->k:Lhb/f;

    const/4 v4, 0x1

    if-eqz v3, :cond_38

    iget-object v5, v3, Lhb/f;->t:Lab/e;

    iget-object v6, v3, Lhb/a;->q:Ldb/b;

    iget-object v7, v6, Ldb/b;->b:Lab/c;

    iget v7, v7, Lab/c;->b:I

    if-le v7, v4, :cond_16

    goto :goto_38

    :cond_16
    invoke-virtual {v6, p1}, Ldb/b;->e(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView$d0;

    move-result-object v6

    if-eqz v6, :cond_29

    invoke-virtual {v6}, Landroidx/recyclerview/widget/RecyclerView$d0;->getAbsoluteAdapterPosition()I

    move-result v6

    iget v7, v5, Lab/e;->d:I

    if-ne v6, v7, :cond_29

    iget-object v6, v3, Lhb/f;->v:Lhb/f$a;

    invoke-interface {v6, p1}, Lhb/f$a;->d(Landroid/view/View;)V

    :cond_29
    iget-object v6, v3, Lhb/f;->w:Lhb/c;

    invoke-virtual {v6}, Lhb/c;->c()Z

    move-result v6

    if-eqz v6, :cond_38

    iget v5, v5, Lab/e;->d:I

    iput v5, v3, Landroidx/recyclerview/widget/RecyclerView$y;->a:I

    invoke-virtual {v3}, Landroidx/recyclerview/widget/RecyclerView$y;->f()V

    :cond_38
    :goto_38
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    check-cast v3, Lab/a;

    iget-object v5, v2, Lhb/b;->k:Lhb/f;

    if-eqz v5, :cond_43

    goto :goto_5c

    :cond_43
    invoke-virtual {p1}, Landroid/view/View;->hasFocus()Z

    move-result v5

    if-nez v5, :cond_5c

    iget-object v3, v3, Landroidx/recyclerview/widget/RecyclerView$p;->a:Landroidx/recyclerview/widget/RecyclerView$d0;

    invoke-virtual {v3}, Landroidx/recyclerview/widget/RecyclerView$d0;->getAbsoluteAdapterPosition()I

    move-result v3

    iget-object v5, v0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout;->d:Lab/e;

    iget v5, v5, Lab/e;->d:I

    if-ne v3, v5, :cond_5c

    iget-object v3, v0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout;->c:Lab/c;

    iget-boolean v3, v3, Lab/c;->o:Z

    invoke-static {v2, v3}, Lhb/b;->d(Lhb/b;Z)V

    :cond_5c
    :goto_5c
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_63

    goto :goto_85

    :cond_63
    iget-object v0, v0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout;->f:Ldb/b;

    iget-object v2, v0, Ldb/b;->k:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

    if-nez v2, :cond_6a

    goto :goto_85

    :cond_6a
    invoke-virtual {v0, p1}, Ldb/b;->e(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView$d0;

    move-result-object p1

    if-nez p1, :cond_71

    goto :goto_85

    :cond_71
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result p1

    sub-int/2addr p1, v4

    :goto_76
    const/4 v0, -0x1

    if-ge v0, p1, :cond_85

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lza/m;

    invoke-interface {v0}, Lza/m;->a()V

    add-int/lit8 p1, p1, -0x1

    goto :goto_76

    :cond_85
    :goto_85
    return-void
.end method
