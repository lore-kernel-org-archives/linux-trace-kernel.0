Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796791009;
	b=T66985MCl2Es46ywMP9aoV7FAUd4Z+wFkZagPTGgf6sbxwCdd3fDv4Rtr4Z8z1/wcS9D
	 4KFwEsoFkljtxf1FaXR+gN7Vc89dQ7IYCkf0O5fCfLdNOPzdHKnJBOgsK5/pxRfdUJ/a7
	 7UjYJprh+gn1TUCSnTSGUrnZXCTJVsAatSfkQJce5GbW2RJkrZLzArp+Wber3I75Aqsu7
	 J/DByhKSrKknF8cc3NqLRBgf62zbNvvpHi90V4KFPOYSlZ4E8kaH5WsBsW//InJ3/bGFk
	 r5nQJTM2UXsfn/LjNNMpdaHF3SDvFpYLCBjRK6HI03CkMvyXgg/BbSxOowyhionTM7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796791009;
	h=Received:DKIM-Signature:Date:To:Cc:From:Message-Id:In-Reply-To:
	 References:Subject;
	bh=910T9ONEwhtuxj9ldeqkOVuBkOdScEaw+o9Q8SC+bGQ=;
	b=VuWT9OoKFIYVB904ISUb57UKJuwZfDHkL4qQqxa3io1Yr9gzn+GqTW5bJFuJmyUa5SUl
	 ZGmrOWI4VTUqX3ibjdoNVnwiD/AQa6yacAosGjY7SyJAOrqjikn1LyNuW0d2ml/f3AjX7
	 sQyPQCcQZi/gLNxyM1uw0RN3TIjKDyX+9F0Az7uXsV7Z+DkQvhzw4cS9KF8OW9N1xUYDo
	 Dq1wa969ORUIlpyvH+aeaSQI9aD0NfqZu2pI4DJZdQ/gDsaeif0eji/aKvYx4M0IuZE2v
	 FFrqz/Y8MOEjhU/YLdqmntaFhaao1DHeaQ6HRSRbAOcgY1G2ZIbwtnyvPVfa7ejJ3bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b="0/Wm0Cnb";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78A01606A333;
	Wed,  9 Dec 2026 04:36:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=0/Wm0Cnb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E8AE61F00A04;
	Wed,  9 Dec 2026 04:36:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796791009;
	bh=910T9ONEwhtuxj9ldeqkOVuBkOdScEaw+o9Q8SC+bGQ=;
	h=Date:To:Cc:From:In-Reply-To:References:Subject;
	b=0/Wm0CnbsaOEZ4AhRqNjZleRPxzuyxUTqZYOnE2icPeJKC2tGZigXUpsbYlk0G2d6
	 Gb4Gg/vZq6FNcxx0QIyqFp4Z0F/reXOmkIaPbfOOE675lYFZDa8wPMTUJ2QQdWbcSB
	 wRokVsS6VhOSc5J5XkUOKfAty3+/jEekiR2t5lZc=
Date: Tue, 08 Dec 2026 20:36:48 -0800
To:
 Masami Hiramatsu <mhiramat@kernel.org>, Matt Wu <wuqiang.matt@bytedance.com>
Cc: linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org,
 Andrew Morton <akpm@linux-foundation.org>,
 Shashank Mohan Jain <jain.sm@gmail.com>, stable@vger.kernel.org
From: Andrew Morton <akpm@linux-foundation.org>
Message-Id: <11c3ffcb95c54bd7a67b19d3f0ae678e.1@linux-foundation.org>
In-Reply-To: <11c3ffcb95c54bd7a67b19d3f0ae678e.0@linux-foundation.org>
References: <11c3ffcb95c54bd7a67b19d3f0ae678e.0@linux-foundation.org>
Subject: [PATCH 1/2] objpool: keep objpool_push() correct when a push from NMI nests in it
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list

From: Shashank Mohan Jain <jain.sm@gmail.com>

objpool_push() adds an object to the slot of the local CPU with
interrupts disabled. It reserves an entry with a cmpxchg() on
slot->tail, writes the entry, and publishes it with
smp_store_release(&slot->last, tail + 1).

A push from NMI context can still interrupt it and push to the same
slot. kretprobes may run in NMI context since commit e03b4a084ea6
("kprobes: Remove NMI context check"). At the time, kretprobe instances
came from a CAS-based lockless freelist, which tolerates that. Commit
4bbd93455659 ("kprobes: kretprobe scalability improvement") moved
kretprobes and rethook to objpool.

With rethook, rethook_trampoline_handler() recycles instances with
objpool_push() after the user handler has run, when no kprobe is marked
running anymore; rethook_flush_task() does the same. An NMI that arrives
during such a push and runs a function probed by the same kretprobe takes
an instance in pre_handler_kretprobe(), and when the function returns
inside the NMI, pushes it back to the same slot. This needs a kretprobe
on a function that runs both in NMI context and outside it, for instance
one that perf calls from the PMU NMI handler on x86. Before v6.14, fprobe
also used rethook and could push from NMI the same way, with one pool
shared by all functions of an fprobe.

kretprobes without rethook are not affected: kretprobe_trampoline_handler()
and kprobe_flush_task() run under kprobe_busy_begin(), so a kprobe hit in
NMI context is counted as missed.

If the NMI lands between the reservation and the publication of the
interrupted push, it reserves the next entry, writes it and moves
slot->last past the entry of the interrupted push, which is not written
yet:

  CPU0 (irqs off)          CPU0 NMI              CPU1
  ---------------          --------              ----
  reserve entry t
                           reserve entry t+1
                           write entry t+1
                           last = t+2
                                                 pop: t < last,
                                                 returns entries[t]
  write entry t
  last = t+1

