export type TextMode = 'exact' | 'case_space' | 'accent_optional';
export interface TextGradeOptions { mode?: TextMode; acceptedAnswers?: string[] }
export function normalizeText(value: string, mode: TextMode = 'accent_optional'): string {
  let result = value.trim().replace(/\\s+/g, ' ');
  if (mode !== 'exact') result = result.toLocaleLowerCase();
  if (mode === 'accent_optional') result = result.normalize('NFD').replace(/[\\u0300-\\u036f]/g, '');
  return result;
}
export function gradeText(answer: string, expected: string, options: TextGradeOptions = {}): boolean {
  const mode = options.mode ?? 'accent_optional';
  const accepted = [expected, ...(options.acceptedAnswers ?? [])];
  return accepted.some(candidate => normalizeText(answer, mode) === normalizeText(candidate, mode));
}
export function gradeNumber(answer: string, expected: number, tolerance = 0): boolean {
  const parsed = Number(answer.trim().replace(',', '.'));
  return Number.isFinite(parsed) && Math.abs(parsed - expected) <= Math.max(0, tolerance);
}
// Le scoring de points doit être exécuté/validé côté serveur, pas par le navigateur.
