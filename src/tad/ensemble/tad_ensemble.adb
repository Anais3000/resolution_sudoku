pragma Ada_2012;
package body TAD_ensemble is

   ------------------------
   -- construireEnsemble --
   ------------------------

   function construireEnsemble return Type_Ensemble is
      ensemble : Type_Ensemble;
   begin
      for i in 1 .. 9 loop
         ensemble(i):=False;
      end loop;
      return ensemble;
   end construireEnsemble;

   ------------------
   -- ensembleVide --
   ------------------

   function ensembleVide (e : in Type_Ensemble) return Boolean is
   begin
      for i in 1 .. 9 loop
         if e(i)=True then
            return False;
         end if;
      end loop;
      return True;
   end ensembleVide;

   -----------------------
   -- appartientChiffre --
   -----------------------

   function appartientChiffre
     (e : in Type_Ensemble; v : Integer) return Boolean
   is
   begin
      for i in 1 .. 9 loop
         if e(i)=True then
            if i=v then
               return true;
            end if;
         end if;
      end loop;
      return false;
   end appartientChiffre;

   --------------------
   -- nombreChiffres --
   --------------------

   function nombreChiffres (e : in Type_Ensemble) return Integer is
      c : Integer := 0;
   begin
      for i in 1 .. 9 loop
         if e(i)=True then
            c := c+1;
         end if;
      end loop;
      return c;
   end nombreChiffres;

   --------------------
   -- ajouterChiffre --
   --------------------

   procedure ajouterChiffre (e : in out Type_Ensemble; v : in Integer) is
   begin
      if e(v)=true then
         raise APPARTIENT_ENSEMBLE;
      else
         e(v):=true;
      end if;
   end ajouterChiffre;

   --------------------
   -- retirerChiffre --
   --------------------

   procedure retirerChiffre (e : in out Type_Ensemble; v : in Integer) is
   begin
      if e(v)=false then
         raise NON_APPARTIENT_ENSEMBLE;
      else
         e(v):=false;
      end if;
   end retirerChiffre;

end TAD_ensemble;
