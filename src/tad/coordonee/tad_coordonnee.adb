pragma Ada_2012;
package body TAD_Coordonnee is

   ---------------------------
   -- construireCoordonnees --
   ---------------------------

   function construireCoordonnees
     (ligne : Integer; colonne : Integer) return Type_Coordonnee
   is
   begin
      return (ligne,colonne);
   end construireCoordonnees;

   ------------------
   -- obtenirLigne --
   ------------------

   function obtenirLigne (c : Type_Coordonnee) return Integer is
   begin
      return c.ligne;
   end obtenirLigne;

   --------------------
   -- obtenirColonne --
   --------------------

   function obtenirColonne (c : Type_Coordonnee) return Integer is
   begin
      return c.colonne;
   end obtenirColonne;

   ------------------
   -- obtenirCarre --
   ------------------

   function obtenirCarre (c : Type_Coordonnee) return Integer is
      lgn:Integer := obtenirLigne(c);
      col:Integer := obtenirColonne(c);
   begin

      return 3*((lgn-1)/3)+((col-1)/3)+1;
   end obtenirCarre;

   ----------------------------
   -- obtenirCoordonneeCarre --
   ----------------------------


   function obtenirCoordonneeCarre (numCarre : Integer) return Type_Coordonnee is
      res : Type_Coordonnee;
      colone_base:Integer;
      ligne_base:Integer;
   begin
      colone_base:= (((numCarre-1) mod 3)*3)+1;
      ligne_base:= ((numCarre - 1 - ((numCarre-1) mod 3)) /3)*3+1;
      return construireCoordonnees(ligne_base,colone_base);
   end obtenirCoordonneeCarre;

end TAD_Coordonnee;
