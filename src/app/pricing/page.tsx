import type { Metadata } from "next";
import { CheckCircle2 } from "lucide-react";
import { PublicSiteShell } from "@/components/marketing/public-site-shell";
import { Card } from "@/components/ui/card";
import { offeringCatalog } from "@/lib/offering-catalog";

export const metadata: Metadata = {
  title: "Personal Training Services and Pricing | Nick Glushien Training",
  description: "Explore in-home one-on-one, partner, and small group training with Nick Glushien in San Diego, and learn how to get started.",
};

const services = [
  {
    title: "In-Home One-on-One Personal Training",
    body: "If you want private instruction and a plan built around your goals, this is where I’d start. I’ll demonstrate the movements, coach your form, and adjust the difficulty as we go. This is a good fit if you’re getting back into exercise, want help building strength or mobility, or appreciate having someone there to guide you.",
  },
  {
    title: "Partner Training",
    body: "Train with someone you already enjoy spending time with. You’ll share a session, and I’ll adjust the movements or difficulty for each of you. You can come in with different goals or different levels of experience.",
  },
  {
    title: "Small Group Training",
    body: "If you have a few friends who want to train together and enough room for everyone to move, we can talk about a small group session. We’ll work out the setup together, and I’ll offer adjustments so each person can participate at a level that works for them.",
  },
];

const faqs = [
  {
    question: "Do I need to be 50 or older to work with you?",
    body: "Adults 50+ are a focus of my practice. If you’re younger and think we might work well together, I’m happy to talk.",
  },
  {
    question: "What if I haven’t worked out in years?",
    body: "That’s a common place to start. We’ll talk about what you’re comfortable doing today, and I’ll show you the movements we’ll use. We’ll build from there at a pace we can adjust together.",
  },
  {
    question: "Do I need a home gym or my own equipment?",
    body: "A spot where you can move comfortably is a good start. When we meet, we’ll look at the area you’d like to use and decide what equipment makes sense. I can bring what we need.",
  },
  {
    question: "Can we train outside?",
    body: "Yes. If you’d prefer a park or another outdoor space, mention it when you reach out so we can talk through the setup.",
  },
  {
    question: "What happens at the first meeting?",
    body: "The complimentary meet-and-greet is a chance for us to get to know each other. We’ll talk about your fitness goals, what you want from a trainer, and where you’d like to work out. If we decide to work together, we’ll set up the first training session separately.",
  },
  {
    question: "Can my partner and I train together if we’re at different fitness levels?",
    body: "Yes. You’ll share the session, and I’ll adjust the exercises or the difficulty for each of you.",
  },
  {
    question: "How do you coach form?",
    body: "I usually demonstrate the movement and give you a simple cue to try. If something feels awkward or you’re unsure what I’m asking you to do, tell me so we can adjust it together.",
  },
  {
    question: "How much does training cost?",
    body: "Tell me which type of training you’re interested in when you reach out. We’ll go over the price, how often you’d like to train, and how payment works before booking your first workout.",
  },
  {
    question: "Can I speak with a reference?",
    body: "Yes. If you’d like to hear from someone who has trained with me, ask when you reach out, and I can see who’s available to talk.",
  },
];

const presentation = {
  "once-weekly": {
    eyebrow: "Monthly coaching",
    title: "Monthly Personal Training & Coaching",
    description: "A weekly session plus written workouts and online support between visits.",
    frequency: "1x / week",
    features: (sessions: number) => [
      { title: `${sessions} private, in-person training sessions.`, detail: "" },
      { title: "2 custom-written workouts.", detail: "You’ll have clear instructions for two workouts you can do on your own between our sessions." },
      { title: "Online coaching throughout the month.", detail: "I’ll help you stay on track, answer training questions, and adjust your workouts as needed." },
    ],
    fit: "A good fit if you want regular hands-on coaching and a clear plan for the days you train on your own.",
  },
  "twice-weekly": {
    eyebrow: "Build momentum",
    title: "Twice a Week",
    description: "Two private sessions each week for more time training together.",
    frequency: "2x / week",
    features: (sessions: number) => [
      { title: `${sessions} private, in-person training sessions.`, detail: "" },
      { title: "More hands-on coaching.", detail: "With two sessions a week, we have more time together to build your strength and confidence." },
    ],
    fit: "A good fit if you want more frequent in-person coaching and a steady weekly routine.",
  },
  "partner-monthly": {
    eyebrow: "Shared session",
    title: "Partner Training",
    description: "Share your sessions with a friend, partner, or family member.",
    frequency: "Shared training",
    features: (sessions: number) => [
      { title: `${sessions} shared, in-person training sessions.`, detail: "You and your partner train together with me there to guide each session." },
      { title: "Coaching for both of you.", detail: "You’ll each receive equal attention as we work through the session together." },
    ],
    fit: "A good fit for friends, couples, or training partners who want to work toward their goals together.",
  },
} as const;

const displayOrder = ["twice-weekly", "once-weekly", "partner-monthly"] as const;
const formatPrice = (cents: number) => new Intl.NumberFormat("en-US", { style: "currency", currency: "USD", maximumFractionDigits: 0 }).format(cents / 100);

