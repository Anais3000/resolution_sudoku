with TAD_grilleSudoku; use TAD_grilleSudoku;
with TAD_Coordonnee; use TAD_Coordonnee;
with TAD_pile_coo; use TAD_pile_coo;
with TAD_ensemble; use TAD_ensemble;

package TAD_possibilites is

   TAILLE_MAX : constant := 81;
   type Type_possibilites is array (1 .. 9, 1 .. 9) of Type_Ensemble;


   -- retourne un ensemble vide
   procedure construirePossibilites(sudoku:in out Type_Grille;poss:in out Type_possibilites;pile_coo: in out Type_Pile_coo);

   procedure maj_ligne (sudoku: in Type_Grille; poss : in out Type_possibilites; pile_coo: in out Type_Pile_coo; ligne : in Integer;nb:in Integer;echec:in out Boolean);
   
   procedure maj_colonne (sudoku: in Type_Grille; poss : in out Type_possibilites; pile_coo: in out Type_Pile_coo; colonne : in Integer;nb:in Integer;echec:in out Boolean);

   procedure maj_carre (sudoku: in Type_Grille; poss : in out Type_possibilites; pile_coo: in out Type_Pile_coo; carre : in Integer;nb:in Integer;echec:in out Boolean);

   function trouver_min_proba (p : Type_possibilites)  return Type_Coordonnee;
   
   procedure maj_case (coo:in Type_Coordonnee; poss : in out Type_possibilites; valeur: out Integer);
   
 

end TAD_possibilites;
