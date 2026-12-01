import type { Metadata } from "next";
import { canonicalPath } from "@/lib/canonical";
import { Container } from "@/components/primitives/Typography";
import { FaqSection } from "@/components/sections/FaqSection";
import { GiftBuilder } from "@/components/sections/GiftBuilder";
import { HeroMarquee } from "@/components/sections/HeroMarquee";
import { VisionSection } from "@/components/sections/prestation/VisionSection";
import { getGiftPage } from "@/lib/content/source";
import { paymentsOpen } from "@/lib/orders/launch";

export async function generateMetadata(): Promise<Metadata> {
  const { metaTitle } = await getGiftPage();
  return {
    title: metaTitle,
    alternates: { canonical: canonicalPath("/carte-cadeau") },
    openGraph: { title: metaTitle },
  };
}

export default async function CarteCadeauRoute() {
  const data = await getGiftPage();
  return (
    <>
      <HeroMarquee hero={data.hero} />

      <VisionSection vision={data.vision} />

      <Container
        as="section"
        id="builder"
        className="relative z-10 bg-surface pt-[var(--band-hero)] pb-[var(--band-loose)]"
      >
        <GiftBuilder
          steps={data.steps}
          packages={data.packages}
          deliveries={data.deliveries}
          submitLabel={data.submitLabel}
          cardLabels={data.cardLabels}
          open={paymentsOpen()}
        />
      </Container>

      <FaqSection heading={data.faq} entries={data.faq.entries} />
    </>
  );
}