export default function PricingPage() {
  return (
    <PublicSiteShell>
      <section className="py-12 lg:py-16">
        <div className="max-w-4xl">
          <h1 className="font-serif text-4xl font-semibold leading-tight text-charcoal-950 sm:text-5xl">
            Personal training that fits your life
          </h1>
          <p className="mt-6 max-w-2xl text-lg leading-8 text-stone-600">
            Most sessions take place at your home. We’ll choose a spot that works for you and use the equipment you have or what I bring. Training can include strength, balance, range of motion, flexibility, and cardio, depending on what you’re working toward.
          </p>
        </div>
      </section>

      <section className="grid gap-5 pb-12 lg:grid-cols-3 lg:pb-16" aria-label="Training services">
        {services.map(({ title, body }) => (
          <Card key={title} className="p-5 sm:p-6">
            <h2 className="font-serif text-2xl font-semibold text-charcoal-950">{title}</h2>
            <p className="mt-3 text-sm leading-7 text-stone-600">{body}</p>
          </Card>
        ))}
      </section>

      <section className="pb-12 lg:pb-16" aria-labelledby="training-packages">
        <h2 id="training-packages" className="mb-5 font-serif text-3xl font-semibold text-charcoal-950">Training packages</h2>
        <div className="grid gap-5 lg:grid-cols-3 lg:grid-rows-[repeat(6,auto)] lg:gap-x-5 lg:gap-y-0">
          {displayOrder.map((id) => {
            const offer = offeringCatalog.find((item) => item.id === id)!;
            const content = presentation[id];
            const featured = id === "once-weekly";
            const partner = offer.kind === "partner_training";
            return (
              <article key={offer.id} className={`relative flex min-h-[32rem] flex-col overflow-hidden rounded-[1.75rem] border p-6 shadow-soft lg:row-span-6 lg:grid lg:grid-rows-subgrid lg:p-7 ${featured ? "border-bronze-300 bg-charcoal-950 text-ivory-50" : "border-white/70 bg-white/62 text-charcoal-950 backdrop-blur-xl"}`}>
                {featured ? <div className="absolute inset-x-0 top-0 h-2 bg-gradient-to-r from-bronze-400 via-bronze-200 to-sage-200" /> : null}
                <p className={`text-xs font-semibold uppercase tracking-[0.28em] ${featured ? "text-bronze-200" : "text-bronze-600"}`}>{content.eyebrow}</p>
                <h3 className={`mt-4 font-serif font-semibold ${featured ? "text-3xl leading-tight" : "text-4xl"}`}>{content.title}</h3>
                <p className={`mt-4 text-sm leading-7 ${featured ? "text-ivory-50/72" : "text-stone-600"}`}>{content.description}</p>
                <div className="mt-8">
                  <p className="font-serif text-6xl font-semibold leading-none">{formatPrice(partner ? offer.priceCents / 2 : offer.priceCents)}</p>
                  <p className={`mt-3 text-sm ${featured ? "text-ivory-50/68" : "text-stone-500"}`}>
                    <span className="font-semibold">{partner ? "per person / month" : "per month"}</span> · {content.frequency}
                  </p>
                  <p className={`mt-2 text-sm ${featured ? "text-ivory-50/78" : "text-stone-600"}`}>
                    {offer.sessionCount} {partner ? "shared " : ""}one-hour sessions per month{partner ? ` · ${formatPrice(offer.priceCents)} combined` : ""}
                  </p>
                </div>
                <ul className="mt-8 space-y-4">
                  {content.features(offer.sessionCount).map((feature) => (
                    <li key={feature.title} className="flex items-start gap-3">
                      <CheckCircle2 aria-hidden="true" className={`mt-0.5 size-5 shrink-0 ${featured ? "text-bronze-200" : "text-sage-700"}`} />
                      <span className={`text-sm leading-6 ${featured ? "text-ivory-50/78" : "text-stone-700"}`}><strong className={`font-semibold ${featured ? "text-ivory-50" : "text-charcoal-950"}`}>{feature.title}</strong> {feature.detail}</span>
                    </li>
                  ))}

                </ul>
                <p className={`mt-8 text-sm leading-6 ${featured ? "text-ivory-50/72" : "text-stone-600"}`}>{content.fit}</p>
              </article>
            );
          })}
        </div>
      </section>

      <section id="how-to-get-started" className="scroll-mt-4 pb-12 lg:pb-16" aria-labelledby="getting-started-heading">
        <Card className="p-5 sm:p-6 lg:p-8">
          <h2 id="getting-started-heading" className="font-serif text-3xl font-semibold text-charcoal-950">
            How to get started
          </h2>
          <ol className="mt-5 list-decimal space-y-3 pl-5 text-sm leading-7 text-stone-600 marker:font-semibold marker:text-bronze-600">
            <li><strong className="text-charcoal-950">Tell me a little about yourself.</strong> Send an inquiry with what you’re working toward and which type of training interests you.</li>
            <li><strong className="text-charcoal-950">Meet me in person.</strong> We’ll talk through your goals, your current routine, and where you’d like to train.</li>
            <li><strong className="text-charcoal-950">Set up your first workout.</strong> If we both feel it’s a good fit, we’ll agree on the schedule, equipment, and payment before we begin.</li>
          </ol>
        </Card>
      </section>

      <section className="pb-12 lg:pb-16" aria-labelledby="faq-heading">
        <Card className="p-5 sm:p-6 lg:p-8">
          <h2 id="faq-heading" className="font-serif text-3xl font-semibold text-charcoal-950">Frequently asked questions</h2>
          <div className="mt-4 divide-y divide-stone-200">
            {faqs.map(({ question, body }) => (
              <details key={question} className="py-4">
                <summary className="cursor-pointer text-base font-semibold leading-6 text-charcoal-950 marker:text-bronze-600">
                  {question}
                </summary>
                <p className="mt-3 max-w-3xl text-sm leading-7 text-stone-600">{body}</p>
              </details>
            ))}
          </div>
        </Card>
      </section>
    </PublicSiteShell>
  );
}
