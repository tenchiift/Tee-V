package sh;

import java.util.Arrays;
import java.util.List;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final class a2 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final List<cc.o<String, cc.j<Integer, Integer>, pc.a<String>>> f32686a;

    static {
        cc.o oVar = new cc.o("list", new cc.j(Integer.valueOf(R.id.player_menu_list), Integer.valueOf(R.layout.player_menu_item_row)), new ah.r1(15));
        Integer numValueOf = Integer.valueOf(R.id.player_menu_grid_edge2);
        Integer numValueOf2 = Integer.valueOf(R.layout.player_menu_item_cell_edge2);
        cc.o oVar2 = new cc.o("edget2", new cc.j(numValueOf, numValueOf2), new fh.e(13));
        Integer numValueOf3 = Integer.valueOf(R.id.player_menu_grid);
        Integer numValueOf4 = Integer.valueOf(R.layout.player_menu_item_cell);
        f32686a = Arrays.asList(oVar, oVar2, new cc.o("edget", new cc.j(numValueOf3, numValueOf4), new ah.w(18)), new cc.o("grid", new cc.j(numValueOf3, numValueOf4), new ag.d0(13)), new cc.o("edgeb", new cc.j(numValueOf3, numValueOf4), new ag.e0(16)), new cc.o("edgeb2", new cc.j(numValueOf, numValueOf2), new ah.z(14)), new cc.o("edgeb3", new cc.j(Integer.valueOf(R.id.player_menu_grid_edge3), Integer.valueOf(R.layout.player_menu_item_cell_edge3)), new ah.q2(13)));
    }
}
