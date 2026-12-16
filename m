Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797382810;
	b=y43C7s7QiFG2M3zy8Fj2decfI25vXejPQr/flfso2Jyill2xGtJbXyytVsczzcj9JPek
	 3CuSnCAt4uEi5lsbNBunRDSUWTSUkI/kxKe72hBN3PqQmv9EMy7wZUdB1BXp0cXz313kr
	 LRt5f22JVFpUlfzkRZeZe06ZL6GTJXFS+L7zugBf6obzaAXAuJLi6fbT8sJ2xrP3TJWri
	 5JU39cwAySU1y5906i7AMkc/2koyiUkUxgegfV9PcdTEpc+6YaZ0pXU9BoetvgzcTZb8G
	 R/Vvap2zXE0A7xk0e9wBOo33TMqtGma0PBCpFH64mIzncvNrNz0dCsdWMrb7o1o6/4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797382810;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mjJAU52v/xqare0ZMlAK8nDfYbKKjgaUOuFdxrjqJSU=;
	b=BCEVWBfpDrtKPzKXvIebP8lB1Pq1AganOOTo6dSHlP2VB2OE17FEBKszls8j386hJENW
	 /J8ZYz8XgUkE5+10j5HYe0qjDuutXwAfAtn9LbXjQCEs0ppLhOC6ic8zO66DjxNjICEg8
	 Q5RmEIkDBQ9t11FV3AbRjQL4V9SUcJBRGwwoU78qg2OH1QzwXHY6CP7674IJfFqFCVwvH
	 Z4P43Nv0qqm7UwaEBihh1tKyOZtER0ycs5dxxBdxNl998uei2ZcF7Mb0/MPBj7U66E6T6
	 pjcZVBGez5LDruxAOgxgGQ/ndNbfInWjIPDDiU8lSAVH5a3pa/hzZzaxvUHW6Xs53gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cgH+m2GL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58CBB606A31D
	for <linux-trace-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:00:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cgH+m2GL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B7F821F00936;
	Wed, 16 Dec 2026 01:00:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797382809;
	bh=mjJAU52v/xqare0ZMlAK8nDfYbKKjgaUOuFdxrjqJSU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cgH+m2GLGjrcTOMmuaOIueGmbysrtRbg+yxYB/Y+CPAYKUSdlcPoWHLUXFU8nMLKr
	 rhMcloaNbdHveJBeCfq24MIzRbQp0p/BuDh8IGA28U8XYx9vL+UYW+UFMvUlDJT79P
	 gE+xvVEVvvNTrWd60RQSxrFUFrsnagz/gwfoAXitS8rpS8UFoZukMjKqeXytEhoy7r
	 2OobfzFV/9Z8X44A1OBL0z4B5XrCkuwWDrMi716rXSjfYcRlsCKfXEjbZOFUG8+G2Q
	 ewfIYmlTD/jbDTDx9cuNJcnZyrlokYtP+rKRYogZ8KriU/Oy8IK8SvVrgqiR/hwVIH
	 81AXj0nnhB7PA==
Message-ID: <sashiko-outbox-271747@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 16/18] platform/x86/intel/ifs: Add Intel Diamond
 Rapids server support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ehab Ababneh" <ehab.ababneh@intel.com>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261216004853.429364-17-ehab.ababneh@intel.com>
References: <20261216004853.429364-1-ehab.ababneh@intel.com>
 <20261216004853.429364-17-ehab.ababneh@intel.com>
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
Date: Wed, 16 Dec 2026 01:00:09 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] platform/x86/intel/ifs: unlocked sysfs show handlers race
  with store writers
--

commit 4ab10a532e94f42a6b18029dfe1dfa22ea1ad2eb
Author: Jithu Joseph <jithu.joseph@intel.com>

platform/x86/intel/ifs: Add Intel Diamond Rapids server support

This commit adds the INTEL_DIAMONDRAPIDS_X CPU model ID to ifs_cpu_ids[]
to enable In-Field Scan support on Intel Diamond Rapids servers.

> diff --git a/drivers/platform/x86/intel/ifs/core.c b/drivers/platform/x86=
/intel/ifs/core.c
> index 5c03d37b94660..707c6638da14d 100644
> --- a/drivers/platform/x86/intel/ifs/core.c
> +++ b/drivers/platform/x86/intel/ifs/core.c
> @@ -25,6 +25,7 @@ static const struct x86_cpu_id ifs_cpu_ids[] __initcons=
t =3D {
>  	X86_MATCH(INTEL_GRANITERAPIDS_D, ARRAY_GEN0),
>  	X86_MATCH(INTEL_ATOM_CRESTMONT_X, ARRAY_GEN1),
>  	X86_MATCH(INTEL_ATOM_DARKMONT_X, ARRAY_GEN1),
> +	X86_MATCH(INTEL_DIAMONDRAPIDS_X, ARRAY_GEN0),
>  	{}
>  };
>  MODULE_DEVICE_TABLE(x86cpu, ifs_cpu_ids);

[Severity: Medium]
Can the unlocked sysfs show handlers in drivers/platform/x86/intel/ifs/sysf=
s.c
race with run_test_store() and current_batch_store() on ifsd state?

Both store handlers serialize under ifs_sem, while none of the sysfs show
handlers acquire it.  In update_test_result(), ifsd->status is set to
SCAN_TEST_PASS before inspecting the per-CPU results, and ifsd->scan_details
is updated only after the loop:

CPU0                              CPU1
run_test_store()
  down_interruptible(&ifs_sem)
  do_core_test()
    ...
    update_test_result()
      ifsd->status =3D SCAN_TEST_PASS
                                  status_show()
                                    reads ifsd->status  <-- spurious pass
      for_each_group_scan_status()
        ifsd->status =3D SCAN_TEST_FAIL

A concurrent status_show() can therefore report pass for a failing or untes=
ted
scan, and details_show() can observe scan_details from a previous run.

Similarly, the *_list_show() handlers read ifsd->grp_cpumask and per-CPU
results while build_cpugroup_mask() rewrites the multi-word cpumask and
ifs_test_core() zeroes and retries per-CPU state, which can yield an empty
line instead of "none", torn CPU lists, or mid-test values.

In current_batch_store(), ifsd->cur_batch is written before
ifs_load_firmware() updates ifsd->loaded, so current_batch_show() can
report the new batch as loaded while loading is in progress or fails.

Acquiring ifs_sem in the sysfs show handlers would serialize them against
run_test_store() and current_batch_store().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216004853.4293=
64-1-ehab.ababneh@intel.com?part=3D16
