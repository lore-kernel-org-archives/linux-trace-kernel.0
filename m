Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998648;
	b=0uQ1KZ8eHvuHr+oleUuWXYI15JN6z3QVFVA4Hb5fJIY7ZE94ZH78pxttrs4Xg59TXTsw
	 6RZIbAYsqKlvdtyezZrsfSwgS3OzJj5twIFe9g7EWA9Dz3kTsBoycq/zRXaj30nzmJWGe
	 xT1bYZX+p5sCCRRYpyZ3NkC9kbnmJbsL7fdVw8zawZgOTqcTQNDOYKKe063p3crdZParC
	 SfnRJYVcDShZj0I/Ik/QSuJGi2mPQhPnBLfd/nwDRsTWnT1QmHOlYCIwQgWRaRMh8ahzq
	 V4rsjbNrd4tFLy3ZHCQEIcdipBYdwt6wNS2yDfVbTR6Kby73W7fqGHuUqby4KZQA16A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998648;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=+6HXEK2SYd71nKlT7nspiMgMd55nPzL1pEPMQTE9BfQ=;
	b=ibHatGsNnqQvNcRh03EWfXv1DBLoE60gBIyYH15MJpqJRrz/9/nJgMd2sfHyQ85q6rYZ
	 TJ5S3j6Ikv0mB57HFj1F2lVAevrVZO25pHa0+Lzkmbmsyoq95k6coOolvv61xoOtoGSDP
	 UpoSh77n6DkoT+0yqrs8CY43tFo0vm29rBYPrlr6MG01aLg0KBAWOyfDhha7nUXGaHuDz
	 Uqlptgtx7sTH95AEMM8eFpjbJGrQNN9E12lC0TYw9STt8daFavYKxgI+FR4fcfmTIQJZA
	 yWqbkXG5d8suZ2BDzBUDQvcZcyIuhRNis4qnAm2HAJoMA8htIVfFYDubdL3sAL+bJdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MV+HF1vu;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65ACD606A31A;
	Fri, 11 Dec 2026 14:17:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65ACD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MV+HF1vu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796998648; x=1828534648;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=+6HXEK2SYd71nKlT7nspiMgMd55nPzL1pEPMQTE9BfQ=;
  b=MV+HF1vuktU8IHcE1RuDAff9fSKmGNa1rNnQ6lptd0w9izSkVdLnqCye
   uNT55FZ6/+hEQJW4ZyoBHQeY/jmeR8QXhFRepxaaHXmtPINwGE8xjk2BL
   NpVmxyDyNC+oo/tR6qCXqNsgqtXNauIGwMiQeIvLHmEMYbx3D46QC/S6X
   hAzzArv8rw5cK63tuIS/PBdYFcXhwVtq9BJIbEqvgHd2oekHXS8ik6mFg
   YSX2Zb+8k1GInYoxlk7EjtMRrRtwn8WjTAsITdbGV4H801se3yMTa/Jug
   ZV+ahBJDwkASjfys5rZYGBFdzFl8WO+4aq2cC/Mw4HHeILtKR4jGveyWL
   Q==;
X-CSE-ConnectionGUID: Kr0yK3MmS6a78MO5a/UWog==
X-CSE-MsgGUID: O5x5t/2JSkis+Z3MVyQYSg==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6137775"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="6137775"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 06:17:22 -0800
X-CSE-ConnectionGUID: xQdo6mVmT6aJYLjT7nPzxw==
X-CSE-MsgGUID: aI5/c3sdTGyeU+7ZKR/bVw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="15776566"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.215])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 06:17:15 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Fri, 11 Dec 2026 16:17:10 +0200 (EET)
To: Ehab Ababneh <ehab.ababneh@intel.com>
cc: Hans de Goede <hansg@kernel.org>, tony.luck@intel.com, 
    ashok.raj.linux@gmail.com, platform-driver-x86@vger.kernel.org, 
    LKML <linux-kernel@vger.kernel.org>, tglx@kernel.org, mingo@redhat.com, 
    bp@alien8.de, dave.hansen@linux.intel.com, x86@kernel.org, hpa@zytor.com, 
    rostedt@goodmis.org, mhiramat@kernel.org, mathieu.desnoyers@efficios.com, 
    linux-trace-kernel@vger.kernel.org, peterz@infradead.org, 
    sathyanarayanan.kuppuswamy@linux.intel.com
