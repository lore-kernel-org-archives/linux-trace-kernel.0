Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267723;
	b=whtYGv8ey+C5FjVL3bS66Z92Dxp4nS9PZOEupQosFf6qg8Hl1ThGup7eIYR5wjKtYKSi
	 aGlgywX77/uNqvOT6pfK2Q6+M4NKCQP+ktuBTsukI7pbq8Mn7FdH0jIOkB0XGT5rbAeBW
	 M4DKxwOopimpOJU+LP/ZmS2e7B7rVSjhoPHN26tjSCUwTmhtbosGeUt23il6P/T+LIyQS
	 QMKmC7gkYdAWulre+Gk0rv9AJj2lekF8ufdHclPZCetuPNjvXVqtCpgEWhcswlq9NJH0u
	 ugaH14kuOSvchTaHbqmqpi9YtGp/sSSgHIwnUfOExCN7CCgudOwhsARCB+NqnPOr0Pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267723;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OQQIZlfQuSvJIZ2jNzadR13R9NarF81u/YRq2JMqE5w=;
	b=4oqOk1E9TkX8ktBmCKQ5y+lc/lE9CBB0JJ1rxmcsSRnHNk7ZZuPwBYIjVbzt2BVhI8hu
	 R1znDTKt1noBP7LmadFm3TMYV4M+PEgWeAT2hJrH18Ib5PyuFuLASYM80tMNqNpj6SiWv
	 6Vhj9wezi+Ww7b+LxXrbMCASQwjIP4W3SZ3kfreqDk5FD3GsYmTjwup3QtfOIyPzX695M
	 URzvnggn32XM0CD5uIkWErpp6rFFLHTunYTHjMsfnOGNpUD6dmeCysepLPTcmSCt6WlD2
	 Z08niSUTA9S6uFspe4Oehmotr26MCIZZzUR7geKZi/JH6ZOp9RzsOFJRjfVpWSvz7ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XCItzlj6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47D21606A686
	for <linux-trace-kernel@vger.kernel.org>; Mon, 14 Dec 2026 17:02:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XCItzlj6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 086E91F01569;
	Mon, 14 Dec 2026 17:02:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797267723;
	bh=OQQIZlfQuSvJIZ2jNzadR13R9NarF81u/YRq2JMqE5w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XCItzlj6ELL97YHDzVK6qDkAsX1bI3+2Cbhmclk3MHkINc7wZaDWTcWIzL9sBxvYY
	 2xSEf0NbDLhCVkwsDDhbJ6wevyfXUT4fc2RCPTMmsizbrtmFBg9WvfHrq/ArxBdMG7
	 nJtxXUwZfLFhBeHS97ivS5zx76bA2BYTkzdbgfHzpFU1EnksmA9xx5hKn8xMvXQzn0
	 /GncfXVLkRtHgbYzqgQ24+Su98kKQuP92K51U9ZzEQ+WCNn8mICVqi02r5Mc7gqJPN
	 x+FZhuOJWh0qxSQUCVCiNcddhyv1My0/xJRzg5wTzMvVl4cbMEG85M9HrOlmsyxqvJ
	 v3raRD3iNaK5g==
Message-ID: <sashiko-outbox-269104@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 12/15] rv: Add tlob hybrid automaton monitor
Reply-To: sashiko-reviews@lists.linux.dev
To: wen.yang@linux.dev
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <101648efc70bbfe351cb5da5e6c5626162c7f209.1797263673.git.wen.yang@linux.dev>
References: <cover.1797263673.git.wen.yang@linux.dev>
 <101648efc70bbfe351cb5da5e6c5626162c7f209.1797263673.git.wen.yang@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 17:02:02 +0000

Thank you for your contribution! Sashiko AI review found 13 potential
issues to consider:
- [Medium] rv: ha_check_invariant_ns() <=3D boundary drops exact-expiry
  tlob hrtimers
- [Medium] rv: tlob_add_uprobe() registers start_probe before stop_probe
- [Medium] rv: preemptible uprobe context races state commit with
  clk_elapsed reset
- [Medium] rv: tlob monitor tracefs ops race disable_tlob() causing
  storage UAF
- [Medium] rv: tlob_release_binding() races tlob_start_task() on
  rec->binding
- [Medium] rv: tlob_start_task() races timer callback on threshold_ns
  and BUDGET_NS()
- [Medium] rv: tlob_start_task() contends on global spinlocks past
  64-task pool cap
