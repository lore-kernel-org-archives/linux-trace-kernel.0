Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798116880;
	b=GTzlJcycp2+nLAWmttS+HKUYQ+i+PR7StPU7itSLlIJ9aZ5KuKgkf1BDbHVPCr8/Jwx1
	 DwKCeN9p3BQkKbu5o3pw2Tk5HktHSOBOVaoiIid0OsRFO9dF8jg2URJLkPNI0e6NWF4qf
	 Ty2nc6W2jHWlXPivjCkAYxSiEcQJZfOt1NfCm8YLHiBLr8H935R9URZwHGU64wUrCQvLO
	 mRigAKfRm0+oKfc7CqKi7xVA+DiH2onOvE+seQfrzfjbbzNjF0zcCnHe3WF+u6MGPEi6E
	 FarQJ2bIrrG2zhuPfZQFiMrXhQO3RS3R/uKIWZe93HS4wzbFAHd0ZRmySObpDPgbALg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798116880;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=7nRkhkdwo3JeW5mJhMRiAxF3gvEMyVk2idCWgwtkCm0=;
	b=w7sJoLDwfCu/OFOzcdPwp+uJsDNiY2HtozLAkhfjgyCuP3gMs9pXfcsuXsDXqrzEaNZ6
	 p8np090SrzsRPvkgYqAz5EQVHJnhzlQ/9AMRxfTi+wfCm28Q2gq870i2GPPmzrt89Vkf0
	 AOyNSqnMjFY3WJDlWUMBfeI1VeJP1WIJXiHPdwKwSBY+4uDoF3LyKuBFMbgQW/Ra49I0K
	 kTHR2hFZBpp+KpRplcURlSVWCCMfer1bQ3rjcTetGEXvAV3nD0DPFK6a7Q/MKmoHHcmOn
	 STp5Z99NGt0hVMIvLTE4S5DCcOx203JT62uQUkJkj6ZSy+XMoIq1IWmDreE8ldAgVHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.210.70
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AD14606A31F
	for <linux-trace-kernel@vger.kernel.org>; Thu, 24 Dec 2026 12:54:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AD14606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-8665987147aso3162995a34.1
        for <linux-trace-kernel@vger.kernel.org>; Thu, 24 Dec 2026 04:54:39 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798116878; x=1798721678;
        h=content-type:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=7nRkhkdwo3JeW5mJhMRiAxF3gvEMyVk2idCWgwtkCm0=;
        b=custZGu0gf5jNY+qLfCyxH65MP5dP7oSOGscO0E3ymLFKZcekJxyMcTDLABkYEk+0S
         92KuUiccIHxZGQxgn6KlSq4TIj27J2hMiZFC9hQisIkrDkzhsdtIgSJ/+qmw21whT9F3
         301WapJS1BXo/t+N7gsHez+2rBvzip6dQJHwlzMXqdHJg5kpYQbrGEaK70QcGNAoC1rt
         4/mIPCTYFBKEhV8gqgwT86TiTcIkaPqgUMPUiiBzv8O0ceAV/it6rRC8we8w2kGMs1nh
         rSqJdY8fWdoNZm5+hGfqC2JLiSkEeZsqSDXygJGheKsMrNI0W3k4niCVkNtUAIXilbfa
         kWmA==
X-Forwarded-Encrypted: i=1; AL+hErFpilN8qWmwIZpbICa5hN+KNeNLmZdVy4dA/wwMrCshn6CXkqZN7Bw1BUKbxj/LxF58iuVHdlS7orCTuyxR8Slcr8Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uGq+NpyU2oPSHS/NTKLVdCv3wjSNhmzJnu/I4c05aiN5xAxHQCV
	dd4u3e75Wzis2leP65E49iGX188gmV10KqXBJ6oS0mDmRluheFPuaiNTcMyolsnEBlumLQyOjpF
	6uGvfTJfSVhYeXWenSsyZQgGdP0ogY3NNPi/kAARQvWQBjxcm3xffS5vtFYY=
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:5086:b0:4b9:e6ab:d078 with SMTP id
 5614622812f47-5899cdb9d0bmr6586264b6e.24.1798116878613; Thu, 24 Dec 2026
 04:54:38 -0800 (PST)
