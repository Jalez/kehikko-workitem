import { useMemo } from 'react'

import { useHost, type Host as ProtocolHost } from 'kehikot-module-protocol/client/react'
import type { HostEvents } from 'kehikot-module-protocol/client'
import { spaceIdsOf } from 'kehikot-module-protocol'

import { ID } from '../../manifest.ts'

/**
 * What the screen needs from the host: the protocol's `useHost`, narrowed to what this page
 * reads, plus the tracker reading's clock. A plain object, so a screen can be drawn in a test
 * without a host.
 */
export interface Host
  extends Pick<
    ProtocolHost,
    'where' | 'project' | 'projectPath' | 'theme' | 'request' | 'header' | 'footer' | 'ready' | 'selection' | 'openAddress' | 'visible'
  >,
    Partial<Pick<ProtocolHost, 'drawsHeader' | 'headerPressed'>> {
  /**
   * The space the person stands in, by its ids, root first: `[]` is Root, a node like any other. What
   * this page lists is that space's whole subtree (`tracker.get { space }`), the same at every depth.
   */
  space: string[]
  /** When the host's tracker reading last changed (`context.tracker.at`); null before it says. */
  trackerAt: string | null
  /** Whether the host is reading a tracker for this project right now. */
  trackerBusy: boolean
}

export function useKehikot(events: HostEvents = {}): Host {
  const host = useHost(ID, events)
  const trackerAt = host.context?.tracker?.at ?? null
  const trackerBusy = host.context?.tracker?.refreshing ?? false
  const spaceKey = spaceIdsOf(host.context?.space).join('/')
  return useMemo(() => ({ ...host, space: spaceKey ? spaceKey.split('/') : [], trackerAt, trackerBusy }), [host, spaceKey, trackerAt, trackerBusy])
}