- [Medium] rv/tlob: stopped tasks stay active on sched_switch and
  sched_wakeup
- [Medium] rv/tlob: unfiltered sched probes hash all PIDs into
  1024-bucket table
- [Low] rv: monitor_tlob.rst contradicts handle_sched_switch() on
  preempted tasks
- [Low] rv: monitor_tlob.rst misstates error_env_tlob event field on
  sync overruns
- [Low] rv/tlob: TLOB_MAX_NAME comment contradicts NUL-inclusive size
- [Low] rv/tlob: tlob_remove_all_uprobes() rescans da_monitor_ht per
  binding
--

commit c1242ef1bf2bdd207e4313e3f743935ade1836f4
Author: Wen Yang <wen.yang@linux.dev>

rv: Add tlob hybrid automaton monitor

This commit adds the tlob (task latency over budget) per-object hybrid
automaton RV monitor, which tracks a task's elapsed time across a
uprobe-delimited section against a configurable budget enforced by an
hrtimer.

> diff --git a/Documentation/trace/rv/monitor_tlob.rst b/Documentation/trac=
e/rv/monitor_tlob.rst
> new file mode 100644
> index 0000000000000..f51b0bbcb4871
> --- /dev/null
> +++ b/Documentation/trace/rv/monitor_tlob.rst

[ ... ]

> +Violation tracepoints
> +~~~~~~~~~~~~~~~~~~~~~
> +
> +A budget violation emits the framework tracepoint ``error_env_tlob``:
> +``id`` (task pid), ``state``, ``event`` (``"budget_exceeded"``) and
> +``env`` (``clk_elapsed``).

[Severity: Low]
Does error_env_tlob always report event as "budget_exceeded"?

When the budget expires and a state transition event (such as stop or
preempt) runs before the hrtimer callback, ha_monitor_handle_constraint()
detects the invariant failure synchronously and passes
model_get_event_name(event) instead of EVENT_NONE_LBL ("budget_exceeded").
Userspace parsers filtering error_env_tlob for event =3D=3D "budget_exceede=
d"
would miss those synchronous overruns.

[ ... ]

> +- A task preempted between ``set_current_state()`` and ``schedule()``
> +  carries ``prev_state !=3D 0`` and counts as ``sleeping`` although it
> +  stays runnable.

[Severity: Low]
Does handle_sched_switch() actually classify a preempted task as sleeping?

__schedule() passes preempt =3D (sched_mode =3D=3D SM_PREEMPT) to
trace_sched_switch(), and handle_sched_switch() checks
(!preempt && prev_state !=3D TASK_RUNNING) before emitting sleep_tlob.  A
task preempted after set_current_state() therefore emits preempt_tlob and
transitions to waiting, not sleeping.

> diff --git a/kernel/trace/rv/monitors/tlob/tlob.c b/kernel/trace/rv/monit=
ors/tlob/tlob.c
> new file mode 100644
> index 0000000000000..d5b746a6a521c
> --- /dev/null
> +++ b/kernel/trace/rv/monitors/tlob/tlob.c

[ ... ]

> +#define DA_OBJ_EMBEDDED_TYPE struct tlob_record
> +#define RV_MON_TYPE RV_MON_PER_OBJ
> +#define HA_TIMER_TYPE HA_TIMER_HRTIMER
> +#define DA_MON_POOL_SIZE TLOB_MAX_MONITORED
> +#define EVENT_NONE_LBL "budget_exceeded"
> +
> +#include <rv/ha_monitor.h>

[Severity: Medium]
Should DA_MONITOR_HT_BITS be overridden here to match TLOB_MAX_MONITORED?

Without an override, da_monitor.h defaults DA_MONITOR_HT_BITS to 10,
allocating a 1024-bucket hash table (8 KiB, 128 cache lines on 64-bit)
for at most 64 monitored tasks.  Because handle_sched_switch() and
handle_sched_wakeup() attach unconditionally without an active-task fast
path, every context switch and wakeup system-wide hashes pids across all
128 cache lines even when no tasks are monitored.  Setting
DA_MONITOR_HT_BITS to 6 or 7 and short-circuiting the scheduler probes
when no tasks are active would avoid that L1d cache footprint.

[ ... ]

