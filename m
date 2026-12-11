Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997345;
	b=JNoUzn8d+lKw7f2Bz27Iw1hPOVhZY6gFgRyik6Gk5g9Dz3hZC6AAkdl/7My29wqmqfpf
	 Jrsgn6wPVDdnulEltVJPVos8hjMW0KjT9qEs64Vz2uVkRlkgv0vbmkO3T+/pl77ggc/aE
	 M6hHleGGjH6AEaPOgwqfTdRWBc0K594zkOwNoMQVbsCUAvblKPZM4tsslv830khSy67xB
	 TuO8LASDxqfGW5Ofh0MgcaMdDbxxRnHXDwcL8lN1L6tk74VaoBIm/3PSi3cataPOfCW2n
	 7oW0ygbxTw8JGwgVgXkF0Kilm7o9OicX6xJuLd4E7MnS9c+foKUHCamhgXIosWN6uxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997345;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=Xiy6OuitAq4k3P9KEp+qhJz98pNCZTx3QX1i32cfFqw=;
	b=SD4qEjVZ1a41YpwpGJsLp1gCPbzawp1puLkjWjwaziM/+NlbiJQ2pUSTmLgIYiollPNJ
	 Ua44+n9M1cZTeE871/G/buwFpLsFZ/rEoQolUa7sVia8EANkz/9QFHv7w/X806l9OtV55
	 TAebtjOBSvbdxNkBhS2sN5orITX7cnuBaWe2nkmmE8t53ELITWBj8qYaPt27Mrxzp5J31
	 RdSK/FUfNW/uvsY7C7oMNzHMaGLdjh3H9eCqV4DCOhZmFZQJIrVtRnt4Nu9zKuFW+n2xj
	 ojk6mQujER0Ltyksbz+wq2u6q2eU9AsQlvoPbLPIKaSIML0JLBxRW7N8zFyyrSdBe0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TU29kxvR;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29D98606A31A;
	Fri, 11 Dec 2026 13:55:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29D98606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TU29kxvR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796997346; x=1828533346;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=Xiy6OuitAq4k3P9KEp+qhJz98pNCZTx3QX1i32cfFqw=;
  b=TU29kxvRxuWV8z7uQ1VRL4mRiMnOHknNAQmuHwMi9czZfXnl/gz79yCK
   97x9+xhjPDB32DikshpbUoEtdh4oQJaXoeCZb5eY0mkn+G2uv0+x05Y20
   ydE1lt2haEHU62Qy088zamHP84wk88c+UrZcO3o3Vb0EZYvRN2k0RN3pm
   Rb02uRDsvjn+UKL5X2En8B88brsupL20T1QL5g0VVfhnHDBjbMhI6FTSj
   sLcbgoDktz2wjggOl6Hm1TanxpvGZyl2YZH2u63vPadxaSLlQU+eQoqqX
   TyKto+jDxdIoAIYk6PZ2W2fW3RCcat7vdCYzGNub1onlpBAY9+Iln/iH0
   g==;
X-CSE-ConnectionGUID: AV12paPVSvWOKl7+w+UxLA==
X-CSE-MsgGUID: tRcaH6IXTsO+fPPV6mc3lg==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5945125"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="5945125"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 05:55:45 -0800
X-CSE-ConnectionGUID: 6VfTkbmhR4GitI2TG/H4kA==
X-CSE-MsgGUID: aHjd9kHERCm1WaZPN0d65w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="16417995"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.215])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 05:55:39 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Fri, 11 Dec 2026 15:55:33 +0200 (EET)
To: Ehab Ababneh <ehab.ababneh@intel.com>
cc: Hans de Goede <hansg@kernel.org>, tony.luck@intel.com, 
    ashok.raj.linux@gmail.com, platform-driver-x86@vger.kernel.org, 
    LKML <linux-kernel@vger.kernel.org>, tglx@kernel.org, mingo@redhat.com, 
    bp@alien8.de, dave.hansen@linux.intel.com, x86@kernel.org, hpa@zytor.com, 
    rostedt@goodmis.org, mhiramat@kernel.org, mathieu.desnoyers@efficios.com, 
    linux-trace-kernel@vger.kernel.org, peterz@infradead.org, 
    sathyanarayanan.kuppuswamy@linux.intel.com
Subject: Re: [PATCH v3 10/17] platform/x86/intel/ifs: Warn if a group test
 fails with CPUs missing
In-Reply-To: <20261120175658.1147030-11-ehab.ababneh@intel.com>
Message-ID: <a54d7956-064f-60ba-cb07-dce0bfafecf3@linux.intel.com>
References: <20261120175658.1147030-1-ehab.ababneh@intel.com> <20261120175658.1147030-11-ehab.ababneh@intel.com>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="8323328-731077711-1796997333=:1256"

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--8323328-731077711-1796997333=:1256
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: QUOTED-PRINTABLE

