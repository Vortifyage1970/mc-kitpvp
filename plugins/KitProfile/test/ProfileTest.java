package kitpvp;

import java.util.*;

public class ProfileTest {
    public static void main(String[] args) throws Exception {
        UUID u = UUID.randomUUID();
        String a="skin.warrior.gold", b="skin.mars.red", c="title.star", d="effect.star";
        var items=Set.of(a,b,c,d);
        var goals=List.of(new Profiles.Goal("one","hit","life",2,List.of(c)),
                          new Profiles.Goal("two","hit","round",2,List.of(b)),
                          new Profiles.Goal("three","hit","lifetime",3,List.of(d)));
        try (var p=new Profiles(args[0],items,goals)) {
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
        try (var p=new Profiles(args[0],items,goals)) {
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
            assert p.selected(UUID.randomUUID()).isEmpty();
        }
        System.out.println("ProfileTest OK");
    }
}
