const phase = process.argv[2] ?? 'full';
if (phase !== 'entry' && phase !== 'full') {
    throw new Error('Usage: node route.mjs [entry|full]');
}

const steps = [
    { id: 'detect', kind: 'discovery', label: 'Detect apps and clients', data: { icon: 'search' } },
    { id: 'plan', kind: 'review', label: 'Review the plan', data: { icon: 'clipboard' } },
    { id: 'install', kind: 'setup', label: 'Install and register', data: { icon: 'plug' } },
    { id: 'verify', kind: 'verification', label: 'Check server replies', data: { icon: 'check' } },
];

const entities = phase === 'entry' ? steps.slice(0, 2) : steps;
const relationships = entities.slice(1).map(({ id }, index) => ({
    id: `${steps[index].id}-${id}`,
    kind: 'then',
    from: steps[index].id,
    to: id,
}));

console.log(JSON.stringify({ protocolVersion: 0, schema: 'graph/v0', entities, relationships }));
