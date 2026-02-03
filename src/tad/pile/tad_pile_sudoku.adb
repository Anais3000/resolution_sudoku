with ada.Text_IO; use ada.Text_IO;
with affichage; use affichage;
with ada.Integer_Text_IO; use ada.Integer_Text_IO;
package body TAD_pile_sudoku is

   ----------------------
   -- cree_pile_sudoku --
   ----------------------

   function cree_pile_sudoku return Type_Pile_sudoku is
      p:Type_Pile_sudoku;
   begin
      p.nb_elements := 0;
      return p;
   end cree_pile_sudoku;

   --------------------
   -- empiler_sudoku --
   --------------------

   procedure empiler_sudoku
     (Tpile : in out Type_Pile_sudoku; elt : in Type_Grille)
   is
   begin
      Tpile.nb_elements := Tpile.nb_elements + 1;
      Tpile.elements(Tpile.nb_elements) := elt;
   end empiler_sudoku;

   --------------------
   -- depiler_sudoku --
   --------------------

   procedure depiler_sudoku
     (Tpile : in out Type_Pile_sudoku; elt : out Type_Grille)
   is
   begin
      elt := Tpile.elements(Tpile.nb_elements);
      Tpile.nb_elements := Tpile.nb_elements - 1;
   end depiler_sudoku;

   function nb_element_in_pile_sudoku ( pile_coo:in Type_Pile_sudoku ) return Integer is
   begin
      return pile_coo.nb_elements;
   end nb_element_in_pile_sudoku;

end TAD_pile_sudoku;
