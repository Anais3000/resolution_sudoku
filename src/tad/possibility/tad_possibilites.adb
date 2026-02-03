with ada.Text_IO; use ada.Text_IO;
with affichage; use affichage;
with ada.Integer_Text_IO; use ada.Integer_Text_IO;
package body TAD_possibilites is

   ----------------------------
   -- construirePossibilites --
   ----------------------------

   procedure construirePossibilites (sudoku:in out Type_Grille;poss:in out Type_possibilites;pile_coo: in out Type_Pile_coo)
   is
      ens_ligne:Type_Ensemble;
      ens_colonne:Type_Ensemble;
      ens_carre:Type_Ensemble;
   begin
      for ligne in 1..9 loop
         for colonne in 1..9 loop

            ens_ligne:= construireEnsemble;
            ens_colonne:= construireEnsemble;
            ens_carre:= construireEnsemble;

            ens_ligne := obtenirChiffresDUneLigne(sudoku,ligne);
            ens_colonne := obtenirChiffresDUneColonne(sudoku,colonne);
            ens_carre := obtenirChiffresDUnCarre(sudoku,obtenirCarre(construireCoordonnees(ligne,colonne)));

            poss(ligne,colonne) := construireEnsemble;

            for nb in 1..9 loop

               if not appartientChiffre(ens_ligne,nb) and not appartientChiffre(ens_colonne,nb) and not appartientChiffre(ens_carre,nb)  and caseVide(sudoku,construireCoordonnees(ligne,colonne)) then
                  ajouterChiffre(poss(ligne,colonne),nb);
               end if;

            end loop;

            if nombreChiffres(poss(ligne,colonne)) = 1 then
               empiler_coo(pile_coo,construireCoordonnees(ligne,colonne));
            end if;

         end loop;
      end loop;
   end construirePossibilites;

   ---------------
   -- maj_ligne --
   ---------------

   procedure maj_ligne
     (sudoku: in Type_Grille;
      poss : in out Type_possibilites;
      pile_coo : in out Type_Pile_coo;
      ligne : in Integer;
      nb:in Integer;
      echec:in out Boolean)
   is
   begin
      for colonne in 1..9 loop
         if appartientChiffre(poss(ligne,colonne),nb) then
            retirerChiffre(poss(ligne,colonne),nb);
            if nombreChiffres(poss(ligne,colonne)) = 1 then
               empiler_coo(pile_coo,construireCoordonnees(ligne,colonne));
            elsif nombreChiffres(poss(ligne,colonne)) + obtenirChiffre(sudoku,construireCoordonnees(ligne,colonne)) = 0 then
               echec:= False;
            end if;
         end if;
      end loop;
   end maj_ligne;

   -----------------
   -- maj_colonne --
   -----------------

   procedure maj_colonne
     (sudoku: in Type_Grille;
      poss : in out Type_possibilites;
      pile_coo : in out Type_Pile_coo;
      colonne : in Integer;
      nb:in Integer;
      echec:in out Boolean)
   is
   begin
      for ligne in 1..9 loop
         if appartientChiffre(poss(ligne,colonne),nb) then
            retirerChiffre(poss(ligne,colonne),nb);
            if nombreChiffres(poss(ligne,colonne)) = 1 then
               empiler_coo(pile_coo,construireCoordonnees(ligne,colonne));
            elsif nombreChiffres(poss(ligne,colonne)) + obtenirChiffre(sudoku,construireCoordonnees(ligne,colonne)) = 0 then
               echec:= False;
            end if;
         end if;
      end loop;
   end maj_colonne;

   ---------------
   -- maj_carre --
   ---------------

   procedure maj_carre
     (sudoku: in Type_Grille;
      poss : in out Type_possibilites;
      pile_coo : in out Type_Pile_coo;
      carre : in Integer;
      nb:in Integer;
      echec:in out Boolean)
   is
      coo:Type_Coordonnee;
   begin
      coo:=obtenirCoordonneeCarre(carre);
      for ligne in 0..2 loop
         for colonne in 0..2 loop
            if appartientChiffre(poss(ligne+obtenirLigne(coo),colonne+obtenirColonne(coo)),nb) then
               retirerChiffre(poss(ligne+obtenirLigne(coo),colonne+obtenirColonne(coo)),nb);
               if nombreChiffres(poss(ligne+obtenirLigne(coo),colonne+obtenirColonne(coo))) = 1 then
                  empiler_coo(pile_coo,construireCoordonnees(ligne+obtenirLigne(coo),colonne+obtenirColonne(coo)));
               elsif nombreChiffres(poss(ligne+obtenirLigne(coo),colonne+obtenirColonne(coo))) = 0 and  obtenirChiffre(sudoku,construireCoordonnees(ligne+obtenirLigne(coo),colonne+obtenirColonne(coo))) = 0 then
                  echec:= False;
               end if;
            end if;
         end loop;
      end loop;
   end maj_carre;

   -----------------------
   -- trouver_min_proba --
   -----------------------

   function trouver_min_proba (p : Type_possibilites) return Type_Coordonnee is
      coo:Type_Coordonnee;
      proba:Integer:=10;
   begin
      for ligne in 1..9 loop
         for colonne in 1..9 loop
            if nombreChiffres(p(ligne,colonne))<proba and nombreChiffres(p(ligne,colonne)) /= 0 then
               coo:= construireCoordonnees(ligne,colonne);
               proba := nombreChiffres(p(ligne,colonne)) ;
            end if;
         end loop;
      end loop;
      return coo;
   end trouver_min_proba;

   --------------
   -- maj_case --
   --------------

   procedure maj_case
     (coo    : in Type_Coordonnee;
      poss : in out Type_possibilites;
      valeur : out Integer)
   is
   begin
      for nb in 1..9 loop
         if appartientChiffre(poss(obtenirLigne(coo),obtenirColonne(coo)),nb) then
            valeur:= nb;
         end if;
      end loop;
      retirerChiffre(poss(obtenirLigne(coo),obtenirColonne(coo)),valeur);
   end maj_case;

   --------------
   -- get_value --
   --------------


   function get_value (coo:Type_Coordonnee; poss:Type_possibilites) return Type_Ensemble is
   begin
      return poss(obtenirLigne(coo),obtenirColonne(coo));
   end get_value;

end TAD_possibilites;
