Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998132;
	b=xWKQYNHcq8+5QCVkiPkg7N6SVhpeG6yEpC//IcW0gWulrjhtPL17Xyi2UwHjpHjmYwF6
	 1kjcHfDQ3NCmWTaArcbI1rt68fA60q/Dfs/tvZLExhzHMLS4H/s977wSgTb44S06SICfa
	 UFiA7zIGdd5cl7bAyEmDWBttQK/fVTSKVRQ96+HbMlebjMu05M20moDpM2m4k5hYnmP77
	 FGyqojsE0uIPW9UMSuwON1Ryx1av801uf2fieVOt/vdH0hizckYR4E8hFqMMLFBVNbMWa
	 u8YYvU2014HghSoY63AQ/Qg34OJu+xoXjl4VsjcA4hlqZi4fXJmT3CtlackPUhZiZTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998132;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=Dk7KsyvSUwoBkM3eVPccikIP4Zqp9mU9Pb1M2953GOQ=;
	b=cvTIysLHZGE8z2H8cepTla4b9ImcgndSA9+24qeZ/kHQBqU0yGJ3fXnjWrKVh+81g/4n
	 7MwBSMKBHUEnd906J00bSbYRLwi6TvKtAtsrcr+WOPTT0/CkRmbhAFE9iEi12xKv2OGfJ
	 JfZh4gBbwM8RShJfsgrG0cx2f8TL6n0ZqkDmtVSiOxVIE6NB47evJ6pj8/3F7LKN5DslR
	 q9WkQGTfbisYvnMewc7I+1KiRh+FpjNBjJ9IZwpQTKlvQslnvsdwk8tjwKrYIWhnjr31u
	 VDB5V+idDRJ3kzMcfC8L6gjNASfWI8b13s4wxnB7uW2tkP4OGS1AKeaaZxz9Li34sCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dhNUfH73;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0A4E606A31A;
	Fri, 11 Dec 2026 14:08:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0A4E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dhNUfH73
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796998132; x=1828534132;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=Dk7KsyvSUwoBkM3eVPccikIP4Zqp9mU9Pb1M2953GOQ=;
  b=dhNUfH73TCzzfgnBkNC+LDMXr3mQAe2z3Lf3LgoQsiz6g5RHdcMTk/Nh
   6LkYERX0KB0hJi6KcZsY3h33tFI+EzvmID8qu9g5lNQ3KCRbKyX/6+New
   mfHBblymu0HdGV34Xq9oza0bBcxNJzRg+CP/2ODrS3O5EjKlbyKoBEe4F
   L/2YlRsc4xmURFfZcOf368lAb9eLNhOXduj41A9dOIB5+bUCPMsGlqNI8
   3HKzruRjf5z/nSANxfQQAsxDp4qvBV3tNzxhyNSJf9ei5TJxcXNQh/Ang
   Rryj7INb6vKsfK3963zmNcmbAaD9op3NWKA5YZe7Lwjq/C75ryXTu+M+g
   A==;
X-CSE-ConnectionGUID: kNBW8P4TRc2QjT1H6T4gkw==
X-CSE-MsgGUID: 9mEdQFrDTMWkSFWezpro6g==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5933133"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="5933133"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 06:08:51 -0800
X-CSE-ConnectionGUID: HDij5896Rye08jPdwctV6g==
X-CSE-MsgGUID: DyC/U0CNTRic2O9tS6pxRg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="15915286"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.215])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 06:08:45 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Fri, 11 Dec 2026 16:08:40 +0200 (EET)
To: Ehab Ababneh <ehab.ababneh@intel.com>
cc: Hans de Goede <hansg@kernel.org>, tony.luck@intel.com, 
    ashok.raj.linux@gmail.com, platform-driver-x86@vger.kernel.org, 
    LKML <linux-kernel@vger.kernel.org>, tglx@kernel.org, mingo@redhat.com, 
    bp@alien8.de, dave.hansen@linux.intel.com, x86@kernel.org, hpa@zytor.com, 
    rostedt@goodmis.org, mhiramat@kernel.org, mathieu.desnoyers@efficios.com, 
    linux-trace-kernel@vger.kernel.org, peterz@infradead.org, 
    sathyanarayanan.kuppuswamy@linux.intel.com
Subject: Re: [PATCH v3 12/17] platform/x86/intel/ifs: Add new sysfs interfaces
 {status, details, cpus_ran}_list
In-Reply-To: <20261120175658.1147030-13-ehab.ababneh@intel.com>
Message-ID: <c7ac073e-3a89-2bab-366f-b8996c6956c7@linux.intel.com>
References: <20261120175658.1147030-1-ehab.ababneh@intel.com> <20261120175658.1147030-13-ehab.ababneh@intel.com>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

On Fri, 20 Nov 2026, Ehab Ababneh wrote:

