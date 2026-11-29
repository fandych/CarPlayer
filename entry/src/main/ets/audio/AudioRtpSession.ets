export interface AudioRtpSession {
  host: string;
  dataPort: number;
  controlPort: number;
  streamKey: Uint8Array;
  sampleRate: number;
}

export function validateAudioRtpSession(session: AudioRtpSession): void {
  if (!session.host || session.dataPort < 1 || session.dataPort > 65535 ||
    session.controlPort < 0 || session.controlPort > 65535 || session.streamKey.length !== 32 ||
    (session.sampleRate !== 44100 && session.sampleRate !== 48000)) {
    throw new Error('Invalid AirPlay audio stream configuration');
  }
}
