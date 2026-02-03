pragma Ada_2012;
package body TAD_pile_possibility is

   ---------------------------
   -- cree_pile_possibility --
   ---------------------------

   function cree_pile_possibility return Type_Pile_of_possibility is
      p:Type_Pile_of_possibility;
   begin
      return p;
   end cree_pile_possibility;

   -------------------------
   -- empiler_possibility --
   -------------------------

   procedure empiler_possibility
     (Tpile : in out Type_Pile_of_possibility; elt : in Type_possibilites)
   is
   begin
      Tpile.nb_elements := Tpile.nb_elements + 1;
      Tpile.elements(Tpile.nb_elements) := elt;
   end empiler_possibility;

   -------------------------
   -- depiler_possibility --
   -------------------------

   procedure depiler_possibility
     (Tpile : in out Type_Pile_of_possibility; elt : out Type_possibilites)
   is
   begin
      elt := Tpile.elements(Tpile.nb_elements);
      Tpile.nb_elements := Tpile.nb_elements - 1;
   end depiler_possibility;

end TAD_pile_possibility;
