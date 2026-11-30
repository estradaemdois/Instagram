import React, {useEffect, useState} from 'react';
import {AbsoluteFill, Audio, Img, OffthreadVideo, Sequence, interpolate, staticFile, useCurrentFrame, useVideoConfig, continueRender, delayRender} from 'remotion';

// Reels 9:16 no "estilo verde" (o mesmo do CarrosselBM): mídia em tela cheia com zoom lento,
// texto em Montserrat ExtraBold branca sobre faixa verde, ondas verdes opcionais (som/vibração).
// Cada cena pode ter imagem (.jpg/.png) ou vídeo (.mp4). Áudios entram por trilhas com início e volume.
export type CenaRV = {midia: string; inicio: number; fim: number; texto?: string; nota?: string; ondas?: boolean; escuro?: boolean};
export type TrilhaRV = {arquivo: string; inicio: number; fim?: number; volume?: number};
export type PropsRV = {pasta: string; fontes: {media: string; forte: string}; cenas: CenaRV[]; trilhas?: TrilhaRV[]};

const VERDE = '#009734';
const VIVO = '#01CB37';

const useFontes = (pasta: string, f: PropsRV['fontes']) => {
  const [h] = useState(() => delayRender('fontes RV'));
  useEffect(() => {
    Promise.all(
      [[f.media, '600'], [f.forte, '800']].map(([a, w]) =>
        new FontFace('RV', `url(${staticFile(`${pasta}/${a}`)})`, {weight: w}).load().then((x) => document.fonts.add(x)),
      ),
    ).then(() => continueRender(h)).catch(() => continueRender(h));
  }, [h, pasta, f]);
};

const Ondas: React.FC = () => {
  const f = useCurrentFrame();
  return (
    <AbsoluteFill style={{alignItems: 'center', justifyContent: 'center'}}>
      {[0, 1, 2, 3].map((k) => {
        const p = ((f + k * 15) % 60) / 60;
        return (
          <div key={k} style={{position: 'absolute', width: 200 + p * 900, height: 200 + p * 900, borderRadius: '50%', border: `${6 - p * 4}px solid ${VIVO}`, opacity: (1 - p) * 0.8, top: 760 - (200 + p * 900) / 2}} />
        );
      })}
    </AbsoluteFill>
  );
};

const Cena: React.FC<{pasta: string; c: CenaRV; dur: number}> = ({pasta, c, dur}) => {
  const f = useCurrentFrame();
  const z = interpolate(f, [0, dur], [1.0, 1.12]);
  const entra = interpolate(f, [0, 8], [0, 1], {extrapolateRight: 'clamp'});
  const textoIn = interpolate(f, [4, 14], [40, 0], {extrapolateLeft: 'clamp', extrapolateRight: 'clamp'});
  const src = staticFile(`${pasta}/${c.midia}`);
  const video = c.midia.endsWith('.mp4');
  return (
    <AbsoluteFill style={{background: '#000', opacity: entra}}>
      <AbsoluteFill style={{transform: `scale(${z})`}}>
        {video ? <OffthreadVideo src={src} muted style={{width: '100%', height: '100%', objectFit: 'cover'}} /> : <Img src={src} style={{width: '100%', height: '100%', objectFit: 'cover'}} />}
      </AbsoluteFill>
      {c.escuro && <AbsoluteFill style={{background: 'rgba(0,0,0,0.55)'}} />}
      <AbsoluteFill style={{background: 'linear-gradient(180deg, rgba(0,0,0,0) 45%, rgba(0,0,0,0.55) 100%)'}} />
      {c.ondas && <Ondas />}
      {c.texto && (
        <div style={{position: 'absolute', left: 70, right: 70, bottom: 330, display: 'flex', flexDirection: 'column', alignItems: 'center', gap: 18, transform: `translateY(${textoIn}px)`}}>
          <div style={{background: VERDE, color: '#FFF', borderRadius: 28, padding: '22px 36px', fontFamily: 'RV', fontWeight: 800, fontSize: 66, lineHeight: 1.12, textAlign: 'center', textWrap: 'balance', boxShadow: '0 10px 40px rgba(0,0,0,0.35)'} as React.CSSProperties}>
            {c.texto}
          </div>
          {c.nota && <div style={{color: '#FFF', fontFamily: 'RV', fontWeight: 600, fontSize: 32, textAlign: 'center', textShadow: '0 2px 12px rgba(0,0,0,0.8)'}}>{c.nota}</div>}
        </div>
      )}
    </AbsoluteFill>
  );
};

export const ReelVerde: React.FC<PropsRV> = ({pasta, fontes, cenas, trilhas}) => {
  useFontes(pasta, fontes);
  const {fps} = useVideoConfig();
  return (
    <AbsoluteFill style={{background: '#000'}}>
      {cenas.map((c, k) => {
        const de = Math.round(c.inicio * fps), dur = Math.round((c.fim - c.inicio) * fps);
        return (
          <Sequence key={k} from={de} durationInFrames={dur}>
            <Cena pasta={pasta} c={c} dur={dur} />
          </Sequence>
        );
      })}
      {(trilhas ?? []).map((t, k) => {
        const de = Math.round(t.inicio * fps);
        const dur = t.fim ? Math.round((t.fim - t.inicio) * fps) : undefined;
        return (
          <Sequence key={`a${k}`} from={de} durationInFrames={dur}>
            <Audio
              src={staticFile(`${pasta}/${t.arquivo}`)}
              volume={(f) => {
                const v = t.volume ?? 1;
                const sai = dur ? interpolate(f, [dur - 30, dur], [v, 0], {extrapolateLeft: 'clamp', extrapolateRight: 'clamp'}) : v;
                return Math.min(sai, interpolate(f, [0, 6], [0, v], {extrapolateRight: 'clamp'}));
              }}
            />
          </Sequence>
        );
      })}
    </AbsoluteFill>
  );
};
