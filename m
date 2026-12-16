Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381998;
	b=i/Z39mjfb7ayAvr0qN1oOkDDXpdoXxzo3IEpkqf8jcNhAKhhigjCAXvsFRINT+OrcQFI
	 OOVLv6Jjfp6OCV+zg60BAsKxK7Hq63OY68NGUleyIiGci4KUHc0fb28omzcv2ZU2Ztnl5
	 lMqK2m7U/W6ruiNc+leMcDTbYj/6KDTqh29BAtABr+9bFsFX2ankricpEungcshWxzZ/T
	 jdiaFjaziWjYtkzhfiMnL/QtK5DYaCV+rgerVbzS5s5K8yzIdx/lil1wyU5h6uwOlo3aq
	 iRJZ9Oa59ff+zmlpr+Vx48/+RLkMe+3oqvgwcjiXhvElW14tjM5Bv/sLlVyx07MGvAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381998;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qSAa0NnQVQB3qbE4vIzxnKL9TLgLfWnwGEIeEwcbcYk=;
	b=ozXd2O8j0fKRSJow4TcXpVBl8Vo9qjKOQ5QZY7bcrBVia5mzyEIfX5XTPai5KagHkEZQ
	 MN4lKjgyeHOMZhPeLCyMRTd6vKBspcp3OliPXtFtGbPDSddb8K7aNx3ca5EXMWmlPc7Ij
	 Po/2ahehdDPZUUZ3ogguf9LjJlmuuvhLoRRlAyMLH9o7vFuyjrAXdiyjj0MNw5YiaVGa9
	 gBGMWw3owpxlYkMuzMUyf0Fc97EmpzWjnh/WvTmaX5OvHDQiWv+Jzk0zfKNleYJUhAPje
	 i0olbh/2QJCpROUocHRXQU3IMoJnIBH/n/QQblUftyHRRkxmkbrP4kGYBkC9KfFPWQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=As5wbZUM;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8615060A3801;
	Wed, 16 Dec 2026 00:46:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8615060A3801
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=As5wbZUM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797381998; x=1828917998;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=E9Hqj8zZrYe6du4IN7JNcF7GwdU3tefjK4B73bquUh8=;
  b=As5wbZUMvxrgErpDYqNvN572WuPCIoy9IwivWNLNNEj04zrhI8plWWx2
   ft2/24e79MIDRg00c7iGZbXf4uh008xX8h4N61F9JofWI27upM48N3UyW
   D++nL6BLmiTwrlg7+wMlTyW5zb8bz2nG+v5yPfuX+WSgn8SdRFo0k2WkX
   OZBhBbgHXkJ2HtmS3gTmDyiXpBVfaAJr9vO2chSj8eBU+qmE3xXF6x32r
   KcBg9tdt+QytxCtKoI0HV5FALI2oPDgonCUAVgfHhmv1kBuOO1stKcp0T
   KlDog7XPSlgoiiWcxbPKdH1DEHD559rpPAnWHCe5vIjiBbhtJNtZFaUxG
   w==;
X-CSE-ConnectionGUID: krfS9467Q5CPsgBUCGhTFg==
X-CSE-MsgGUID: Mf9wk8MwThegmS8aCX1Tuw==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="1220430"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="1220430"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 16:46:37 -0800
X-CSE-ConnectionGUID: ixptY9qGRWmQpu0fI8OCJw==
X-CSE-MsgGUID: Yo23MqBxROO3jrx6AF0gMQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="17084849"
Received: from jf.intel.com ([10.165.154.102])
  by fmviesa008.fm.intel.com with ESMTP; 15 Dec 2026 16:46:37 -0800
From: Ehab Ababneh <ehab.ababneh@intel.com>
To: ilpo.jarvinen@linux.intel.com,
	hansg@kernel.org,
	tony.luck@intel.com
Cc: ashok.raj.linux@gmail.com,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	x86@kernel.org,
	hpa@zytor.com,
	rostedt@goodmis.org,
	mhiramat@kernel.org,
	mathieu.desnoyers@efficios.com,
	linux-trace-kernel@vger.kernel.org,
	peterz@infradead.org,
	sathyanarayanan.kuppuswamy@linux.intel.com
Subject: [PATCH v4 18/18] Documentation/ABI: Update IFS ABI doc
Date: Tue, 15 Dec 2026 17:48:53 -0700
Message-ID: <20261216004853.429364-19-ehab.ababneh@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216004853.429364-1-ehab.ababneh@intel.com>
References: <20261216004853.429364-1-ehab.ababneh@intel.com>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Qiuxu Zhuo <qiuxu.zhuo@intel.com>

