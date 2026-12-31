Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798696613;
	b=2YMw56M6Ng4w8F/v0S/PqKwphcAqHmsRS++YHLJefXcdYo2hIyKOLjCF+2mVj+liVtSO
	 eVrwLkrtiv6BkmgTL98nO5iN55Sql7+eqSlWvIvaCQh/1lTaNOE0e/P245BsLU4XarTnH
	 80DKbX4HCyQ0QadvnEbfmH2RQy+O8DBCVbZaG7IvuB5v3QFs5Bl6ElMXSPLExM/RPdvc+
	 wVUaAuTfg76zBU5f1RB6I4umtQTW7vAHybbF+9CnrBtLG8y8x0ogcwcRjKVCmOSmXxONg
	 oT6+gOLC/K2yoHw0tlnnVy3CJ5Rl7YK4aRja1RgqdEWnetKgyD7JmJdxgcB+RBXvGeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798696613;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=75q8oml0COS4Z0MT6X5JFesdY4JWpZK8SFvl9fjVwRc=;
	b=Ngisagg0WGZ4UeC3BhU+h55WxTzgKiE7GMWppGldGhYUahemt4oYkRSB9aiUEe7pjSHv
	 ffXhm0hB5MNfiG3N3Y+AiSkQXPimh/J509PhKm2ctfIlti70VEhocGpm99BdaDPtVn4eU
	 ufhkMOGHJDjInjIUoxvVziFPxGlu5fWH4eztfrKtiZNPEIXa0L/kbVA1dNB7vJ1ufCPzi
	 s0+w10p968X9GkOnaluDMnNxU7tbZSVtc8ln03nJ0/hz2DtrhlAwIDB6Oge97jTSS5paF
	 j58eYolaQ/lfoTeTjFF8Idv30e5FdWo36h2Qi0lIV75GLc4OkY25cHOAVBwyvVzsf6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=is5W1e7K;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0E7A606A31F;
	Thu, 31 Dec 2026 05:56:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0E7A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=is5W1e7K
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798696613; x=1830232613;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=75q8oml0COS4Z0MT6X5JFesdY4JWpZK8SFvl9fjVwRc=;
  b=is5W1e7KEv53NJCOf+S0qzAdi6mxZFmy4Fn9r6Dg1BZ+QSUVKgaCo0ov
   BMEIpx8cL8ZAzheg5PB2iLypDh46o3j+lz7IPuhPv7/09EL0FhN5rkqRN
   RXaoitske2XIu6KS+rlL8zrzBD2mKEfeppC7FNjrzMfpbYWzBgRjY/wyx
   gWpADyVdTO5rEU7pLzSy2T5ucLY21XkyVrPIYqdUUIs/af/7CzRJQj3kb
   WhU7FQ13wHHB2CiXW+voMXbBwgWNO9427zrcLnZNV82nxyQfIfEeX3jV8
   5eqxBFr93zRyZd2KLFSdveShEaqoj+fE1UYvy4jXPN3fyWXRF+8D9NfSq
   A==;
X-CSE-ConnectionGUID: FiZGadwcTnqlk4w37Tg9nw==
X-CSE-MsgGUID: qWKlY1cRQVOXLPGLD2GxcQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7633240"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7633240"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 21:56:52 -0800
X-CSE-ConnectionGUID: 6EyI8W9bQKunBC/5WpUU+Q==
X-CSE-MsgGUID: /FwKsd28S4qQoi7e1UJFjw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="18020967"
Received: from ly-workstation.sh.intel.com (HELO ly-workstation) ([10.239.182.64])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 21:56:50 -0800
Date: Thu, 31 Dec 2026 13:56:46 +0800
From: kernel test robot <yi1.lai@intel.com>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: oe-lkp@lists.linux.dev, lkp@intel.com, linux-kernel@vger.kernel.org,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Alexei Starovoitov <ast@kernel.org>,
	"Paul E. McKenney" <paulmck@kernel.org>,
	linux-trace-kernel@vger.kernel.org, yi1.lai@intel.com
Subject: [linus:master] [tracing]  a46023d561:
 BUG:unable_to_handle_page_fault_for_address
Message-ID: <20261231063859.2665cf72-lkp@intel.com>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline



Hello,

kernel test robot noticed "BUG:unable_to_handle_page_fault_for_address" on:

commit: a46023d5616ed3ed781e56ca93400eb9490e3646 ("tracing: Guard __DECLARE_TRACE() use of __DO_TRACE_CALL() with SRCU-fast") https://git.kernel.org/cgit/linux/kernel/git/torvalds/linux.git master

[test failed on linux-next/master 7fb701e686ca2395cb196a473617499557d0e56c]

in testcase: boot

config: i386-randconfig-2101-20261115
compiler: clang-22
test machine: qemu-system-i386 -enable-kvm -cpu Icelake-Server-noTSX,enforce,lm=off -smp 4 -m 4G