> +static inline bool ha_verify_invariants(struct ha_monitor *ha_mon,
> +					enum states curr_state,
> +					enum events event,
> +					enum states next_state,
> +					u64 time_ns)
> +{
> +	if (curr_state =3D=3D stopped_tlob)
> +		return true;
> +
> +	return ha_check_invariant_ns(ha_mon, clk_elapsed_tlob, time_ns,
> +				     BUDGET_NS(ha_mon));
> +}

[ ... ]

> +	if (event =3D=3D start_tlob)
> +		ha_start_timer_ns(ha_mon, clk_elapsed_tlob, BUDGET_NS(ha_mon),
> +				  time_ns);
> +	else if (next_state =3D=3D stopped_tlob)
> +		ha_cancel_timer(ha_mon);

[Severity: Medium]
Can an exact-expiry hrtimer callback be dropped as stale, leaving an
active window without timer protection?

ha_start_timer_ns() arms the hrtimer for expire - passed, so on a
coarse-tick clocksource where the clock has not ticked since T0,
softexpires can land at exactly T0 + expire.  __hrtimer_run_queues()
fires as soon as basenow >=3D softexpires; if ha_get_ns() in
__ha_monitor_timer_callback() reads T0 + expire, ha_check_invariant_ns()
evaluates time_ns - store <=3D expire_ns as true, ha_timer_stale() treats
the live expiry as stale, and the callback returns HRTIMER_NORESTART
without emitting error_env_tlob.

Because ha_setup_invariants() only arms the hrtimer on start_tlob and
never re-arms it on scheduler transitions, a task that stays blocked or
running without further events will never report the budget overrun.
Using a strict < check in ha_check_invariant_ns() (matching
ha_check_invariant_jiffy()) or arming the timer for expire - passed + 1
would close the boundary.

[ ... ]

> +	scoped_guard(rcu) {
> +		da_mon =3D da_get_monitor(task->pid, NULL);
> +		if (da_mon) {
> +			struct tlob_record *rec =3D da_get_target(da_mon);
> +
> +			/* An open window keeps its budget until it ends. */
> +			if (!da_monitoring(da_mon) ||
> +			    da_state_of(READ_ONCE(da_mon->curr_state)) =3D=3D
> +			    stopped_tlob) {
> +				WRITE_ONCE(rec->threshold_ns, threshold_ns);
> +				WRITE_ONCE(rec->binding, binding);
> +			}
> +		}
> +	}

[Severity: Medium]
Can this WRITE_ONCE(rec->threshold_ns, ...) race with BUDGET_NS() in a
hardirq hrtimer callback?

ha_cancel_timer() uses hrtimer_try_to_cancel(), so an in-flight
__ha_monitor_timer_callback() on another CPU can still be evaluating
ha_timer_stale() -> ha_verify_invariants() -> BUDGET_NS(ha_mon) while the
task enters a new window:

CPU0 (next start)                 CPU1 (<hardirq> stale timer)
tlob_start_task()                 __ha_monitor_timer_callback()
  curr_state =3D=3D stopped_tlob        passed curr_state check earlier
  WRITE_ONCE(rec->threshold_ns,     ha_timer_stale()
             smaller_budget)          BUDGET_NS()  <-- data race / torn u64
                                      checks old clk_elapsed vs new budget
                                      error_env_tlob + da_monitor_reset()

BUDGET_NS() performs a plain unlocked 64-bit load, which is a data race
and can tear on 32-bit architectures.  Even on 64-bit, writing a smaller
budget before ha_verify_guards() resets clk_elapsed_tlob lets the stale
callback compare the prior window's elapsed time against the new budget
and emit a spurious error_env_tlob.

Conversely, if the timer callback calls da_monitor_reset() between this
state check and da_handle_start_run_event(), the update is skipped and
the new window opens with the previous binding's threshold_ns and binding.

> +	if (da_mon) {
> +		da_handle_start_run_event(task->pid, &init_rec, start_tlob);
> +		return;
> +	}

[Severity: Medium]
Can preemption in uprobe context race the curr_state commit against the
clk_elapsed_tlob reset?

Uprobe handlers run in preemptible task context under
rcu_read_lock_trace(), and on a reused storage da_event() publishes
curr_state =3D running_tlob before ha_verify_guards() resets
clk_elapsed_tlob:

tlob_start_task()
  da_event(start_tlob)
    da_state_try_commit(&da_mon->curr_state, running_tlob)
    <preempted>
      handle_sched_switch()
        da_event(preempt_tlob)
          ha_verify_invariants()  <-- checks stale clk_elapsed_tlob
          error_env_tlob + da_monitor_reset()
    ha_verify_guards()
      ha_reset_env(clk_elapsed_tlob, time_ns)
    ha_start_timer_ns()  <-- arms hrtimer on already-reset monitor

