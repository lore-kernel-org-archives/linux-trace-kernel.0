Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798373446;
	b=ckDPi9uLnU/osSvnWMsoeUD5Kb3TNpOzVW76KUQljxK1b5iu2JzDHvrj8laNchxLcwl+
	 XRiG0BqZaTz9Ux78zaZawoU66kQqUBmzE1V3e/F6bwuVwzDW+qgwLzf5+OEDOgoZHxzBQ
	 JndmuLJSocapaCR3OD3zzkvMXzKtdj3/vDkzXYvw2ff7/+GrcG+4QZGj7mD62rYHGLLya
	 4kic/crj15ReRGqhbSEGfZV1tjvAVE9sj1Tc2zWIxZ1FdU3WOw2HAhi10We3zpeTyeucj
	 9xefX+YPNnjy3Aonyf5sAc2rtT1mJffPkQ7dgWHRGL/IkZjzICOR9qNsT4jbVwbznpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798373446;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YTSIQWpEqVzPbe9N4KwckFyhmsTQ2BL/4xkwns+zIC4=;
	b=1fuQcM/gL26bQDZ2yflnr3KSkIIU5WROc5NNBvGUUG5yuDmvqOW2IDykxS/HxIO3KOfb
	 PlDH9evWA9XTh/sZ+1asGiKjcDM88Xh+d1WjQlWFmtolvBQ0WzEhWO8pd66in/i//XN6R
	 nXH19o7+gR0VAT7to0OZF0g3aiYJW3bCtmiiWI+UENSYwnu2B89AoY4xSJ9p9PFps8Vk2
	 3r9GkF6TqgklbvINxoZh70Lhje49mc0v5wprGnPm5n61oUpCzMFluyEudGE+r2gm0OVs5
	 4hpD1idl9xRYBhasFy18rjDyvn1RKtXI/QqOHnmmyx4z4HMnbFbtBqoXXj5EyDNCWkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EShK2N3S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EB01606A31A;
	Sun, 27 Dec 2026 12:10:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EShK2N3S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8DE8B1F000D9;
	Sun, 27 Dec 2026 12:10:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798373445;
	bh=YTSIQWpEqVzPbe9N4KwckFyhmsTQ2BL/4xkwns+zIC4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EShK2N3SSvYx812TskapUx65Uy+vDgheMi/Lob5YVQzyk0jC/hDEHHhpWbwoETpIp
	 v/5l0ZdQwPqGEo++l2zZ5tnJLdqYErRXDxhyz94ZOMwl6M3hRh4K4kSaD0YdF2ZJ5v
	 oY+lxBIbt+rPKf/Nu9T+HabJsNoOgd3AHHDAdqqrSzopr1RN50fgfkec6IdHR+Wz72
	 Ym5uJRNGYTiLWfvwxHDEPDdr/lyHt9tSfjvkAa5kEzWiAJhJbGB5oFI6Z/ItCqw2Tk
	 9z6RUTgAqch9SaMeHlnOdUv1yGrVdUpcPgDvx0QvxRhOPQBQI3WfEf21Jmm4XQmzjm
	 6Y8qlB2RUhWCA==
Message-ID: <sashiko-outbox-289566@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4] driver core: add device_shutdown tracepoints
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sangmoon Kim" <sangmoon.kim@samsung.com>
Cc: bpf@vger.kernel.org, linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261227120105.3230695-1-sangmoon.kim@samsung.com>
References: <CGME20261227120136epcas1p215387db1cd7ca5425011237734386d1e@epcas1p2.samsung.com>
 <20261227120105.3230695-1-sangmoon.kim@samsung.com>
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
Date: Sun, 27 Dec 2026 12:10:45 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] driver core: unlocked dev_name() in shutdown tracepoints
  races with rename
--

commit 75ea770d4859baa0435162a5970e2d76d7c6fe47
Author: Sangmoon Kim <sangmoon.kim@samsung.com>

driver core: add device_shutdown tracepoints

This commit adds device_shutdown_start and device_shutdown_end tracepoints
to device_shutdown() and registers device_shutdown_start in BPF's
raw_tp_null_args[] table.

> diff --git a/include/trace/events/power.h b/include/trace/events/power.h
> index 4d17eb307b6ab..0d7191281f0b1 100644
> --- a/include/trace/events/power.h
> +++ b/include/trace/events/power.h
> @@ -264,6 +264,48 @@ TRACE_EVENT(device_pm_callback_end,
>  );
>  #endif
> =20
> +TRACE_EVENT(device_shutdown_start,
> +
> +	TP_PROTO(struct device *dev, struct device *parent__nullable),
> +
> +	TP_ARGS(dev, parent__nullable),
> +
> +	TP_STRUCT__entry(
> +		__string(device, dev_name(dev))
> +		__string(driver, dev_driver_string(dev))
> +		__string(parent, parent__nullable ? dev_name(parent__nullable) : "none=
")
> +	),
> +
> +	TP_fast_assign(
> +		__assign_str(device);
> +		__assign_str(driver);
> +		__assign_str(parent);
> +	),
> +
> +	TP_printk("%s %s, parent: %s",
> +		__get_str(driver), __get_str(device), __get_str(parent))
> +);
> +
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
> +
> +	TP_fast_assign(
> +		__assign_str(device);
> +		__assign_str(driver);
> +	),
> +
> +	TP_printk("%s %s",
> +		__get_str(driver), __get_str(device))
> +);

[Severity: Medium]
Can passing dev_name() to __string() in device_shutdown_start and
device_shutdown_end race with kobject_rename() and cause a use-after-free
or slab out-of-bounds read?

device_shutdown() runs during reboot or shutdown while userspace is still
unfrozen, walking every device on devices_kset->list (including network
devices) with only device_lock() held.

Concurrently, userspace can rename a network interface via
netif_change_name() -> device_rename() -> kobject_rename(), which replaces
kobj->name and frees the old string via kfree_const() without taking
device_lock() or waiting for an RCU grace period.

CPU0                                CPU1
device_shutdown()                   netif_change_name()
  device_lock(dev)                    device_rename()
  trace_device_shutdown_start()         kobject_rename()
    strlen(kobj->name)
    device_ptr_ =3D kobj->name
                                          dup_name =3D kobj->name
                                          kobj->name =3D new_name
                                          kfree_const(dup_name)
    __assign_str(device)
      memcpy(..., device_ptr_, len)
        <-- use-after-free

In addition, __string() evaluates its source argument twice, once for
strlen() and again to stash the pointer for __assign_str().  If a rename
replaces a longer name with a shorter one between those two reads, memcpy()
reads past the end of the new slab object into the trace ring buffer.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227120105.3230=
695-1-sangmoon.kim@samsung.com?part=3D1
