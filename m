Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381997;
	b=SEJAGd341ldyTOMLY9IYssSKuHldK9nF/+uIcjFKtHbF4q+1MzVfiyySePgdC4FMahMq
	 7B4cRC5BLQ29YX24/6UUiyLuyalPsnFbyhxvoP6vKfsalz+iqJYrnBuhhLP6li6yzkyi0
	 oDtwYoptOB6qhl+R2tLbpY4e3tewl2Id3iNHClLLEgZsv2N6/IuTQElZIbuddmf3ymy+R
	 QaZvJV/iMvRloaMy2TD8YRFDZWZDD77wxAFdvgJhzkCIrRdzHtDJLOMsbktvYUuyJP1tF
	 8oyBZ5C0ZLYs77sK6mMncWX16UEHCCMoGL2R0HQB0fA1GDmjCvYPYb58+9u5CGrvCTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381997;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hmjxvxueStjxUTBlsh5tTauyiz3ajS9by4efIZ9SrkQ=;
	b=M617ReU4jpKYlfXHn6+KIzIreFrH/cLTRa/vT/wi+oZORQXPdkneL4ZwuUcVy0kjlY+i
	 35IU2y4dkhwWyd0anb+aiMMWKAHf6cFfLR3JZ2p5PAJHyKOKxsmPuKrRpKn25rN2ZkCmN
	 tHG3sCZUywbQNq4kVjtKQJt+jjQoNAySWd18VKLibHBA5DFsaC1EKj+kJpVNR+jTDQlZE
	 SiSinwrEToIw9HFzK2DbE8a7qOQpBM+47VvYYk5Ff5+hdEnijzXGmeOjWXzX+C3eMC+f9
	 YoRzs4EZwfwjqNCDtS8+XA1uj2pO/ZUnUh38+3m/4fHNW15OMEFKJvpq7t4OAADotGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DIVfdX5d;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D55F260A263E;
	Wed, 16 Dec 2026 00:46:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D55F260A263E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DIVfdX5d
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797381997; x=1828917997;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=Ry+FPMvGi6uCVfJ+GSmuDaotfLhin/BqGr6EmOHlr4Q=;
  b=DIVfdX5dQkEaB7yE6iwgLyR7hUjzITF5HZ403dM2Mmfj2mXrck44JZbT
   XYPWpJuRe3IYXwKCmEu2Ft7Rd2IjEqi+Mh1fwHLtI7/WOLv5VBCrJHrba
   ESDh0QIcilLtSuIYHvQRkL3J1TyCGeglxjTn4Duv+Q98NfxX2qTGENXli
   JvG18L6dFBhDupHC7cxaDQaDgIIPw6juAkYMYEcWQQTMV93lkVSUhWr8r
   n9vpWFC44tFzQ45Ofpmvmol7MF99csy1xMXF1alTgl7wnZDKRJJAaSi2J
   Qyo0c6rOqC3XoYbX4VmV2bI+dWL1XyrSbftqUoOUkLkvYTmMqpqRW6zqU
   g==;
X-CSE-ConnectionGUID: juKlKCx3QbGmT6VHRQcang==
X-CSE-MsgGUID: dj3YDiYLQXeiqX1n1m1TYw==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="1220400"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="1220400"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 16:46:36 -0800
X-CSE-ConnectionGUID: t4h3gsCBSg6fOihNly6wWQ==
X-CSE-MsgGUID: awm7PDrwQAe5FgczIvnUXw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="17084835"
Received: from jf.intel.com ([10.165.154.102])
  by fmviesa008.fm.intel.com with ESMTP; 15 Dec 2026 16:46:35 -0800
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
Subject: [PATCH v4 15/18] platform/x86/intel/ifs: Remove limit on number of batch files
Date: Tue, 15 Dec 2026 17:48:50 -0700
Message-ID: <20261216004853.429364-16-ehab.ababneh@intel.com>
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

From: Tony Luck <tony.luck@intel.com>

Writing to the current_batch sysfs file rejects batch numbers above
0xff. That limit was expected to be enough, but Diamond Rapids needs
more than 256 IFS test image (batch) files.

Remove the limit check on the batch number supplied by the user.

Signed-off-by: Tony Luck <tony.luck@intel.com>
Signed-off-by: Ehab Ababneh <ehab.ababneh@intel.com>
Tested-by: Yi Lai <yi1.lai@intel.com>
---
 Documentation/ABI/testing/sysfs-platform-intel-ifs | 10 +++++++---
 drivers/platform/x86/intel/ifs/sysfs.c             |  2 +-
 2 files changed, 8 insertions(+), 4 deletions(-)

diff --git a/Documentation/ABI/testing/sysfs-platform-intel-ifs b/Documentation/ABI/testing/sysfs-platform-intel-ifs
index 11cd2f412d81..2b922c2cd821 100644
--- a/Documentation/ABI/testing/sysfs-platform-intel-ifs
+++ b/Documentation/ABI/testing/sysfs-platform-intel-ifs
@@ -46,9 +46,13 @@ What:		/sys/devices/virtual/misc/intel_ifs_<N>/current_batch
 Date:		Nov 16 2022
 KernelVersion:	6.2
 Contact:	"Jithu Joseph" <jithu.joseph@intel.com>
-Description:	Write a number less than or equal to 0xff to load an IFS test image.
-		The number written treated as the 2 digit suffix in the following file name:
-		/lib/firmware/intel/ifs_<N>/ff-mm-ss-02x.scan
+Description:	Write a number to load an IFS test image.
+		The number written is used as the <batch> suffix in the
+		following file name:
+		/lib/firmware/intel/ifs_<N>/ff-mm-ss-<batch>.scan
+		where ff, mm and ss are the CPU family, model and stepping,
+		and <batch> is the number written, in lowercase hex,
+		zero-padded to at least 2 digits (e.g. 02, ff, 100).
 		Reading the file will provide the suffix of the currently loaded IFS test image.
 		This file is present only for device instances where a test image is applicable.
 Devices:	intel_ifs_0
diff --git a/drivers/platform/x86/intel/ifs/sysfs.c b/drivers/platform/x86/intel/ifs/sysfs.c
index c71e28adf3e3..a3193366905a 100644
--- a/drivers/platform/x86/intel/ifs/sysfs.c
+++ b/drivers/platform/x86/intel/ifs/sysfs.c
@@ -94,7 +94,7 @@ static ssize_t current_batch_store(struct device *dev,
 	int rc;
 
 	rc = kstrtouint(buf, 0, &cur_batch);
-	if (rc < 0 || cur_batch > 0xff)
+	if (rc < 0)
 		return -EINVAL;
 
 	if (down_interruptible(&ifs_sem))
-- 
2.43.0

