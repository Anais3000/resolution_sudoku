with TAD_possibilites; use TAD_possibilites;
package TAD_pile_possibility is

   type Type_Pile_of_possibility is private ;

   function cree_pile_possibility return Type_Pile_of_possibility ;

   procedure empiler_possibility (Tpile : in out Type_Pile_of_possibility; elt : in Type_possibilites);

   procedure depiler_possibility(Tpile : in out Type_Pile_of_possibility; elt : out Type_possibilites);

private

   TAILLE_MAX : constant := 81;
   type tab is array(1..TAILLE_MAX) of Type_possibilites;
   type Type_Pile_of_possibility is record
      elements : tab;
      nb_elements : Integer   := 0;
   end record;

end TAD_Pile_possibility;
