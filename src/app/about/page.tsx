import type { Metadata } from "next";
import Image from "next/image";
import { PublicSiteShell } from "@/components/marketing/public-site-shell";
import { Card } from "@/components/ui/card";

export const metadata: Metadata = {
  title: "Meet Nick Glushien | Nick Glushien Training",
  description: "Meet Nick Glushien, a private personal trainer in San Diego who earned his AFAA personal training certification in 2012 and works with adults over 50.",
};

const certifications = [
  "AFAA personal training certification, earned in 2012",
  "TRX Suspension Training",
  "TRX Rip Trainer",
  "TRX Suspension Trainer Group Class",
  "YBell",
  "CPR and advanced first aid",
];

export default function AboutPage() {
  return (
    <PublicSiteShell>
      <section className="py-10 lg:py-12">
        <div className="grid gap-6 md:grid-cols-[minmax(0,1.2fr)_minmax(0,0.68fr)] md:items-start md:gap-8 lg:gap-12">
          <div className="contents md:block">
            <div className="order-1">
              <h1 className="max-w-3xl font-serif text-4xl font-semibold leading-tight text-charcoal-950 sm:text-5xl">
                Meet Nick Glushien
              </h1>
              <div className="mt-6 max-w-3xl space-y-4 text-lg leading-8 text-stone-600">
                <p>
                  I got my start at Beacon Hill Athletic Clubs in Boston. I earned my AFAA personal training certification in 2012, trained people one-on-one and in groups, taught classes, and went on to become an assistant manager. I moved to San Diego in 2015 and now work independently as a private trainer.
                </p>
                <p>
                  I got into this because I loved fitness and wanted to work with people who were ready to make a change. A lot of my work today is with adults over 50. Some are coming back after years away. Others already exercise and want help getting stronger or moving with more confidence. I like figuring out what a person wants to be able to do and helping them work toward it.
                </p>
              </div>
            </div>
            <Card className="order-3 p-5 sm:p-6 md:mt-8 lg:p-8">
              <h2 className="font-serif text-3xl font-semibold text-charcoal-950">What it’s like to train with me</h2>
              <div className="mt-4 space-y-4 text-sm leading-7 text-stone-600">
                <p>
                  I’m friendly and I’m direct. If you’re nervous about a movement, I’ll show it to you, give you a chance to try it, and coach you through it. When you’re ready for more of a push, I’ll give you one. I want you to feel comfortable asking a question and know that when we’re working, you have my full attention.
                </p>
                <p>
                  I’m also a dad, and most of my training takes place in clients’ homes. I keep my roster small so I can be there for the people I work with. I’ll bring a plan, pay attention to your form, and adjust as we go. You bring the effort, and we’ll build on it together.
                </p>
              </div>
            </Card>
          </div>
          <div className="contents md:block md:w-full md:max-w-[420px] md:justify-self-end">
            <div className="order-2 relative h-[360px] w-full overflow-hidden rounded-[1.75rem] border border-white/70 bg-charcoal-950 shadow-soft sm:h-[440px] sm:rounded-[2rem] md:aspect-[4/5] md:h-auto md:min-h-0">
              <Image
                src="/images/NickGlushien.PNG"
                alt="Nick Glushien"
                fill
                className="object-cover object-[center_18%] sm:object-[center_22%] md:object-center"
                sizes="(max-width: 767px) 100vw, 420px"
                preload
              />
            </div>
            <Card className="order-4 p-5 sm:p-6 md:mt-5">
              <h2 className="font-serif text-3xl font-semibold text-charcoal-950">Training and certifications</h2>
              <ul className="mt-4 list-disc space-y-2 pl-5 text-sm leading-6 text-stone-600 marker:text-bronze-600">
                {certifications.map((certification) => <li key={certification}>{certification}</li>)}
              </ul>
            </Card>
          </div>
        </div>
      </section>
    </PublicSiteShell>
  );
}
