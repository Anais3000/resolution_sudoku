pragma Ada_2012;
package body TAD_pile_coo is

   -------------------
   -- cree_pile_coo --
   -------------------

   function cree_pile_coo return Type_Pile_coo is
      p:Type_Pile_coo;
   begin
      return p;
   end cree_pile_coo;

   -----------------
   -- empiler_coo --
   -----------------

   procedure empiler_coo
     (Tpile : in out Type_Pile_coo; elt : in Type_Coordonnee)
   is
   begin
      Tpile.nb_elements := Tpile.nb_elements + 1;
      Tpile.elements(Tpile.nb_elements) := elt;
   end empiler_coo;

   -----------------
   -- depiler_coo --
   -----------------

   procedure depiler_coo
     (Tpile : in out Type_Pile_coo; elt : out Type_Coordonnee)
   is
   begin
      elt := Tpile.elements(Tpile.nb_elements);
      Tpile.nb_elements := Tpile.nb_elements - 1;
   end depiler_coo;

   -----------------
   -- depiler_coo --
   -----------------


   function nb_element_in_pile_co ( pile_coo:in Type_Pile_coo ) return Integer
    is
   begin
      return pile_coo.nb_elements;
   end nb_element_in_pile_co;

end TAD_pile_coo;
