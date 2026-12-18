const { spawnSync } = require('child_process');
const path = require('path');

const CV_SOURCE = path.join(__dirname, '..', 'cv', 'cv.typ');
const CV_ASSET = 'assets/docs/cv_julian_marrades.pdf';

function compileCV() {
  const result = spawnSync('typst', [
    'compile',
    '--format', 'pdf',
    '--ignore-system-fonts',
    '--diagnostic-format', 'short',
    CV_SOURCE, '-',
  ]);
  if (result.error?.code === 'ENOENT') {
    throw new Error('Install the Typst CLI and make sure typst is on PATH to build the CV.');
  }
  if (result.error) throw result.error;

  const diagnostics = result.stderr.toString().trim();
  if (result.status !== 0) {
    const failure = result.signal ?? `exit ${result.status}`;
    throw new Error(`Typst could not compile the CV (${failure}):\n${diagnostics}`);
  }
  if (diagnostics.includes('warning: unknown font family:')) {
    throw new Error(`Typst could not find the bundled CV font. Check typst fonts --ignore-system-fonts:\n${diagnostics}`);
  }
  if (diagnostics) console.warn(diagnostics);
  return result.stdout;
}

module.exports = { CV_SOURCE, CV_ASSET, compileCV };
