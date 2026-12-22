Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797936109;
	b=q0ZavQLHtbQz8II05Zn3n9Kraa5AuHsCt5Zt7cgShrEC1kJs0Ipuly4lMCfAyakWRTcP
	 sq2dkvNkKBc8uWAL9bX123GnnaLUVgSKRAkEfHBS4EsyW/sTRKUbdCm+d7tGJTzYhic5Y
	 hoJ7iBzgQ9GaobBNT+aADM5WJEf66TCv3VY37CLhkC+65SrnAjP8ydH+4E8Jn2oowkT/W
	 8j5iXR6XLcMTetN8/LeSqBjTpWdRd09MRIMtg4UosHVES0V5/QuVtvYsaGzBeIav9okJh
	 Y+Q1Y+2copVwjfNE5S0JKHA+0cLBpZCakXa8aM+uOzGw+jKkCzt+7NwAIwZ/d7Slqzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797936109;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gC3SFuBLxmhha1ptGTqfwbxC4XOIVA6l9+s8l6G+3Zc=;
	b=wKqP5z8ZqATX5Re53uKAv/iksvvh/EUDCYdNqCKiIfBtwpzlw+iJBxTL8zVh3VMT8drm
	 crOwWw4kfYzTsysROybJO4L2oYlskEL8Pb/DHhrO+f1mvrMewystvRqIcyIKLtSlNoI+g
	 CrSXTKuO3HGFq9aJz0uvtuqQXj2c/w8OdTjIzjwqhp6kY7uLMH9V1C+ntOyUqar/ZuXeB
	 lqK7BehH975BhuQ0fWwCr4MFmiJMPNZVqPhBDKSFBtn1z89EH8uIwnjJn6uBEPkuX/xHw
	 sDHenonb6B+DTMsLrN82dOofzV8bnLvPUkeQGC+1v/9B3XnwFPMzTxgIZGigQ6Zn42w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XlfZU0+3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C33B606A31A
	for <linux-trace-kernel@vger.kernel.org>; Tue, 22 Dec 2026 10:41:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XlfZU0+3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 95ADE1F000D9;
	Tue, 22 Dec 2026 10:41:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797936108;
	bh=gC3SFuBLxmhha1ptGTqfwbxC4XOIVA6l9+s8l6G+3Zc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XlfZU0+3KEs2/QxjGu7/bkaeMUXpUqasIPQWEmMTLTWJWFxJ6U1xkZ26T7qLF5Vfy
	 3jFMX0FSQPxOwgkf/32AIdHQqwXzi7RuWeUUB0i5E3rPy3/f+ShZig6rb6W4jcXmGE
	 MzjyPoPol4WACbgoy03O8M5ajJbvpcEmFwir2OKzA9xYt78b5Oj11GUeHEV31BPI0j
	 syhu/OzKH5Qx3hxAgNIBLmM6tXdIHVnfAol0eBr+v5EIsV16oNqjsfCsggHgfrs7jk
	 Uvl/v1EF6v115LIzg9rYf5EpiwMJBiWmajEVdnfaSlixcd9Pgt1+H+kxqClIVZGyCa
	 e0+0f3eUHZV+g==
Message-ID: <sashiko-outbox-284157@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] rv: cancel HA timer after RCU grace period in
 da_destroy_storage()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yangxi Xiang" <xyangxi5@gmail.com>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261222102227.2480342-1-xyangxi5@gmail.com>
References: <20261222102227.2480342-1-xyangxi5@gmail.com>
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
Date: Tue, 22 Dec 2026 10:41:48 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] rv: da_free_storage_rcu() skips timer cancel when reset clears
  monitoring
- [Medium] rv: UAF of task_struct target if timer fires before
  da_free_storage_rcu()
- [Medium] rv: call_rcu() chaining kfree_rcu() doubles grace-period
  retention on exit
- [Medium] rv: unconditional global rcu_barrier() in
  da_monitor_destroy()
- [Low] rv: non-inline static da_free_storage_rcu() in header lacks
  __maybe_unused
--

commit 27750861865d691a1e5c3a934de69fc34ed2a0ec
Author: Yangxi Xiang <xyangxi5@gmail.com>

rv: cancel HA timer after RCU grace period in da_destroy_storage()

This commit reorders hash_del_rcu() before da_monitor_reset_hook() in
da_destroy_storage(), defers the final reset and kfree_rcu() to a
call_rcu() callback da_free_storage_rcu(), and adds an rcu_barrier() to
da_monitor_destroy().

> diff --git a/include/rv/da_monitor.h b/include/rv/da_monitor.h
> index 942b35428ccd6..f4fa66c3948fc 100644
> --- a/include/rv/da_monitor.h
> +++ b/include/rv/da_monitor.h
> @@ -566,6 +566,15 @@ static inline monitor_target da_get_target_by_id(da_=
id_type id)
>  	return mon_storage->target;
>  }
> =20
> +static void da_free_storage_rcu(struct rcu_head *rcu)

[Severity: Low]
Should da_free_storage_rcu() be marked __maybe_unused?

Its only caller is the static inline da_destroy_storage().  Any
RV_MON_PER_OBJ monitor that does not call da_destroy_storage() (such as
one using fixed pre-allocated storage cleaned up in da_monitor_destroy())
will hit a -Wunused-function warning, or fail to build with
CONFIG_WERROR=3Dy.

