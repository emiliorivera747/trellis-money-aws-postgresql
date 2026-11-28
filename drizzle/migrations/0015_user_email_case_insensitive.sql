-- Stop with a clear message if any emails differ only by case. Merge or fix
-- those users first, or the unique index below can't be created.
DO $$
BEGIN
  IF EXISTS (
    SELECT 1 FROM "User" GROUP BY lower("email") HAVING count(*) > 1
  ) THEN
    RAISE EXCEPTION 'Cannot add User_email_lower_key: some User emails differ only by case. Find them with: SELECT lower(email), count(*) FROM "User" GROUP BY 1 HAVING count(*) > 1;';
  END IF;
END $$;--> statement-breakpoint
ALTER TABLE "User" DROP CONSTRAINT "User_email_unique";--> statement-breakpoint
DROP INDEX "User_email_key";--> statement-breakpoint
CREATE UNIQUE INDEX "User_email_lower_key" ON "User" USING btree (lower("email"));
