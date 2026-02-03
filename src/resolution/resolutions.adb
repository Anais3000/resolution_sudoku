with TAD_Coordonnee;   use TAD_Coordonnee;
with TAD_ensemble;     use TAD_ensemble;
with TAD_grilleSudoku; use TAD_grilleSudoku;
with ada.Integer_Text_IO; use ada.Integer_Text_IO;
with affichage; use affichage;
package body resolutions is

   --: Rappel Types :-----
   --ens : (1..9)        -
   --coord : (l,c) of ens-
   --grille : (g,c) of ens


   -----------------------
   -- estChiffreValable --
   -----------------------
   --
   --
   --  function limtest(g:grille; v:Type_Coordonnee) return boolean is
   --     cpt_nb: Integer ;
   --     c: Type_Coordonnee;
   --  begin
   --     while cpt_nb < 9 loop
   --        for i in range(1..9) loop
   --           for j in range(1..9) loop
   --              c.colonne := j;
   --              c.ligne := i;
   --              if obtenirchiffre(g,c) = obtenirchiffre(g,v)  then
   --                 cpt_nb := cpt_nb +1;
   --              end if;
   --           end loop;
   --        end loop;
   --     end loop;
   --  end limtest;
   --

   function estChiffreValable
     (g : in Type_Grille; v : Integer; c : Type_Coordonnee) return Boolean
   is
      ens: Type_Ensemble;

   begin
      if caseVide(g,c) then
         ens := obtenirChiffresDUneLigne(g,obtenirLigne(c));
         if not appartientChiffre(ens,v) then
            ens := obtenirChiffresDUneColonne(g,obtenirColonne(c));
            if not appartientChiffre(ens,v) then
               ens := obtenirChiffresDUnCarre(g,obtenirCarre(c));
               if not appartientChiffre(ens,v) then
                  return True;
               end if;
            end if;
         end if;
      end if;
      return False;
   end estChiffreValable;

   -------------------------------
   -- obtenirSolutionsPossibles --
   -------------------------------

   function obtenirSolutionsPossibles
     (g : in Type_Grille; c : in Type_Coordonnee) return Type_Ensemble
   is
      ens : Type_Ensemble := construireEnsemble;
   begin
      for i in 1..9 loop
         if estChiffreValable(g,i,c) then
            ajouterChiffre(ens,i);
         end if;
      end loop;
      return ens;

   end obtenirSolutionsPossibles;

   ------------------------------------------
   -- rechercherSolutionUniqueDansEnsemble --
   ------------------------------------------

   function rechercherSolutionUniqueDansEnsemble
     (resultats : in Type_Ensemble) return Integer
   is

   begin
      if ensembleVide(resultats) then
         raise ENSEMBLE_VIDE;
      end if;
      if nombreChiffres(resultats) /=1 then
         raise PLUS_DE_UN_CHIFFRE;
      end if;
      for i in 1..9 loop
         if appartientChiffre(resultats,i) then
            return i;
         end if;
      end loop;
      return 0;
   end rechercherSolutionUniqueDansEnsemble;

   --------------------
   -- resoudreSudoku --
   --------------------

   procedure resoudreSudoku
     (g : in out Type_Grille; trouve : out Boolean; cpt : out Integer)
   is
      modifier :boolean := True;
      ens :Type_Ensemble;

   begin
      cpt := 0;
      while modifier loop
         modifier:=False;
         for line in 1..9 loop
            for colonne in 1..9 loop
               ens := obtenirSolutionsPossibles(g,construireCoordonnees(line,colonne));

               if not( ensembleVide(ens) or nombreChiffres(ens)/=1) then
                  Modifier := True;
                  fixerChiffre(g, construireCoordonnees(line,colonne), rechercherSolutionUniqueDansEnsemble(ens),cpt );

               end if;
            end loop;
         end loop;
      end loop;
      trouve:= estRemplie(g);
   end resoudreSudoku;

end resolutions;
