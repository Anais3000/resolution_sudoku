with ada.Text_IO; use ada.Text_IO;
with affichage; use affichage;
with ada.Integer_Text_IO; use ada.Integer_Text_IO;
package body resolutionsV2 is

   --------------------
   -- resoudreSudoku --
   --------------------
   procedure resoudreSudoku
     (grille: in out Type_Grille; trouve : out Boolean; cpt : out Integer)
   is
      pile_sudoku:Type_Pile_sudoku;
      pile_possibility:Type_Pile_of_possibility;
      pile_coo:Type_Pile_coo;
      not_end:Boolean:=True;
      finish:Boolean:=False;

      poss:Type_possibilites;
      coo:Type_Coordonnee;
      valeur:Integer;
      sudoku:Type_Grille;
      case_temp:Type_Coordonnee;

   begin

      case_temp:= construireCoordonnees(0,0);
      pile_sudoku:= cree_pile_sudoku;
      pile_possibility:=cree_pile_possibility;
      pile_coo:= cree_pile_coo;

      cpt:=0;
      sudoku:=grille;
      construirePossibilites(grille,poss,pile_coo);

      --empiler les grilles de bases
      empiler_sudoku(pile_sudoku,sudoku);
      empiler_possibility(pile_possibility,poss);

      while nb_element_in_pile_sudoku(pile_sudoku) /= 0 and finish /= True loop
         -- Recupère la version précédante des grilles
         depiler_sudoku(pile_sudoku,sudoku);
         depiler_possibility(pile_possibility,poss);
         -- reset des co a une possibilité
         pile_coo:= cree_pile_coo;
         not_end:= True;

         while not_end loop

            -- Remplissage de toute les valeurs ou il n'y a qu'une possibilité déja trouvé
            while nb_element_in_pile_co(pile_coo) /= 0  and not_end loop
               depiler_coo(pile_coo,coo);
               maj_case(coo,poss,valeur);
               fixerChiffre(sudoku,coo,valeur,cpt);
               maj_ligne(sudoku,poss,pile_coo,obtenirLigne(coo),valeur,not_end);
               maj_colonne(sudoku,poss,pile_coo,obtenirColonne(coo),valeur,not_end);
               maj_carre(sudoku,poss,pile_coo,obtenirCarre(coo),valeur,not_end);
            end loop;


            if not estRemplie(sudoku) then
               if not_end then
                  -- Choix d'une valeur arbitraire ( avec le plus de chance d'etre juste )
                  coo:=trouver_min_proba(poss);
                  if nombreChiffres(poss(obtenirLigne(coo),obtenirColonne(coo))) = 1 then
                     empiler_coo(pile_coo,coo);
                  else


                     for nb in 1..9 loop
                        if appartientChiffre(poss(obtenirLigne(coo),obtenirColonne(coo)),nb) then
                           valeur := nb;
                        end if;
                     end loop;
                     retirerChiffre(poss(obtenirLigne(coo),obtenirColonne(coo)),valeur);



                     -- Save de l'état actuel
                     empiler_possibility(pile_possibility,poss);
                     empiler_sudoku(pile_sudoku,sudoku);

                     -- remise a 0 des possibilit" de la case choisie
                     poss(obtenirLigne(coo),obtenirColonne(coo)):= construireEnsemble;
                     fixerChiffre(sudoku,coo,valeur,cpt);

                     maj_ligne(sudoku,poss,pile_coo,obtenirLigne(coo),valeur,not_end);
                     maj_colonne(sudoku,poss,pile_coo,obtenirColonne(coo),valeur,not_end);
                     maj_carre(sudoku,poss,pile_coo,obtenirCarre(coo),valeur,not_end);
                  end if;
               end if;
            else
               finish:=True;
               not_end := False;
            end if;
         end loop;
      end loop;

      trouve:=finish;
      grille:=sudoku;


   end resoudreSudoku;

end resolutionsV2;
