-- The gift card intro becomes the vision section the prestations use.
--
-- Its lead was a JSON array of spans, which the editor could only show as
-- code. The page now reads vision_blocks / vision_paragraphs / vision_images
-- for 'carte-cadeau', edited as plain paragraphs and photos, so gift_intro and
-- the intro heading have no reader left. Applied to the live database on
-- 2026-12-01; idempotent, so it is safe to run again after the seed.

begin;

insert into vision_blocks (page_slug, kind, eyebrow, heading)
values ('carte-cadeau', 'split', 'L''Esprit du Cadeau', 'Offrez un moment, pas un objet.')
on conflict (page_slug) do nothing;

insert into vision_paragraphs (page_slug, position, body)
select 'carte-cadeau', v.position, v.body
from (values
  (1, 'Imaginez… Et si le plus beau cadeau n''était pas un objet, mais un moment ? Une journée sur la Promenade des Anglais, une séance en forêt ou à domicile : les premiers instants de gêne laissent vite place aux sourires sincères et au plaisir de se redécouvrir — en couple, en famille, entre amis ou seul. C''est ça, le cadeau que vous offrez : un moment de confiance, de beauté et de souvenir.'),
  (2, 'Contrairement à une carte cadeau dédiée à une séance précise, mes cartes cadeaux fonctionnent sous forme d’avoir. Vous choisissez simplement le montant parmi les trois formules proposées, et le bénéficiaire pourra l’utiliser librement pour la prestation de son choix parmi celles disponibles sur le site. Cette formule offre une totale liberté, une attention personnalisée qui permet à chacun de choisir le moment et la séance qui lui correspondent le mieux.')
) as v(position, body)
where not exists (select 1 from vision_paragraphs where page_slug = 'carte-cadeau');

delete from section_headings where page_slug = 'carte-cadeau' and section_key = 'intro';

drop table if exists gift_intro;

commit;