When more than BUDGET_NS has elapsed since the previous window started,
preempt_tlob emits a spurious error_env_tlob and resets the monitor, and
the resumed start_tlob then arms an orphaned hrtimer and logs an
out-of-order event_tlob.  Preemption in tlob_stop_task() between
committing stopped_tlob and ha_get_ns() similarly charges post-stop wait
time to the closed window.

> +	guard(spinlock)(&tlob_storage_lock);
> +	da_handle_start_run_event(task->pid, &init_rec, start_tlob);
> +}

[Severity: Medium]
Does every unmonitored thread beyond the 64-task cap serialize on global
spinlocks on every start probe?

Once 64 long-lived threads occupy the pool, threads past the cap get
da_mon =3D=3D NULL and fall through to tlob_storage_lock, which calls
mempool_alloc_preallocated(&da_monitor_pool) -> mempool_alloc_from_pool()
and takes the IRQ-disabling pool->lock before discovering pool->curr_nr
is 0.  On initial slot creation, tlob_storage_lock is also held across
hrtimer_start() and trace_event_tlob(), widening contention with
handle_sched_process_exit() and distorting tail latency of the workload
being measured.

[ ... ]

> +	guard(rcu)();
> +	hash_for_each_rcu(da_monitor_ht, bkt, mon_storage, node) {
> +		struct tlob_record *rec =3D da_get_target(&mon_storage->rv.da_mon);
> +
> +		if (rec && READ_ONCE(rec->binding) =3D=3D binding) {
> +			WRITE_ONCE(rec->binding, NULL);
> +			da_monitor_reset(&mon_storage->rv.da_mon);
> +		}
> +	}

[Severity: Medium]
Can this non-atomic check-then-reset race with tlob_start_task() when a
task transitions from one binding to another?

tlob_stop_task() leaves rec->binding pointing at binding B1 while the
task is in stopped_tlob.  When B1 is removed, rv_uprobe_unregister_sync()
waits only for B1's handlers, not for an active binding B2:

CPU0 (task enters B2)             CPU1 (removing B1)
tlob_start_task(..., B2)          tlob_release_binding(B1)
                                    READ_ONCE(rec->binding) =3D=3D B1 (true)
  WRITE_ONCE(rec->binding, B2)
  da_handle_start_run_event()
    opens B2 window + arms timer
                                    WRITE_ONCE(rec->binding, NULL)
                                    da_monitor_reset()  <-- aborts B2 window

If CPU1 instead runs WRITE_ONCE(rec->binding, NULL) and
da_monitor_reset() between CPU0's WRITE_ONCE(rec->binding, B2) and
da_handle_start_run_event(), B2's window opens with rec->binding =3D=3D NUL=
L,
so a later removal of B2 misses the in-flight timer and can emit a
spurious post-unbind violation.  Similarly, if CPU0 skips updating
rec->threshold_ns because B1's window is still open right before CPU1
resets da_mon, B2's window opens with B1's stale budget.

[ ... ]

> +	list_for_each_entry_safe(b, tmp, &pending, list) {
> +		list_del(&b->list);
> +		tlob_release_binding(b);
> +		path_put(&b->path);
> +		kfree(b);
> +	}

[Severity: Low]
Does this rescan the entire da_monitor_ht once per removed binding?

Since all bindings are being removed at once, calling
tlob_release_binding(b) inside the loop performs M full scans of
da_monitor_ht under tlob_uprobe_mutex where a single pass clearing
rec->binding and resetting every bound monitor before freeing pending
would suffice.

[ ... ]

> +	b->start_probe.uc.handler =3D tlob_uprobe_entry_handler;
> +	ret =3D rv_uprobe_register(&b->path, offset_start, &b->start_probe);
> +	if (ret) {
> +		path_put(&b->path);
> +		return ret;
> +	}
> +
> +	b->stop_probe.uc.handler =3D tlob_uprobe_stop_handler;
> +	ret =3D rv_uprobe_register(&b->path, offset_stop, &b->stop_probe);
> +	if (ret) {
> +		tlob_unbind(b);
> +		return ret;
> +	}

[Severity: Medium]
Can registering start_probe before stop_probe open windows that have no
stop probe installed yet?

