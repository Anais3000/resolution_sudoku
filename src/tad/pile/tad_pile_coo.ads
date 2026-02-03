with TAD_Coordonnee; use TAD_Coordonnee;
package TAD_pile_coo is

   type Type_Pile_coo is private ;

   function cree_pile_coo return Type_Pile_coo ;

   procedure empiler_coo (Tpile : in out Type_Pile_coo; elt : in Type_Coordonnee);

   procedure depiler_coo(Tpile : in out Type_Pile_coo; elt : out Type_Coordonnee);

   function nb_element_in_pile_co ( pile_coo:in Type_Pile_coo ) return Integer;

private

   TAILLE_MAX : constant := 81;
   type tab is array(1..TAILLE_MAX) of Type_Coordonnee;
   type Type_Pile_coo is record
      elements : tab;
      nb_elements : Integer   := 0;
   end record;

end TAD_pile_coo;
