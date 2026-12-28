import { describe, it, expect } from 'vitest'; import { gradeText, gradeNumber } from './grading';
describe('text grading', () => {
 it('supports accent-insensitive comparison when configured', () => expect(gradeText('ELEVE','Élève')).toBe(true));
 it('keeps accents significant in case_space mode', () => expect(gradeText('eleve','élève',{mode:'case_space'})).toBe(false));
 it('supports explicitly accepted answers', () => expect(gradeText('pupil','élève',{acceptedAnswers:['pupil']})).toBe(true));
 it('exact mode respects casing', () => expect(gradeText('Élève','élève',{mode:'exact'})).toBe(false));
});
describe('numeric grading', () => {
 it('accepts decimal comma and tolerance', () => expect(gradeNumber('99,995',100,0.01)).toBe(true));
 it('rejects outside tolerance', () => expect(gradeNumber('99.9',100,0.01)).toBe(false));
});