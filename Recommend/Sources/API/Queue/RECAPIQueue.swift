//
//  RECAPIQueue.swift
//  Recommend
//
//  Created by Dmytrii Golovanov on 11.11.2022.
//  Copyright © 2022 Recommend OÜ. All rights reserved.
//

import Foundation

final class RECAPIQueue {
    // RECAPIClient accesses the queue from its serial request queue.
    private var queue: [RECAPIQueueItem] = []

    func add(_ item: RECAPIQueueItem) {
        queue.append(item)
    }

    func next() -> RECAPIQueueItem? {
        guard !queue.isEmpty else { return nil }
        return queue.removeFirst()
    }
}
