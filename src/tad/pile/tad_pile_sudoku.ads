with TAD_grilleSudoku; use TAD_grilleSudoku;
package TAD_pile_sudoku is
   
   type Type_Pile_sudoku is private ;
   
   function cree_pile_sudoku return Type_Pile_sudoku ;
   
   procedure empiler_sudoku (Tpile : in out Type_Pile_sudoku; elt : in Type_Grille);     
     
   procedure depiler_sudoku(Tpile : in out Type_Pile_sudoku; elt : out Type_Grille);
   
   function nb_element_in_pile_sudoku ( pile_coo:in Type_Pile_sudoku ) return Integer;
   
private 
   
   TAILLE_MAX : constant := 81;
   type tab is array(1..TAILLE_MAX) of Type_Grille;
   type Type_Pile_sudoku is record
      elements : tab; 
      nb_elements : Integer;
   end record;
     
end TAD_pile_sudoku;
