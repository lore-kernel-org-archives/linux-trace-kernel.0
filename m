Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797716324;
	b=opTgXNq2szNXae5N230eZ7E23BgKr1N/Vs0rMr90w1DSEtGw5z8RWoPalhHTyjCHkvxd
	 YNki/7QcwpBTqkLMs7k05bXw1T4vOPv8t+qB9kzvL+PbGJVq5Ga3EiApP0WauLf/EKSWW
	 uCAnOTP/ZJK6jtzVJD1zNbTczG4VgS4J1lrdTusgLVgvGrHSzDVAP8reVBocMvvlwHVDo
	 sTLJ6yFXTA5oza2aumOxqME0iDryjPrxqQ2AV3nK66lGNsJVXN5396SgoTkfe/rLEGvgu
	 KmgYnZyyEY+ZPlqBou7l+8hY3j/vNXID/d16DZc1pn6hDHLLXK20L+NOBZ+NQKzcv4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797716324;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=IWZeA6vhVQMuFGSfrgMTGc9/EGCLwO6Mc9JKsihx+zg=;
	b=3B1suUKeo+z5hvr4Nquj4ogu3sgKFVXZUiTuldWFQNlY0nJQGGSshy7n+WDa2Iscqar1
	 C2bK5G5WkUP5QG8AEfOr735ZlFDOlMd3Eon1GCabzgF+erhLOCX7D0M6WmgmtHY2MH+tz
	 CwY87j7d9YUEiEBje6k/C/YH9bL3EyqkQaImLA9p0LS4uvGVTkhO05enB4waY06Ir3WcZ
	 So8rGq+YjhjUy3oO0etO4xw+NM3JJLkyEP6lQvVD4uA/avT4m3sEJanj5rAuo5iw7n0w5
	 fTfxOTSzczSDeQU37xFglAscpUqlRe5pNUkR80hbB/Go1cQ4+qHLHHtS1skX6eXqB0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LfRExaB0;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A423606A332;
	Sat, 19 Dec 2026 21:38:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A423606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LfRExaB0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797716324; x=1829252324;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=IWZeA6vhVQMuFGSfrgMTGc9/EGCLwO6Mc9JKsihx+zg=;
  b=LfRExaB0ByY7Fl7C14uOKl7BYtK792r8I4m685pH4ZWkKXORgbLQTe0y
   8pz373y7bnE7y0HDj90iF3HG1sjCUAFsmA3KwemaqrpbS1SNhPWSFQjNP
   IDg6puD+L2/Y3cLrbIRmcPfPfKhxMgQQNtSrsv8aNGsu287MCO7M8PRSI
   N1NZypwSr1p/xA+E6vDVDjLX2F/DTO42O42aRwF1zMtTkJfG7tjjtqQyM
   P+kjIDMF2OgowWYIeJrxX3snIeW62j3foZYyRSA/XPRNFapf7aV7AAJI9
   TTldOntaUNbH5Erfyq6IkUvgDKyT/bKw+5T9IyFRUeqwyTWxjxmCSQ6VA
   Q==;
X-CSE-ConnectionGUID: OGzh8sqvTfmt0YM8DATRGw==
X-CSE-MsgGUID: a3gjiGTuSdOkBkauoOLGbQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12001"; a="6872965"
X-IronPort-AV: E=Sophos;i="6.29,115,1794902400"; 
   d="scan'208";a="6872965"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 19 Dec 2026 13:38:43 -0800
X-CSE-ConnectionGUID: iIa9gLoxQNa4kYqYNEBy9w==
X-CSE-MsgGUID: GeW5B3eLQ16tWtVZsCWnXw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,115,1794902400"; 
   d="scan'208";a="18420958"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa002.jf.intel.com with ESMTP; 19 Dec 2026 13:38:40 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xf28T-0000000054r-2N04;
	Sat, 19 Dec 2026 21:38:37 +0000