Date: Thu, 24 Dec 2026 04:54:38 -0800
In-Reply-To: <6b2cfb64.2b5b5d80.356c7.0a26.GAE@google.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b2d160e.c835f8c0.2fdb71.0013.GAE@google.com>
Subject: Re: [syzbot] [trace?] WARNING in ring_buffer_map_get_reader (4)
From: syzbot <syzbot+96134c41d697333989c7@syzkaller.appspotmail.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	mathieu.desnoyers@efficios.com, mhiramat@kernel.org, rostedt@goodmis.org, 
	syzkaller-bugs@googlegroups.com, vdonnefort@google.com
Content-Type: text/plain; charset="UTF-8"

syzbot has found a reproducer for the following issue on:

HEAD commit:    902b6b938e50 Merge tag 'for-7.5/io_uring-20261221' of git:..
git tree:       https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git
console output: https://syzkaller.appspot.com/x/log.txt?x=11a89f23580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=49e638fda95c4761
dashboard link: https://syzkaller.appspot.com/bug?extid=96134c41d697333989c7
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=16895723580000

The issue was bisected by AI to:

commit fe832be05a8eee5f1488cbcc2c562dd82d079fd6
Author: Steven Rostedt (Google) <rostedt@goodmis.org>
Date:   Tue Mar 12 21:54:05 2024 +0000

    ring-buffer: Have mmapped ring buffer keep track of missed events

reasoning:      https://syzkaller.appspot.com/ai_job?id=7d364992-ddb3-4042-b7c4-891a6b8cb435

AI-generated root cause summary:
In kernel/trace/ring_buffer.c, ring_buffer_map_get_reader() warns via WARN_ONCE
when cpu_buffer->lost_events is non-zero and cpu_buffer->reader_page equals both
cpu_buffer->commit_page and cpu_buffer->tail_page, assuming a writer cannot drop
events while tail_page is on the reader page. In a minimum-size 2-page overwrite
ring buffer (RING_BUFFER_MIN_NR_PAGES == 2) with pages P0 (tail_page ==
commit_page) and P1 (head_page), when the writer calls rb_move_tail() ->
rb_handle_head_page(cpu_buffer, P0, P1), it increments cpu_buffer->overrun for
the dropped events on P1 and advances RB_PAGE_HEAD to P1->next, which is P0,
releasing readers via rb_head_page_set_head() before rb_tail_page_update()
advances cpu_buffer->tail_page to P1. A concurrent reader on another CPU calling
ring_buffer_map_get_reader() -> __rb_get_reader_page() can then find P0 as
head_page, observe the incremented overrun count, swap P0 out as reader_page
with cpu_buffer->lost_events set to the overrun delta, and return P0 while
commit_page and tail_page are still P0, tripping the WARN_ONCE. (A secondary
path can also preserve a non-zero cpu_buffer->lost_events across iterations of
__rb_get_reader_page()'s `again:` loop if an earlier swap lands on an empty page
with rb_page_size() == 0 before swapping in commit_page == tail_page.)

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=96134c41d697333989c7

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+96134c41d697333989c7@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: fe832be05a8e ("ring-buffer: Have mmapped ring buffer keep track of missed events")

