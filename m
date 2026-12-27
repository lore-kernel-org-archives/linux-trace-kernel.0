Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798376015;
	b=YBvAH6kc2Rtig9Ff1a7oKHaagfpTaYrGCP+aPoFkQKwNwp65mQ2uI5bPC5qUEL6eLKa1
	 p+fTHg3k68ysPbBGvzrgWfO14V709DZS99yLmyD42Iqkyp5H1eUlA8NLuiZa+pOnX7GTz
	 bvXe99wGfbIVJue0eqqgWRFsDFkuk2LZOhQaPfFXYRBsqkYSgXGDKSqvLNOtSA7h51Dd3
	 dzQDSbveTVWPK3tFCT2z/ICvvDzW114GuzhW8MH+XbfZSEMhpmCZNvEA3NuS3XuB3yUdD
	 3rlBPJHNJfDxOb4efNOOAenGedSy/zZzcTQfhN9usv7v06tTqJLPEk3UVfN+Jli6S6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798376015;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=TMbNejMmZL/aC2keCHExYe8pQJc/7vqMIkrnBovlBxg=;
	b=ps7zTfOv3IpP0k+JvVzszGbV4Hn+dddoi9BmWvg3EmWOaModyRNhY3+7d9bkhDMtNnko
	 f0f6d9GzkSlGxJ4GERje+d8wTJYi/Yp2vmDXmhZWSgvI0cL4JNEua4kNnobN2i6mbjcqO
	 wc2cEY1jUrbc3pSa49cC2oNxE50Bu1XczkS7g2mMeenSYiQqzIe53Tg2fSwAFIPKub9uI
	 VU5eOQGSfuUrXoC0DFxUjGtUmzi0ze+Bgw3j/0EmeONNpc4A/NTQW/AO7JZemb9cJrG2s
	 XbU5fFGgnOPvRFjFmcr3qKDWw5aENdCQ0NOJJuE0TYen/v1DH+MR/id/422AeH33QZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ehZWUgPq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF4D0606A31A;
	Sun, 27 Dec 2026 12:53:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ehZWUgPq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 454C91F000D9;
	Sun, 27 Dec 2026 12:53:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798376014;
	bh=TMbNejMmZL/aC2keCHExYe8pQJc/7vqMIkrnBovlBxg=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=ehZWUgPqIj72yzmlXmtUCE4BJacdoasgnIJwTXhVGW+QeRNXyd0jOvh8l9pZgIaYp
	 tAxJYj5BBPQfwel/B1VrZdz1Pb3s37rHgteLNdH3X0KLZem4zVNElx8lnpZ9VJ6zC3
	 1YKeAwVhYXOh61xN6u2cHoN3SP/5X/pk8XBSXp6tXI3TNFfEF4RgQL0apyW93OvC4m
	 usTa8S/9WQKeOqDlEG2m2vx7VKOnBz9tvfsQrcOfOAIj+JFowhbwNN69T1qe4J1KaT
	 H0aUVqvRjWZln/+zjTwD8+dzdAPsRyZXmnDBAXYull3Z0M5Gy+dOA5BLY/rgLTUAbX
	 6SD6hXiXaQNSA==
Content-Type: multipart/mixed; boundary="===============4510361800384918421=="
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <da74940b64b3553e13d750960223428d066ba48962924185b6f7cc68c0f89e71@mail.kernel.org>
In-Reply-To: <20261227120105.3230695-1-sangmoon.kim@samsung.com>
References: <20261227120105.3230695-1-sangmoon.kim@samsung.com>
Subject: Re: [PATCH v4] driver core: add device_shutdown tracepoints
From: bot+bpf-ci@kernel.org
To: sangmoon.kim@samsung.com,gregkh@linuxfoundation.org,rafael@kernel.org,dakr@kernel.org,johan@kernel.org
Cc: rostedt@goodmis.org,mhiramat@kernel.org,mathieu.desnoyers@efficios.com,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,hk416.an@samsung.com,soohyung75.lee@samsung.com,bpf@vger.kernel.org,driver-core@lists.linux.dev,linux-kernel@vger.kernel.org,linux-trace-kernel@vger.kernel.org,sashiko-bot@kernel.org,sangmoon.kim@samsung.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Sun, 27 Dec 2026 12:53:32 +0000 (UTC)

--===============4510361800384918421==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> driver core: add device_shutdown tracepoints

TL;DR: The device_shutdown_start tracepoint fires after device_lock(), so a
hang while acquiring the device or parent lock may leave no unmatched start
event. The trace might not identify the stuck device.

> diff --git a/drivers/base/core.c b/drivers/base/core.c
> --- a/drivers/base/core.c
> +++ b/drivers/base/core.c

[ ... ]

> @@ -4934,6 +4936,8 @@ void device_shutdown(void)
>  			device_lock(parent);
>  		device_lock(dev);
>  
> +		trace_device_shutdown_start(dev, parent);
> +

The commit message says the last start event without a matching end event
identifies the device whose shutdown did not complete.

Since trace_device_shutdown_start() fires only after device_lock(parent) and
device_lock(dev) have succeeded, what happens if one of those mutexes is held
indefinitely by another task, for example a hub_event() holding
usb_lock_device() on a stuck hub, or a blocked sysfs bind/unbind store?

device_shutdown() would block in device_lock() before any start event is
written for that device, so the trace would end with the device_shutdown_end
of the previous device and contain no unmatched start event.  A post-mortem
read of the persistent buffer would then not identify the stuck device.

In drivers/base/power/main.c the per-device watchdog is armed before the
lock is taken:

    dpm_watchdog_set(&wd, dev);
    device_lock(dev);

Could the start event (or a separate pre-lock event) be emitted before
device_lock(parent)?  dev_driver_string() is written for unlocked use, and
the reference from get_device(dev) keeps dev_name() valid.  Otherwise, should
the commit message state that hangs while acquiring the device or parent lock
are not covered?

>  		/* Don't allow any more runtime suspends */
>  		pm_runtime_get_noresume(dev);
>  		pm_runtime_barrier(dev);

[ ... ]


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/52107966271
--===============4510361800384918421==--