> From: Jithu Joseph <jithu.joseph@intel.com>
> 
> Problem
> =======
> The current legacy interface for Intel In-Field Scan is designed to
> simultaneously test all CPUs in a group [1], but it only reports a
> single result for the whole group and doesn't indicate which CPUs have
> been tested. This results in the following issues:
> 
>   - All CPUs in a group can hold different statuses, but when the group
>     does not pass, the user cannot see which CPU failed or was not
>     tested.
> 
>   - The topology of a group of CPUs may vary across systems. For example,
>     in a Hyper-Threading (HT) system, the group consists of all CPUs in
>     a core, while in a Dual-Core Module (DCM) based system (e.g., Intel
>     Diamond Rapids CPU), two cores in a module form a group. The user may
>     be unaware of the group topology and test each CPU of the system
>     individually, leading to duplicate test runs.
> 
> Solution
> ========
> The user continues to write a single value to run_test, and while the
> legacy sysfs reports the result of the whole group (pass only if all
> CPUs in the group passed), new sysfs interfaces {status, details,
> cpus_ran}_list provide results for each CPU tested as part of a group.
> The user can check for the presence of new sysfs interfaces to
> understand that multiple results are available, read them, and identify
> which CPUs have been tested to avoid duplicate tests.
> 
>   intel_ifs_0
>   +---- run_test	<--- Same legacy file
>   +---- current_batch
>   +---- details
>   +---- details_list	<--- Details for all CPUs in the group (new)
>   +---- dev
>   +---- image_version
>   +---- status
>   +---- status_list	<--- Status for all CPUs in the group (new)
>   +---- cpus_ran_list	<--- CPUs in the group tested along with CPU written to run_test (new)
>   \---- uevent
> 
> Example of reading the cpus_ran_list to see the CPUs tested:
> 
>   echo 0 > run_test
>   cat cpus_ran_list
>   0,96
> 
>   cat status_list
>   pass pass
> 
>   cat details_list
>   0x8086 0x8087
> 
> [1] Indicated by bits [20:16] of MSR_INTEGRITY_CAPABILITIES when bit 21 is set.
>     E.g., in Hyper-Threading (HT) systems, a group includes all threads in a core;
>     in Dual-Core Module (DCM) system, a group includes all CPU cores in a module.
> 
> Signed-off-by: Jithu Joseph <jithu.joseph@intel.com>
> Signed-off-by: Ehab Ababneh <ehab.ababneh@intel.com>
> Tested-by: Yi Lai <yi1.lai@intel.com>
> ---
>  drivers/platform/x86/intel/ifs/sysfs.c | 58 ++++++++++++++++++++++++++
>  1 file changed, 58 insertions(+)
> 
> diff --git a/drivers/platform/x86/intel/ifs/sysfs.c b/drivers/platform/x86/intel/ifs/sysfs.c
> index 287f96bb033e..46a74826606d 100644
> --- a/drivers/platform/x86/intel/ifs/sysfs.c
> +++ b/drivers/platform/x86/intel/ifs/sysfs.c
> @@ -135,6 +135,61 @@ static ssize_t image_version_show(struct device *dev,
>  
>  static DEVICE_ATTR_RO(image_version);
>  
> +static ssize_t status_list_show(struct device *dev, struct device_attribute *attr, char *buf)
> +{
> +	struct ifs_data *ifsd = ifs_get_data(dev);
> +	struct ifs_test_output *pcpu_state;
> +	int lcpu, len = 0;
> +
> +	for_each_cpu(lcpu, &ifsd->grp_cpumask) {
> +		pcpu_state = per_cpu_ptr(ifsd->result_ptr, lcpu);
> +		len += sysfs_emit_at(buf, len, "%s%s", (len > 0) ? " " : "",
> +				     status_msg[pcpu_state->test_result]);
> +	}
> +
> +	if (!len)
> +		return sysfs_emit(buf, "%s\n", "none");

Why %s?

> +
> +	len += sysfs_emit_at(buf, len, "\n");
> +
> +	return len;
> +}
> +
> +static DEVICE_ATTR_RO(status_list);
> +
> +static ssize_t details_list_show(struct device *dev, struct device_attribute *attr, char *buf)
> +{
> +	struct ifs_data *ifsd = ifs_get_data(dev);
> +	struct ifs_test_output *pcpu_state;
> +	int lcpu, len = 0;
> +
> +	for_each_cpu(lcpu, &ifsd->grp_cpumask) {
> +		pcpu_state = per_cpu_ptr(ifsd->result_ptr, lcpu);
> +		len += sysfs_emit_at(buf, len, "%s%#llx", (len > 0) ? " " : "",
> +				     pcpu_state->test_details);
> +	}
> +
> +	if (!len)
> +		return sysfs_emit(buf, "%s\n", "none");

Ditto.

> +
> +	len += sysfs_emit_at(buf, len, "\n");
> +
> +	return len;
> +}
> +
> +static DEVICE_ATTR_RO(details_list);
> +
> +static ssize_t cpus_ran_list_show(struct device *dev, struct device_attribute *attr, char *buf)
> +{
> +	struct ifs_data *ifsd = ifs_get_data(dev);
> +
> +	if (cpumask_empty(&ifsd->grp_cpumask))
> +		return sysfs_emit(buf, "%s\n", "none");

Same here.

> +
> +	return sysfs_emit(buf, "%*pbl\n", cpumask_pr_args(&ifsd->grp_cpumask));
> +}
> +
> +static DEVICE_ATTR_RO(cpus_ran_list);
>  /* global scan sysfs attributes */
>  struct attribute *plat_ifs_attrs[] = {
>  	&dev_attr_details.attr,
> @@ -142,6 +197,9 @@ struct attribute *plat_ifs_attrs[] = {
>  	&dev_attr_run_test.attr,
>  	&dev_attr_current_batch.attr,
>  	&dev_attr_image_version.attr,
> +	&dev_attr_status_list.attr,
> +	&dev_attr_details_list.attr,
> +	&dev_attr_cpus_ran_list.attr,
>  	NULL
>  };
>  
> 

-- 
 i.

