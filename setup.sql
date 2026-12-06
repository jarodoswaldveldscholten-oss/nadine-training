BEGIN;
CREATE TABLE public.jc_state (
 user_id uuid PRIMARY KEY REFERENCES auth.users(id) ON DELETE CASCADE,
 training jsonb NOT NULL CHECK(jsonb_typeof(training)='object'),
 health jsonb NOT NULL CHECK(jsonb_typeof(health)='object'),
 revision bigint NOT NULL CHECK(revision>0)
);
ALTER TABLE public.jc_state ENABLE ROW LEVEL SECURITY;
REVOKE ALL ON public.jc_state FROM PUBLIC, anon, authenticated;
GRANT SELECT, INSERT, UPDATE ON public.jc_state TO authenticated;
CREATE POLICY jc_own ON public.jc_state FOR ALL TO authenticated USING(user_id=auth.uid()) WITH CHECK(user_id=auth.uid());
-- Separate projections prevent training consent from exposing health data.
-- Store independently shared snapshots through a trigger; owners cannot edit these directly.
CREATE TABLE public.jc_coach_training(user_id uuid PRIMARY KEY REFERENCES auth.users(id) ON DELETE CASCADE, training jsonb NOT NULL);
CREATE TABLE public.jc_coach_health(user_id uuid PRIMARY KEY REFERENCES auth.users(id) ON DELETE CASCADE, health jsonb NOT NULL);
ALTER TABLE public.jc_coach_training ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.jc_coach_health ENABLE ROW LEVEL SECURITY;
REVOKE ALL ON public.jc_coach_training,public.jc_coach_health FROM PUBLIC,anon,authenticated;
GRANT SELECT ON public.jc_coach_training,public.jc_coach_health TO authenticated;
CREATE POLICY jc_training_read ON public.jc_coach_training FOR SELECT TO authenticated USING(EXISTS(SELECT 1 FROM public.coach_relationships r JOIN public.user_roles u ON u.user_id=r.coach_id WHERE r.athlete_id=jc_coach_training.user_id AND r.coach_id=auth.uid() AND r.share_training AND u.role IN ('coach','admin')));
CREATE POLICY jc_health_read ON public.jc_coach_health FOR SELECT TO authenticated USING(EXISTS(SELECT 1 FROM public.coach_relationships r JOIN public.user_roles u ON u.user_id=r.coach_id WHERE r.athlete_id=jc_coach_health.user_id AND r.coach_id=auth.uid() AND r.share_health AND u.role IN ('coach','admin')));
CREATE FUNCTION private.jc_snapshot() RETURNS trigger LANGUAGE plpgsql SECURITY DEFINER SET search_path='' AS $$ BEGIN
 IF NEW.user_id IS DISTINCT FROM auth.uid() THEN RAISE EXCEPTION 'owner mismatch'; END IF;
 INSERT INTO public.jc_coach_training VALUES(NEW.user_id,NEW.training) ON CONFLICT(user_id) DO UPDATE SET training=EXCLUDED.training;
 INSERT INTO public.jc_coach_health VALUES(NEW.user_id,NEW.health) ON CONFLICT(user_id) DO UPDATE SET health=EXCLUDED.health;
 RETURN NEW; END $$;
REVOKE ALL ON FUNCTION private.jc_snapshot() FROM PUBLIC,anon,authenticated;
CREATE TRIGGER jc_snapshot AFTER INSERT OR UPDATE ON public.jc_state FOR EACH ROW EXECUTE FUNCTION private.jc_snapshot();
COMMIT;
