Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657992;
	b=BVMwuHovKPmxcZIJ4qyn+rvPT5jkSXyCgkjeyawfL8JoWUxCgRtHEtH168skTCFWFLi6
	 sLWpud/uDxxuiyzXMliOVawPK6sYbJY/SAP36pwo1/4E5bCNRr1BDj9lkggFCJgER7Nyv
	 AOMVLCrGkUvxekV/PGgQy3ftTUGXj1TBQVQ84oj/mL1U7QRXKLlkmA+iJYM4/q5hoJp0y
	 k1PQiaECJeDNIE92DsHQCHQOj96XptIqOnsEOvoifNSBir2jAM+H70HyCKo/Lysf4547F
	 7cctiYq66w0S1ZcnlwsY0xjy9/UC7T4kG4uqtZQUiYK99UhIB1eDxl3+nKU66cZXQ+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657992;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=/ungpw197PV0WRGxuYy+qecqQ8XXb3qdA9IIu5GbPB4=;
	b=Nz1s3LPA620wZElIK8YKGqf/X+ftvXVswMnV7wkpln8Vw3L1nJ8zWP3campDjJOXICig
	 wG99JewIVWLpc+xfCt++1v9fiXTQeAm6XJnG4ffj8zvHvn7p642Mi7/fMK4tgDkBkLjJc
	 qc6gRgZo2Aq+bTfyno1f24S3MoOqPQg7ryxzPVjtooSuttDfQJVM89NuzRE2y6ESzpbOM
	 z/5njBZr0UxER8U3V797ReMwzjWH4aMfqxBQdYkoP/RvnS4QdvL9GfUjmHqanZbm5U/55
	 TJiBKjs5JeW7iAotq2oQ0AiIP1XnGv108PmsFkrWmgzQdZt/RU4uxGgUOgU7h8yC1wQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hKI7JRoL;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE72C606A33D;
	Mon,  7 Dec 2026 15:39:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE72C606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hKI7JRoL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796657991; x=1828193991;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=/ungpw197PV0WRGxuYy+qecqQ8XXb3qdA9IIu5GbPB4=;
  b=hKI7JRoLTKmT4j+PjIkZh3W8ONA/3XKBPl7C1mGOisRg2UXHCjYwz8lv
   vqsUrLqvM0l8FfdUj0H+zmSK9ducWcNSNZ6/Jdt4dLkiwKliRLde8eWAC
   v8QTUm783PbBbK8IbA5y6dA3dYC6UNV3q9YkNafl0Dk+7x8oqvhiIt+2R
   htVBcwOnJCjsJNV6Qzy7svmY85wDGSTWohownkGogMwfV8nK7FzS/V/KV
   sg/yT+Wx7K+E6jQ8SVUD8isIYddkyRflEUdE3uCiVeveinzw0wOVQWDHu
   YEk/xsyztqsgbdEkjUGQaw8YYH9GNhg+baPFhWDf13b9WvFK9tupYpx+K
   Q==;
X-CSE-ConnectionGUID: nUW5KheOS3iTc98ty3RIIg==
X-CSE-MsgGUID: yguJ1TDaTW+dsHCelYjpCw==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5576625"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5576625"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 07:39:50 -0800
X-CSE-ConnectionGUID: JD+vCHAHRsetfsWGDv06NQ==
X-CSE-MsgGUID: 4ZaOJOvZQx2y4kO6FeM0vA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="14587138"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa003.jf.intel.com with ESMTP; 07 Dec 2026 07:39:43 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaaoV-00000001puc-1Ft9;
	Mon, 07 Dec 2026 15:39:39 +0000
Date: Mon, 7 Dec 2026 23:39:37 +0800
From: kernel test robot <lkp@intel.com>
To: Nam Cao <namcao@linutronix.de>, Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	linux-perf-users@vger.kernel.org,
	David Hildenbrand <david@kernel.org>,
	"Liam R . Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
	Linux Memory Management List <linux-mm@kvack.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Balbir Singh <balbirs@nvidia.com>,
	Justinien Bouron <jbouron@amazon.com>,
	Nam Cao <namcao@linutronix.de>, Peter Xu <peterx@redhat.com>
Subject: Re: [PATCH 1/2] mm: Generalize PERF_COUNT_SW_PAGE_FAULTS
Message-ID: <20261207232920.VE8AQ6qm-lkp@intel.com>
References: <0d47a1d6d9954299803b3a2f2a60cd4cbc0c94d2.1796634200.git.namcao@linutronix.de>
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
In-Reply-To: <0d47a1d6d9954299803b3a2f2a60cd4cbc0c94d2.1796634200.git.namcao@linutronix.de>

