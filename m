Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797382595;
	b=cgkUbemwUX2WqFUcmdkH2w+8aZZZR/OlXe9UN7O596SvJtF1bD1P+o8idB9uN7BohF11
	 8PX1XkHmcgh1qxkAcSSp7UUKS9en1e6WHKipG44xlk+H+llU1dJaz/dgJ898wCOXe41BD
	 rgoaXB9APObhliHG3v3YGzVV/EifqmHPedH7tQTxkZes5hDLmQSW75kJGcPPf9yWQhlGn
	 S8ChLktPJMeJSQ6+AsqYLRXWi5FOAmOaevuWC0ugQ/14AN+C+XnOkqTJYahsOtHnNavP5
	 6A1aDdRm0RO1OrboCqnET4xhBwxmddUSsJWTV08F9PYR/gMTNuv1DrfLDKHR8/EFTAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797382595;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=01OZ1Z88uWdR7IBjeeaBkLJo67f0OLON6AazrRzx6cs=;
	b=boKygVyBqH6biRsUXPR5mhclxOXq/33D56Zl1DjhPuX/A1zeSTGBf/FTUlml/wL45wI3
	 ayYnrbPmGWTRJ2TEu3YBN2FOwmEYPFQCnY1sMKw8Mk3F7Z54bsSWCydxQdLmY73OlLOIU
	 R/Ew1TaJtov0Zj9IpCeHH0XJaCVbG731IZ5dLlvh0Z6/gzGsuVNFuPyNu3OPVmdXTEFtV
	 QP94DmhO9JJbtCC+urwUFj4wgdVDznm0o4gyXav8IVUX+cngsK3AadWzsHbVB81t9IPmZ
	 EyQRrWU0DULo91SuNPUcIXRvOvZzXlk4uMf8t/GzDhxMMlg3eEfOS07ipS2YbPnDisQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=To74CeGL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01AAC606A31D
	for <linux-trace-kernel@vger.kernel.org>; Wed, 16 Dec 2026 00:56:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=To74CeGL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 765B41F00936;
	Wed, 16 Dec 2026 00:56:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797382594;
	bh=01OZ1Z88uWdR7IBjeeaBkLJo67f0OLON6AazrRzx6cs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=To74CeGLtwo+HiTnwFNMPgVdJa62wrT7JYKjZSVzo+fb5cCUSHKpzsbEsYA8/uRo3
	 SJA3AziVotU+m9iklSGDPssxiRxpPwGSQWBp3fdqkUY7RLDsIMYplCtmjawXGbp/DC
	 SAHENYNd4Hr7/wc10So9WurTcwT6wjvekvHWNi99NhaiVK6SvJLDdWbZCsru3bS9VG
	 dWLTTyhNSdkk9vw6aZY39T26P4uMcyGvukqtQ/ldwD9GhRXjiKxJ74DUgkQOOuPcyE
	 oGQsyXX9TNhenGexCgvcxaFGgLPt3uUbnCytBkm88W21Q4coikbOofvFxcvju6IjcD
	 5T+n/hg7qvUiw==
Message-ID: <sashiko-outbox-271742@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 09/18] platform/x86/intel/ifs: Select CPUs from
 topology_cluster_cpumask() for simultaneous IFS tests
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ehab Ababneh" <ehab.ababneh@intel.com>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261216004853.429364-10-ehab.ababneh@intel.com>
References: <20261216004853.429364-1-ehab.ababneh@intel.com>
 <20261216004853.429364-10-ehab.ababneh@intel.com>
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
Date: Wed, 16 Dec 2026 00:56:34 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] platform/x86/ifs: grp_cpumask and ifs_stop_cpus() mismatch on
  !all_lp_join
--

commit 777ffb4f28f40d705a12b5c23489ae0ede75fd02
Author: Jithu Joseph <jithu.joseph@intel.com>

platform/x86/intel/ifs: Select CPUs from topology_cluster_cpumask() for sim=
ultaneous IFS tests

This commit tracks the CPUs participating in an IFS test in
ifsd->grp_cpumask and uses stop_cluster_cpuslocked() with
topology_cluster_cpumask() when all_lp_join is set.

Link: https://lore.kernel.org/all/20220505082824.GD2501@worktop.programming=
.kicks-ass.net/

> diff --git a/drivers/platform/x86/intel/ifs/runtest.c b/drivers/platform/=
x86/intel/ifs/runtest.c
> index c6a4d6dcccf1f..b1fe710106da9 100644
> --- a/drivers/platform/x86/intel/ifs/runtest.c
> +++ b/drivers/platform/x86/intel/ifs/runtest.c

[ ... ]

> @@ -172,6 +172,19 @@ static void wait_for_sibling_cpu(atomic_t *t, long l=
ong timeout)
>  	}
>  }
> =20
> +/*
> + * Run @fn simultaneously on all CPUs that must start the test together =
with
> + * @cpu: all threads of the cluster if all logical processors must join,
> + * otherwise all threads of the core.
> + */
> +static void ifs_stop_cpus(struct ifs_data *ifsd, int cpu, cpu_stop_fn_t =
fn, void *data)
> +{
> +	if (ifsd->all_lp_join)
> +		stop_cluster_cpuslocked(cpu, fn, data);
> +	else
> +		stop_core_cpuslocked(cpu, fn, data);
> +}

[ ... ]

> @@ -398,6 +414,24 @@ static void ifs_array_test_gen1(int cpu, struct devi=
ce *dev)
>  		ifsd->status =3D SCAN_TEST_PASS;
>  }
> =20
> +static void build_cpugroup_mask(struct device *dev, int cpu)
> +{
> +	struct ifs_data *ifsd =3D ifs_get_data(dev);
> +
> +	cpumask_clear(&ifsd->grp_cpumask);
> +
> +	/*
> +	 * Some CPUs, such as Sierra Forest and Clearwater Forest, have multipl=
e cores
> +	 * sharing the same SCAN test engine, but they don't require a rendezvo=
us.
> +	 */
> +	if (!ifsd->all_lp_join) {
> +		cpumask_set_cpu(cpu, &ifsd->grp_cpumask);
> +		return;
> +	}
> +
> +	cpumask_copy(&ifsd->grp_cpumask, topology_cluster_cpumask(cpu));
> +}

[Severity: Medium]
Does build_cpugroup_mask() disagree with ifs_stop_cpus() when all_lp_join
is false?

When all_lp_join is false, build_cpugroup_mask() puts only the single target
CPU into ifsd->grp_cpumask, while ifs_stop_cpus() calls
stop_core_cpuslocked(), which runs the callback on every online SMT sibling
in cpu_smt_mask(cpu).

On an SMT-enabled CPU where all_lp_join is clear, wait_for_sibling_cpu()
sees cpumask_weight(&ifsd->grp_cpumask) =3D=3D 1 and returns as soon as the
first thread arrives.  Every stopped sibling in doscan() then writes
MSR_ACTIVATE_SCAN without rendezvous or checking grp_cpumask membership,
racing on the shared scan engine while discarding status from non-first
siblings; do_array_test() similarly bypasses the sibling rendezvous barrier.

Should ifs_stop_cpus() run only on the target CPU when all_lp_join is false,
or should build_cpugroup_mask() copy cpu_smt_mask(cpu) to match
stop_core_cpuslocked()?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216004853.4293=
64-1-ehab.ababneh@intel.com?part=3D9
