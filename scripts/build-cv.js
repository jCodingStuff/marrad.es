const { spawnSync } = require('child_process');
const path = require('path');

const CV_DIR = path.join(__dirname, '..', 'cv');
const CV_SOURCES = {
  'assets/docs/cv_julian_marrades.pdf': 'cv-en.typ',
  'assets/docs/cv_julian_marrades_es.pdf': 'cv-es.typ',
};
const CV_FILES = [...Object.values(CV_SOURCES), 'layout.typ'].map(file => path.join(CV_DIR, file));

function compileCV(source) {
  const result = spawnSync('typst', [
    'compile',
    '--format', 'pdf',
    '--ignore-system-fonts',
    '--diagnostic-format', 'short',
    path.join(CV_DIR, source), '-',
  ]);
  if (result.error?.code === 'ENOENT') {
    throw new Error('Install the Typst CLI and make sure typst is on PATH to build the CV.');
  }
  if (result.error) throw result.error;

  const diagnostics = result.stderr.toString().trim();
  if (result.status !== 0) {
    const failure = result.signal ?? `exit ${result.status}`;
    throw new Error(`Typst could not compile ${source} (${failure}):\n${diagnostics}`);
  }
  if (diagnostics.includes('warning: unknown font family:')) {
    throw new Error(`Typst could not find the bundled CV font. Check typst fonts --ignore-system-fonts:\n${diagnostics}`);
  }
  if (diagnostics) console.warn(diagnostics);
  return result.stdout;
}

function compileCVs() {
  return new Map(Object.entries(CV_SOURCES).map(([asset, source]) => [asset, compileCV(source)]));
}

module.exports = { CV_FILES, compileCVs };
