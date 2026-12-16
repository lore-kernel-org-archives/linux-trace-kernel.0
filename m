Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381997;
	b=ey9r+9q/dDK3ZjY0W6eA+UySmsLDbBcBT8qXJZQGETk2D95Frs26lBf0XVBMq2T/zxv5
	 nQrK2vXD4dHpW8wrB6gBk1Le4n1CsjdZK6iEGr9RwaIamzJBgrff9UV7qU7W9Mp3ldvju
	 11zGV15VR4iaZOA+M1Q+x43z9hiQcTtiiGPhPVavSaPPNr6QG1qXRXx7dLRQrjzlptK3D
	 5EVlMRc6Fu5J2+aiA37dZiIApiqdivi/YQxGKP+j7w1/UkYMZlII/cVUGRiO1wwMxnQWq
	 CWNNNZJC58BL8FpQA5xrKsUkZFmGDr+1rjOvpBN9gNRFAO+wTD9rFuoev68I85LVz7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381997;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=42GJXnF42jPB+j3ORxMvBLOSipu8zpjsRPdC2/Jhs/8=;
	b=r6Ws6KhJRvjB7fT96SxEIONOLSnvoqLPjavhgaron8NU4D59vZgkE5TKN9/D3nmdx2GE
	 JU9NwhXIdPbQuCf3qSDcnrzykzuYub9e3xi6LBYdR6a4pSNvawC7SKt3lzWgcSdFM9ANy
	 HAGEkwaFJcdhYftN7dLJIW4dRP/iya3r3No9Fh83R5HIY8wgmWpBsTbNx38Ulb2P1E139
	 xmMwnEpIdTdLq1ir6Ex5dfXWu5+6BceU55MIR/dUZAVTe6ZK+jOjU8hYpqi08xWcU7HNI
	 K2g39/QfAG/TLe/OI84IeCxplChG87yGXrr+ZDg8oW575klARrfr+nIPoUSlzTMAoIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="aTvFPV/3";
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE631606A697;
	Wed, 16 Dec 2026 00:46:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE631606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aTvFPV/3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797381998; x=1828917998;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=JJA9YPBC01JNa10hwmCFgNHwu1YZyQjp0lxJNaHU2+E=;
  b=aTvFPV/32E+fBYok84CAhZQYljRPwvlyRTY9tTCOGhAVhMJCkVxU2+s5
   /suqMRguyx0PodUo1MVG4aff/rEN04NBBjypL1lNA2OcHxbfuo9KKIkUd
   gk7DySfr7xiNOrz1Oe9CVIkf4+CCeaUcaEEx84KM6BvY3g4ZVTH/oFZVc
   Y3/ugKfiNYLykKGX0QqILBzdLEWLpN/6xG6yhqVWpf6nAXEOWntKMYvsT
   FmK2yOTBRmFcFff6dhws03oMPVWX8bQcCWGZ6p7EkERccdaBZUHkpebyX
   XtFzoFz3uJQz4QJPz52wtzF48HgAQlLYgWv/+4gquOk+AXWffEfKRIIbt
   g==;
X-CSE-ConnectionGUID: x1aVX6OBQRmrfnUJ3oF7Bw==
X-CSE-MsgGUID: AgRmgR0uQ7u1+WxSZT+ChQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="1220410"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="1220410"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 16:46:36 -0800
X-CSE-ConnectionGUID: wQwj9o9+TYCVnEb+FR2JqQ==
X-CSE-MsgGUID: bxDJZ9fVQNSffHGsnamp/w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="17084841"
Received: from jf.intel.com ([10.165.154.102])
  by fmviesa008.fm.intel.com with ESMTP; 15 Dec 2026 16:46:36 -0800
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
Subject: [PATCH v4 16/18] platform/x86/intel/ifs: Add Intel Diamond Rapids server support
Date: Tue, 15 Dec 2026 17:48:51 -0700
Message-ID: <20261216004853.429364-17-ehab.ababneh@intel.com>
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

From: Jithu Joseph <jithu.joseph@intel.com>

Intel Diamond Rapids CPU is a Dual-Core Module (DCM) based system
where two cores in a module form a group that must simultaneously
run the In-Field Scan (IFS) testing. The intel_ifs driver already
supports IFS for this type of DCM-based system. Add the Diamond
Rapids CPU model ID for IFS support.

Signed-off-by: Jithu Joseph <jithu.joseph@intel.com>
Signed-off-by: Ehab Ababneh <ehab.ababneh@intel.com>
Tested-by: Yi Lai <yi1.lai@intel.com>
---
 drivers/platform/x86/intel/ifs/core.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/platform/x86/intel/ifs/core.c b/drivers/platform/x86/intel/ifs/core.c
index 5c03d37b9466..707c6638da14 100644
--- a/drivers/platform/x86/intel/ifs/core.c
+++ b/drivers/platform/x86/intel/ifs/core.c
@@ -25,6 +25,7 @@ static const struct x86_cpu_id ifs_cpu_ids[] __initconst = {
 	X86_MATCH(INTEL_GRANITERAPIDS_D, ARRAY_GEN0),
 	X86_MATCH(INTEL_ATOM_CRESTMONT_X, ARRAY_GEN1),
 	X86_MATCH(INTEL_ATOM_DARKMONT_X, ARRAY_GEN1),
+	X86_MATCH(INTEL_DIAMONDRAPIDS_X, ARRAY_GEN0),
 	{}
 };
 MODULE_DEVICE_TABLE(x86cpu, ifs_cpu_ids);
-- 
2.43.0

