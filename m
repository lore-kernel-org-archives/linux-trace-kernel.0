Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998544;
	b=k0WWJicdi0YrhBRJ/VKrIxu3K9G8znpe4py396Sv1ly63na3qxoQMARdZS6o68dG0Fbp
	 LrWlSuAe+Nq5UIrqgU3CpQdaHQq5rzv2XcUMRFcHyPM1VaTS1wRVd7VCyfiEcVJHgijkN
	 AQf+pcWVS5WGF2LxjtqUhdpWA5ebZnR0J260KNnWCpoz2APyZ26L8gcUizfeBcY843WTa
	 bcVivUvFYZrGSOPTi3xlJCBds8zVNjP8kEQERTb7G/HxJLA2KBssUOMNtIaXBSEX2IFAB
	 mzOyTkyrTxfQF24YP/YdVocVn8F/WvIfY62sXbmQdBGv7d73oQ2pke1+kOYZ2fkxvOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998544;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=eoE52hfLJUfqzp5q2aC/6LvlIwuEKFMbW37slwZvM7c=;
	b=DvIQjm4WT07LqCodtn3ehAi6KiOS9CHIyoTmEacYtuBZoBPSeL7uwPu6aZrXqXk4l90D
	 OGSxHpjCVKanoazrhbd+D8ePkBt0qbs/vImWDNqL59pEDqpzkTFoXbvzyIG+YwnJ3K0/p
	 iIhBR6ZlLslPs2rVUbjvNdlEsbWhHj1mNkFVj4lEwVl4F6hJdMvikwy8Rl0KKFwoxCtfS
	 hZ3AL+YwiFg1/4yvZwjmqOxS4wFvE6PJD5f+a3IH4oyp9DwSDYLXqQhqkzmfNz0VSZUBJ
	 KqEjaqxXQtEvM6SZXlGrP5XIAhTV/MzFDuWMvr0zdDPamQ1yDZYpz60s7yWjMx0d+aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="eQg/Y1DI";
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B20F606A31A;
	Fri, 11 Dec 2026 14:15:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B20F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eQg/Y1DI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796998544; x=1828534544;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=HKO4KaPxvfLUr3CG5Oc2dBF0hLE8HGrm+2wb04huDJA=;
  b=eQg/Y1DIq6oE4wgTK8ovvl6SSI3agZyFyPJpSOmoH4uLkAxoudFBfZzP
   4EfJteF2ck90i5cclVxQqubLju/ycEHM5sN4I/4pTNc0kxPeoS+ZTxgkt
   /9N02va6vgdVjeEyZv3YMwP/o/7tOjhvJ/fjlk/CbKKmNSb19zN68dTDs
   LPfdjw8lLDoA4n2w4i2gFj072UYFQTSdeFWP1I3HCi5AqSngA+XdZ2iDz
   +mCwhhBtv7M42ZOmthLJPdpJH27fKIQSBOVXzFVZRkGdq7rxftBlNWVhg
   py9OABBkZZWMe3F/aff7QGpKXpB+1FCfNPBwZLqpIbFx6GC4hSu4stXvi
   Q==;
X-CSE-ConnectionGUID: h3zNK4eMSM28IC10sEy+iQ==
X-CSE-MsgGUID: yQyKNeMOQQyvlU7v4h9fkg==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="440666"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="440666"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 06:15:43 -0800
X-CSE-ConnectionGUID: vGvos/9fSeCnfbc2kYR+/g==
X-CSE-MsgGUID: 82BEa9ROSOq4qApD/F/LRQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="15657297"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.215])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 06:15:36 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Fri, 11 Dec 2026 16:15:31 +0200 (EET)
To: Ehab Ababneh <ehab.ababneh@intel.com>
cc: Hans de Goede <hansg@kernel.org>, tony.luck@intel.com, 
    ashok.raj.linux@gmail.com, platform-driver-x86@vger.kernel.org, 
    LKML <linux-kernel@vger.kernel.org>, tglx@kernel.org, mingo@redhat.com, 
    bp@alien8.de, dave.hansen@linux.intel.com, x86@kernel.org, hpa@zytor.com, 
    rostedt@goodmis.org, mhiramat@kernel.org, mathieu.desnoyers@efficios.com, 
    linux-trace-kernel@vger.kernel.org, peterz@infradead.org, 
    sathyanarayanan.kuppuswamy@linux.intel.com
Subject: Re: [PATCH v3 13/17] platform/x86/intel/ifs: Add additional details
 sysfs interface
