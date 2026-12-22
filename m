Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797937223;
	b=eXWKri6NBAYe67XY4uxNTZYQaCE/VR9qEr56ys+8p/+J1G+3fBLp5mRJjHnPwIRJrEx6
	 rZoDDl+0q8Ul3v8Y9/2vCUM6uXl64Os1YIrNG8akb6cekPcdbfSU4P7pj0xYbEyvFeGBq
	 P+/yu1NremUpp+Dyi1JOxS19FMOsoo1FzhKerv7qXMc9Yffl4B1ONH7Lh7RQq6Kh4SsAX
	 BBU09hSDMY9eU8I95tjx7SG5UpnZxzRcJ2mqyjpFl3WK/33z/ym5+hW7cb0b2tbM/7S6O
	 8XwHMTnMjYi4zh1rcnQbGf9rxHZr6IhMUhiL0IpahX8C24G2mQD9Y3pBVIfDNmO0/Zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797937223;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2g8MTpU8pdQfBFb/TRAcbOp3boptu/vK4ljSzvLthPc=;
	b=WA4QV8VfN7JT7slvDNXQjF+BVbCMlHC9kFepiHfGft4LbYsczv8ZunNzDHcygWenAfWB
	 IiPPcueMf6xQ7oe3yMQC3j0lNgdIA5efNNXYdjSOt7gjgN63UN9R7v4MckRgeSCj9A3iH
	 6fJpd91veP+d3e6Mk6YDEEcbZDDJ7PcC2rBdRy1XhgLBHzgL0HVWlMWRm4rNztWP6tE4y
	 EZMbGQP4AkVbuoUyTSS5FCMl9Wp36pAODZtlr8Sb2W6GoKr1yvBt13EmzEMzu9eP2A8ZQ
	 +FZgxJK3ue6yi2usITJCvfJu3NBgIhR+jy4zzRhcSUuk0F131HbNyMUmQwOgnSm93dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cQrKeoc0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55D61606A31A
	for <linux-trace-kernel@vger.kernel.org>; Tue, 22 Dec 2026 11:00:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cQrKeoc0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 153301F000DA;
	Tue, 22 Dec 2026 11:00:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797937223;
	bh=2g8MTpU8pdQfBFb/TRAcbOp3boptu/vK4ljSzvLthPc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cQrKeoc0SHYZHHtavopLcmuPy0i14qpn5A9LjUc6nJ6Ao3GFLO/zQVbGJS7N17CPf
	 MvRtDfCZpbY4nBTLrhYwwgyvI+N6iv9CujloMDnYxsc/WOeeOSyfTd5DX82UO9ISYz
	 tTmnljyWjs04veQegiIS1OYf9/mf607Y+gzZM1XqKJ+25fwwSWIzcnSHtM7brvQG0I
	 mhU6dIOErykPzyEDM/oRpG9rdfP4uSLBzzqMzIIwcjXNcZFoKLfFQWyxiJcKtQpowc
	 PYx13YEHt5oJngQl4RU5ssMa9rKM7Sru5+u9LgbRc84wflfo5WgRw+8f0bPkBcNUR+
	 nLMLdGMfuYmig==
Message-ID: <sashiko-outbox-284173@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] driver core: add device_shutdown tracepoints
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sangmoon Kim" <sangmoon.kim@samsung.com>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261222105026.10340-1-sangmoon.kim@samsung.com>
References: <CGME20261222105040epcas1p272e27438bac5464edb2642bfbc8a6d48@epcas1p2.samsung.com>
 <20261222105026.10340-1-sangmoon.kim@samsung.com>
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
Date: Tue, 22 Dec 2026 11:00:22 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] driver core: unlocked dev_driver_string() in
  device_shutdown() tracepoints
- [Medium] driver core: unpinned dev->parent reads in
  device_shutdown_start tracepoint
- [Medium] driver core: unlocked dev_name() in shutdown tracepoints
  races with rename
--

commit 2112fd9a3134811005e8d06678b8b998c2945a24
Author: Sangmoon Kim <sangmoon.kim@samsung.com>

driver core: add device_shutdown tracepoints

This commit adds device_shutdown_start and device_shutdown_end tracepoints
in device_shutdown() to record the device, driver, and parent around each
device's shutdown callback.

> diff --git a/drivers/base/core.c b/drivers/base/core.c
> index cbe05197d4a0b..1efcfe8c09229 100644
> --- a/drivers/base/core.c
> +++ b/drivers/base/core.c

[ ... ]

> @@ -4907,6 +4909,8 @@ void device_shutdown(void)
>  		list_del_init(&dev->kobj.entry);
>  		spin_unlock(&devices_kset->list_lock);
> =20
> +		trace_device_shutdown_start(dev);
> +
>  		/* hold lock to avoid race with probe/release */
>  		if (parent)
>  			device_lock(parent);
> @@ -4935,6 +4939,8 @@ void device_shutdown(void)
>  		if (parent)
>  			device_unlock(parent);
> =20
> +		trace_device_shutdown_end(dev);
> +
>  		put_device(dev);
>  		put_device(parent);