On Fri, 20 Nov 2026, Ehab Ababneh wrote:

> All the logical processors that share a SCAN test engine must join a
> group test. TID_BIT_SHIFT [1] gives the number of low APIC ID bits that
> tell these logical processors apart. The driver builds the group from
> topology_cluster_cpumask(), which only holds CPUs that are enumerated
> and online. So it cannot tell whether every logical processor sharing
> the engine actually takes part, for example on a part that exposes only
> one core per module, or when a sibling has been taken offline.
>=20
> Checking this once at driver load does not help: the group can change
> at runtime through CPU hotplug, and failing to load would stop parts
> that may still test fine. Instead, read TID_BIT_SHIFT at init and, when
> a test does not pass, check whether all logical processors in the
> CPU's TID_BIT_SHIFT APIC ID range were in the group. If not, say so in
> the log. The test is run either way.
>=20
> TID_BIT_SHIFT is only enumerated starting with SAF_GEN=3D2 (Granite
> Rapids), so skip the check on SAF_GEN=3D0 parts (Sapphire Rapids and
> Emerald Rapids).
>=20
> [1] Vol. 4 "Table 2-56. Additional MSRs Supported by the Intel=C2=AE Xeon=
=C2=AE
>     6 P-Core Processors" in the Intel Software Developers' Manual,
>     March 2025.
>=20
> Suggested-by: Tony Luck <tony.luck@intel.com>
> Co-developed-by: Qiuxu Zhuo <qiuxu.zhuo@intel.com>
> Signed-off-by: Qiuxu Zhuo <qiuxu.zhuo@intel.com>
> Signed-off-by: Ehab Ababneh <ehab.ababneh@intel.com>
> Tested-by: Yi Lai <yi1.lai@intel.com>
> ---
>  arch/x86/include/asm/msr-index.h         |  1 +
>  drivers/platform/x86/intel/ifs/core.c    |  6 +++++
>  drivers/platform/x86/intel/ifs/ifs.h     |  2 ++
>  drivers/platform/x86/intel/ifs/runtest.c | 33 ++++++++++++++++++++++++
>  4 files changed, 42 insertions(+)
>=20
> diff --git a/arch/x86/include/asm/msr-index.h b/arch/x86/include/asm/msr-=
index.h
> index 9224b55e1f07..baa16d75749d 100644
> --- a/arch/x86/include/asm/msr-index.h
> +++ b/arch/x86/include/asm/msr-index.h
> @@ -283,6 +283,7 @@
>  #define MSR_INTEGRITY_CAPS_PERIODIC_SCAN_BIST_BIT=094
>  #define MSR_INTEGRITY_CAPS_PERIODIC_SCAN_BIST=09=09BIT(MSR_INTEGRITY_CAP=
S_PERIODIC_SCAN_BIST_BIT)
>  #define MSR_INTEGRITY_CAPS_SAF_GEN_MASK=09=09=09GENMASK_ULL(10, 9)
> +#define MSR_INTEGRITY_CAPS_TID_BIT_SHIFT_MASK=09=09GENMASK_ULL(20, 16)
>  #define MSR_INTEGRITY_CAPS_ALL_LP_JOIN_BIT=09=0921
>  #define MSR_INTEGRITY_CAPS_ALL_LP_JOIN=09=09=09BIT(MSR_INTEGRITY_CAPS_AL=
L_LP_JOIN_BIT)
> =20
> diff --git a/drivers/platform/x86/intel/ifs/core.c b/drivers/platform/x86=
/intel/ifs/core.c
> index f2d2caab0479..b9ac04228141 100644
> --- a/drivers/platform/x86/intel/ifs/core.c
> +++ b/drivers/platform/x86/intel/ifs/core.c
> @@ -122,6 +122,12 @@ static int __init ifs_init(void)
>  =09=09 */
>  =09=09ifs_devices[i].rw_data.all_lp_join =3D ifs_devices[i].rw_data.gene=
ration ?
>  =09=09=09=09=09=09(msrval & MSR_INTEGRITY_CAPS_ALL_LP_JOIN) : true;
> +
> +=09=09/* TID_BIT_SHIFT is only enumerated on SAF_GEN=3D2 and later */
> +=09=09if (ifs_devices[i].rw_data.generation)
> +=09=09=09ifs_devices[i].rw_data.tid_bit_shift =3D
> +=09=09=09=09FIELD_GET(MSR_INTEGRITY_CAPS_TID_BIT_SHIFT_MASK, msrval);
> +
>  =09=09ifs_devices[i].rw_data.array_gen =3D (u32)m->driver_data;
>  =09=09ret =3D misc_register(&ifs_devices[i].misc);
>  =09=09if (ret)
> diff --git a/drivers/platform/x86/intel/ifs/ifs.h b/drivers/platform/x86/=
intel/ifs/ifs.h
> index 365429fafe7a..62db0a6aa940 100644
> --- a/drivers/platform/x86/intel/ifs/ifs.h
> +++ b/drivers/platform/x86/intel/ifs/ifs.h
> @@ -297,6 +297,7 @@ struct ifs_test_msrs {
>   * @chunk_size: size of a test chunk
>   * @array_gen: test generation of array test
>   * @all_lp_join: all logical processors join test
> + * @tid_bit_shift: APIC-ID bits of the logical processors sharing a scan=
 engine
>   */
>  struct ifs_data {
>  =09cpumask_t=09grp_cpumask;
> @@ -311,6 +312,7 @@ struct ifs_data {
>  =09u32=09chunk_size;
>  =09u32=09array_gen;
>  =09bool=09all_lp_join;
> +=09u8=09tid_bit_shift;
>  };
> =20
>  struct ifs_work {
> diff --git a/drivers/platform/x86/intel/ifs/runtest.c b/drivers/platform/=
x86/intel/ifs/runtest.c
> index 9797e1e6dd51..a67f2b313eb9 100644
> --- a/drivers/platform/x86/intel/ifs/runtest.c
> +++ b/drivers/platform/x86/intel/ifs/runtest.c
> @@ -1,10 +1,12 @@
>  // SPDX-License-Identifier: GPL-2.0-only
>  /* Copyright(c) 2022 Intel Corporation. */
> =20
> +#include <linux/bits.h>
>  #include <linux/cpu.h>
>  #include <linux/delay.h>
>  #include <linux/fs.h>
>  #include <linux/nmi.h>
> +#include <linux/processor.h>
>  #include <linux/slab.h>
>  #include <linux/stop_machine.h>
>  #include <asm/msr.h>
> @@ -430,6 +432,32 @@ static void build_cpugroup_mask(struct device *dev, =
int cpu)
>  =09cpumask_copy(&ifsd->grp_cpumask, topology_cluster_cpumask(cpu));
>  }
> =20
> +/*
> + * Check whether all logical processors that share the scan engine with =
@cpu
> + * (the TID_BIT_SHIFT APIC-ID range) are online and in the test group. I=
f not,
> + * the test is still attempted; it may pass if the microcode handles the
> + * missing logical processors, e.g. a module with only one core.
> + */
> +static bool ifs_group_incomplete(int cpu, struct ifs_data *ifsd)

Could this function be named without the negation in its name. The reverse=
=20
logic just makes it confusing beyond what it needs to be.

> +{
> +=09u32 shift =3D ifsd->tid_bit_shift;
> +=09u32 engine =3D cpu_data(cpu).topo.apicid >> shift;
> +=09int i;
> +
> +=09if (!ifsd->generation || !ifsd->all_lp_join)
> +=09=09return false;
> +
> +=09if (cpumask_weight(&ifsd->grp_cpumask) !=3D BIT(shift))

I stumbled in understanding this, because BIT(shift) here is the number of=
=20
CPUs (2^shift), not a BIT x that felt like you were comparing things in=20
different units.

It would probably help if you'd add a local variable with a more obvious=20
name for it and use it here.

> +=09=09return true;
> +
> +=09for_each_cpu(i, &ifsd->grp_cpumask) {
> +=09=09if (cpu_data(i).topo.apicid >> shift !=3D engine)
> +=09=09=09return true;
> +=09}
> +
> +=09return false;
> +}
> +
>  /*
>   * Initiate per core test. It wakes up work queue threads on the target =
CPU and
>   * its sibling CPU. Once all sibling threads wake up, the scan test gets=
 executed and
> @@ -469,6 +497,11 @@ int do_core_test(int cpu, struct device *dev)
>  =09default:
>  =09=09ret =3D -EINVAL;
>  =09}
> +
> +=09if (!ret && ifsd->status !=3D SCAN_TEST_PASS && ifs_group_incomplete(=
cpu, ifsd)) {
> +=09=09dev_warn(dev, "CPU %d: test did not pass; not all CPUs sharing the=
 scan engine were found (group %*pbl)\n",
> +=09=09=09 cpu, cpumask_pr_args(&ifsd->grp_cpumask));
> +=09}
>  out:
>  =09cpus_read_unlock();
>  =09return ret;
>=20

--=20
 i.

--8323328-731077711-1796997333=:1256--
