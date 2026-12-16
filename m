Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797382949;
	b=f23WZgntg5tpipAHQilvSWDE7rFiCWHTM9+5IozLTU+ltNdw0rfov8J5xAYe/4OdOC2U
	 FZxtyBwqALh12PmA+JdeokV1UJONyzMjIa2K/TyWtHZfoQCqU1jQ3/dGFJ+aQkFdVt4Ah
	 2Q7UAZTGzNsmtqNG6W6+h6+vPLCDn94POpdkSnOOjRmRNjbfqs+U5tyb3EscTEv+Y6CeE
	 d0wEFxDgpkvUWLtW6CgCtMgekS6ulMaznSVAnMeDkzQ0EQha8nvZ8DP+mgOQIA5F1yZv/
	 9yW28LTvihOooY1LCyHreugy3wbp9VyXqIfjPJR7j4J2Agi4DJDig8KvFXaENYSiyTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797382949;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QNs2o/NGSUKNVr7MVKlTNOEwLC+k7om8j3zNO/gnXZc=;
	b=jN5kfVuc40DkwLDnZeX83DUiYmZsoYtTRVjAdJDPqjn9pVcJ560aYo6IA8PXrJPiD67z
	 671QCxD/0L/PUJ0kBwRIQBWOqaAzvPGUvWs5d/+eBOC6nr0eoFr2YH++YRGgWGLs91dL6
	 MXmFsMSdymdwLxm+EXNn4TKhWuuqfEHJh0FqQqhOupqfnWGzv1E68uca0/bVGrgRWaHfB
	 cL/bCH9y1RTVZRogUuQLLZmXrBAWxtVWlgUurz/Gw+j0adzJpRl86nZ1Tp9OLSlLDlxpq
	 wihCRHiA8k+KKPC7WZ2plgGkN83u7bHb4/k5IPuol4a1j0VMs0p5FEZoAsWed1ebAPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ikBOvNcJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D159606A31D
	for <linux-trace-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:02:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ikBOvNcJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C91F1F00936;
	Wed, 16 Dec 2026 01:02:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797382949;
	bh=QNs2o/NGSUKNVr7MVKlTNOEwLC+k7om8j3zNO/gnXZc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ikBOvNcJnXtZcqQfsqfd8sFV5Zj5CVA3fOPtEakwlSjL2K9C2yGZgD54sWyLXwcPD
	 k8A76E/x/q3e5654ToDIXy3lmHrjX8Pwx4RTWx/0bc8+f9UQM9YCNTkGzTI1GTSKz2
	 03FSWSEFs31M8Cnm+JJ201DDNhRKlLgBqhwTDVWTGN0fs+U7iDbMIyN6hXtYOL75qH
	 eXnNVOEoIORf4Mi/NBMbwTAojJvHSu/k3S+iH/bsA25DnN1cKQ0cly1uNMnIT645Id
	 lk7tPnz8lvURB1Cyf3aDg5MtMxkjGncCwAaOBPBZwfnZMp4AcVEJs1ckNgqTrPu6M8
	 JtjDAvwogMKag==
Message-ID: <sashiko-outbox-271754@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 18/18] Documentation/ABI: Update IFS ABI doc
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ehab Ababneh" <ehab.ababneh@intel.com>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261216004853.429364-19-ehab.ababneh@intel.com>
References: <20261216004853.429364-1-ehab.ababneh@intel.com>
 <20261216004853.429364-19-ehab.ababneh@intel.com>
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
Date: Wed, 16 Dec 2026 01:02:28 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] Documentation/ABI: intel-ifs run_test still states tests are
  per-core
- [Low] Documentation/ABI: intel-ifs *_list entries omit format and MSR
  contracts
- [Low] Documentation/ABI: intel-ifs *_list misstates SCAN engine CPU
  membership
--

commit 3d9caea4d6201afbb94b463702046271f3adf753
Author: Qiuxu Zhuo <qiuxu.zhuo@intel.com>

Documentation/ABI: Update IFS ABI doc

This commit updates the status and details descriptions for group tests and
documents the new cpus_ran_list, status_list, details_list, and
addnl_details_list sysfs attributes for Intel IFS.

> diff --git a/Documentation/ABI/testing/sysfs-platform-intel-ifs b/Documen=
tation/ABI/testing/sysfs-platform-intel-ifs
> index 2b922c2cd8212..4f65f08eacb7f 100644
> --- a/Documentation/ABI/testing/sysfs-platform-intel-ifs
> +++ b/Documentation/ABI/testing/sysfs-platform-intel-ifs
> @@ -22,6 +22,10 @@ KernelVersion:	6.2
>  Contact:	"Jithu Joseph" <jithu.joseph@intel.com>
>  Description:	The status of the last test. It can be one of "pass", "fail"
>  		or "untested".
> +		When the test ran on a group of CPUs (see cpus_ran_list), it
> +		is "pass" only if all of them passed. Otherwise it is "fail"
> +		if any CPU failed, or "untested" if any CPU was not fully
> +		tested. status_list shows the result of each CPU.
>  Devices:	all

