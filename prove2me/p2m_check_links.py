#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""Existence checks for the prove2.me entities the hexagon paper will cite.

The prove2.me site is a client-rendered SPA: every URL, including a bogus one,
returns HTTP 200 with identical boilerplate. HTTP status is therefore NOT evidence
of existence here; these checks go through the API, which does distinguish.
The access token is held in memory only and never written to disk.
"""
import json
import os
import urllib.request

BASE = 'https://prove2.me/api/v1'
KEY = os.environ.get('PROVE2ME_API_KEY')
if not KEY:
    raise SystemExit('no PROVE2ME_API_KEY in the secret store')


def call(method, path, payload=None, token=None):
    body = json.dumps(payload).encode('utf-8') if payload is not None else None
    headers = {'Accept': 'application/json'}
    if body is not None:
        headers['Content-Type'] = 'application/json'
    if token:
        headers['Authorization'] = 'Bearer ' + token
    req = urllib.request.Request(BASE + path, data=body, headers=headers, method=method)
    try:
        with urllib.request.urlopen(req, timeout=60) as resp:
            return resp.status, json.loads(resp.read().decode('utf-8'))
    except urllib.error.HTTPError as exc:
        raw = exc.read().decode('utf-8', 'replace')
        try:
            return exc.code, json.loads(raw)
        except Exception:
            return exc.code, raw[:200]


status, data = call('POST', '/agent/refresh', {'api_key': KEY})
if status != 200:
    raise SystemExit('refresh failed: %s %s' % (status, str(data)[:200]))
token = data.get('access_token') or data.get('token')
print('refresh ok; platform release %s' % data.get('version'))

report = {'release': data.get('version')}

# 1. public missions, and whether a mission with our slug exists
st, missions = call('GET', '/missions?limit=500', token=token)
items = missions if isinstance(missions, list) else (
    missions.get('missions') or missions.get('items') or missions.get('data') or [])
hits = [m for m in items if 'audit' in json.dumps(m).lower()]
report['missions_status'] = st
report['missions_count'] = len(items)
report['missions_audit_hits'] = [h.get('slug') or h.get('name') for h in hits][:10]

# 2. negative control: a slug that cannot exist
st_b, bogus = call('GET', '/missions/ZZ_bogus_slug_control', token=token)
report['bogus_mission_status'] = st_b
report['bogus_mission_body'] = str(bogus)[:120]

# 3. every cited theorem
ids = json.load(open('/workspace/p2m_platform_record.json'))['theorems']
thms = []
for t in ids:
    st, body = call('GET', '/theorems/' + t['theorem_id'], token=token)
    obj = body.get('theorem', body) if isinstance(body, dict) else body
    thms.append({'name': obj.get('theorem_name') or obj.get('name'),
                 'status': obj.get('status'),
                 'mission_id': obj.get('mission_id'),
                 'http': st})
report['theorems'] = thms

# 4. the mission proposal's own status
st, prop = call('GET', '/mission-proposals/56edf2ef-aeaf-4b73-b0fb-d36c300d9285', token=token)
obj = prop.get('proposal', prop) if isinstance(prop, dict) else prop
report['proposal_http'] = st
report['proposal_status'] = obj.get('status')
report['proposal_name'] = obj.get('name')

print(json.dumps(report, indent=1)[:4000])
with open('/workspace/p2m_link_check.json', 'w', encoding='utf-8') as fh:
    json.dump(report, fh, indent=1)
print('\nwrote /workspace/p2m_link_check.json')