In-Reply-To: <20261120175658.1147030-14-ehab.ababneh@intel.com>
Message-ID: <4a048f02-9efc-6cf4-c379-d89a226c9519@linux.intel.com>
References: <20261120175658.1147030-1-ehab.ababneh@intel.com> <20261120175658.1147030-14-ehab.ababneh@intel.com>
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
> The MSR_LAST_SAF_WP register provides information about the core when
> the last WRMSR(ACTIVATE_SCAN) was executed. It is available only if
> enumerated in bits [10:9] of MSR_INTEGRITY_CAPABILITIES.
> 
> Add a new sysfs interface, addnl_details_list, to the user space to
> provide additional details about the last In-Field Scan testing.
> 
> Signed-off-by: Jithu Joseph <jithu.joseph@intel.com>
> Signed-off-by: Ehab Ababneh <ehab.ababneh@intel.com>
> Tested-by: Yi Lai <yi1.lai@intel.com>
> ---
>  drivers/platform/x86/intel/ifs/ifs.h     |  2 ++
>  drivers/platform/x86/intel/ifs/runtest.c |  4 ++++
>  drivers/platform/x86/intel/ifs/sysfs.c   | 24 ++++++++++++++++++++++++
>  3 files changed, 30 insertions(+)
> 
> diff --git a/drivers/platform/x86/intel/ifs/ifs.h b/drivers/platform/x86/intel/ifs/ifs.h
> index acf8d8a7b105..10eea2c6b871 100644
> --- a/drivers/platform/x86/intel/ifs/ifs.h
> +++ b/drivers/platform/x86/intel/ifs/ifs.h
> @@ -139,6 +139,7 @@
>  #define MSR_CHUNKS_AUTHENTICATION_STATUS	0x000002c5
>  #define MSR_ACTIVATE_SCAN			0x000002c6
>  #define MSR_SCAN_STATUS				0x000002c7
> +#define MSR_LAST_SAF_WP				0x000002c9
>  #define MSR_ARRAY_TRIGGER			0x000002d6
>  #define MSR_ARRAY_STATUS			0x000002d7
>  #define MSR_SAF_CTRL				0x000004f0
> @@ -334,6 +335,7 @@ struct ifs_device {
>  
>  struct ifs_test_output {
>  	u64	test_details;
> +	u64	addnl_details;
>  	int	test_result;
>  };
>  
> diff --git a/drivers/platform/x86/intel/ifs/runtest.c b/drivers/platform/x86/intel/ifs/runtest.c
> index 9022ec55d0a1..041d281b0103 100644
> --- a/drivers/platform/x86/intel/ifs/runtest.c
> +++ b/drivers/platform/x86/intel/ifs/runtest.c
> @@ -190,6 +190,7 @@ static int doscan(void *data)
>  	struct run_params *params = data;
>  	union ifs_status status;
>  	struct ifs_data *ifsd;
> +	u64 saf_wp = 0;
>  	int start, stop;
>  
>  	ifsd = params->ifsd;
> @@ -216,9 +217,12 @@ static int doscan(void *data)
>  	wrmsrq(MSR_ACTIVATE_SCAN, params->activate->data);
>  	rdmsrq(MSR_SCAN_STATUS, status.data);
>  
> +	if (ifsd->generation)
> +		rdmsrq(MSR_LAST_SAF_WP, saf_wp);
>  	trace_ifs_status(ifsd->cur_batch, start, stop, status.data);
>  
>  	pcpu_scan->test_details = status.data;
> +	pcpu_scan->addnl_details = saf_wp;
>  
>  	return 0;
>  }
> diff --git a/drivers/platform/x86/intel/ifs/sysfs.c b/drivers/platform/x86/intel/ifs/sysfs.c
> index 46a74826606d..917de0efdeef 100644
> --- a/drivers/platform/x86/intel/ifs/sysfs.c
> +++ b/drivers/platform/x86/intel/ifs/sysfs.c
> @@ -190,6 +190,29 @@ static ssize_t cpus_ran_list_show(struct device *dev, struct device_attribute *a
>  }
>  
>  static DEVICE_ATTR_RO(cpus_ran_list);
> +
> +static ssize_t addnl_details_list_show(struct device *dev, struct device_attribute *attr, char *buf)
> +{
> +	struct ifs_data *ifsd = ifs_get_data(dev);
> +	struct ifs_test_output *pcpu_state;
> +	int lcpu, len = 0;
> +
> +	for_each_cpu(lcpu, &ifsd->grp_cpumask) {
> +		pcpu_state = per_cpu_ptr(ifsd->result_ptr, lcpu);
> +		len += sysfs_emit_at(buf, len, "%s%#llx", (len > 0) ? " " : "",
> +				     pcpu_state->addnl_details);
> +	}
> +
> +	if (!len)
> +		return sysfs_emit(buf, "%s\n", "none");

%s ?

You also seem to not add sysfs.h anywhere in your series, so please add 
that too in the first patch which adds sysfs related user (I know it's 
pre-existing problem but lets finally add that inplace).

It would be good if you would generally take a quick look you've the 
headers for what you add/use, so that I won't end up finding another 
missing header from the next version. I usually cannot easily fix them 
in a complex series on my own while applying.

--
 i.

> +
> +	len += sysfs_emit_at(buf, len, "\n");
> +
> +	return len;
> +}
> +
> +static DEVICE_ATTR_RO(addnl_details_list);
> +
>  /* global scan sysfs attributes */
>  struct attribute *plat_ifs_attrs[] = {
>  	&dev_attr_details.attr,
> @@ -200,6 +223,7 @@ struct attribute *plat_ifs_attrs[] = {
>  	&dev_attr_status_list.attr,
>  	&dev_attr_details_list.attr,
>  	&dev_attr_cpus_ran_list.attr,
> +	&dev_attr_addnl_details_list.attr,
>  	NULL
>  };
>  
> 

-- 
 i.