Add documentation for the new sysfs interfaces {status, details,
addnl_details, cpus_ran}_list.

Signed-off-by: Qiuxu Zhuo <qiuxu.zhuo@intel.com>
Signed-off-by: Ehab Ababneh <ehab.ababneh@intel.com>
Tested-by: Yi Lai <yi1.lai@intel.com>
---
 .../ABI/testing/sysfs-platform-intel-ifs      | 46 +++++++++++++++++++
 1 file changed, 46 insertions(+)

diff --git a/Documentation/ABI/testing/sysfs-platform-intel-ifs b/Documentation/ABI/testing/sysfs-platform-intel-ifs
index 2b922c2cd821..4f65f08eacb7 100644
--- a/Documentation/ABI/testing/sysfs-platform-intel-ifs
+++ b/Documentation/ABI/testing/sysfs-platform-intel-ifs
@@ -22,6 +22,10 @@ KernelVersion:	6.2
 Contact:	"Jithu Joseph" <jithu.joseph@intel.com>
 Description:	The status of the last test. It can be one of "pass", "fail"
 		or "untested".
+		When the test ran on a group of CPUs (see cpus_ran_list), it
+		is "pass" only if all of them passed. Otherwise it is "fail"
+		if any CPU failed, or "untested" if any CPU was not fully
+		tested. status_list shows the result of each CPU.
 Devices:	all
 
 What:		/sys/devices/virtual/misc/intel_ifs_<N>/details
@@ -31,6 +35,8 @@ Contact:	"Jithu Joseph" <jithu.joseph@intel.com>
 Description:	Additional information regarding the last test. The details file reports
 		the hex value of the STATUS MSR for this test. Note that the error_code field
 		may contain driver defined software code not defined in the Intel SDM.
+		When a group test did not pass, the details are for the first
+		CPU with the reported status (see details_list).
 Devices:	all
 
 What:		/sys/devices/virtual/misc/intel_ifs_<N>/image_version
@@ -56,3 +62,43 @@ Description:	Write a number to load an IFS test image.
 		Reading the file will provide the suffix of the currently loaded IFS test image.
 		This file is present only for device instances where a test image is applicable.
 Devices:	intel_ifs_0
+
+What:		/sys/devices/virtual/misc/intel_ifs_<N>/cpus_ran_list
+Date:		Dec 2026
+KernelVersion:	7.5
+Contact:	"Ehab Ababneh" <ehab.ababneh@intel.com>, "Tony Luck" <tony.luck@intel.com>
+Description:	The CPU list of the last test. These CPUs share the same SCAN
+		test engine.
+		A rejected run_test write (e.g. for an offline CPU, or with no
+		test image loaded) runs no test and leaves this file unchanged.
+Devices:	intel_ifs_0
+
+What:		/sys/devices/virtual/misc/intel_ifs_<N>/status_list
+Date:		Dec 2026
+KernelVersion:	7.5
+Contact:	"Ehab Ababneh" <ehab.ababneh@intel.com>, "Tony Luck" <tony.luck@intel.com>
+Description:	The status list of the last test for CPUs sharing the same
+		SCAN test engine.
+		A rejected run_test write (e.g. for an offline CPU, or with no
+		test image loaded) runs no test and leaves this file unchanged.
+Devices:	intel_ifs_0
+
+What:		/sys/devices/virtual/misc/intel_ifs_<N>/details_list
+Date:		Dec 2026
+KernelVersion:	7.5
+Contact:	"Ehab Ababneh" <ehab.ababneh@intel.com>, "Tony Luck" <tony.luck@intel.com>
+Description:	The detail status list of the last test for CPUs sharing the
+		same SCAN test engine.
+		A rejected run_test write (e.g. for an offline CPU, or with no
+		test image loaded) runs no test and leaves this file unchanged.
+Devices:	intel_ifs_0
+
+What:		/sys/devices/virtual/misc/intel_ifs_<N>/addnl_details_list
+Date:		Dec 2026
+KernelVersion:	7.5
+Contact:	"Ehab Ababneh" <ehab.ababneh@intel.com>, "Tony Luck" <tony.luck@intel.com>
+Description:	The additional detail status list of the last test for CPUs
+		sharing the same SCAN test engine.
+		A rejected run_test write (e.g. for an offline CPU, or with no
+		test image loaded) runs no test and leaves this file unchanged.
+Devices:	intel_ifs_0
-- 
2.43.0

