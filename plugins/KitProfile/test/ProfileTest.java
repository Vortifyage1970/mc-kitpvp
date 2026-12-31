package kitpvp;

import java.util.*;

public class ProfileTest {
    public static void main(String[] args) throws Exception {
        UUID u = UUID.randomUUID();
        String a="skin.warrior.gold", b="skin.mars.red", c="title.star", d="effect.star";
        var items=Set.of(a,b,c,d);
        List<String> awards=new ArrayList<>();
        var goals=List.of(new Profiles.Goal("one","hit","life",2,List.of(c),List.of()),
                          new Profiles.Goal("two","hit","round",2,List.of(b),List.of()),
                          new Profiles.Goal("three","hit","lifetime",3,List.of(d),List.of()),
                          new Profiles.Goal("kits","win_kit","lifetime",2,List.of(),List.of("test")));
        try (var p=new Profiles(args[0],items,goals,(id,g)->awards.add(g.id()))) {
            p.run(u,"grant",a);
            p.run(u,"equip",a);
            p.run(u,"begin","");
            p.run(u,"event","hit");
            p.run(u,"life","");
            p.run(u,"event","hit");
            p.run(u,"equip",b);
            try { p.run(u,"equip",c); throw new AssertionError(); }
            catch (IllegalArgumentException expected) {}
            p.run(u,"end","");
        }
        try (var p=new Profiles(args[0],items,goals,(id,g)->awards.add(g.id()))) {
            assert p.selected(u).size()==2;
            p.run(u,"begin","");
            p.run(u,"event","hit");
            p.run(u,"equip",d);
            p.run(u,"event","hit");
            p.run(u,"grant",c);
            p.run(u,"equip",c);
            p.run(u,"revoke",c);
            assert p.selected(u).size()==4;
            p.run(u,"revoke",a);
            assert p.selected(u).size()==3;
            p.run(u,"event","hit");
            p.winKit(u,"1"); p.winKit(u,"1"); p.winKit(u,"2"); p.winKit(u,"3");
            assert p.progress(u,"kits")==2;
            assert awards.equals(List.of("two","three","one","kits")) : awards;
            assert p.selected(UUID.randomUUID()).isEmpty();
            assert p.finish(u,"solo",10,89,150,false).wave()==0;
            assert p.record(u,"solo").best()==0;
            p.finish(u,"solo",15,34,360,true);
            p.finish(u,"solo",15,1,400,true);
            p.finish(u,"team",15,45,185,true);
            assert p.record(u,"solo").bestKit()==34 && p.record(u,"team").best()==185;
            p.finish(u,"solo",15,89,350,true);
            assert p.record(u,"solo").best()==350;
            assert p.effects(u).equals(List.of("effect.orbit"));
            for (int kit=65;kit<=73;kit++) p.star(u,kit);
            p.harvest(u,50); p.harvest(u,50);
            assert p.effects(u).equals(List.of("effect.stars","effect.wheat"));
            assert p.effects(u).isEmpty();
        }
        System.out.println("ProfileTest OK");
    }
}
