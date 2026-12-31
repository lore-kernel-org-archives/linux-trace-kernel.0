Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798726550;
	b=snHb3HxWfSO5FvTqdoWq5XLXPXs6rZzLMxxwMg7acP5kCfZb88Qh9uiep4IWyl4p00Yf
	 qsVqQGV7QD0JFQpiGq5pTKgZ8KSerBfdUMI0f0ukmRi+8YUA+lqSxtbNyzO/2p00I6ijH
	 BrB4fqz+BLJyiduDvFADF5JlKqFblop10jUAA3thM5UWqftwqEzMBNhEi4rHdIQmX7rHe
	 omRbOJhAoG9Cq1cAf4fxVHuKydZ69Y1TQgcQPtJHNgFOnPh19qROi82tJ6eR5VSw9PbWl
	 RI1XLQ8u/iifsssnOhsmq9gewYXsFiV0nddVqYFkCw+AFZCC9uW1lnydyttOxErn0ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798726550;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id:X-Rspamd-Server:
	 X-Stat-Signature:X-Spam-Status:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=h3by4B9dIEBuzwKdMv5WpKWGQDAwzeMejwaB939Q0mg=;
	b=xafBXVxEiMk/TskfysukVSo3szMI4nSGSwucoiwVzatoERc6HXb2VAjLwD7fIkuDRg3b
	 LyncbboiBixPNeDk9/SjjH8P82cRQ1+/fCmtMxtLEye6NPku5Dz/gVGgqzX006GLHSCw3
	 sVU13x/j5AcNfySqE8+IVDY68ppP/ieGh6mA3t3Cy49tJ12SpjJ0sLoAJvMnxaeIJX16h
	 Cw4QMzQk4b29TCXSIpCBW0oG7WnbYMPXex9L507mNn/IXCccXd79cr5VZILi8x5RnvVZu
	 BCrrXOWxnt5yiEOR3p17Xdq9APuaqnd3ktsItcbj4FqGcwUHJQcpZTcMb0N62CnoMbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=ehZ42kUF;
	arc=none smtp.remote-ip=216.40.44.15
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50D31606A683;
	Thu, 31 Dec 2026 14:15:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50D31606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=ehZ42kUF
Received: from omf09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 0B060802AF;
	Thu, 31 Dec 2026 14:15:47 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf09.hostedemail.com (Postfix) with ESMTPA id 9C52F20025;
	Thu, 31 Dec 2026 14:15:44 +0000 (UTC)
Date: Thu, 31 Dec 2026 09:15:43 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: kernel test robot <yi1.lai@intel.com>
Cc: oe-lkp@lists.linux.dev, lkp@intel.com, linux-kernel@vger.kernel.org,
 Masami Hiramatsu <mhiramat@kernel.org>, Mark Rutland
 <mark.rutland@arm.com>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Andrew Morton <akpm@linux-foundation.org>, Sebastian Andrzej Siewior
 <bigeasy@linutronix.de>, Alexei Starovoitov <ast@kernel.org>, "Paul E.
 McKenney" <paulmck@kernel.org>, linux-trace-kernel@vger.kernel.org
Subject: Re: [linus:master] [tracing]  a46023d561:
 BUG:unable_to_handle_page_fault_for_address
Message-ID: <20261231091543.23f23d08@gandalf.local.home>
In-Reply-To: <20261231063859.2665cf72-lkp@intel.com>
References: <20261231063859.2665cf72-lkp@intel.com>
X-Mailer: Claws Mail 3.20.0git84 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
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
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: 9C52F20025
X-Rspamd-Server: rspamout04
X-Stat-Signature: tp6btsopwxgakdy5b11w6ptu8xr74cqz
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX18ofCdv5QIFshkHr1Mgc0cNzgfjgQn2A60=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=h3by4B9dIEBuzwKdMv5WpKWGQDAwzeMejwaB939Q0mg=; b=ehZ42kUF5i0CYt1C50aRQNPXlg/U8a95xo7ZIa+1qP14Anb9tDWE4aD0lH9AltFMdrc8+mk5+Bpjj9mK665oBMTBtK7Bu8v/pP6aoV79o5Der4nzyG0fQZlY1yQDwegzb/Xy3OjC1Qhdgn+t+yhLiBIptedtMM5KLvK5Zr3JCQ0=
X-HE-Tag: 1798726544-584342
X-HE-Meta: U2FsdGVkX1/phVjpw6N4KdqJdYrRq/txoQO+gWGPGLfuhaTmv4s9Yam75pupT9KdWl/kvlufpkE64JepOsKUBRONEiulxG6G0WL4vAgnGJ0qPFFi8rq/d2UB2h/Spppaqdm3NPATtILZDiJxSn04ClVIVL0gZ7XWNrGT7IZshGU54oL2kesEVnzsNosNS3XxBzAv38kjoE275/6KzzHCWjtHcNQfp6ZZew2nai89RPWodBeVJxVnEGVx/+roVEMM/faaq6ETn0CR652diTdOjZDbp76QYwlgzQSo/Zga7RM2grIDJj05ko5H+U4Z/heg3Y/kV0n7J+f4iWQPoj/kec29fOuCnE8XpQFRwLRJjDGo3LlzuQ4vwSrlrGS/9ybWRb4XM76494kfmCipI/HqZNWvG0xnsr++FycvPpFt43CBLAxQf4YtWzg2nHfu7bxgYS2VQuTWgLQ=

On Thu, 31 Dec 2026 13:56:46 +0800
kernel test robot <yi1.lai@intel.com> wrote:

> Hello,
> 
> kernel test robot noticed "BUG:unable_to_handle_page_fault_for_address" on:
> 
> commit: a46023d5616ed3ed781e56ca93400eb9490e3646 ("tracing: Guard __DECLARE_TRACE() use of __DO_TRACE_CALL() with SRCU-fast") https://git.kernel.org/cgit/linux/kernel/git/torvalds/linux.git master

Looks like a bad bisect. I don't see anything that enables tracepoints here
and this commit only touches code when tracepoints are enabled.

-- Steve


> 
> [test failed on linux-next/master 7fb701e686ca2395cb196a473617499557d0e56c]
> 
> in testcase: boot
> 
> config: i386-randconfig-2101-20261115
> compiler: clang-22
> test machine: qemu-system-i386 -enable-kvm -cpu Icelake-Server-noTSX,enforce,lm=off -smp 4 -m 4G
> 
> (please refer to attached dmesg/kmsg for entire log/backtrace)
> 
> 
> If you fix the issue in a separate patch/commit (i.e. not just a new version of the same patch/commit), kindly add following tags
> | Reported-by: kernel test robot <yi1.lai@intel.com>
> | Closes: https://lore.kernel.org/oe-lkp/20261231063859.2665cf72-lkp@intel.com
> 
> 
> [   10.626380][  T118] BUG: kernel NULL pointer dereference, address: 00000004
> [   10.633859][  T118] #PF: supervisor read access in kernel mode
> [   10.639504][  T118] #PF: error_code(0x0000) - not-present page
> [   10.653041][  T118] *pde = 00000000
> [   10.661615][  T118] Oops: Oops: 0000 [#1] SMP
> [   10.667684][  T118] CPU: 0 UID: 0 PID: 118 Comm: sh Not tainted 6.19.0-rc7+ #1 PREEMPTLAZY
> [   10.678302][  T118] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
> [   10.690304][  T118] EIP: do_int80_syscall_32+0x1a4/0x700
> [   10.695842][  T118] Code: ff b8 00 00 00 50 83 c8 04 89 46 24 f7 c1 37 03 00 00 0f 84 f2 00 00 00 89 cf 64 a1 a0 9d 31 b3 85 c0 8b 5e 14 74 18 8b 45 00 <8b> 50 04 89 d9 e8 d2 f8 ff fe 64 c7 05 a0 9d 31 b3 00 00 00 00 e8
> [   10.714153][  T118] EAX: 00000000 EBX: b1000dcd ECX: 00000002 EDX: 00000000
> [   10.724701][  T118] ESI: f608bf50 EDI: 00000002 EBP: f608bfa4 ESP: f608bf50
> [   10.730771][  T118] DS: 007b ES: 007b FS: 00d8 GS: 0033 SS: 0068 EFLAGS: 00010002
> [   10.737089][  T118] CR0: 80050033 CR2: 00000004 CR3: 0566f000 CR4: 00350e90
> [   10.747700][  T118] Call Trace:
> [   10.753086][  T118]  ? do_user_addr_fault+0x1e8/0x540
> [   10.761689][  T118]  ? entry_INT80_32+0x10d/0x10d
> [   10.768327][  T118]  ? exc_page_fault+0x7c/0xc0
> [   10.773643][  T118]  entry_INT80_32+0x10d/0x10d
> [   10.778523][  T118] EIP: 0xa7f9f07f
> [   10.782365][  T118] Code: 24 04 53 56 57 55 8b 01 85 c0 75 23 8b 44 24 18 8b 5c 24 1c 8b 4c 24 20 8b 54 24 24 8b 74 24 28 8b 7c 24 2c 8b 6c 24 30 cd 80 <5d> 5f 5e 5b c3 5d 5f 5e 5b e9 30 09 00 00 65 8b 15 04 00 00 00 8b
> [   10.800556][  T118] EAX: 00000077 EBX: ffffffff ECX: afab5d54 EDX: 00000000
> [   10.806530][  T118] ESI: 00000000 EDI: 00000000 EBP: 00000000 ESP: afab5c9c
> [   10.815318][  T118] DS: 007b ES: 007b FS: 0000 GS: 0033 SS: 007b EFLAGS: 00000246
> [   10.834245][  T118] Modules linked in:
> [   10.847370][  T118] CR2: 0000000000000004
> [   10.854341][  T118] ---[ end trace 0000000000000000 ]---
> [   10.856138][  T118] EIP: do_int80_syscall_32+0x1a4/0x700
> [   10.857930][  T118] Code: ff b8 00 00 00 50 83 c8 04 89 46 24 f7 c1 37 03 00 00 0f 84 f2 00 00 00 89 cf 64 a1 a0 9d 31 b3 85 c0 8b 5e 14 74 18 8b 45 00 <8b> 50 04 89 d9 e8 d2 f8 ff fe 64 c7 05 a0 9d 31 b3 00 00 00 00 e8
> [   10.863847][  T118] EAX: 00000000 EBX: b1000dcd ECX: 00000002 EDX: 00000000
> [   10.865983][  T118] ESI: f608bf50 EDI: 00000002 EBP: f608bfa4 ESP: f608bf50
> [   10.868104][  T118] DS: 007b ES: 007b FS: 00d8 GS: 0033 SS: 0068 EFLAGS: 00010002
> [   10.870420][  T118] CR0: 80050033 CR2: 00000004 CR3: 0566f000 CR4: 00350e90
> [   10.872554][  T118] Kernel panic - not syncing: Fatal exception
> [   10.874605][  T118] Kernel Offset: disabled
> [   10.875910][  T118] Rebooting in 30 seconds..
> 
> 
> The kernel config and materials to reproduce are available at:
> https://download.01.org/0day-ci/archive/20261231/20261231063859.2665cf72-lkp@intel.com
> 
> 
> --
> 0-DAY CI Kernel Test Service
> https://github.com/intel/lkp-tests/wiki