Hi Nam,

kernel test robot noticed the following build errors:

[auto build test ERROR on tip/x86/mm]
[also build test ERROR on mm-core/for-next vgupta-arc/for-curr arm64/for-next/core deller-parisc/for-next powerpc/next powerpc/fixes s390/features jcmvbkbc-xtensa/xtensa-for-next linus/master geert-m68k/for-next geert-m68k/for-linus v7.4-rc6 next-20261204]
[cannot apply to vgupta-arc/for-next]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Nam-Cao/mm-Generalize-PERF_COUNT_SW_PAGE_FAULTS/20261207-110059
base:   tip/x86/mm
patch link:    https://lore.kernel.org/r/0d47a1d6d9954299803b3a2f2a60cd4cbc0c94d2.1796634200.git.namcao%40linutronix.de
patch subject: [PATCH 1/2] mm: Generalize PERF_COUNT_SW_PAGE_FAULTS
config: arm-allnoconfig (https://download.01.org/0day-ci/archive/20261207/20261207232920.VE8AQ6qm-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261207/20261207232920.VE8AQ6qm-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261207232920.VE8AQ6qm-lkp@intel.com/

All error/warnings (new ones prefixed by >>):

>> arch/arm/mm/fault.c:124:46: error: call to undeclared function 'str_write_read'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
     124 |                  msg, addr, fsr & FSR_LNX_PF ? "execute" : str_write_read(fsr & FSR_WRITE));
         |                                                            ^
>> arch/arm/mm/fault.c:124:32: warning: pointer/integer type mismatch in conditional expression ('char *' and 'int') [-Wconditional-type-mismatch]
     124 |                  msg, addr, fsr & FSR_LNX_PF ? "execute" : str_write_read(fsr & FSR_WRITE));
         |                                              ^ ~~~~~~~~~   ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   include/linux/printk.h:534:35: note: expanded from macro 'pr_alert'
     534 |         printk(KERN_ALERT pr_fmt(fmt), ##__VA_ARGS__)
         |                                          ^~~~~~~~~~~
   include/linux/printk.h:511:60: note: expanded from macro 'printk'
     511 | #define printk(fmt, ...) printk_index_wrap(_printk, fmt, ##__VA_ARGS__)
         |                                                            ^~~~~~~~~~~
   include/linux/printk.h:483:19: note: expanded from macro 'printk_index_wrap'
     483 |                 _p_func(_fmt, ##__VA_ARGS__);                           \
         |                                 ^~~~~~~~~~~
   1 warning and 1 error generated.


vim +/str_write_read +124 arch/arm/mm/fault.c

3c341b217414d1 Wang Kefeng       2021-12-03  116  
2e707106fac7f8 Wang Kefeng       2021-09-22  117  static void die_kernel_fault(const char *msg, struct mm_struct *mm,
2e707106fac7f8 Wang Kefeng       2021-09-22  118  			     unsigned long addr, unsigned int fsr,
2e707106fac7f8 Wang Kefeng       2021-09-22  119  			     struct pt_regs *regs)
2e707106fac7f8 Wang Kefeng       2021-09-22  120  {
2e707106fac7f8 Wang Kefeng       2021-09-22  121  	bust_spinlocks(1);
2e707106fac7f8 Wang Kefeng       2021-09-22  122  	pr_alert("8<--- cut here ---\n");
b40b84b120f5cb Wang Kefeng       2022-10-11  123  	pr_alert("Unable to handle kernel %s at virtual address %08lx when %s\n",
fb0e5f266ebc86 Kuninori Morimoto 2025-08-07 @124  		 msg, addr, fsr & FSR_LNX_PF ? "execute" : str_write_read(fsr & FSR_WRITE));
2e707106fac7f8 Wang Kefeng       2021-09-22  125  
2e707106fac7f8 Wang Kefeng       2021-09-22  126  	show_pte(KERN_ALERT, mm, addr);
2e707106fac7f8 Wang Kefeng       2021-09-22  127  	die("Oops", regs, fsr);
2e707106fac7f8 Wang Kefeng       2021-09-22  128  	bust_spinlocks(0);
0e25498f8cd43c Eric W. Biederman 2021-06-28  129  	make_task_dead(SIGKILL);
2e707106fac7f8 Wang Kefeng       2021-09-22  130  }
2e707106fac7f8 Wang Kefeng       2021-09-22  131  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