Subject: Re: [PATCH v3 17/17] Documentation/ABI: Update IFS ABI doc
In-Reply-To: <20261120175658.1147030-18-ehab.ababneh@intel.com>
Message-ID: <4c211c29-0d7f-bd5e-2746-4f9eee8a1926@linux.intel.com>
References: <20261120175658.1147030-1-ehab.ababneh@intel.com> <20261120175658.1147030-18-ehab.ababneh@intel.com>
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

> From: Qiuxu Zhuo <qiuxu.zhuo@intel.com>
> 
> Add documentation for the new sysfs interfaces {status, details,
> additional_details, cpus_ran}_list.
> 
> Signed-off-by: Qiuxu Zhuo <qiuxu.zhuo@intel.com>
> Signed-off-by: Ehab Ababneh <ehab.ababneh@intel.com>
> Tested-by: Yi Lai <yi1.lai@intel.com>
> ---
>  .../ABI/testing/sysfs-platform-intel-ifs      | 34 +++++++++++++++++++
>  1 file changed, 34 insertions(+)
> 
> diff --git a/Documentation/ABI/testing/sysfs-platform-intel-ifs b/Documentation/ABI/testing/sysfs-platform-intel-ifs
> index 2b922c2cd821..519ad83a89f9 100644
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
>  
>  What:		/sys/devices/virtual/misc/intel_ifs_<N>/details
> @@ -31,6 +35,8 @@ Contact:	"Jithu Joseph" <jithu.joseph@intel.com>
>  Description:	Additional information regarding the last test. The details file reports
>  		the hex value of the STATUS MSR for this test. Note that the error_code field
>  		may contain driver defined software code not defined in the Intel SDM.
> +		When a group test did not pass, the details are for the first
> +		CPU with the reported status (see details_list).
>  Devices:	all
>  
>  What:		/sys/devices/virtual/misc/intel_ifs_<N>/image_version
> @@ -56,3 +62,31 @@ Description:	Write a number to load an IFS test image.
>  		Reading the file will provide the suffix of the currently loaded IFS test image.
>  		This file is present only for device instances where a test image is applicable.
>  Devices:	intel_ifs_0
> +
> +What:		/sys/devices/virtual/misc/intel_ifs_<N>/cpus_ran_list
> +Date:		Mar 3 2025

????

> +Contact:	"Qiuxu Zhuo" <qiuxu.zhuo@intel.com>
> +Description:	The CPU list of the last test. These CPUs share the same SCAN
> +		test engine.
> +Devices:	intel_ifs_0
> +
> +What:		/sys/devices/virtual/misc/intel_ifs_<N>/status_list
> +Date:		Mar 3 2025
> +Contact:	"Qiuxu Zhuo" <qiuxu.zhuo@intel.com>
> +Description:	The status list of the last test for CPUs sharing the same
> +		SCAN test engine.
> +Devices:	intel_ifs_0
> +
> +What:		/sys/devices/virtual/misc/intel_ifs_<N>/details_list
> +Date:		Mar 3 2025
> +Contact:	"Qiuxu Zhuo" <qiuxu.zhuo@intel.com>
> +Description:	The detail status list of the last test for CPUs sharing the
> +		same SCAN test engine.
> +Devices:	intel_ifs_0
> +
> +What:		/sys/devices/virtual/misc/intel_ifs_<N>/addnl_details_list
> +Date:		Mar 3 2025
> +Contact:	"Qiuxu Zhuo" <qiuxu.zhuo@intel.com>
> +Description:	The additional detail status list of the last test for CPUs
> +		sharing the same SCAN test engine.
> +Devices:	intel_ifs_0
> 

-- 
 i.

