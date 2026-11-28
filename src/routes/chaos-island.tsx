import { createFileRoute } from '@tanstack/react-router'
import { useEffect, useState } from 'react'

export const Route = createFileRoute('/chaos-island')({
  component: ChaosIslandPreview,
  head: () => ({
    meta: [
      { title: 'Chaos Island — Prévisualisation' },
      { name: 'description', content: 'Prévisualisation interactive de Chaos Island Survival.' },
    ],
  }),
})

const zones = [
  { name: 'Plage', left: '9%', top: '68%', color: '#e8c58a' },
  { name: 'Forêt', left: '31%', top: '43%', color: '#2f7052' },
  { name: 'Montagne', left: '61%', top: '28%', color: '#74756c' },
  { name: 'Ruines', left: '76%', top: '55%', color: '#9a7b62' },
]

function ChaosIslandPreview() {
  const [phase, setPhase] = useState<'Lobby' | 'Survival' | 'Results'>('Lobby')
  const [seconds, setSeconds] = useState(30)
  const [players, setPlayers] = useState(1)
  const [survival, setSurvival] = useState(0)

  useEffect(() => {
    if (phase !== 'Lobby') return
    const timer = window.setInterval(() => {
      setSeconds((value) => {
        if (value <= 1) {
          setPhase('Survival')
          setSurvival(0)
          return 30
        }
        return value - 1
      })
    }, 1000)
    return () => window.clearInterval(timer)
  }, [phase])

  useEffect(() => {
    if (phase !== 'Survival') return
    const timer = window.setInterval(() => setSurvival((value) => value + 1), 1000)
    return () => window.clearInterval(timer)
  }, [phase])

  const startNow = () => {
    setPhase('Survival')
    setSurvival(0)
  }

  const finish = () => setPhase('Results')

  const restart = () => {
    setPhase('Lobby')
    setSeconds(30)
  }

  return (
    <div className="min-h-screen pt-16 overflow-hidden bg-[#081411] text-white">
      <section className="relative h-[calc(100vh-4rem)] min-h-[680px] isolate">
        <div className="absolute inset-0 bg-[radial-gradient(circle_at_65%_35%,rgba(82,153,111,.25),transparent_28%),linear-gradient(160deg,#10251d,#07100d_70%)]" />
        <div className="absolute inset-x-0 bottom-0 h-40 bg-[#0d7a74]/30 blur-xl" />

        {zones.map((zone) => (
          <div
            key={zone.name}
            className="absolute rounded-full border border-white/10 shadow-2xl opacity-90"
            style={{
              left: zone.left,
              top: zone.top,
              width: zone.name === 'Montagne' ? '25%' : '29%',
              height: zone.name === 'Montagne' ? '25%' : '30%',
              background: `radial-gradient(circle at 40% 35%, ${zone.color}, rgba(10,20,17,.95))`,
              transform: 'translate(-50%, -50%) rotate(-8deg)',
            }}
          />
        ))}

        <div className="absolute left-1/2 top-[58%] h-[58%] w-[90%] -translate-x-1/2 rounded-[50%] border-[18px] border-[#d0aa72]/25 bg-[#1d4d3b] shadow-[0_-20px_80px_rgba(52,154,112,.22)]" />

        {phase === 'Lobby' && (
          <div className="absolute left-1/2 top-1/2 w-[min(90%,430px)] -translate-x-1/2 -translate-y-1/2 rounded-3xl border border-white/15 bg-[#09130f]/85 p-8 text-center backdrop-blur-xl shadow-2xl">
            <p className="mb-3 text-xs uppercase tracking-[0.35em] text-[#9bc9ad]">Survival · Lobby</p>
            <h1 className="font-serif text-5xl font-bold">Chaos Island</h1>
            <div className="mx-auto my-6 grid h-28 w-28 place-items-center rounded-full border border-white/15 bg-black/20">
              <span className="font-serif text-6xl font-bold text-[#e4c98b]">{seconds}</span>
            </div>
            <p class="mb-6 text-sm text-white/60">{players} / 20 joueurs</p>
            <div className="grid grid-cols-2 gap-3">
              <button
                onClick={() => setPlayers((value) => Math.min(20, value + 1))}
                className="rounded-full border border-white/15 px-4 py-3 text-sm hover:bg-white/5"
              >
                Ajouter joueur
              </button>
              <button
                onClick={startNow}
                className="rounded-full bg-[#e4c98b] px-4 py-3 text-sm font-bold text-[#111b16] hover:bg-[#f2d99d]"
              >
                Démarrer
              </button>
            </div>
          </div>
        )}

        {phase === 'Survival' && (
          <>
            <div className="absolute left-6 top-6 flex gap-3">
              <HudCard label="Temps" value={`${survival}s`} />
              <HudCard label="Joueurs" value="8 vivants" />
              <HudCard label="Zone" value="Forêt" />
            </div>

            <div className="absolute right-6 top-6 w-64 rounded-2xl border border-white/10 bg-[#09130f]/75 p-4 backdrop-blur-lg">
              <p class="text-xs uppercase tracking-[0.25em] text-[#9bc9ad]">Directeur</p>
              <p class="mt-2 font-serif text-xl">Tempête imminente</p>
              <div class="mt-3 h-1.5 overflow-hidden rounded-full bg-white/10">
                <div class="h-full w-[68%] bg-[#78a9d1]" />
              </div>
            </div>

            <div className="absolute bottom-6 left-1/2 flex -translate-x-1/2 items-end gap-2 rounded-2xl border border-white/10 bg-[#09130f]/75 p-3 backdrop-blur-lg">
              {['Bois', 'Pierre', 'Nourriture', 'Pioche', 'Abri'].map((item, index) => (
                <div key={item} className="grid h-14 w-14 place-items-center rounded-xl border border-white/10 bg-white/5 text-center text-[10px] text-white/70">
                  <span>{index + 1}</span>
                  <span>{item}</span>
                </div>
              ))}
            </div>

            <button
              onClick={finish}
              className="absolute bottom-6 right-6 rounded-full border border-red-300/20 bg-red-950/70 px-5 py-3 text-sm text-red-100"
            >
              Terminer la manche
            </button>
          </>
        )}

        {phase === 'Results' && (
          <div className="absolute left-1/2 top-1/2 w-[min(90%,520px)] -translate-x-1/2 -translate-y-1/2 rounded-3xl border border-white/15 bg-[#09130f]/90 p-8 text-center backdrop-blur-xl shadow-2xl">
            <p class="text-xs uppercase tracking-[0.35em] text-[#9bc9ad]">Fin de manche</p>
            <h1 className="mt-3 font-serif text-5xl">Survie</h1>
            <div className="my-7 grid grid-cols-2 gap-3">
              <div className="rounded-2xl border border-white/10 p-5">
                <p className="text-sm text-white/50">Durée</p>
                <p className="mt-1 font-serif text-3xl">{survival}s</p>
              </div>
              <div className="rounded-2xl border border-white/10 p-5">
                <p className="text-sm text-white/50">Récompense</p>
                <p className="mt-1 font-serif text-3xl text-[#e4c98b]">{Math.floor(survival / 10)} ✦</p>
              </div>
            </div>
            <button onClick={restart} className="rounded-full bg-[#e4c98b] px-8 py-3 font-bold text-[#111b16]">
              Retour au lobby
            </button>
          </div>
        )}

        <div className="absolute bottom-4 left-6 hidden text-xs uppercase tracking-[0.2em] text-white/30 lg:block">
          Prévisualisation interactive · Chaos Island Survival
        </div>
      </section>
    </div>
  )
}

function HudCard({ label, value }: { label: string; value: string }) {
  return (
    <div className="min-w-28 rounded-2xl border border-white/10 bg-[#09130f]/75 px-4 py-3 backdrop-blur-lg">
      <p className="text-[10px] uppercase tracking-[0.22em] text-white/45">{label}</p>
      <p className="mt-1 font-serif text-lg">{value}</p>
    </div>
  )
}
