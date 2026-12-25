Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798198597;
	b=eG6LdsNki5rD36v8J9Jl2CuvJoZW5ALwv9GOqFNZHuycUqEg3HWBZsycIARq1Y2nUOyl
	 pt4J2QqJsDdVFPwej8fqus5Y2zH2HkniBFmpxK0E/cy6aVrjWUcWzWwgChwHEfrfy14x5
	 Cal/Yzse9jL65L5AKGQzKeRZZU1KrQ1zTtP0RgScUqZpKshL2rktcsmBtX+KruS0L4Tq6
	 Xix81HLR+k/x9IWGbuz34ztBlaE6oxxTHQlXcLg4sgkGxK3QBu14V270acE+aQSomnm2F
	 6Ts287lyvAOwgL29IxUFGjtSPjpLV4uTDVFmt3wetutXCa6bavC9c9CRWjzX1Jsn5QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798198597;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1IGq8XlM8HHwVyPE9+LWXbB6kd4A35jswcwc/M7JKPY=;
	b=DPOS9boq7k5qu3GZxBouwzU4D9/NtwwUJmm7c37W6heBLDyos5y5CgQOpYxAapuFJ4Yr
	 sKh5Kvm5yVkFGzl45h7NQbbQocI/kryKi5CVwZhaFoHr5z8oRc5eaC8Mz0SLXuTJuj11f
	 MkFb/DB4tdH6f7pTWD9uImkC6DpmmhJdlJKgFy8Ea7bpg6CgMiObkiVUxyAQsQ3PzoHKI
	 sc3KFesCN+6BWzYfioQRSs5iqzF29DIPdleCh67DhOWf9WaRVJ8ljnnuCuhSfTO6nW8uB
	 s40AYyX1SnvQ/Ek7Jnw6r7gvx4AgPmi+H04TL3FtlPgjexvDFXQyTAhoscWGBXRp0ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iSMSA7BY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51580606A31A
	for <linux-trace-kernel@vger.kernel.org>; Fri, 25 Dec 2026 11:36:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iSMSA7BY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B4D171F000DA;
	Fri, 25 Dec 2026 11:36:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798198596;
	bh=1IGq8XlM8HHwVyPE9+LWXbB6kd4A35jswcwc/M7JKPY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iSMSA7BYIwsvE9HX9qtckK8Lms2eayhTXKM3PRH84KroIgIgJp1Z1GnUmybundzpu
	 pN/6M4ba2qqiZze3Swm+hFezkkDeghiAFsPJ4QuTTcN3QOkLvwDC6FSjnrU1BcJSQN
	 +v4Ftvs3P2hZ61WIci01xXqkbCQdEFFKtkHQvdblJkZy2XSW8GqMkVgvGe0ZbfxyHf
	 QEYSH1ZbJEuSMVMi6YWaY4t+ynNQvR3z8rEOlwpVcu4h0HRyaCd1ftP2moPj6eVAs0
	 p3mpw6CMV9HqLuraILXuqK/KaDTnTL4Yr1tPYTBpAmniCxRQhqLE4qmBVoN4rDdgbL
	 oq+J81rdqNx9Q==
Message-ID: <sashiko-outbox-288194@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] driver core: add device_shutdown tracepoints
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sangmoon Kim" <sangmoon.kim@samsung.com>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261225112601.1718045-1-sangmoon.kim@samsung.com>
References: <CGME20261225112608epcas1p4df039744480a9d8bdc3b8f82d77240f0@epcas1p4.samsung.com>
 <20261225112601.1718045-1-sangmoon.kim@samsung.com>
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
Date: Fri, 25 Dec 2026 11:36:36 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] driver core: missing BPF nullability for parent in
  device_shutdown_start
- [Medium] driver core: unlocked dev_name() in shutdown tracepoints
  races with rename
--

commit 0d94fa2cf1422303ab75e4a7aea099fd613cec11
Author: Sangmoon Kim <sangmoon.kim@samsung.com>

driver core: add device_shutdown tracepoints

This commit adds device_shutdown_start and device_shutdown_end tracepoints
to device_shutdown() so hangs during shutdown can be attributed to a
specific device, driver, and parent.

> diff --git a/include/trace/events/power.h b/include/trace/events/power.h
> index 4d17eb307b6ab..cc69a73670634 100644
> --- a/include/trace/events/power.h
> +++ b/include/trace/events/power.h
> @@ -264,6 +264,48 @@ TRACE_EVENT(device_pm_callback_end,
>  );
>  #endif
> =20
> +TRACE_EVENT(device_shutdown_start,
> +
> +	TP_PROTO(struct device *dev, struct device *parent),
> +
> +	TP_ARGS(dev, parent),

[Severity: High]
Can a tp_btf BPF program attached to device_shutdown_start trigger a NULL
pointer dereference when parent is NULL?

device_shutdown() passes a NULL parent for every root device.  Because
device_shutdown_start is a built-in tracepoint, btf_ctx_access() marks
parent as non-NULL PTR_TRUSTED unless the parameter uses the __nullable
suffix or the tracepoint is listed in raw_tp_null_args[] in
kernel/bpf/btf.c (like device_pm_callback_start).

Without PTR_MAYBE_NULL, loads through parent are emitted without
BPF_PROBE_MEM fault protection, and the verifier prunes explicit
if (!parent) checks as dead code, causing a deterministic kernel oops
during shutdown or reboot.

Naming the parameter parent__nullable and adding
{ "device_shutdown_start", 0x10 } to raw_tp_null_args[] (which also
updates btf_raw_tp_null_mask()) would satisfy the verifier nullability
contract.

> +
> +	TP_STRUCT__entry(
> +		__string(device, dev_name(dev))
> +		__string(driver, dev_driver_string(dev))
> +		__string(parent, parent ? dev_name(parent) : "none")
> +	),

[Severity: Medium]
Can reading dev_name(dev) and dev_name(parent) here (and dev_name(dev) in
device_shutdown_end) race with a concurrent device rename and cause a
use-after-free or slab out-of-bounds read?

Unlike suspend/resume, device_shutdown() runs with userspace unfrozen and
holds only device_lock().  Network interface renames (SIOCSIFNAME ->
netif_change_name() -> device_rename() -> kobject_rename()) do not acquire
device_lock() and free the old kobj->name immediately with kfree_const():

CPU0                              CPU1
device_shutdown()                 netif_change_name()
  device_lock(dev)                  device_rename()
  trace_device_shutdown_start()       kobject_rename()
    strlen(dev_name(dev))
    ptr =3D dev_name(dev)
                                        dup_name =3D kobj->name
                                        kobj->name =3D new_name
                                        kfree_const(dup_name)
    __assign_str(device)
      memcpy(..., ptr, len)  <-- use-after-free

Because __string() evaluates dev_name() twice (once in strlen() to size
the ring buffer entry and again to save the pointer for memcpy()),
swapping kobj->name from a longer name to a shorter one between those two
evaluations also causes a slab out-of-bounds read into the trace buffer.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225112601.1718=
045-1-sangmoon.kim@samsung.com?part=3D1