[Severity: Low]
Should the run_test entry earlier in this file also be updated to describe
group testing?  It still says that writing a CPU number triggers a per-core
test for one online core, which conflicts with the group-test semantics
added here.

When ifsd->all_lp_join is set, ifs_stop_cpus() calls
stop_cluster_cpuslocked() and build_cpugroup_mask() uses
topology_cluster_cpumask(cpu), so a single write halts and tests an entire
multi-core cluster rather than one core.

[ ... ]

> @@ -56,3 +62,43 @@ Description:	Write a number to load an IFS test image.
>  		Reading the file will provide the suffix of the currently loaded IFS t=
est image.
>  		This file is present only for device instances where a test image is a=
pplicable.
>  Devices:	intel_ifs_0
> +
> +What:		/sys/devices/virtual/misc/intel_ifs_<N>/cpus_ran_list
> +Date:		Dec 2026
> +KernelVersion:	7.5
> +Contact:	"Ehab Ababneh" <ehab.ababneh@intel.com>, "Tony Luck" <tony.luck=
@intel.com>
> +Description:	The CPU list of the last test. These CPUs share the same SC=
AN
> +		test engine.
> +		A rejected run_test write (e.g. for an offline CPU, or with no
> +		test image loaded) runs no test and leaves this file unchanged.
> +Devices:	intel_ifs_0
> +
> +What:		/sys/devices/virtual/misc/intel_ifs_<N>/status_list
> +Date:		Dec 2026
> +KernelVersion:	7.5
> +Contact:	"Ehab Ababneh" <ehab.ababneh@intel.com>, "Tony Luck" <tony.luck=
@intel.com>
> +Description:	The status list of the last test for CPUs sharing the same
> +		SCAN test engine.
> +		A rejected run_test write (e.g. for an offline CPU, or with no
> +		test image loaded) runs no test and leaves this file unchanged.
> +Devices:	intel_ifs_0

[Severity: Low]
Is "for CPUs sharing the same SCAN test engine" accurate here and in
details_list and addnl_details_list below?

build_cpugroup_mask() only puts the single requested CPU into grp_cpumask
when ifsd->all_lp_join is clear, even on platforms like Sierra Forest where
multiple cores share a SCAN engine.  Even with all_lp_join set, offline CPUs
sharing the engine are excluded from topology_cluster_cpumask(cpu).

Describing these files as reporting results for the CPUs that ran the last
test (listed in cpus_ran_list) would match what the driver actually emits.

> +
> +What:		/sys/devices/virtual/misc/intel_ifs_<N>/details_list
> +Date:		Dec 2026
> +KernelVersion:	7.5
> +Contact:	"Ehab Ababneh" <ehab.ababneh@intel.com>, "Tony Luck" <tony.luck=
@intel.com>
> +Description:	The detail status list of the last test for CPUs sharing the
> +		same SCAN test engine.
> +		A rejected run_test write (e.g. for an offline CPU, or with no
> +		test image loaded) runs no test and leaves this file unchanged.
> +Devices:	intel_ifs_0
> +
> +What:		/sys/devices/virtual/misc/intel_ifs_<N>/addnl_details_list
> +Date:		Dec 2026
> +KernelVersion:	7.5
> +Contact:	"Ehab Ababneh" <ehab.ababneh@intel.com>, "Tony Luck" <tony.luck=
@intel.com>
> +Description:	The additional detail status list of the last test for CPUs
> +		sharing the same SCAN test engine.
> +		A rejected run_test write (e.g. for an offline CPU, or with no
> +		test image loaded) runs no test and leaves this file unchanged.
> +Devices:	intel_ifs_0

[Severity: Low]
Should these four *_list entries also document their output format, initial
value, and MSR semantics so userspace parsers can rely on them?

Before any test has run, all four attributes report "none".  After a test,
cpus_ran_list uses Linux cpulist range format (%*pbl), while status_list,
details_list, and addnl_details_list emit space-separated values in
ascending CPU order corresponding one-to-one with the expanded cpus_ran_lis=
t.

details_list emits 0x-prefixed hex values of each CPU's STATUS MSR
(including driver-defined software error codes).

addnl_details_list emits 0x-prefixed hex values of MSR_LAST_SAF_WP when
ifsd->generation (SAF_GEN) is non-zero, and 0x0 per CPU on SAF_GEN=3D0
platforms where doscan() skips reading that MSR.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216004853.4293=
64-1-ehab.ababneh@intel.com?part=3D18