------------[ cut here ]------------
Reader on commit with 38 missed events
WARNING: kernel/trace/ring_buffer.c:8083 at ring_buffer_map_get_reader+0x722/0x990 kernel/trace/ring_buffer.c:8081, CPU#0: syz-executor724/6107
Modules linked in:
CPU: 0 UID: 0 PID: 6107 Comm: syz-executor724 Not tainted syzkaller #0 PREEMPT_{RT,(full)} 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 12/15/2026
RIP: 0010:ring_buffer_map_get_reader+0x72a/0x990 kernel/trace/ring_buffer.c:8081
Code: ff 4c 8b 74 24 58 48 8b 5c 24 28 4d 89 e5 4d 89 fc e9 eb fb ff ff e8 95 1c fc ff 48 8d 3d 9e 40 4e 0f 48 8b b4 24 e0 00 00 00 <67> 48 0f b9 3a e9 1e ff ff ff 89 d9 80 e1 07 80 c1 03 38 c1 0f 8c
RSP: 0018:ffffc900038b7d20 EFLAGS: 00010093
RAX: ffff888022b88000 RBX: 0000000000000026 RCX: 0000000000000000
RDX: 0000000000000000 RSI: 0000000000000026 RDI: ffffffff911b8f20
RBP: ffffc900038b7e70 R08: 0000000000000000 R09: 0000000000000000
R10: dffffc0000000000 R11: ffffed1003a4ac23 R12: ffff88801d256100
R13: dffffc0000000000 R14: ffff88801bcb20e8 R15: ffff88801d256100
FS:  000055556fb5c400(0000) GS:ffff888124238000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 00007f9e14b20fe8 CR3: 000000003165e000 CR4: 00000000003526f0
Call Trace:
 <TASK>
 tracing_buffers_ioctl+0x330/0x510 kernel/trace/trace.c:7408
 vfs_ioctl fs/ioctl.c:52 [inline]
 __do_sys_ioctl fs/ioctl.c:604 [inline]
 __se_sys_ioctl+0xff/0x170 fs/ioctl.c:590
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7f90d4c2621b
Code: 00 48 89 44 24 18 31 c0 48 8d 44 24 60 c7 04 24 10 00 00 00 48 89 44 24 08 48 8d 44 24 20 48 89 44 24 10 b8 10 00 00 00 0f 05 <89> c2 3d 00 f0 ff ff 77 1c 48 8b 44 24 18 64 48 2b 04 25 28 00 00
RSP: 002b:00007ffeb4a7b940 EFLAGS: 00000246 ORIG_RAX: 0000000000000010
RAX: ffffffffffffffda RBX: 0000000000000004 RCX: 00007f90d4c2621b
RDX: 0000000000000000 RSI: 0000000000005220 RDI: 0000000000000004
RBP: 0000000000000003 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000246 R12: 00007ffeb4a7be80
R13: 00007ffeb4a7ba80 R14: 0000000000000001 R15: 00007f90d4bf5000
 </TASK>
----------------
Code disassembly (best guess):
   0:	ff 4c 8b 74          	decl   0x74(%rbx,%rcx,4)
   4:	24 58                	and    $0x58,%al
   6:	48 8b 5c 24 28       	mov    0x28(%rsp),%rbx
   b:	4d 89 e5             	mov    %r12,%r13
   e:	4d 89 fc             	mov    %r15,%r12
  11:	e9 eb fb ff ff       	jmp    0xfffffc01
  16:	e8 95 1c fc ff       	call   0xfffc1cb0
  1b:	48 8d 3d 9e 40 4e 0f 	lea    0xf4e409e(%rip),%rdi        # 0xf4e40c0
  22:	48 8b b4 24 e0 00 00 	mov    0xe0(%rsp),%rsi
  29:	00
* 2a:	67 48 0f b9 3a       	ud1    (%edx),%rdi <-- trapping instruction
  2f:	e9 1e ff ff ff       	jmp    0xffffff52
  34:	89 d9                	mov    %ebx,%ecx
  36:	80 e1 07             	and    $0x7,%cl
  39:	80 c1 03             	add    $0x3,%cl
  3c:	38 c1                	cmp    %al,%cl
  3e:	0f                   	.byte 0xf
  3f:	8c                   	.byte 0x8c