This has three effects:

- A pop on another CPU can take entry t before it is written. It gets
  whatever the ring held at that position: NULL, or a stale pointer to
  an object that was popped earlier and may still be in use, so the same
  object is handed out twice. The object pushed at t can never be popped
  again, so it is lost to the pool.
- The interrupted push moves slot->last backwards. If both entries were
  popped in between, head is now ahead of last, and
  __objpool_try_get_slot() spins with interrupts disabled until the next
  push to that slot. Only the owning CPU pushes there, so a pop on that
  CPU never comes back.
- Even without a concurrent pop, the entry of the NMI stays invisible
  until the next push. The WARN_ON_ONCE() sanity check can also fire
  spuriously, because it compares a snapshot of tail taken before the
  NMI with head read after it.

During the review of objpool, nested pushes were assumed not to happen
because the push runs with interrupts disabled. kretprobes push from NMI
context, though.

Publish the entries in order instead:

- A push advances slot->last only while last points at its own entry,
  meaning all earlier entries are written. It then also publishes the
  entries of pushes that interrupted it, which have completed by the
  time it resumes.
- A push that interrupted another one leaves slot->last alone. The
  interrupted push publishes both entries when it resumes.
- This needs a cmpxchg(). Masami sketched a plain-store version of
  this catch-up loop during the objpool review [1]. With a plain store,
  a nested push can take over as soon as last reaches its entry and
  publish it, and the store of an older tail by the interrupted push
  then moves last backwards, below head if a remote pop took the
  entries meanwhile. A pop from NMI on this CPU would then spin
  forever, as the interrupted push cannot resume to repair last.
- Read head for the sanity check only once the entry is reserved.

Without nesting, the push now costs one cmpxchg() and one extra read of
tail instead of one store.

Found with a TLA+ model of the push and pop paths (sequentially
consistent memory, one level of nesting), with a task push that an NMI
push can interrupt at every step and pops on another CPU. TLC finds pops
of unwritten entries, objects handed out twice and last moving backwards
with the current code. With this change it finds no violation for up to
five objects, four task pushes, three nested pushes and five remote
pops. In the same model, the plain-store variant hands out no bad
objects but lets last fall behind head.

On 4-CPU UML, the KUnit test added in the next patch lets an hrtimer
push while a task push is in progress. Before this change, it leaves
6960 to 7053 entries unpublished in 5 seconds. With a popper on another
CPU, it hands out objects twice and loses them until all 30 objects of
the task are gone. After this change, none of these happen (3 runs
each).

Link: https://lore.kernel.org/20260928084125.67104-1-jain.sm@gmail.com
Link: https://patch.msgid.link/20260928084125.67104-2-jain.sm@gmail.com
Link: https://lore.kernel.org/all/20231012230237.45726dfad125cf0e8d00ba53@kernel.org/ [1]
Fixes: b4edb8d2d464 ("lib: objpool added: ring-array based lockless MPMC")
Signed-off-by: Shashank Mohan Jain <jain.sm@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Masami Hiramatsu <mhiramat@kernel.org>
Cc: Matt Wu <wuqiang.matt@bytedance.com>
Cc: <stable@vger.kernel.org>

 include/linux/objpool.h |   37 +++++++++++++++++++++++++++++--------
 1 file changed, 29 insertions(+), 8 deletions(-)

--- a/include/linux/objpool.h~objpool-keep-objpool_push-correct-when-a-push-from-nmi-nests-in-it
+++ a/include/linux/objpool.h
@@ -194,19 +194,40 @@ __objpool_try_add_slot(void *obj, struct
 	struct objpool_slot *slot = pool->cpu_slots[cpu];
 	uint32_t head, tail;
 
-	/* loading tail and head as a local snapshot, tail first */
+	/*
+	 * Only the local CPU pushes to its slot, with irqs disabled, but a
+	 * push from NMI context (a kretprobe'd function returning in NMI)
+	 * can interrupt this one at any point.
+	 */
 	tail = READ_ONCE(slot->tail);
+	while (!try_cmpxchg_acquire(&slot->tail, &tail, tail + 1))
+		;
 
-	do {
-		head = READ_ONCE(slot->head);
-		/* fault caught: something must be wrong */
-		WARN_ON_ONCE(tail - head > pool->nr_objs);
-	} while (!try_cmpxchg_acquire(&slot->tail, &tail, tail + 1));
+	/*
+	 * fault caught: something must be wrong.  Read head only after the
+	 * reservation: a nested push and a pop on another CPU could have
+	 * moved head past an older snapshot of tail.
+	 */
+	head = READ_ONCE(slot->head);
+	WARN_ON_ONCE(tail - head > pool->nr_objs);
 
 	/* now the tail position is reserved for the given obj */
 	WRITE_ONCE(slot->entries[tail & slot->mask], obj);
-	/* update sequence to make this obj available for pop() */
-	smp_store_release(&slot->last, tail + 1);
+
+	/*
+	 * Update 'last' to make this obj available for pop(), in order:
+	 * 'last' must never move past an entry that is not written yet.
+	 * If this push interrupted another push to this slot, the entry of
+	 * the interrupted push comes first and is not written yet: leave
+	 * 'last' alone, the interrupted push publishes both when it resumes.
+	 * Pushes that interrupted this one have completed by now, so publish
+	 * their entries too.  A plain store is not enough: another nested
+	 * push can take over publishing as soon as 'last' reaches its entry.
+	 */
+	while (try_cmpxchg_release(&slot->last, &tail, tail + 1)) {
+		if (++tail == READ_ONCE(slot->tail))
+			break;
+	}
 
 	return 0;
 }
_
