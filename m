Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795965428;
	b=BnUnxk+kI7hQuJ9wB7uS9UMLZTelbxzaijiDWK5cKERQnnYn97rtmDLxQy5mBMCznxLv
	 82k5mCWQ/LNZh3HcqOj1VcpBL3xMcMGsX3aKvlx78iosC9BkPTF5QBnYOSjh1dd+NVw65
	 kWYeLa07WZ6kLTA/0z1uA6HIvtr2c2xfJ12/GohgYVbtA0Dq3CKC5m/PBSjH3UrdOgeA+
	 +VtUY5f6ADstxLbM3akRYsBYmXyhZSlpp3dbd6kMVZjezWh2SfT3/Mx+jnjjPgshHNE/K
	 J5aBAcyUqlc4QEbpJaoB0SJB13D0ZuL1VKGtrqMHb+ypzD5MUjo3HLpbuJA1hWLH6Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795965428;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=/NwIHh/0rZrCm6Yb3uNPngpPCWfVOV40uAilEo8b6mg=;
	b=jR6BqknSDaGaKxs5g454i+dsOZSpNOB9pbQq9vcspwu061Hl78I7aZNuclUt8QjJZ7Pv
	 Z3yj/SsrBC8Yp3y2z53Vld6xEEZeyUm0TidzgtYjD/46xqKPmuSPRA11qTcOMmbd7X8TA
	 BsiFJFVLqmbYH5Y24uKM6UhewJDg6DPZwLVjZiLt/rzyYcwLaVzsL4JReqEqCr3bTiFMS
	 WXwoDnelAAE7Uk7pIy+m9cH4T5Q7OsWIXqLNYSXxMeOS5kPCbzCyKtvuSXIYhZxdEV8t0
	 qFhD2aQAXSJ04wnRnpwRfI+LFehhdCx0VhUPjpmG4rYBuscg27OMFnmgzB3lX0mpqug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GEWeMjD2;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CFCE606A33E;
	Sun, 29 Nov 2026 15:17:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CFCE606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GEWeMjD2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1795965427; x=1827501427;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=mNz/8UzKSN5cgwp7OJ21Hu2dU0S03CDF7y7Fpx6dCJk=;
  b=GEWeMjD2qW5fSi/nryzmqma6x/Ky4juldbOftTH7iEZmGh0L4AaipioW
   yj7Z/HBIlcFoRuaEeCoGJyX6zsc5vLLIL/3noukruSBtaS/ZNQpaLk0uo
   TvAYyPz/h6NZvKV9hsjhMssYr5WACwUDzJXxD71GL1pldWi55mwBW4/XU
   G+AsGnLuBrJT3GibW2ZTbZ7tbqeAzFmMNBzBTDZYkGpt5/OEcs1qqtJkN
   vZBhnBjLa0CVcFVHe+sl5+s15iMEJ46E9KY6rLFi+DhxB9C+0GcuGtkea
   NORjdbKICcvnzG1mzkq5jt/8U1ysVpr6B5jj9uXAMR3INV7icydhTr7HP
   A==;
X-CSE-ConnectionGUID: 8D0J4G59S2u7TOV5iPReeA==
X-CSE-MsgGUID: y/dzB5RwSDmp7uBEgKfEGA==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4709893"
X-IronPort-AV: E=Sophos;i="6.27,241,1787036400"; 
   d="scan'208";a="4709893"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 07:15:49 -0800
X-CSE-ConnectionGUID: nwz7+GVmRaaIIuCScthLiQ==
X-CSE-MsgGUID: 5qQqdSYIS5G/s3LKmNyTQQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,241,1787036400"; 
   d="scan'208";a="13113427"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa009.jf.intel.com with ESMTP; 29 Nov 2026 07:15:45 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xXgcw-00000001Z6f-0JTN;
	Sun, 29 Nov 2026 15:15:42 +0000
Date: Sun, 29 Nov 2026 23:15:09 +0800
From: kernel test robot <lkp@intel.com>
To: Gabriele Monaco <gmonaco@redhat.com>, linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org, bpf@vger.kernel.org,
	Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev,
	Alexei Starovoitov <alexei.starovoitov@gmail.com>,
	Nam Cao <namcao@linutronix.de>, Wen Yang <wen.yang@linux.dev>,
	Tobias Schaffner <tobias.schaffner@siemens.com>,
	Viktor Malik <vmalik@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	John Ogness <john.ogness@linutronix.de>
Subject: Re: [PATCH v3 05/18] rv: Add generic monitor event tracepoints and
 BPF kfuncs
Message-ID: <20261129230741.qz8O6JBC-lkp@intel.com>
References: <20261126130004.127155-6-gmonaco@redhat.com>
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
In-Reply-To: <20261126130004.127155-6-gmonaco@redhat.com>

Hi Gabriele,

kernel test robot noticed the following build errors:

[auto build test ERROR on b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f]

url:    https://github.com/intel-lab-lkp/linux/commits/Gabriele-Monaco/sched-Add-task-enqueue-dequeue-trace-points/20261126-135947
base:   b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
patch link:    https://lore.kernel.org/r/20261126130004.127155-6-gmonaco%40redhat.com
patch subject: [PATCH v3 05/18] rv: Add generic monitor event tracepoints and BPF kfuncs
config: i386-randconfig-r123-20250410 (https://download.01.org/0day-ci/archive/20261129/20261129230741.qz8O6JBC-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261129/20261129230741.qz8O6JBC-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261129230741.qz8O6JBC-lkp@intel.com/

All errors (new ones prefixed by >>):

   ld: kernel/trace/rv/rv_bpf.o: in function `__do_trace_event_monitor':
>> kernel/trace/rv/rv_trace.h:324:(.text+0x2d): undefined reference to `__tracepoint_event_monitor'
>> ld: kernel/trace/rv/rv_trace.h:324:(.text+0x41): undefined reference to `__SCT__tp_func_event_monitor'
   ld: kernel/trace/rv/rv_bpf.o: in function `__do_trace_error_monitor':
>> kernel/trace/rv/rv_trace.h:328:(.text+0x135): undefined reference to `__tracepoint_error_monitor'
>> ld: kernel/trace/rv/rv_trace.h:328:(.text+0x149): undefined reference to `__SCT__tp_func_error_monitor'
>> ld: kernel/trace/rv/rv_bpf.o:(__jump_table+0x8): undefined reference to `__tracepoint_event_monitor'
>> ld: kernel/trace/rv/rv_bpf.o:(__jump_table+0x14): undefined reference to `__tracepoint_error_monitor'


vim +324 kernel/trace/rv/rv_trace.h

   323	
 > 324	DEFINE_EVENT(event_template_monitor, event_monitor,
   325		TP_PROTO(const char *mon, const int *id, const char *msg),
   326		TP_ARGS(mon, id, msg));
   327	
 > 328	DEFINE_EVENT(event_template_monitor, error_monitor,
   329		TP_PROTO(const char *mon, const int *id, const char *msg),
   330		TP_ARGS(mon, id, msg));
   331	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