Date: Sat, 19 Dec 2026 22:37:57 +0100
From: kernel test robot <lkp@intel.com>
To: l1za0.sec@gmail.com, rostedt@goodmis.org
Cc: oe-kbuild-all@lists.linux.dev, mhiramat@kernel.org,
	mathieu.desnoyers@efficios.com, sh_def@163.com,
	linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
	Haocheng Yu <l1za0.sec@gmail.com>, Yihe Zhang <l1zao@zju.edu.cn>,
	stable@vger.kernel.org
Subject: Re: [PATCH] tracing: reject cross-instance named histograms with
 variables
Message-ID: <20261219223242.hZHSGtA2-lkp@intel.com>
References: <20261219083021.772558-1-l1za0.sec@gmail.com>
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
In-Reply-To: <20261219083021.772558-1-l1za0.sec@gmail.com>

Hi,

kernel test robot noticed the following build errors:

[auto build test ERROR on 9e74372f2d5d53703018ea93805f0f3315399193]

url:    https://github.com/intel-lab-lkp/linux/commits/l1za0-sec-gmail-com/tracing-reject-cross-instance-named-histograms-with-variables/20261219-163021
base:   9e74372f2d5d53703018ea93805f0f3315399193
patch link:    https://lore.kernel.org/r/20261219083021.772558-1-l1za0.sec%40gmail.com
patch subject: [PATCH] tracing: reject cross-instance named histograms with variables
config: s390-allnoconfig-bpf (https://download.01.org/0day-ci/archive/20261219/20261219223242.hZHSGtA2-lkp@intel.com/config)
compiler: s390x-linux-gnu-gcc (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261219/20261219223242.hZHSGtA2-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261219223242.hZHSGtA2-lkp@intel.com/

All errors (new ones prefixed by >>):

   kernel/trace/trace_events_hist.c: In function 'existing_hist_update_only':
>> kernel/trace/trace_events_hist.c:6568:59: error: 'tr' undeclared (first use in this function); did you mean 'tm'?
    6568 |                         if (named_hist->event_file->tr != tr &&
         |                                                           ^~
         |                                                           tm
   kernel/trace/trace_events_hist.c:6568:59: note: each undeclared identifier is reported only once for each function it appears in
>> kernel/trace/trace_events_hist.c:6570:33: error: 'ret' undeclared (first use in this function); did you mean 'net'?
    6570 |                                 ret = -EINVAL;
         |                                 ^~~
         |                                 net


vim +6568 kernel/trace/trace_events_hist.c

  6550	
  6551	static bool existing_hist_update_only(char *glob,
  6552					      struct event_trigger_data *data,
  6553					      struct trace_event_file *file)
  6554	{
  6555		struct hist_trigger_data *hist_data = data->private_data;
  6556		struct event_trigger_data *test, *named_data = NULL;
  6557		bool updated = false;
  6558	
  6559		if (!hist_data->attrs->pause && !hist_data->attrs->cont &&
  6560		    !hist_data->attrs->clear)
  6561			goto out;
  6562	
  6563		if (hist_data->attrs->name) {
  6564			named_data = find_named_trigger(hist_data->attrs->name);
  6565			if (named_data) {
  6566				struct hist_trigger_data *named_hist = named_data->private_data;
  6567	
> 6568				if (named_hist->event_file->tr != tr &&
  6569				    (named_hist->n_vars || named_hist->n_var_refs)) {
> 6570					ret = -EINVAL;
  6571					goto out;
  6572				}
  6573				if (!hist_trigger_match(data, named_data, named_data,
  6574							true))
  6575					goto out;
  6576			}
  6577		}
  6578	
  6579		if (hist_data->attrs->name && !named_data)
  6580			goto out;
  6581	
  6582		list_for_each_entry(test, &file->triggers, list) {
  6583			if (test->cmd_ops->trigger_type == ETT_EVENT_HIST) {
  6584				if (!hist_trigger_match(data, test, named_data, false))
  6585					continue;
  6586				if (hist_data->attrs->pause)
  6587					test->paused = true;
  6588				else if (hist_data->attrs->cont)
  6589					test->paused = false;
  6590				else if (hist_data->attrs->clear)
  6591					hist_clear(test);
  6592				updated = true;
  6593				goto out;
  6594			}
  6595		}
  6596	 out:
  6597		return updated;
  6598	}
  6599	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
