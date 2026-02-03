with TAD_grilleSudoku; use TAD_grilleSudoku;
with TAD_pile_coo; use TAD_pile_coo;
with TAD_pile_possibility; use TAD_pile_possibility;
with TAD_pile_sudoku; use TAD_pile_sudoku;
with TAD_possibilites; use TAD_possibilites;
with TAD_Coordonnee; use TAD_Coordonnee;
with TAD_ensemble; use TAD_ensemble;

package resolutionsV2 is

   procedure resoudreSudoku (grille: in out Type_Grille; trouve : out Boolean; cpt : out Integer);

end resolutionsV2;
