Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797266759;
	b=wdJYJKEXst9c1GIJVQBI/cpSh0hCYMAhMDYxuk74XkU2TyhWpLJR8zZhH2yXG0CG3z9B
	 IGHm+r7kYKM7BpePwQxstlChzAYTcyxP7JCKGLkNSR79k3G/BFO/gMcxMXD535BTGmKVW
	 Gg24ophFNdREP5VJkm+HNLy3ivxK4h/Z6jFA/3ooJ+7jqcq6dI1358pZEDeS9r5GcWx1a
	 flEvhTcSj5GMaKC7lVeWD0qmNRHScBXAOVs75rbRzUqVyv0yve2BKU9TonerHokVdLEIC
	 1W+AjIbGF4pZud0cEjRUJCbzPsACtyLg4OAbTwiOl2bZVV27HPjocebs24OSh0XlUeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797266759;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TRBdhs+kjsFvo54AKv0clIsjcaQyWSnqhDYIN5Q0uWg=;
	b=ykuPr039AIDlTvQ5GvU2IAHWHU1fCKJsuJ3fB6dxkN7bkBAKAV+/2UY6WJ3bgHaV4WeZ
	 Evn3TMsc27J+IsTnhpyiHkb2hB9D1h0DJTtFNZwu6CqTK6Ha2FmdOo3QWKv0D0MGvmoC6
	 hvAobPAxr/WjIUob8LHbBBjx+yTp8kijC+3c14aKFAsw+EXBLWYLZoyKyDcLxPuV7mLAK
	 nZbCgTJyMtZLHDSmEEmBYadOuG5Kft84NxM9Hh9cMOSqlstzMgLMaH7XTDGOHcU2fkveh
	 ecCW+UFv274fo5yXfAtQPF3+UGAIIel4zTZA7RoDyLWPD23u7M04SG929OHm14UGpTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CYBOcg7y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7A03606A68E
	for <linux-trace-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:45:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CYBOcg7y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D78C1F01564;
	Mon, 14 Dec 2026 16:45:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797266759;
	bh=TRBdhs+kjsFvo54AKv0clIsjcaQyWSnqhDYIN5Q0uWg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CYBOcg7yc7DKDJk98Pw9B9N90vt7ssKXumFgfEKd1HYp1+2czdmUmO1vstkWmB0eL
	 k44ExhPQ7rQT07+eic2H5z2DELGB09WmUI7Y5AavVmHMQx7I3LCIYSRLvwYM7HVf3s
	 FFBXRQRkpMAty+oLpsj1oQEjEzOQ9fOv0qjbrpI/cCfGM3Cz8ROhLTBe847B8rFSD/
	 e9XHf1lWnDx18H42eRL/i4QThT36G7cSXo/NENBw/92KrpqGAuQtHbRN0BfRV0Zx/D
	 GtlC8ZJHh4X9w9xyES1Tb82Gbx3Swz1DG3iCC8WlAKuxgujfy0THJMEq9kHZ8aQaRB
	 KsMKjCCBANwFw==
Message-ID: <sashiko-outbox-269044@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 07/15] rv: Make da_monitor_reset_hook, sync_hook and
 EVENT_NONE_LBL overridable
Reply-To: sashiko-reviews@lists.linux.dev
To: wen.yang@linux.dev
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <6d5691c86907c76f7c44cb1e91b11ffd08ede58b.1797263673.git.wen.yang@linux.dev>
References: <cover.1797263673.git.wen.yang@linux.dev>
 <6d5691c86907c76f7c44cb1e91b11ffd08ede58b.1797263673.git.wen.yang@linux.dev>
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
Date: Mon, 14 Dec 2026 16:45:58 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] rv: incomplete override contracts for da_monitor_reset_hook and
  sync_hook
--

commit 98836fa7fd0ba05dbf83726b9042e8567dffb079
Author: Wen Yang <wen.yang@linux.dev>

rv: Make da_monitor_reset_hook, sync_hook and EVENT_NONE_LBL overridable

This commit wraps da_monitor_reset_hook, da_monitor_sync_hook, and
EVENT_NONE_LBL in ifndef guards so hybrid automata monitors can override
them before including include/rv/ha_monitor.h.

> diff --git a/include/rv/ha_monitor.h b/include/rv/ha_monitor.h
> index 655c5df913502..785cfcb84a2a9 100644
> --- a/include/rv/ha_monitor.h
> +++ b/include/rv/ha_monitor.h
> @@ -37,8 +37,14 @@ static bool ha_monitor_handle_constraint(struct da_mon=
itor *da_mon,
>  					 da_id_type id);
>  #define da_monitor_event_hook ha_monitor_handle_constraint
>  #define da_monitor_init_hook ha_monitor_init_env
> +
> +/* Overrides must still call ha_monitor_reset_env() or cancel the timer.=
 */
> +#ifndef da_monitor_reset_hook
>  #define da_monitor_reset_hook ha_monitor_reset_env
> +#endif
> +#ifndef da_monitor_sync_hook
>  #define da_monitor_sync_hook() synchronize_rcu()
> +#endif
>  #define da_monitor_free_hook ha_monitor_free_env

[Severity: Low]
Should the override comments also document the synchronization and context
constraints for da_monitor_sync_hook() and da_monitor_reset_hook?

For da_monitor_sync_hook(), HA monitors with timers rely on
synchronize_rcu() in da_monitor_destroy() to drain in-flight
__ha_monitor_timer_callback() handlers before releasing resources like
task_mon_slot.  Overrides on timer-based monitors must still call it.

For da_monitor_reset_hook, "or cancel the timer" omits that it runs under
RCU in da_destroy_storage() and inside __ha_monitor_timer_callback() via
da_monitor_reset().

Custom overrides therefore cannot sleep, must use asynchronous
ha_cancel_timer() to avoid self-deadlock, and must check
da_monitor_started() before touching an uninitialized timer.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797263673.gi=
t.wen.yang@linux.dev?part=3D7