[Severity: Medium]
Can calling these tracepoints outside device_lock(dev) trigger a
use-after-free on dev->driver?

Both tracepoints evaluate dev_driver_string(dev), which reads dev->driver
locklessly and returns drv->name.  Because device_shutdown() runs with
userspace and unplug workqueues still active and device_block_probing()
only blocks new probes, a concurrent driver_unregister() can unbind dev
and free the driver or its name without waiting for RCU:

CPU0                                CPU1
device_shutdown()
  trace_device_shutdown_start(dev)
    dev_driver_string(dev)
      drv =3D READ_ONCE(dev->driver)
                                    auxiliary_driver_unregister()
                                      driver_unregister(&auxdrv->driver)
                                        device_lock(dev)
                                        __device_release_driver(dev)
                                        device_unlock(dev)
                                      kfree(auxdrv->driver.name)
    strlen(drv->name)               <-- use-after-free

Because __string() evaluates dev_driver_string(dev) twice (once for
strlen() and once for __assign_str()'s memcpy()), an unbind between the
two evaluations can also switch to a shorter dev_bus_name(dev) and read
out of bounds into the trace ring buffer.

Moving the tracepoints inside the device_lock(dev) critical section
serializes them against driver unbind and deregistration.

> diff --git a/include/trace/events/power.h b/include/trace/events/power.h
> index 4d17eb307b6ab..3e57989416651 100644
> --- a/include/trace/events/power.h
> +++ b/include/trace/events/power.h
> @@ -264,6 +264,48 @@ TRACE_EVENT(device_pm_callback_end,
>  );
>  #endif
> =20
> +TRACE_EVENT(device_shutdown_start,
> +
> +	TP_PROTO(struct device *dev),
> +
> +	TP_ARGS(dev),
> +
> +	TP_STRUCT__entry(
> +		__string(device, dev_name(dev))
> +		__string(driver, dev_driver_string(dev))
> +		__string(parent, dev->parent ? dev_name(dev->parent) : "none")
> +	),

[Severity: Medium]
Does reading dev->parent directly in device_shutdown_start race with
concurrent device_move()?

device_shutdown() pins a local parent via get_device(dev->parent), but
does not pass it to trace_device_shutdown_start().  Meanwhile, callers
such as hci_conn_del_sysfs() invoke device_move(), which updates
dev->parent and calls put_device(old_parent) under device_pm_lock()
without holding devices_kset->list_lock or device_lock(dev):

CPU0                                CPU1
device_shutdown()
  parent =3D get_device(dev->parent)
  trace_device_shutdown_start(dev)
    if (dev->parent)
                                    hci_conn_del_sysfs()
                                      device_move(dev, NULL, ...)
                                        dev->parent =3D NULL
    dev_name(dev->parent)           <-- NULL pointer dereference

If device_move() instead installs a new parent that is later freed without
RCU, the tracepoint can also hit a use-after-free because only the
original parent is pinned.  Because __string() evaluates its source
expression twice, clearing dev->parent between strlen() and memcpy() can
also read past the "none" literal into the trace ring buffer.

Passing the already-pinned local parent pointer to
trace_device_shutdown_start() avoids re-reading dev->parent.

[ ... ]

> +TRACE_EVENT(device_shutdown_end,
> +
> +	TP_PROTO(struct device *dev),
> +
> +	TP_ARGS(dev),
> +
> +	TP_STRUCT__entry(
> +		__string(device, dev_name(dev))
> +		__string(driver, dev_driver_string(dev))
> +	),

[Severity: Medium]
Is dev_name(dev) safe to evaluate in device_shutdown_start and
device_shutdown_end without synchronizing against device renames?

device_shutdown() runs with userspace unfrozen and walks all registered
devices, including net_device objects.  A concurrent network interface
rename replaces kobj->name and frees the old string without holding
device_lock(dev) or waiting for an RCU grace period:

CPU0                                CPU1
device_shutdown()
  trace_device_shutdown_start(dev)
    dev_name(dev) -> old_name
                                    netif_change_name()
                                      device_rename(&dev->dev, ...)
                                        kobject_rename()
                                          kobj->name =3D new_name
                                          kfree_const(old_name)
    strlen(old_name)                <-- use-after-free

In addition, because __string() evaluates dev_name(dev) twice, renaming a
device to a shorter name between strlen() and __assign_str()'s memcpy()
causes an out-of-bounds slab read into the trace ring buffer.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222105026.1034=
0-1-sangmoon.kim@samsung.com?part=3D1