> +{
> +	struct da_monitor_storage *mon_storage;
> +
> +	mon_storage =3D container_of(rcu, struct da_monitor_storage, rcu);
> +	da_monitor_reset(&mon_storage->rv.da_mon);

[Severity: High]
Can da_free_storage_rcu() still free mon_storage while its timer is armed
if a concurrent reset clears monitoring to 0?

da_monitor_reset() calls da_monitor_reset_hook() -> ha_monitor_reset_env()
before clearing da_mon->monitoring to 0, and ha_monitor_reset_env() skips
cancelling the timer whenever monitoring is 0:

include/rv/ha_monitor.h:ha_monitor_reset_env() {
	struct ha_monitor *ha_mon =3D to_ha_monitor(da_mon);

	if (likely(da_monitoring(da_mon)))
		ha_cancel_timer(ha_mon);
}

If a concurrent reader that already looked up mon_storage arms the timer
after another CPU runs da_monitor_reset() (for instance via
handle_sys_enter() -> da_reset() or an in-flight
__ha_monitor_timer_callback()), the timer remains armed with monitoring
cleared:

CPU0                    CPU1                    CPU2
                        handle_dl_replenish()
                          da_get_monitor()
                          ha_setup_invariants()
da_destroy_storage()
  hash_del_rcu()
  da_monitor_reset_hook()
  call_rcu(...)
                                                handle_sys_enter()
                                                  da_monitor_reset()
                                                    ha_cancel_timer()
                                                    monitoring =3D 0
                          mod_timer()
-- RCU grace period --
da_free_storage_rcu()
  da_monitor_reset()
    ha_monitor_reset_env()  (monitoring =3D=3D 0)
  kfree_rcu(mon_storage)  <-- frees active timer

The same race can also happen before da_destroy_storage() runs whenever
da_monitor_reset() overlaps with a timer-arming event.  Once
da_free_storage_rcu() skips ha_cancel_timer(), kfree_rcu() frees
mon_storage with an active timer, causing timer list corruption and a
use-after-free on expiry.

> +	kfree_rcu(mon_storage, rcu);
> +}

[Severity: Medium]
Does chaining call_rcu() into kfree_rcu() double RCU grace-period
retention on every da_destroy_storage()?

This bypasses the batched kfree_rcu_sheaf() fast path on the first grace
period, adds per-object rcu_core softirq callback overhead, and waits two
full RCU grace periods before reclaiming mon_storage.  Because
da_destroy_storage() runs from sched_process_exit for exiting
SCHED_DEADLINE tasks (and unconditionally even for pure DA monitors with
no timer), frequent task churn will accumulate slab memory and callback
load.  For pure DA monitors a single kfree_rcu() suffices, and for
timer_list HA monitors timer_shutdown() can prevent re-arming without a
second grace period.

[ ... ]

> @@ -585,9 +594,9 @@ static inline void da_destroy_storage(da_id_type id)
> =20
>  	if (!mon_storage)
>  		return;
> -	da_monitor_reset_hook(&mon_storage->rv.da_mon);
>  	hash_del_rcu(&mon_storage->node);
> -	kfree_rcu(mon_storage, rcu);
> +	da_monitor_reset_hook(&mon_storage->rv.da_mon);
> +	call_rcu(&mon_storage->rcu, da_free_storage_rcu);
>  }

[Severity: Medium]
Can leaving monitoring set until da_free_storage_rcu() cause a
use-after-free of struct task_struct when a re-armed timer expires?

In nomiss, mon_storage->target stores &p->dl without holding a task_struct
reference.  Because RCU does not order call_rcu() callbacks queued on
different CPUs, delayed_put_task_struct() queued when the task is reaped
on another CPU can free task_struct before da_free_storage_rcu() cancels
the timer:

CPU0                    CPU1                    CPU2
                        handle_dl_replenish()
                          da_get_monitor()
do_exit()
  da_destroy_storage()
    hash_del_rcu()
    da_monitor_reset_hook()
    call_rcu(..., da_free_storage_rcu)
                          mod_timer()
                                                release_task(p)
                                                  call_rcu(...,
                                                    delayed_put_task_struct)
-- RCU grace period --
                                                delayed_put_task_struct()
                                                  put_task_struct(p) (freed)
<timer expires>
  __ha_monitor_timer_callback()
    da_monitor_handling_event() =3D=3D true
    ha_get_env()
      ha_get_target(ha_mon)->dl_defer  <-- use-after-free

Because da_destroy_storage() left da_mon->monitoring set,
__ha_monitor_timer_callback() passes da_monitor_handling_event() and
dereferences &p->dl inside the freed task_struct.

[ ... ]

> @@ -623,6 +632,7 @@ static inline void da_monitor_destroy(void)
>  	int bkt;
> =20
>  	tracepoint_synchronize_unregister();
> +	rcu_barrier();
>  	da_monitor_reset_all();
>  	da_monitor_sync_hook();

[Severity: Medium]
Can this unconditional rcu_barrier() stall monitor teardown and bulk
disable under rv_interface_lock?

rcu_barrier() acquires the global rcu_state.barrier_mutex and drains
pending RCU callbacks across all possible CPUs.  disable_all_monitors()
and rv_disable_container() invoke da_monitor_destroy() per monitor in a
loop while holding rv_interface_lock (despite passing sync =3D false to
__rv_disable_monitor() to avoid per-monitor synchronization), and
init_storage() also calls da_monitor_destroy() on an -ENOMEM failure
before any tracepoints are attached.  Pure DA per-object monitors without
timers pay this global barrier cost on every destroy as well.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222102227.2480=
342-1-xyangxi5@gmail.com?part=3D1