(please refer to attached dmesg/kmsg for entire log/backtrace)


If you fix the issue in a separate patch/commit (i.e. not just a new version of the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <yi1.lai@intel.com>
| Closes: https://lore.kernel.org/oe-lkp/20261231063859.2665cf72-lkp@intel.com


[   10.626380][  T118] BUG: kernel NULL pointer dereference, address: 00000004
[   10.633859][  T118] #PF: supervisor read access in kernel mode
[   10.639504][  T118] #PF: error_code(0x0000) - not-present page
[   10.653041][  T118] *pde = 00000000
[   10.661615][  T118] Oops: Oops: 0000 [#1] SMP
[   10.667684][  T118] CPU: 0 UID: 0 PID: 118 Comm: sh Not tainted 6.19.0-rc7+ #1 PREEMPTLAZY
[   10.678302][  T118] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
[   10.690304][  T118] EIP: do_int80_syscall_32+0x1a4/0x700
[   10.695842][  T118] Code: ff b8 00 00 00 50 83 c8 04 89 46 24 f7 c1 37 03 00 00 0f 84 f2 00 00 00 89 cf 64 a1 a0 9d 31 b3 85 c0 8b 5e 14 74 18 8b 45 00 <8b> 50 04 89 d9 e8 d2 f8 ff fe 64 c7 05 a0 9d 31 b3 00 00 00 00 e8
[   10.714153][  T118] EAX: 00000000 EBX: b1000dcd ECX: 00000002 EDX: 00000000
[   10.724701][  T118] ESI: f608bf50 EDI: 00000002 EBP: f608bfa4 ESP: f608bf50
[   10.730771][  T118] DS: 007b ES: 007b FS: 00d8 GS: 0033 SS: 0068 EFLAGS: 00010002
[   10.737089][  T118] CR0: 80050033 CR2: 00000004 CR3: 0566f000 CR4: 00350e90
[   10.747700][  T118] Call Trace:
[   10.753086][  T118]  ? do_user_addr_fault+0x1e8/0x540
[   10.761689][  T118]  ? entry_INT80_32+0x10d/0x10d
[   10.768327][  T118]  ? exc_page_fault+0x7c/0xc0
[   10.773643][  T118]  entry_INT80_32+0x10d/0x10d
[   10.778523][  T118] EIP: 0xa7f9f07f
[   10.782365][  T118] Code: 24 04 53 56 57 55 8b 01 85 c0 75 23 8b 44 24 18 8b 5c 24 1c 8b 4c 24 20 8b 54 24 24 8b 74 24 28 8b 7c 24 2c 8b 6c 24 30 cd 80 <5d> 5f 5e 5b c3 5d 5f 5e 5b e9 30 09 00 00 65 8b 15 04 00 00 00 8b
[   10.800556][  T118] EAX: 00000077 EBX: ffffffff ECX: afab5d54 EDX: 00000000
[   10.806530][  T118] ESI: 00000000 EDI: 00000000 EBP: 00000000 ESP: afab5c9c
[   10.815318][  T118] DS: 007b ES: 007b FS: 0000 GS: 0033 SS: 007b EFLAGS: 00000246
[   10.834245][  T118] Modules linked in:
[   10.847370][  T118] CR2: 0000000000000004
[   10.854341][  T118] ---[ end trace 0000000000000000 ]---
[   10.856138][  T118] EIP: do_int80_syscall_32+0x1a4/0x700
[   10.857930][  T118] Code: ff b8 00 00 00 50 83 c8 04 89 46 24 f7 c1 37 03 00 00 0f 84 f2 00 00 00 89 cf 64 a1 a0 9d 31 b3 85 c0 8b 5e 14 74 18 8b 45 00 <8b> 50 04 89 d9 e8 d2 f8 ff fe 64 c7 05 a0 9d 31 b3 00 00 00 00 e8
[   10.863847][  T118] EAX: 00000000 EBX: b1000dcd ECX: 00000002 EDX: 00000000
[   10.865983][  T118] ESI: f608bf50 EDI: 00000002 EBP: f608bfa4 ESP: f608bf50
[   10.868104][  T118] DS: 007b ES: 007b FS: 00d8 GS: 0033 SS: 0068 EFLAGS: 00010002
[   10.870420][  T118] CR0: 80050033 CR2: 00000004 CR3: 0566f000 CR4: 00350e90
[   10.872554][  T118] Kernel panic - not syncing: Fatal exception
[   10.874605][  T118] Kernel Offset: disabled
[   10.875910][  T118] Rebooting in 30 seconds..


The kernel config and materials to reproduce are available at:
https://download.01.org/0day-ci/archive/20261231/20261231063859.2665cf72-lkp@intel.com


--
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

