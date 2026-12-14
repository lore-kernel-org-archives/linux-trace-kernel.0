Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267319;
	b=ztWZfsZHyCzX6xkDwCQyVBv8RWEzNYJzYWBL8YkHOiJjDAxVyLhgn5gL+KybU076ueV5
	 QIOfqylFqt1PmdrauQmLU7CcylgPKdm4wb9yJ6Gmk2ZeMlgBGmGO9JW65bM6hIrbjkc5T
	 3p6je1BPUgf/VcncRFPIH5hH0U/58QmFdBtqN5AnnSgFvH8PYGirD30aMQyoh/H3ZgOcK
	 1kLLhA6BwE+S/j0hOIMDlaJP7SCxbju2gjNV4NIvuezlB/4nULs5hfemqUUS1cGW6/uDb
	 3qrPahVS4cE4gXnFrBuUw0sEEXSl/EPTYCAkanZCwq7t29ZUY7darVxl1z21OdgcFfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267319;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=COh0X2HjMfpNRj0qiN8TSuq1sntnIsYzohQ/9Aejm3w=;
	b=4QSuZgeRoUxGXihsMY1+EDn0C2i3LN0eu4tUJJ7m4jQCDA6ubcXYY6mAfoX9omVK2UTz
	 EOYuJnxSjwOM3NLNosSaoybcxw27Vl9UPVnC10XNHEbu9T+IsgGi6VUxX+4Ui7TE+5QG5
	 KyaSeMGrjKPtmg3qgH4xu+qYX7e2zOM4ruJ8rm77Y/66u1Wx4n68gForXoLSR1uSg2CGD
	 3NNVMpMG0EhLN8SnvW5eL8sZdTEQXC0C6M34Lx83+yjgE9+T7/pT7MLTBwi8zkimW5VR9
	 9N4Y/oEl19J+TMQOBioidkVSc8iVPVrgbK5eHXZkMo36SZBX6Yh3OVw0tz9gPryCjbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E8aReh0h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03F9C606A31D
	for <linux-trace-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:55:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E8aReh0h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 913851F00936;
	Mon, 14 Dec 2026 16:55:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797267318;
	bh=COh0X2HjMfpNRj0qiN8TSuq1sntnIsYzohQ/9Aejm3w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=E8aReh0h5RRR+sIybdden/AzUrbsKZ212xo9QdDpxVWeAgFIlEZie0BCZAfH1GSPi
	 TRQcnJ4iGO+OUwJJ6ZCiY13Jgq6txe10MkAVgU/hlBenufonSGZRnf49+036BsYe9r
	 /robuxelWLr4xGtGv308s81iquC7XoUv/Up3ohKZFj3PuiA836CKpJG5BDt3jmQc/Q
	 OUFJPJOOA/bCYyYCIeQKvYPQ1ZOm3U8AGqN7Roi/oo0UFjKobFKMRu3GXoSshiMRzb
	 Pnd7tgos2xqUB+7rq1/VmGYyVn3FF4guhOZ2RntvxzWEuIrs0Fh4Dx1C1jZ5UWJt0+
	 WEInPcZOvDp6w==
Message-ID: <sashiko-outbox-269067@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 05/15] rv: Disarm HA timers on the storage free path
Reply-To: sashiko-reviews@lists.linux.dev
To: wen.yang@linux.dev
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <e55a9daee462611cc1261e067473edd0cfd175d3.1797263673.git.wen.yang@linux.dev>
References: <cover.1797263673.git.wen.yang@linux.dev>
 <e55a9daee462611cc1261e067473edd0cfd175d3.1797263673.git.wen.yang@linux.dev>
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
Date: Mon, 14 Dec 2026 16:55:18 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] rv: da_monitor_free_hook() comment contradicts
  ha_monitor_free_env()
--

commit fd26ea800d33b18a11e34163336e31666ee839e8
Author: Wen Yang <wen.yang@linux.dev>

rv: Disarm HA timers on the storage free path

This patch adds da_monitor_free_hook() to disarm hybrid automata timers
from the per-object storage RCU free callback and da_monitor_destroy(),
and adds an rcu_barrier() at the end of da_monitor_destroy().

> diff --git a/include/rv/da_monitor.h b/include/rv/da_monitor.h
> index e905c1c1761e9..08a34e71ca839 100644
> --- a/include/rv/da_monitor.h
> +++ b/include/rv/da_monitor.h
> @@ -68,6 +68,23 @@ static struct rv_monitor rv_this;
>  #define da_monitor_sync_hook()
>  #endif
> =20
> +/*
> + * da_monitor_free_hook - called right before a per-object storage is fr=
eed
> + * @da_mon: the monitor being freed
> + *
> + * Runs from the RCU callback that frees the storage, or from
> + * da_monitor_destroy() in process context, so it must not sleep:
> + * hrtimer_cancel() is fine there, timer_delete_sync() is not.  A monitor
> + * with a timer disarms it here: the storage is already unlinked, so no
> + * new arming can complete, and this is the first point a reader that
> + * resolved the storage earlier cannot race with.
> + *
> + * Default: no-op.
> + */

[Severity: Low]
Does this comment contradict ha_monitor_free_env()?

ha_monitor.h maps da_monitor_free_hook to ha_monitor_free_env(), which
calls ha_cancel_timer_sync().  For HA_TIMER_WHEEL monitors such as nomiss,
ha_cancel_timer_sync() expands to timer_delete_sync(), so da_kfree_cb()
calls timer_delete_sync() from the RCU callback.

Since timer_delete_sync() is valid in RCU callback context here (never
hardirq, and no lock needed by the timer callback is held), this comment
should be updated to match the implementation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797263673.gi=
t.wen.yang@linux.dev?part=3D5
