Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797382927;
	b=m1XamMzL+aHWG+uf3TFNJTxFmwSGae+flkoR+w8zhkdYmsV7EKbSvB3uRtYuxnc0tcr1
	 iHgs4c97p27npeVo3PoC4itxrCF0abMR0wJNd7z4moOfGi9v5WamD0nmn4ljQxcYrvV8/
	 YhX1bYHNEXaXTvCguq6vmuUQ4mAmGzuhe/thRhgX1m64S2Y8IEY8IGqUOaZ69KX+MITQG
	 HOugERHahu20dDfJ9V4igbPkbBnZyAv+5aLLPsmhIjnc9490MZaHu/A67GgzqO/q+u83w
	 zLqZCKOlUJ+ZO13YKp2WWLMptcb6n1itaYsubEPt49y1dFbyKKdTm4HoVcsMQyADlOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797382927;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ovx54ArEIwf4gpV05qasO4J6djM4K5Cwz3J3nC5jh6I=;
	b=cIoOwZfqdsrLknL2j62aA835oHIef9wL9m/bb+8t3nvWv5NRo9fFh8T4mheS9hr97O45
	 lgSoYRLT+gSB7xYhiFDyVNVfZn982KyJwdu+6xXTvhfY35uoiWAS+jhxNQzov+fKHLe3m
	 I4antHKcv36oPH+2Lj4VyN8Zj0flNZwWsvAMavqQKtNEu+Kj6yVORiiOxhZM0lIf9EPyN
	 0RjYLA5/NK/fz5stZqXqEUece1kdvAjFQ57VvYiToQv4uPoKfKCDI6Q+RWtRdkiUbSqJx
	 uJ1jg3foFlTkIxPM7djcsyQNjkfLNlbikr8IyfX6KFEUx6oSFSaK4aKddEOqx3Z74PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="S/WeLA7M";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B671606A31D
	for <linux-trace-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:02:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S/WeLA7M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACF671F00936;
	Wed, 16 Dec 2026 01:02:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797382926;
	bh=ovx54ArEIwf4gpV05qasO4J6djM4K5Cwz3J3nC5jh6I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=S/WeLA7MqPemnrgL/WHGm2tmPVhznJmd/GJcDVFZY5pTQsuWNBccdmwpjvDxjnGxk
	 I18nrZHynWjyCPrRqXFfXYNg6NW9OiE8yhnJQIgvHCjHSj876iSdYO6OJV87iRXSKs
	 cnGsRlFEIGMKlkAZqJSRM94fZn5tfLHj9d6htRG4DJMt17k0po3YoAJHkmxmt6II4a
	 WlGQkF9gaT6GLTyNczkHRvs6ofsm/K/DoRVRTxgzMxtKUbjrMav4+lAHVulwu3taOT
	 vv/Uji7s50QZTAm8xKzkuHFdo9POBWtb9CRqQ/isW2Ijd4lWqXDwsGw/8Pe3HSYlvP
	 qUMpqovQlbEbg==
Message-ID: <sashiko-outbox-271753@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 12/18] platform/x86/intel/ifs: Track and report scan
 results on a per-CPU basis
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ehab Ababneh" <ehab.ababneh@intel.com>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261216004853.429364-13-ehab.ababneh@intel.com>
References: <20261216004853.429364-1-ehab.ababneh@intel.com>
 <20261216004853.429364-13-ehab.ababneh@intel.com>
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
Date: Wed, 16 Dec 2026 01:02:06 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] platform/x86/intel/ifs: doscan() overwrites SMT siblings
  outside grp_cpumask
- [Medium] platform/x86/intel/ifs: update_test_result() publishes
  transient status
- [Low] platform/x86/intel/ifs: wrong partial-completion attribution on
  group abort
- [Low] platform/x86/intel/ifs: sibling rendezvous mismatch when
  all_lp_join is false
--

commit 8f79d1f8f97ba37844af0711eee1d184ca0ee9f9
Author: Jithu Joseph <jithu.joseph@intel.com>

