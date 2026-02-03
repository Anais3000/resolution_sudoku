pragma Ada_2012;
with ada.Integer_Text_IO; use ada.Integer_Text_IO;
package body TAD_grilleSudoku is

   ----------------------
   -- construireGrille --
   ----------------------

   function construireGrille return Type_Grille is
      sudoku:Type_Grille;
   begin
      for ligne in 1..9 loop
         for colone in 1..9 loop
            sudoku(ligne,colone) := 0;
         end loop;
      end loop;
      return sudoku;
   end construireGrille;

   --------------
   -- caseVide --
   --------------

   function caseVide (g : in Type_Grille; c : in Type_Coordonnee) return Boolean is
   begin
      return g(obtenirligne(c),obtenirColonne(c)) = 0;
   end caseVide;

   --------------------
   -- obtenirChiffre --
   --------------------

   function obtenirChiffre(g : in Type_Grille; c : in Type_Coordonnee) return Integer is
   begin
      return g(obtenirligne(c),obtenirColonne(c));
   end obtenirChiffre;

   --------------------
   -- nombreChiffres --
   --------------------

   function nombreChiffres (g : in Type_Grille) return Integer is
      nb:Integer:=0;
   begin
      for ligne in 1..9 loop
         for colone in 1..9 loop
            if g(ligne,colone) /= 0 then
               nb:=nb+1;
            end if;
         end loop;
      end loop;
      return nb;
   end nombreChiffres;

   ------------------
   -- fixerChiffre --
   ------------------

   procedure fixerChiffre
     (g   : in out Type_Grille; c : in Type_Coordonnee; v : in Integer;
      cpt : in out Integer)
   is
   begin
      g(obtenirLigne(c),obtenirColonne(c)) := v;
      cpt:=cpt+1;
   end fixerChiffre;

   ---------------
   -- viderCase --
   ---------------

   procedure viderCase (g : in out Type_Grille; c : in out Type_Coordonnee) is
   begin
      g(obtenirLigne(c),obtenirColonne(c)) := 0;
   end viderCase;

   ----------------
   -- estRemplie --
   ----------------

   function estRemplie (g : in Type_Grille) return Boolean is
   begin
      for ligne in 1..9 loop
         for colone in 1..9 loop
            if g(ligne,colone) = 0 then
               return False;
            end if;
         end loop;
      end loop;
      return True;
   end estRemplie;

   ------------------------------
   -- obtenirChiffresDUneLigne --
   ------------------------------

   function obtenirChiffresDUneLigne
     (g : in Type_Grille; numLigne : in Integer) return Type_Ensemble
   is
      ensemble:Type_Ensemble;
   begin
      ensemble:=construireEnsemble;
      for colone in 1..9 loop
         if g(numLigne,colone) /= 0 then
            ajouterChiffre(ensemble,g(numLigne,colone));
         end if;
      end loop;
      return ensemble;
   end obtenirChiffresDUneLigne;

   --------------------------------
   -- obtenirChiffresDUneColonne --
   --------------------------------

   function obtenirChiffresDUneColonne
     (g : in Type_Grille; numColonne : in Integer) return Type_Ensemble
   is
      ensemble:Type_Ensemble;
   begin
      ensemble:=construireEnsemble;
      for ligne in 1..9 loop
         if g(ligne,numColonne) /= 0 then
            ajouterChiffre(ensemble,g(ligne,numColonne));
         end if;
      end loop;
      return ensemble;
   end obtenirChiffresDUneColonne;

   -----------------------------
   -- obtenirChiffresDUnCarre --
   -----------------------------

   function obtenirChiffresDUnCarre
     (g : in Type_Grille; numCarre : in Integer) return Type_Ensemble
   is
      ensemble:Type_Ensemble;
      ligne_base:Integer;
      colone_base:Integer;
   begin
      ensemble:=construireEnsemble;
      colone_base:= (((numCarre-1) mod 3)*3)+1;
      ligne_base:= ((numCarre - 1 - ((numCarre-1) mod 3)) /3)*3+1;
      for ligne in 0..2 loop
         for colone in 0..2 loop
            if g(ligne_base+ligne,colone_base+colone) /= 0 then
               ajouterChiffre(ensemble,g(ligne_base+ligne,colone_base+colone));
            end if;
         end loop;
      end loop;
      return ensemble;
   end obtenirChiffresDUnCarre;

end TAD_grilleSudoku;