uprobe_register() patches the breakpoint into all mapping VMAs before
returning, so an actively running task can hit start_probe and pass
offset_stop before stop_probe is registered.  That leaves the window open
until it triggers a spurious error_tlob on the next start or a spurious
error_env_tlob on timer expiry, and if stop_probe registration fails, any
pool slots already allocated by start_probe remain occupied until those
tasks exit.

Registering stop_probe before start_probe avoids this because stop_tlob
is a no-op while unmonitored or in stopped_tlob.

[ ... ]

> +static void disable_tlob(void)
> +{
> +	tlob_disable_hooks();
> +	rv_this.enabled =3D 0;
> +	tlob_remove_all_uprobes();
> +	ha_monitor_destroy();
> +}

[Severity: Medium]
Can concurrent tracefs writes to the monitor file race with
disable_tlob() and cause a use-after-free in da_monitor_destroy()?

tlob_remove_all_uprobes() releases tlob_uprobe_mutex before
ha_monitor_destroy() -> da_monitor_destroy() frees every entry via
mempool_free() and mempool_exit(&da_monitor_pool) without a post-unlink
synchronize_rcu().  Because tlob_add_uprobe() and
tlob_remove_uprobe_by_name() do not check rv_this.enabled or synchronize
with disable_tlob(), a new binding can be added during teardown:

CPU0 (disable_tlob)               CPU1 (monitor write / uprobe)
tlob_remove_all_uprobes()
  mutex_unlock(&tlob_uprobe_mutex)
                                  tlob_add_uprobe()
                                    registers start_probe + stop_probe
ha_monitor_destroy()
  da_monitor_destroy()
    hash_del_rcu(&mon_storage->node)
    mempool_free(mon_storage, ...)
    mempool_exit(&da_monitor_pool)
                                  tlob_stop_task()
                                    da_handle_event()
                                      da_get_monitor()  <-- use-after-free

da_handle_event() walks da_monitor_ht via da_get_monitor() before
checking da_monitor_enabled() inside __da_handle_event().  A concurrent
binding removal calling tlob_release_binding() can likewise walk
da_monitor_ht and call da_monitor_reset() on freed storage.  Bindings
added while disabled also survive disable_tlob(), racing with
hash_init(da_monitor_ht) on re-enable and observing mon->enabled =3D 1
before da_monitor_init() stores are visible on weakly ordered
architectures.

> diff --git a/kernel/trace/rv/monitors/tlob/tlob.h b/kernel/trace/rv/monit=
ors/tlob/tlob.h
> new file mode 100644
> index 0000000000000..827c8914a08dd
> --- /dev/null
> +++ b/kernel/trace/rv/monitors/tlob/tlob.h

[ ... ]

> +		/* stopped: sched events and stop self-loop */
> +		{
> +			stopped_tlob,	/* preempt   */
> +			stopped_tlob,	/* sleep     */
> +			running_tlob,	/* start     */
> +			stopped_tlob,	/* stop      */
> +			stopped_tlob,	/* switch_in */
> +			stopped_tlob,	/* wakeup    */
> +		},

[Severity: Medium]
Does keeping stopped tasks active with scheduler self-loops add hot-path
overhead and flood event_tlob outside any budget window?

Because a task keeps its storage in da_monitor_ht until exit and
stop_tlob leaves da_mon->monitoring set, every context switch and wakeup
for a previously monitored task still enters da_event().  Each
stopped -> stopped self-loop executes try_cmpxchg() on da_mon->curr_state
(bouncing the cache line between waker and target CPUs), calls
ktime_get_ns() in ha_monitor_handle_constraint() only to discard the
timestamp, and emits stopped -> stopped records whenever rv:event_tlob is
enabled.  Short-circuiting stopped_tlob in handle_sched_switch() and
handle_sched_wakeup() (or resetting da_mon->monitoring on stop_tlob)
would avoid this overhead.

[ ... ]

> +/* Maximum binding name length (excluding NUL). */
> +#define TLOB_MAX_NAME		32

[Severity: Low]
This comment says "excluding NUL", but struct tlob_uprobe_binding
declares char name[TLOB_MAX_NAME] and tlob_parse_uprobe_line() and
tlob_parse_remove_line() reject strlen(name) >=3D TLOB_MAX_NAME, so 32
includes the NUL terminator (31 characters max, matching
monitor_tlob.rst).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797263673.gi=
t.wen.yang@linux.dev?part=3D12
