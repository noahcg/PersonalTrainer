import type { Metadata } from "next";
import Link from "next/link";
import { ArrowRight, House, HeartPulse, UserRoundCheck } from "lucide-react";
import { PublicSiteShell } from "@/components/marketing/public-site-shell";
import { Button } from "@/components/ui/button";
import { Card } from "@/components/ui/card";

export const metadata: Metadata = {
  title: "In-Home Personal Training in San Diego | Nick Glushien Training",
  description: "Nick Glushien offers in-home personal training in San Diego with a focus on adults 50+. Explore one-on-one, partner, and small group training.",
};

export default function Home() {
  const pillars = [
    {
      label: "Training Comes to You",
      detail: "We’ll use the space you have. If you need equipment, I’ll bring what we’ll use for your session.",
      icon: House,
      tone: "text-bronze-600",
    },
    {
      label: "Form Comes First",
      detail: "I’ll show you the movement, watch how you do it, and give you clear cues so you know what to work on.",
      icon: HeartPulse,
      tone: "text-sage-700",
    },
    {
      label: "Experience With Adults 50+",
      detail: "I earned my AFAA personal training certification in 2012. I’ve spent years working with adults over 50 on strength, balance, and mobility.",
      icon: UserRoundCheck,
      tone: "text-bronze-600",
    },
  ];

  return (
    <PublicSiteShell>
      <section className="py-10 lg:py-14">
        <div className="grid gap-10 lg:grid-cols-[1.08fr_0.92fr] lg:items-center">
          <div>
            <p className="text-[0.68rem] font-semibold uppercase tracking-[0.32em] text-bronze-700">
              Personal training in San Diego
            </p>
            <h1 className="mt-6 max-w-4xl font-serif text-4xl font-semibold leading-tight text-charcoal-950 sm:text-5xl lg:text-6xl">
              Get stronger for the life you live.
            </h1>
            <p className="mt-6 max-w-2xl text-lg leading-8 text-stone-600">
              I’m Nick, a private personal trainer in San Diego. I bring training to you and help you build strength, move better, and feel more confident doing the things you enjoy. I specialize in working with adults 50+, including people getting back into exercise after time away.
            </p>
            <div className="mt-8 flex flex-col gap-3 sm:flex-row">
              <Button asChild size="lg" variant="warm">
                <Link href="/pricing">
                  Explore Training Options <ArrowRight className="size-5" />
                </Link>
              </Button>
              <Button asChild size="lg" variant="secondary">
                <Link href="/about">Meet Nick</Link>
              </Button>
            </div>
            <div className="mt-8 grid gap-3 border-y border-stone-200/80 py-4 sm:grid-cols-3">
              {[
                "In-home personal training",
                "Strength, balance, and mobility",
                "A focus on adults 50+",
              ].map((item) => (
                <div key={item} className="text-sm font-medium leading-6 text-stone-600">
                  {item}
                </div>
              ))}
            </div>
          </div>

          <Card className="overflow-hidden border-charcoal-950 bg-charcoal-950 p-5 text-ivory-50 ring-1 ring-white/10 sm:p-6 lg:p-7">
            <div className="grid gap-7">
              <div>
                <p className="text-xs font-semibold uppercase tracking-[0.28em] text-bronze-200">My Approach</p>
                <h2 className="mt-4 max-w-md font-serif text-3xl font-semibold leading-tight">
                  Everybody starts somewhere.
                </h2>
                <p className="mt-4 text-sm leading-7 text-ivory-50/62">
                  Maybe you want to feel steadier on a hike, get stronger, or get back into a routine you can stick with. We’ll talk about what you want to be able to do and build your workouts around where you are today.
                </p>
              </div>
              <div className="grid gap-3 border-t border-white/10 pt-2">
                {[
                  "I’ll listen before I make a plan.",
                  "I’ll show you what we’re doing and why.",
                  "We’ll build on what you can do today.",
                ].map((item, index) => (
                  <div key={item} className="grid grid-cols-[auto_1fr] gap-3 border-b border-white/10 py-4 text-sm leading-6 text-ivory-50/72 last:border-b-0">
                    <span className="text-bronze-200">0{index + 1}</span>
                    {item}
                  </div>
                ))}
              </div>
            </div>
          </Card>
        </div>
      </section>

      <section className="pb-10">
        <div className="grid gap-5 lg:grid-cols-3">
          {pillars.map((item) => {
            const Icon = item.icon;
            return (
              <Card key={item.label} className="p-5">
                <div className="grid size-10 place-items-center rounded-full bg-stone-100">
                  <Icon className={`size-4 ${item.tone}`} />
                </div>
                <h2 className="mt-5 text-xl font-semibold text-charcoal-950">{item.label}</h2>
                <p className="mt-3 text-sm leading-6 text-stone-600">{item.detail}</p>
              </Card>
            );
          })}
        </div>
      </section>

      <section className="pb-12 lg:pb-16">
        <div className="grid gap-5 lg:grid-cols-[0.95fr_1.05fr]">
          <Card className="p-5 sm:p-6 lg:p-8">
            <div>
              <p className="text-xs font-semibold uppercase tracking-[0.28em] text-bronze-600">How it works</p>
              <h2 className="mt-4 font-serif text-3xl font-semibold text-charcoal-950">First we talk. Then we get to work.</h2>
              <p className="mt-4 text-sm leading-6 text-stone-600">
                We’ll start with a complimentary meet-and-greet. Tell me what you’re working toward and what you’d like from a trainer. If it feels like a good fit, we’ll agree on where to train, what equipment we’ll need, and how often we’ll meet.
              </p>
              <div className="mt-6">
                <Button asChild variant="secondary">
                  <Link href="/pricing#how-to-get-started">How Training Works</Link>
                </Button>
              </div>
            </div>
          </Card>

          <Card className="p-5 sm:p-6 lg:p-8">
            <h2 className="text-xs font-semibold uppercase tracking-[0.28em] text-bronze-600">Who I Work With</h2>
            <div className="mt-5 grid gap-4">
              {[
                {
                  title: "Getting Back Into Exercise",
                  body: "If it’s been a while, we’ll start with movements you can do with confidence and build from there.",
                },
                {
                  title: "Staying Strong After 50",
                  body: "We’ll work on the strength, balance, and range of motion that help you keep doing what you enjoy.",
                },
                {
                  title: "Ready for a New Challenge",
                  body: "If you already work out and want more direction, I’ll help you build a plan around the next goal you care about.",
                },
              ].map((item, index) => (
                <div key={item.title} className="grid gap-3 border-b border-stone-200/80 pb-4 last:border-b-0 last:pb-0 sm:grid-cols-[2.5rem_1fr]">
                  <p className="text-[0.66rem] uppercase tracking-[0.24em] text-stone-400">0{index + 1}</p>
                  <div>
                    <h3 className="text-lg font-semibold text-charcoal-950">{item.title}</h3>
                    <p className="mt-2 text-sm leading-6 text-stone-600">{item.body}</p>
                  </div>
                </div>
              ))}
            </div>
          </Card>
        </div>
      </section>
    </PublicSiteShell>
  );
}