platform/x86/intel/ifs: Track and report scan results on a per-CPU basis

This commit records per-CPU scan results in a new per-CPU ifs_scan_n
structure during group IFS scans, updates restart and chunk-progress logic
to account for all CPUs in grp_cpumask, and reports the worst-case group
outcome through the existing status and details sysfs files.

> diff --git a/drivers/platform/x86/intel/ifs/runtest.c b/drivers/platform/=
x86/intel/ifs/runtest.c
> index 14e7f38385251..ae2c27755827a 100644
> --- a/drivers/platform/x86/intel/ifs/runtest.c
> +++ b/drivers/platform/x86/intel/ifs/runtest.c

[ ... ]

> @@ -193,13 +192,14 @@ static void ifs_stop_cpus(struct ifs_data *ifsd, in=
t cpu, cpu_stop_fn_t fn, void
>   */
>  static int doscan(void *data)
>  {
> -	int cpu =3D smp_processor_id(), start, stop;
> +	struct ifs_test_output *pcpu_scan;
>  	struct run_params *params =3D data;
>  	union ifs_status status;
>  	struct ifs_data *ifsd;
> -	int first;
> +	int start, stop;
> =20
>  	ifsd =3D params->ifsd;
> +	pcpu_scan =3D this_cpu_ptr(ifsd->result_ptr);
> =20
>  	if (ifsd->generation) {
>  		start =3D params->activate->gen2.start;
> @@ -209,9 +209,6 @@ static int doscan(void *data)
>  		stop =3D params->activate->gen0.stop;
>  	}
> =20
> -	/* Only the first logical CPU on a core reports result */
> -	first =3D cpumask_first(&ifsd->grp_cpumask);
> -
>  	wait_for_sibling_cpu(ifsd, &scan_cpus_in, NSEC_PER_SEC);

[Severity: Low]
Can wait_for_sibling_cpu() return early without waiting for an SMT sibling
when all_lp_join is false?

When all_lp_join is false, build_cpugroup_mask() puts only the requested
CPU into ifsd->grp_cpumask, so wait_for_sibling_cpu() computes all_cpus as
1.  However, ifs_stop_cpus() calls stop_core_cpuslocked(), which runs
doscan() and do_array_test() on every online thread in cpu_smt_mask(cpu),
bypassing the rendezvous on SMT-enabled CPUs with
MSR_INTEGRITY_CAPS_ALL_LP_JOIN clear.

>  	/*
> @@ -227,29 +224,106 @@ static int doscan(void *data)
> =20
>  	trace_ifs_status(ifsd->cur_batch, start, stop, status.data);
> =20
> -	/* Pass back the result of the scan */
> -	if (cpu =3D=3D first)
> -		params->status =3D status;
> +	pcpu_scan->test_details =3D status.data;
> =20
>  	return 0;
>  }

[Severity: Medium]
Does this unconditionally overwrite test_details for SMT siblings outside
ifsd->grp_cpumask?

When all_lp_join is false, ifs_stop_cpus() dispatches doscan() to all
online threads in cpu_smt_mask(cpu) via stop_core_cpuslocked(), whereas
build_cpugroup_mask() sets only the requested CPU in ifsd->grp_cpumask.
Because ifs_test_core() only clears ifs_test_output for grp_cpumask and
can_restart_test_group(), group_min_chunk(), and update_test_result() only
iterate over grp_cpumask, an SMT sibling outside grp_cpumask has its
test_details overwritten with a stale test_result, and any scan failure or
error on that sibling is silently ignored.

[ ... ]

> +static void update_test_result(struct device *dev, int reason)
> +{
> +	struct ifs_data *ifsd =3D ifs_get_data(dev);
> +	struct ifs_test_output *pcpu_scan;
> +	union ifs_status *scan_status;
> +	int lcpu, report_cpu =3D ifsd->cpu;
> +	u32 reached_chunk;
> +
> +	ifsd->status =3D SCAN_TEST_PASS;
> +
> +	for_each_group_scan_status(lcpu, ifsd, pcpu_scan, scan_status) {
> +		reached_chunk =3D ifsd->generation ? scan_status->gen2.chunk_num :
> +				scan_status->gen0.chunk_num;
> +
> +		if (scan_status->signature_error) {
> +			pcpu_scan->test_result =3D SCAN_TEST_FAIL;
> +			message_fail(dev, lcpu, *scan_status);
> +		} else if (scan_status->control_error || scan_status->error_code ||
> +			   reached_chunk < ifsd->valid_chunks) {
> +			/* E.g. timeout, or another CPU in the group stopped the scan */
> +			if (!scan_status->control_error && !scan_status->error_code)
> +				scan_status->error_code =3D reason;
> +			pcpu_scan->test_result =3D SCAN_NOT_TESTED;
> +			message_not_tested(dev, lcpu, *scan_status);
> +		} else {
> +			pcpu_scan->test_result =3D SCAN_TEST_PASS;
> +		}
> +
> +		if (result_rank[pcpu_scan->test_result] > result_rank[ifsd->status]) {
> +			ifsd->status =3D pcpu_scan->test_result;
> +			report_cpu =3D lcpu;
> +		}
> +	}
> +
> +	ifsd->scan_details =3D per_cpu_ptr(ifsd->result_ptr, report_cpu)->test_=
details;
>  }

[Severity: Medium]
Can concurrent sysfs readers observe a transient "pass" or mismatched
status and details while update_test_result() runs?

status_show() and details_show() in drivers/platform/x86/intel/ifs/sysfs.c
read ifsd->status and ifsd->scan_details without holding ifs_sem.  Writing
SCAN_TEST_PASS to ifsd->status before the loop, logging via message_fail()
or message_not_tested() inside the loop, and updating ifsd->scan_details
last widens the window:

CPU0                              CPU1
update_test_result()
  ifsd->status =3D SCAN_TEST_PASS
  message_fail() -> dev_err()
                                  status_show()
                                    reads ifsd->status  <-- sees "pass"
  ifsd->status =3D SCAN_TEST_FAIL
                                  details_show()
                                    reads ifsd->scan_details  <-- stale
  ifsd->scan_details =3D ...

Accumulating the worst result in a local variable and updating
ifsd->scan_details and ifsd->status once after the loop would avoid
exposing transient states.

> @@ -260,16 +334,24 @@ static void update_test_result(struct device *dev, =
int cpu, union ifs_status sta
>   */
>  static void ifs_test_core(int cpu, struct device *dev)
>  {
> -	union ifs_status status =3D {};
> +	int reason =3D IFS_SW_PARTIAL_COMPLETION;

[ ... ]

> @@ -300,20 +382,15 @@ static void ifs_test_core(int cpu, struct device *d=
ev)
>  		atomic_set(&scan_cpus_in, 0);
>  		ifs_stop_cpus(ifsd, cpu, doscan, &params);
> =20
> -		status =3D params.status;
> -
>  		/* Some cases can be retried, give up for others */
> -		if (!can_restart(status))
> +		if (!can_restart_test_group(dev))
>  			break;

[Severity: Low]
Is IFS_SW_PARTIAL_COMPLETION the right error code to stamp on sibling CPUs
when the loop aborts here on a non-restartable error?

Because reason defaults to IFS_SW_PARTIAL_COMPLETION, breaking out via
!can_restart_test_group(dev) causes update_test_result() to assign
IFS_SW_PARTIAL_COMPLETION to any incomplete sibling with no hardware error
code and log that maximum forward progress retries were exceeded, even
though retries were never exhausted.  If that sibling has a lower CPU
number than the CPU that hit control_error or IFS_CORRUPTED_CHUNK, both
have SCAN_NOT_TESTED (equal rank), so report_cpu stays on the
lower-numbered CPU and ifsd->scan_details reports the synthetic 0xFE code
instead of the hardware error.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216004853.4293=
64-1-ehab.ababneh@intel.com?part=3D12
