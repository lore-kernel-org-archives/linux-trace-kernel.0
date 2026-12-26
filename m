Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798288361;
	b=RdTobjvySkq4DBGybTQQV1lDWkX32OqWaaBYwb/VJ6PgpJvjsCOs3VkPlU7fM6Z2Ndgf
	 qjbAxMeXsx4j4J7t6ODlUzrGyMsf8RuNOb6wnX7v1pJ51KIEhb0GsiqAL0LWh4AwhdYfX
	 2TxWbDV+AOUIxQ+nyy63gp1jFpxYbWYHLQeJt8TvkX6gmup9jO1lTnWV3F7CDIvNAsUoj
	 f2eyVnri2YocTvM9zdelD0YW0AVivputb6iRN0lntMlYK5l311TPJtjgPIfxMx2pVeitc
	 RKim2bUQtbCxi42ofTS2u0kzK33yHNwC2Be6YW1XoMW+R2PD/L6lletmoCa1+DtzOOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798288361;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ID5PxGBoTYdug34zzIA3Cro3J1jXrP25RjqGc5/UtEk=;
	b=TvO0/7Y0HnqNPFzq2cjRWvYMdcdmoDUvw/uQtlbXmJJbo51mU8Z6CV+geOgPUprP4Sg+
	 FzrSAoLyzUoRBL7jenzSezNg86sTUHYO6bdFzz9zaVa3CfLcWQlj+mnqrdUVh9S6KA2o2
	 9Z7xK/IvCw+/pMm3DvCMh8S/KN8SXGyVNkK3ZeIHj/2LYBBovI3jACi2jzp62CWRY+CTx
	 mUw6elxYs1eI68HORD4L/JvPh1eD0vcnj50XxMXwoSdXGmAQxN2+Jv3PX2Jzm2AZ+uivZ
	 DmijrJj/4Jx4EcVVg4DWdWfDWzdivtxHiKIzj5VlGSPpNggnaZqlH6WGyfLcByXDbUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eeoZ30FG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70D2A606A31A
	for <linux-trace-kernel@vger.kernel.org>; Sat, 26 Dec 2026 12:32:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eeoZ30FG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 331B71F000D9;
	Sat, 26 Dec 2026 12:32:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798288361;
	bh=ID5PxGBoTYdug34zzIA3Cro3J1jXrP25RjqGc5/UtEk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eeoZ30FG/dxH/Rbg8lC+8JMvoQqFEfdJ5c9W+6apJYVN3m8bDEA3XMkq3uJlmRFqa
	 peZzAc0ZFrgwC+h9C+hdUUQ4eJrDx4vTvj2QjxPCSbANxoZBwfwDQZdistKoAHzM8z
	 +sSrYp98V/zIebSEsohk1kHd5GIY9BuZJ0z/qtFDUtyrlDDcdBceJihi3bXaqsvc7f
	 WfP+nzMxuVSRLY+kbq5tQtgZGURrFV9QGCAzmwix+cw8zH6xs2K4xrW+73wH5LhAPo
	 LgxfacvnnJ5ummwE5GG/OfZW6sKYizP0CemWZn0SK8HJOEbVgffWlI+AMiUlWwtAT9
	 X3i7Su1Pc2OfA==
Message-ID: <sashiko-outbox-288939@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] driver core: add device_shutdown tracepoints
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sangmoon Kim" <sangmoon.kim@samsung.com>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261226121806.2713670-1-sangmoon.kim@samsung.com>
References: <CGME20261226121834epcas1p3bb7745d5479972c65b1485b63f7f3e60@epcas1p3.samsung.com>
 <20261226121806.2713670-1-sangmoon.kim@samsung.com>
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
Date: Sat, 26 Dec 2026 12:32:40 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] driver core: unlocked dev_name() in shutdown tracepoints
  races with rename
- [Medium] bpf: device_shutdown_start missing from raw_tp_null_args[]
  for fallback
--

commit 813ccf7decab16eb2a81bc0bf1006b78f66a8a1a
Author: Sangmoon Kim <sangmoon.kim@samsung.com>

driver core: add device_shutdown tracepoints

This commit adds the device_shutdown_start and device_shutdown_end
tracepoints in include/trace/events/power.h and calls them around the
device shutdown callbacks in device_shutdown().

> diff --git a/include/trace/events/power.h b/include/trace/events/power.h
> index 4d17eb307b6ab..0d7191281f0b 100644
> --- a/include/trace/events/power.h
> +++ b/include/trace/events/power.h
> @@ -264,6 +264,48 @@ TRACE_EVENT(device_pm_callback_end,
>  );
>  #endif
> =20
> +TRACE_EVENT(device_shutdown_start,
> +
> +	TP_PROTO(struct device *dev, struct device *parent__nullable),

[Severity: Medium]
Should device_shutdown_start also be added to raw_tp_null_args[] in
kernel/bpf/btf.c?

When CONFIG_KALLSYMS=3Dn or template function BTF lookup fails,
bpf_check_attach_target() falls back to the unnamed
btf_trace_device_shutdown_start typedef, losing the __nullable suffix.
btf_ctx_access() and btf_raw_tp_null_mask() then rely on raw_tp_null_args[].

Without { "device_shutdown_start", 0x10 } in raw_tp_null_args[]
(matching device_pm_callback_start), the verifier treats parent as
non-NULL and drops explicit NULL checks, causing a NULL pointer
dereference when a tp_btf/device_shutdown_start program sees a root device.

> +
> +	TP_ARGS(dev, parent__nullable),
> +
> +	TP_STRUCT__entry(
> +		__string(device, dev_name(dev))
> +		__string(driver, dev_driver_string(dev))
> +		__string(parent, parent__nullable ? dev_name(parent__nullable) : "none=
")
> +	),

[Severity: Medium]
Can dev_name() race with a concurrent device_rename() here and in
device_shutdown_end?

device_shutdown() runs while userspace is unfrozen and holds only
device_lock().  Meanwhile, netif_change_name() -> device_rename() ->
kobject_rename() replaces kobj->name without device_lock() and frees the
old name immediately with kfree_const():

CPU0                              CPU1
device_shutdown()                 netif_change_name()
  device_lock(dev)                  device_rename()
  trace_device_shutdown_start()       kobject_rename()
    ptr =3D dev_name(dev)                 dup_name =3D kobj->name
                                        kobj->name =3D name
                                        kfree_const(dup_name)
    memcpy(..., ptr, ...)  <-- use-after-free

In addition, __string() evaluates dev_name() twice: once for strlen()
to size the reservation and again to save the pointer for
__assign_str().  If kobject_rename() swaps in a shorter name between
those two reads, memcpy() reads past the end of the shorter slab object.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226121806.2713=
670-1-sangmoon.kim@samsung.com?part=3D1
