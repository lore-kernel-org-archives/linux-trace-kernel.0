Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797382699;
	b=NbKeGcO+RaARY6fT3aChjurroKE9SU0f4wqDOBNveV5i+K6e7SdJ6v+YPb2MCNuNXAhM
	 CQEP6tYiMtMl+CxvpXQhglJqNzFPTDBTWtU85XlCSU7ENQfgLXON3upVpbUxyK2pXz4ME
	 ZYFaaESJSzmGEoK1zlD0ZPnXLq80SiORikEspQFNcq1lH2sEB1EDe4HnNQcr2lJiM6pg6
	 FxB7sO1WX8h4YG3/baWKCEdDT+TXqWomAUBlykcpm9HlkKt5TzVdY5QCW08Q6GyDRjGYd
	 Y5mn8SOFefQdlIlsEKx/mgFjfyiS5gZMzSIpXAz9hr0GMOHjP1RSU7KlmYVY/VYSsSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797382699;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xmpdTSmHpK4c9xjxZLDe0K3owSs8rOYLFBk3oPzGndk=;
	b=xfVRjV5XjLXCFwP/s4fjPFoKSuy5NRrqLPtZq4lnaIEFVixcJpQvrMAi2BGihfxfQw+v
	 5Ye0+FoEhDEZQFliFPaIA1x/nEoI1lKkSz4k+OfW/oXGOod2PYEZ7YeMO5pAWDd9xT+GX
	 6w9EU9MBPv5S6jfqBWeO6TcxpQUmDYevzCGFRUrkEHT85pDE3nUUTXmeHv9H6AD4kx2Rb
	 pT0vZ/xc8YUb0NBtlMjmrxnPiI+aEEbBZ9TRPqgF+TIQQxwiewl3pXJURTcc/YkjSwWFH
	 aDatbrXa89BI/4rNQDuhx0q7whPhToFbxybCGl1ySsA1P/ZXNvm2lG5CdsdNl9gUrBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KNnL70Mq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 146DC606A31F
	for <linux-trace-kernel@vger.kernel.org>; Wed, 16 Dec 2026 00:58:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KNnL70Mq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA4D61F00936;
	Wed, 16 Dec 2026 00:58:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797382698;
	bh=xmpdTSmHpK4c9xjxZLDe0K3owSs8rOYLFBk3oPzGndk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KNnL70Mq2449ajlzQXTvHqkY79i0oa2jdkZ+K6TsrzJuajDhBqZbxYdIndFpE96IZ
	 YGWbwQz390qW/P2fvPRP/4r1XXp/ZfPmX30TOzX6YVw9y6IHCah2SvOjC0dAEP06To
	 QdYp/7iO3ImK3ejtDnyqxnIwLiyiGWu5DvqUiwqdInMjZpNKEA3w5BhcvuHYjDAM9T
	 BhKoDPUy2v5Ef724XbB3r2C+Eg5t2PwrG+rv4SSIXuNRXk/Y+8zNEe8sWXLbfBH13s
	 YrwFiUxpGtkb6/x81fOxun8aIPhz/BKn65bqiCdpbkjsRH18eGiTdIQ0JiKK3hcwMJ
	 NRfWYcd5EkZdQ==
Message-ID: <sashiko-outbox-271746@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 14/18] platform/x86/intel/ifs: Add additional details
 sysfs interface
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ehab Ababneh" <ehab.ababneh@intel.com>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261216004853.429364-15-ehab.ababneh@intel.com>
References: <20261216004853.429364-1-ehab.ababneh@intel.com>
 <20261216004853.429364-15-ehab.ababneh@intel.com>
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
Date: Wed, 16 Dec 2026 00:58:18 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] platform/x86/intel/ifs: missing ifs_sem lock in
  addnl_details_list_show()
--

commit 0332ff1587e091ea835467fa8dcb802aeebd700a
Author: Jithu Joseph <jithu.joseph@intel.com>

platform/x86/intel/ifs: Add additional details sysfs interface

This commit reads MSR_LAST_SAF_WP after scan activation on hardware that
enumerates it and exposes the per-CPU values through a new
addnl_details_list sysfs attribute.

> diff --git a/drivers/platform/x86/intel/ifs/sysfs.c b/drivers/platform/x8=
6/intel/ifs/sysfs.c
> index e600e325bf0c2..c71e28adf3e3d 100644
> --- a/drivers/platform/x86/intel/ifs/sysfs.c
> +++ b/drivers/platform/x86/intel/ifs/sysfs.c
> @@ -193,6 +193,29 @@ static ssize_t cpus_ran_list_show(struct device *dev=
, struct device_attribute *a
>  }
> =20
>  static DEVICE_ATTR_RO(cpus_ran_list);
> +
> +static ssize_t addnl_details_list_show(struct device *dev, struct device=
_attribute *attr, char *buf)
> +{
> +	struct ifs_data *ifsd =3D ifs_get_data(dev);
> +	struct ifs_test_output *pcpu_state;
> +	int lcpu, len =3D 0;
> +
> +	for_each_cpu(lcpu, &ifsd->grp_cpumask) {
> +		pcpu_state =3D per_cpu_ptr(ifsd->result_ptr, lcpu);
> +		len +=3D sysfs_emit_at(buf, len, "%s%#llx", (len > 0) ? " " : "",
> +				     pcpu_state->addnl_details);
> +	}

[Severity: Medium]
Should addnl_details_list_show() hold ifs_sem while reading ifsd->grp_cpuma=
sk
and pcpu_state->addnl_details?

run_test_store() serializes scan execution under ifs_sem while do_core_test=
()
clears and repopulates ifsd->grp_cpumask, zeroes each CPU's ifs_test_output
in ifs_test_core(), and updates addnl_details in doscan().  Reading
addnl_details_list concurrently with an active scan triggers a data race:

CPU0                                 CPU1
run_test_store()
  down_interruptible(&ifs_sem)
  do_core_test()
    build_cpugroup_mask()
      cpumask_clear(...)
                                     addnl_details_list_show()
                                       for_each_cpu(..., grp_cpumask)
                                         <-- data race / reads empty mask
      cpumask_copy(...)
  up(&ifs_sem)

Depending on timing, a concurrent reader can observe an empty or torn
cpumask, zeroed in-progress entries, or addnl_details values from different
retry iterations across CPUs in the same group.  Acquiring ifs_sem with
down_interruptible(&ifs_sem) before iterating would serialize the read
against active scans.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216004853.4293=
64-1-ehab.ababneh@intel.com?part=3D14
