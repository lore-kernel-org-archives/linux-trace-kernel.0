Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798523314;
	b=FZ64bYCcbGrSotE+pNotuEZwuSgGDZsm8VnkRGKtmpl7T/cFt3dgc0Xow7GwsmOUg9AL
	 UJzC1+4bDhyuPHggetZeECzVG02sGkZayMdrR8KmgiIQ8jfNREdYFWfZKJ4AT0rIL872B
	 n688wnOtbVS2Q0W1Hoh02KixiBQGSPBWflcels5MQxqQalzEkKxLY4zFnn6X1kh5a9pfk
	 bIRjTUSZwdd8j+jJXVuImIfFmDo5Fpxh2jZM2UUrv05mcHgO/A6vArYtGZAzbDfQPwVH6
	 VO3dKohA+c3WId3ORPwDUH6d1xkeOXk6Jzd/oM2maEiFUpB5poZegGAFVIjN1HUTK1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798523314;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=8CSZiStcW0JA62NyrMUd96p2hfpnervwbkC9emmDMIo=;
	b=iy/WLB/Jbrjf6/QlxOphe7IALhkyuvxm8f7c1Lx/TiY7ocV2h5XM3m7GFktJMwB04KXF
	 Jx8xyV0MjU7oNLTY5E2xlpnzts0U1F+zP7TRcdSTWrNlYPXAbOzsfft+ZgxY6JWSkfWlv
	 zDhUzYtCI71lHwiJDDuMngk1e/OP7T0dungatG3larxf2NCLehu8SuCJu26JCVjBkg0PY
	 iBjK+a82d81aqQt+qyyrDeHvYx30QnG3E7Z9ahsgXLedYUsZ481UHtdE3gBbACtr0BdAa
	 rwQlSTmZMhBjzbzahUKzJEp3PTw9d0XB/0FaHlpoXqR28b2wkNdca9VOqXNWgyhLtUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.130
Received: from mail-oo2-f2.google.com (mail-oo2-f2.google.com [74.125.231.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5632F606A330
	for <linux-trace-kernel@vger.kernel.org>; Tue, 29 Dec 2026 05:48:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5632F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oo2-f2.google.com with SMTP id 006d021491bc7-720bc291a6bso2547617eaf.0
        for <linux-trace-kernel@vger.kernel.org>; Mon, 28 Dec 2026 21:48:33 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798523312; x=1799128112;
        h=content-type:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=8CSZiStcW0JA62NyrMUd96p2hfpnervwbkC9emmDMIo=;
        b=YB4WLHcfdR49QYJSee5loQPJciEd0v71/T3tQ59FnhvkT8J2Z1ntdyL5cx2ffPvVAe
         tEka8kMKuhenmufcGcRrlaNEPRMiEOTMeaHO+nb7XTL7auHpsX4Dtv4YTXfItRuwTioP
         5rJj8zZ28374QUSokAxcFaUhmj3cfZSUXL/sD+PzWrX1dxdIt5Kp5426T0tTV+m2hw2d
         rwL/EkcTt1HuaPFVBvm/R0FpDS3+a7NndUfgKHqSmm+UxBb8AE9WP8NneHiGY5A9Evok
         TCATz4MdSFokEuW1Da757Hb5eWQKJhP28OotZCe3Vh4o9QsSeGwePzF/h+kuhRERKVnq
         CfRw==
X-Forwarded-Encrypted: i=1; AL+hErHw5sPRCLKceygRogyMeM6t463RWNw2HbbIXG9BlTx775wIM/y524IL8CznXm3IhHg8276sWcUAJ6cwtMT0/OjNpxo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmFXkkW7XmRhC99/aaNeWKaI+z0y9VsOoy+N1gPN99/xJYrfzH
	B47toUn2zK8ir7jXbPClpy3NtT/R6Am/0MIw2DPpnSV1jmNJkREc8vx5jbDTjjQlywEG1xpjOYt
	ee3eMlvEWyu1s6axsWmpEx864Ju8CNlLyFHJLvnG70iPtBHl2/sxPvoE0Anc=
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6820:7087:10b0:71b:3fec:388e with SMTP id
 006d021491bc7-73ac3c21d4emr11001358eaf.25.1798523312302; Mon, 28 Dec 2026
 21:48:32 -0800 (PST)
Date: Mon, 28 Dec 2026 21:48:32 -0800
In-Reply-To: <6a80eb5e.dbb3a75c.20434b.0020.GAE@google.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b3349b0.cb0b2b3a.6cf20.007a.GAE@google.com>
Subject: Re: [syzbot] [trace?] INFO: task hung in ftrace_set_clr_event
From: syzbot <syzbot+1b4a3085f6696737b17c@syzkaller.appspotmail.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	mathieu.desnoyers@efficios.com, mhiramat@kernel.org, rostedt@goodmis.org, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

syzbot has found a reproducer for the following issue on:

HEAD commit:    ec4bfec84a86 Merge tag 'scsi-misc' of git://git.kernel.org..
git tree:       upstream
console+strace: https://syzkaller.appspot.com/x/log.txt?x=104ed8a3580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=33b3a35055bbd411
dashboard link: https://syzkaller.appspot.com/bug?extid=1b4a3085f6696737b17c
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
syz repro:      https://syzkaller.appspot.com/x/repro.syz?x=12c3d1ff980000
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=154f0383580000

Downloadable assets:
disk image: https://storage.googleapis.com/syzbot-assets/a1a6175ccef4/disk-ec4bfec8.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/2e32f1a9411d/vmlinux-ec4bfec8.xz
kernel image: https://storage.googleapis.com/syzbot-assets/6289966dd42c/bzImage-ec4bfec8.xz

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+1b4a3085f6696737b17c@syzkaller.appspotmail.com

INFO: task syz-executor457:5665 blocked for more than 143 seconds.
      Not tainted syzkaller #0
"echo 0 > /proc/sys/kernel/hung_task_timeout_secs" disables this message.
task:syz-executor457 state:D stack:27272 pid:5665  tgid:5660  ppid:5655   task_flags:0x400140 flags:0x00080002
Call Trace:
 <TASK>
 context_switch kernel/sched/core.c:5643 [inline]
 __schedule+0x1760/0x5ba0 kernel/sched/core.c:7504
 __schedule_loop kernel/sched/core.c:7581 [inline]
 rt_mutex_schedule+0x76/0xf0 kernel/sched/core.c:7846
 rt_mutex_slowlock_block+0x540/0x6a0 kernel/locking/rtmutex.c:1670
 __rt_mutex_slowlock kernel/locking/rtmutex.c:1747 [inline]
 __rt_mutex_slowlock_locked kernel/locking/rtmutex.c:1787 [inline]
 rt_mutex_slowlock+0x2d4/0x780 kernel/locking/rtmutex.c:1827
 __rt_mutex_lock kernel/locking/rtmutex.c:1842 [inline]
 __mutex_lock_common kernel/locking/rtmutex_api.c:562 [inline]
 mutex_lock_nested+0x163/0x1d0 kernel/locking/rtmutex_api.c:580
 __ftrace_set_clr_event kernel/trace/trace_events.c:1467 [inline]
 ftrace_set_clr_event+0x476/0x680 kernel/trace/trace_events.c:1542
 ftrace_event_write+0x203/0x2b0 kernel/trace/trace_events.c:1624
 vfs_write+0x29f/0xbb0 fs/read_write.c:670
 ksys_write+0x156/0x270 fs/read_write.c:724
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7fb57edf0409
RSP: 002b:00007fb57edbf128 EFLAGS: 00000246 ORIG_RAX: 0000000000000001
RAX: ffffffffffffffda RBX: 00007fb57ee99b68 RCX: 00007fb57edf0409
RDX: 0000000000000001 RSI: 0000200000000440 RDI: 0000000000000004
RBP: 00007fb57ee99b60 R08: 00007fb57edbfcdc R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000246 R12: 00007fb57ee99b6c
R13: 0000000000000000 R14: 00007ffc54748c20 R15: 00007ffc54748d08
 </TASK>
INFO: task syz-executor457:5666 blocked for more than 143 seconds.
      Not tainted syzkaller #0
"echo 0 > /proc/sys/kernel/hung_task_timeout_secs" disables this message.
task:syz-executor457 state:D stack:26472 pid:5666  tgid:5661  ppid:5657   task_flags:0x400140 flags:0x00080002
Call Trace:
 <TASK>
 context_switch kernel/sched/core.c:5643 [inline]
 __schedule+0x1760/0x5ba0 kernel/sched/core.c:7504
 __schedule_loop kernel/sched/core.c:7581 [inline]
 rt_mutex_schedule+0x76/0xf0 kernel/sched/core.c:7846
 rt_mutex_slowlock_block+0x540/0x6a0 kernel/locking/rtmutex.c:1670
 __rt_mutex_slowlock kernel/locking/rtmutex.c:1747 [inline]
 __rt_mutex_slowlock_locked kernel/locking/rtmutex.c:1787 [inline]
 rt_mutex_slowlock+0x2d4/0x780 kernel/locking/rtmutex.c:1827
 __rt_mutex_lock kernel/locking/rtmutex.c:1842 [inline]
 __mutex_lock_common kernel/locking/rtmutex_api.c:562 [inline]
 mutex_lock_nested+0x163/0x1d0 kernel/locking/rtmutex_api.c:580
 __ftrace_set_clr_event kernel/trace/trace_events.c:1467 [inline]
 ftrace_set_clr_event+0x476/0x680 kernel/trace/trace_events.c:1542
 ftrace_event_write+0x203/0x2b0 kernel/trace/trace_events.c:1624
 vfs_write+0x29f/0xbb0 fs/read_write.c:670
 ksys_write+0x156/0x270 fs/read_write.c:724
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7fb57edf0409
RSP: 002b:00007fb57edbf128 EFLAGS: 00000246 ORIG_RAX: 0000000000000001
RAX: ffffffffffffffda RBX: 00007fb57ee99b68 RCX: 00007fb57edf0409
RDX: 0000000000000001 RSI: 0000200000000440 RDI: 0000000000000004
RBP: 00007fb57ee99b60 R08: 00007fb57edbfcdc R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000246 R12: 00007fb57ee99b6c
R13: 0000000000000000 R14: 00007ffc54748c20 R15: 00007ffc54748d08
 </TASK>
INFO: task syz-executor457:5667 blocked for more than 144 seconds.
      Not tainted syzkaller #0
"echo 0 > /proc/sys/kernel/hung_task_timeout_secs" disables this message.
task:syz-executor457 state:D stack:27336 pid:5667  tgid:5662  ppid:5654   task_flags:0x400140 flags:0x00080002
Call Trace:
 <TASK>
 context_switch kernel/sched/core.c:5643 [inline]
 __schedule+0x1760/0x5ba0 kernel/sched/core.c:7504
 __schedule_loop kernel/sched/core.c:7581 [inline]
 rt_mutex_schedule+0x76/0xf0 kernel/sched/core.c:7846
 rt_mutex_slowlock_block+0x540/0x6a0 kernel/locking/rtmutex.c:1670
 __rt_mutex_slowlock kernel/locking/rtmutex.c:1747 [inline]
 __rt_mutex_slowlock_locked kernel/locking/rtmutex.c:1787 [inline]
 rt_mutex_slowlock+0x2d4/0x780 kernel/locking/rtmutex.c:1827
 __rt_mutex_lock kernel/locking/rtmutex.c:1842 [inline]
 __mutex_lock_common kernel/locking/rtmutex_api.c:562 [inline]
 mutex_lock_nested+0x163/0x1d0 kernel/locking/rtmutex_api.c:580
 __ftrace_set_clr_event kernel/trace/trace_events.c:1467 [inline]
 ftrace_set_clr_event+0x476/0x680 kernel/trace/trace_events.c:1542
 ftrace_event_write+0x203/0x2b0 kernel/trace/trace_events.c:1624
 vfs_write+0x29f/0xbb0 fs/read_write.c:670
 ksys_write+0x156/0x270 fs/read_write.c:724
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7fb57edf0409
RSP: 002b:00007fb57edbf128 EFLAGS: 00000246 ORIG_RAX: 0000000000000001
RAX: ffffffffffffffda RBX: 00007fb57ee99b68 RCX: 00007fb57edf0409
RDX: 0000000000000001 RSI: 0000200000000440 RDI: 0000000000000004
RBP: 00007fb57ee99b60 R08: 00007fb57edbfcdc R09: 0000000000000000
R10: 00007fb57edbfcdc R11: 0000000000000246 R12: 00007fb57ee99b6c
R13: 0000000000000000 R14: 00007ffc54748c20 R15: 00007ffc54748d08
 </TASK>
INFO: task syz-executor457:5668 blocked for more than 144 seconds.
      Not tainted syzkaller #0
"echo 0 > /proc/sys/kernel/hung_task_timeout_secs" disables this message.
task:syz-executor457 state:D stack:26616 pid:5668  tgid:5663  ppid:5659   task_flags:0x400140 flags:0x00080002
Call Trace:
 <TASK>
 context_switch kernel/sched/core.c:5643 [inline]
 __schedule+0x1760/0x5ba0 kernel/sched/core.c:7504
 __schedule_loop kernel/sched/core.c:7581 [inline]
 rt_mutex_schedule+0x76/0xf0 kernel/sched/core.c:7846
 rt_mutex_slowlock_block+0x540/0x6a0 kernel/locking/rtmutex.c:1670
 __rt_mutex_slowlock kernel/locking/rtmutex.c:1747 [inline]
 __rt_mutex_slowlock_locked kernel/locking/rtmutex.c:1787 [inline]
 rt_mutex_slowlock+0x2d4/0x780 kernel/locking/rtmutex.c:1827
 __rt_mutex_lock kernel/locking/rtmutex.c:1842 [inline]
 __mutex_lock_common kernel/locking/rtmutex_api.c:562 [inline]
 mutex_lock_nested+0x163/0x1d0 kernel/locking/rtmutex_api.c:580
 __ftrace_set_clr_event kernel/trace/trace_events.c:1467 [inline]
 ftrace_set_clr_event+0x476/0x680 kernel/trace/trace_events.c:1542
 ftrace_event_write+0x203/0x2b0 kernel/trace/trace_events.c:1624
 vfs_write+0x29f/0xbb0 fs/read_write.c:670
 ksys_write+0x156/0x270 fs/read_write.c:724
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7fb57edf0409
RSP: 002b:00007fb57edbf128 EFLAGS: 00000246 ORIG_RAX: 0000000000000001
RAX: ffffffffffffffda RBX: 00007fb57ee99b68 RCX: 00007fb57edf0409
RDX: 0000000000000001 RSI: 0000200000000440 RDI: 0000000000000004
RBP: 00007fb57ee99b60 R08: 00007fb57edbfcdc R09: 0000000000000000
R10: 00007fb57edbfcdc R11: 0000000000000246 R12: 00007fb57ee99b6c
R13: 0000000000000000 R14: 00007ffc54748c20 R15: 00007ffc54748d08
 </TASK>

Showing all locks held in the system:
locks held by ksoftirqd/1/33: 2, on CPU#1:
 #0: ffffffff8f654820 (local_bh){.+.+}-{1:3}, at: __local_bh_disable_ip+0x3d/0x340 kernel/softirq.c:186
 #1: ffffffff8f7c0dc0 (rcu_read_lock){....}-{1:3}, at: __local_bh_disable_ip+0x3d/0x340 kernel/softirq.c:186
locks held by pr/ttyS0/40: 3, on CPU#1:
 #0: ffffffff8f69a518 (console_srcu){....}-{0:0}, at: rcu_try_lock_acquire include/linux/rcupdate.h:314 [inline]
 #0: ffffffff8f69a518 (console_srcu){....}-{0:0}, at: srcu_read_lock_nmisafe include/linux/srcu.h:538 [inline]
 #0: ffffffff8f69a518 (console_srcu){....}-{0:0}, at: console_srcu_read_lock+0x30/0x60 kernel/printk/printk.c:291
 #1: ffffffff8f7c0dc0 (rcu_read_lock){....}-{1:3}, at: rcu_lock_acquire include/linux/rcupdate.h:309 [inline]
 #1: ffffffff8f7c0dc0 (rcu_read_lock){....}-{1:3}, at: rcu_read_lock include/linux/rcupdate.h:849 [inline]
 #1: ffffffff8f7c0dc0 (rcu_read_lock){....}-{1:3}, at: __rt_spin_lock kernel/locking/spinlock_rt.c:50 [inline]
 #1: ffffffff8f7c0dc0 (rcu_read_lock){....}-{1:3}, at: rt_spin_lock+0x1e2/0x400 kernel/locking/spinlock_rt.c:57
 #2: ffff8880b8528c98 (hrtimer_bases.lock){-...}-{2:2}, at: rcu_lock_acquire include/linux/rcupdate.h:309 [inline]
 #2: ffff8880b8528c98 (hrtimer_bases.lock){-...}-{2:2}, at: rcu_read_lock include/linux/rcupdate.h:849 [inline]
 #2: ffff8880b8528c98 (hrtimer_bases.lock){-...}-{2:2}, at: __rt_spin_lock kernel/locking/spinlock_rt.c:50 [inline]
 #2: ffff8880b8528c98 (hrtimer_bases.lock){-...}-{2:2}, at: rt_spin_lock+0x1e2/0x400 kernel/locking/spinlock_rt.c:57
locks held by khungtaskd/41: 1, on CPU#0:
 #0: ffffffff8f7c0dc0 (rcu_read_lock){....}-{1:3}, at: rcu_lock_acquire include/linux/rcupdate.h:309 [inline]
 #0: ffffffff8f7c0dc0 (rcu_read_lock){....}-{1:3}, at: rcu_read_lock include/linux/rcupdate.h:849 [inline]
 #0: ffffffff8f7c0dc0 (rcu_read_lock){....}-{1:3}, at: debug_show_all_locks+0x2e/0x180 kernel/locking/lockdep.c:6870
locks held by kworker/u8:14/1420: 5, last CPU#0:
 #0: ffff88801bcac140 ((wq_completion)events_unbound){+.+.}-{0:0}, at: rcu_lock_acquire include/linux/rcupdate.h:309 [inline]
 #0: ffff88801bcac140 ((wq_completion)events_unbound){+.+.}-{0:0}, at: rcu_read_lock include/linux/rcupdate.h:849 [inline]
 #0: ffff88801bcac140 ((wq_completion)events_unbound){+.+.}-{0:0}, at: process_one_work kernel/workqueue.c:3487 [inline]
 #0: ffff88801bcac140 ((wq_completion)events_unbound){+.+.}-{0:0}, at: process_scheduled_works+0x99a/0x16c0 kernel/workqueue.c:3606
 #1: ffffc90005b9fc40 ((work_completion)(&(&kfence_timer)->work)){+.+.}-{0:0}, at: rcu_lock_acquire include/linux/rcupdate.h:309 [inline]
 #1: ffffc90005b9fc40 ((work_completion)(&(&kfence_timer)->work)){+.+.}-{0:0}, at: rcu_read_lock include/linux/rcupdate.h:849 [inline]
 #1: ffffc90005b9fc40 ((work_completion)(&(&kfence_timer)->work)){+.+.}-{0:0}, at: process_one_work kernel/workqueue.c:3487 [inline]
 #1: ffffc90005b9fc40 ((work_completion)(&(&kfence_timer)->work)){+.+.}-{0:0}, at: process_scheduled_works+0x99a/0x16c0 kernel/workqueue.c:3606
 #2: ffffffff8f64d2d0 (cpu_hotplug_lock){++++}-{0:0}, at: cpus_read_batch_lock kernel/jump_label.c:190 [inline]
 #2: ffffffff8f64d2d0 (cpu_hotplug_lock){++++}-{0:0}, at: class_cpus_read_batch_lock_constructor kernel/jump_label.c:203 [inline]
 #2: ffffffff8f64d2d0 (cpu_hotplug_lock){++++}-{0:0}, at: static_key_disable+0x2d/0x70 kernel/jump_label.c:340
 #3: ffffffff8f8aac78 (jump_label_mutex){+.+.}-{4:4}, at: jump_label_lock kernel/jump_label.c:27 [inline]
 #3: ffffffff8f8aac78 (jump_label_mutex){+.+.}-{4:4}, at: jump_label_batch_lock kernel/jump_label.c:167 [inline]
 #3: ffffffff8f8aac78 (jump_label_mutex){+.+.}-{4:4}, at: class_jump_label_batch_lock_constructor kernel/jump_label.c:181 [inline]
 #3: ffffffff8f8aac78 (jump_label_mutex){+.+.}-{4:4}, at: __static_key_disable+0xb6/0x620 kernel/jump_label.c:325
 #4: ffffffff8f665018 (text_mutex){+.+.}-{4:4}, at: arch_jump_label_transform_queue+0x5f/0x110 arch/x86/kernel/jump_label.c:137
locks held by getty/5370: 2, last CPU#0:
 #0: ffff888032cd00a0 (&tty->ldisc_sem){++++}-{0:0}, at: tty_ldisc_ref_wait+0x25/0x70 drivers/tty/tty_ldisc.c:232
 #1: ffffc900044932e0 (&ldata->atomic_read_lock){+.+.}-{4:4}, at: n_tty_read+0x353/0x2910 drivers/tty/n_tty.c:2206
locks held by syz-executor457/5664: 9, on CPU#0:
 #0: ffff8880370c5928 (&f->f_pos_lock){+.+.}-{4:4}, at: fdget_pos+0x11e/0x160 fs/file.c:1435
 #1: ffff88801e488528 (sb_writers#9){.+.+}-{0:0}, at: file_start_write include/linux/fs.h:2800 [inline]
 #1: ffff88801e488528 (sb_writers#9){.+.+}-{0:0}, at: vfs_write+0x231/0xbb0 fs/read_write.c:668
 #2: ffffffff8f836638 (event_mutex){+.+.}-{4:4}, at: __ftrace_set_clr_event kernel/trace/trace_events.c:1467 [inline]
 #2: ffffffff8f836638 (event_mutex){+.+.}-{4:4}, at: ftrace_set_clr_event+0x476/0x680 kernel/trace/trace_events.c:1542
 #3: ffffffff8f824cd8 (tracepoints_mutex){+.+.}-{4:4}, at: tracepoint_probe_register_prio kernel/tracepoint.c:542 [inline]
 #3: ffffffff8f824cd8 (tracepoints_mutex){+.+.}-{4:4}, at: tracepoint_probe_register+0x3f/0x90 kernel/tracepoint.c:566
 #4: ffffffff8f64d2d0 (cpu_hotplug_lock){++++}-{0:0}, at: __static_call_update+0x9b/0x620 kernel/static_call_inline.c:139
 #5: ffffffff8f89fe58 (static_call_mutex){+.+.}-{4:4}, at: static_call_lock kernel/static_call_inline.c:36 [inline]
 #5: ffffffff8f89fe58 (static_call_mutex){+.+.}-{4:4}, at: __static_call_update+0xa9/0x620 kernel/static_call_inline.c:140
 #6: ffffffff8f665018 (text_mutex){+.+.}-{4:4}, at: arch_static_call_transform+0x2d/0xc0 arch/x86/kernel/static_call.c:195
 #7: ffffffff8f7c0dc0 (rcu_read_lock){....}-{1:3}, at: rcu_lock_acquire include/linux/rcupdate.h:309 [inline]
 #7: ffffffff8f7c0dc0 (rcu_read_lock){....}-{1:3}, at: rcu_read_lock include/linux/rcupdate.h:849 [inline]
 #7: ffffffff8f7c0dc0 (rcu_read_lock){....}-{1:3}, at: __pte_offset_map+0x29/0x200 mm/pgtable-generic.c:302
 #8: ffff88801bca3c58 (ptlock_ptr(ptdesc)#2){+.+.}-{3:3}, at: spin_lock include/linux/spinlock_rt.h:45 [inline]
 #8: ffff88801bca3c58 (ptlock_ptr(ptdesc)#2){+.+.}-{3:3}, at: pte_offset_map_lock+0x13d/0x210 mm/pgtable-generic.c:423
locks held by syz-executor457/5665: 3, last CPU#1:
 #0: ffff8880379b0d28 (&f->f_pos_lock){+.+.}-{4:4}, at: fdget_pos+0x11e/0x160 fs/file.c:1435
 #1: ffff88801e488528 (sb_writers#9){.+.+}-{0:0}, at: file_start_write include/linux/fs.h:2800 [inline]
 #1: ffff88801e488528 (sb_writers#9){.+.+}-{0:0}, at: vfs_write+0x231/0xbb0 fs/read_write.c:668
 #2: ffffffff8f836638 (event_mutex){+.+.}-{4:4}, at: __ftrace_set_clr_event kernel/trace/trace_events.c:1467 [inline]
 #2: ffffffff8f836638 (event_mutex){+.+.}-{4:4}, at: ftrace_set_clr_event+0x476/0x680 kernel/trace/trace_events.c:1542
locks held by syz-executor457/5666: 3, last CPU#1:
 #0: ffff8880379b0128 (&f->f_pos_lock){+.+.}-{4:4}, at: fdget_pos+0x11e/0x160 fs/file.c:1435
 #1: ffff88801e488528 (sb_writers#9){.+.+}-{0:0}, at: file_start_write include/linux/fs.h:2800 [inline]
 #1: ffff88801e488528 (sb_writers#9){.+.+}-{0:0}, at: vfs_write+0x231/0xbb0 fs/read_write.c:668
 #2: ffffffff8f836638 (event_mutex){+.+.}-{4:4}, at: __ftrace_set_clr_event kernel/trace/trace_events.c:1467 [inline]
 #2: ffffffff8f836638 (event_mutex){+.+.}-{4:4}, at: ftrace_set_clr_event+0x476/0x680 kernel/trace/trace_events.c:1542
locks held by syz-executor457/5667: 3, last CPU#1:
 #0: ffff8880379b0528 (&f->f_pos_lock){+.+.}-{4:4}, at: fdget_pos+0x11e/0x160 fs/file.c:1435
 #1: ffff88801e488528 (sb_writers#9){.+.+}-{0:0}, at: file_start_write include/linux/fs.h:2800 [inline]
 #1: ffff88801e488528 (sb_writers#9){.+.+}-{0:0}, at: vfs_write+0x231/0xbb0 fs/read_write.c:668
 #2: ffffffff8f836638 (event_mutex){+.+.}-{4:4}, at: __ftrace_set_clr_event kernel/trace/trace_events.c:1467 [inline]
 #2: ffffffff8f836638 (event_mutex){+.+.}-{4:4}, at: ftrace_set_clr_event+0x476/0x680 kernel/trace/trace_events.c:1542
locks held by syz-executor457/5668: 3, last CPU#1:
 #0: ffff8880370c5d28 (&f->f_pos_lock){+.+.}-{4:4}, at: fdget_pos+0x11e/0x160 fs/file.c:1435
 #1: ffff88801e488528 (sb_writers#9){.+.+}-{0:0}, at: file_start_write include/linux/fs.h:2800 [inline]
 #1: ffff88801e488528 (sb_writers#9){.+.+}-{0:0}, at: vfs_write+0x231/0xbb0 fs/read_write.c:668
 #2: ffffffff8f836638 (event_mutex){+.+.}-{4:4}, at: __ftrace_set_clr_event kernel/trace/trace_events.c:1467 [inline]
 #2: ffffffff8f836638 (event_mutex){+.+.}-{4:4}, at: ftrace_set_clr_event+0x476/0x680 kernel/trace/trace_events.c:1542
locks held by kworker/0:3/5669: 3, on CPU#0:
 #0: ffff88801bc69940 ((wq_completion)events_power_efficient){+.+.}-{0:0}, at: rcu_lock_acquire include/linux/rcupdate.h:309 [inline]
 #0: ffff88801bc69940 ((wq_completion)events_power_efficient){+.+.}-{0:0}, at: rcu_read_lock include/linux/rcupdate.h:849 [inline]
 #0: ffff88801bc69940 ((wq_completion)events_power_efficient){+.+.}-{0:0}, at: process_one_work kernel/workqueue.c:3487 [inline]
 #0: ffff88801bc69940 ((wq_completion)events_power_efficient){+.+.}-{0:0}, at: process_scheduled_works+0x99a/0x16c0 kernel/workqueue.c:3606
 #1: ffffc9000408fc40 ((work_completion)(&(&gc_work->dwork)->work)){+.+.}-{0:0}, at: raw_spin_rq_lock_nested+0x2d/0x160 kernel/sched/core.c:705
 #2: ffff8880b8424c08 (psi_seq){-...}-{0:0}, at: psi_task_switch+0x57/0x7d0 kernel/sched/psi.c:928

=============================================

NMI backtrace for cpu 0
CPU: 0 UID: 0 PID: 41 Comm: khungtaskd Not tainted syzkaller #0 PREEMPT_{RT,(full)} 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 12/15/2026
Call Trace:
 <TASK>
 dump_stack_lvl+0xe8/0x150 lib/dump_stack.c:120
 nmi_cpu_backtrace+0x274/0x2d0 lib/nmi_backtrace.c:123
 nmi_trigger_cpumask_backtrace+0x17d/0x390 lib/nmi_backtrace.c:66
 trigger_all_cpu_backtrace include/linux/nmi.h:164 [inline]
 __sys_info lib/sys_info.c:158 [inline]
 sys_info+0x13a/0x180 lib/sys_info.c:166
 check_hung_uninterruptible_tasks kernel/hung_task.c:374 [inline]
 watchdog+0x1073/0x10f0 kernel/hung_task.c:595
 kthread+0x38b/0x480 kernel/kthread.c:436
 ret_from_fork+0x514/0xb70 arch/x86/kernel/process.c:158
 ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245
 </TASK>
Sending NMI from CPU 0 to CPUs: 1
NMI backtrace for cpu 1
CPU: 1 UID: 0 PID: 40 Comm: pr/ttyS0 Not tainted syzkaller #0 PREEMPT_{RT,(full)} 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 12/15/2026
RIP: 0010:check_kcov_mode kernel/kcov.c:179 [inline]
RIP: 0010:__sanitizer_cov_trace_pc+0x27/0x80 kernel/kcov.c:223
Code: 90 90 90 f3 0f 1e fa 65 48 8b 05 fc b3 55 12 65 48 8b 0d fc b3 55 12 89 ce 81 e6 00 00 00 ff ba 00 01 00 00 23 90 fc 0b 00 00 <09> d6 74 1d 85 d2 74 49 81 f9 ff ff ff 0f 77 41 81 e1 00 00 00 0f
RSP: 0000:ffffc90000aa88e8 EFLAGS: 00000046
RAX: ffff88801d485dc0 RBX: 000000000002a009 RCX: 0000000001000003
RDX: 0000000000000000 RSI: 0000000001000000 RDI: 0000000000000009
RBP: 0000000000000204 R08: ffff88801d485dc0 R09: 0000000000000020
R10: 0000000000000100 R11: 000000000000001f R12: 0000004d31869d8a
R13: 0000000000000009 R14: 0000000000000028 R15: ffff88803ce03214
FS:  0000000000000000(0000) GS:ffff88812432e000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 00007fc0aad6ce00 CR3: 000000002e43a000 CR4: 00000000003526f0
Call Trace:
 <IRQ>
 rb_read_data_buffer+0x358/0x5b0 kernel/trace/ring_buffer.c:1954
 check_buffer+0x288/0x860 kernel/trace/ring_buffer.c:4810
 __rb_reserve_next+0x4b2/0xcf0 kernel/trace/ring_buffer.c:4906
 rb_reserve_next_event kernel/trace/ring_buffer.c:5032 [inline]
 ring_buffer_lock_reserve+0x3c8/0x1120 kernel/trace/ring_buffer.c:5091
 __trace_buffer_lock_reserve kernel/trace/trace.h:1686 [inline]
 trace_event_buffer_lock_reserve+0xd8/0x720 kernel/trace/trace.c:1949
 trace_event_buffer_reserve+0x1fc/0x2e0 kernel/trace/trace_events.c:724
 do_trace_event_raw_event_lock_acquire include/trace/events/lock.h:23 [inline]
 trace_event_raw_event_lock_acquire+0x12e/0x2f0 include/trace/events/lock.h:23
 __do_trace_lock_acquire include/trace/events/lock.h:23 [inline]
 trace_lock_acquire include/trace/events/lock.h:23 [inline]
 lock_acquire+0x303/0x350 kernel/locking/lockdep.c:5904
 seqcount_lockdep_reader_access+0x55/0x100 include/linux/seqlock.h:73
 ktime_get_update_offsets_now+0x87/0x3f0 kernel/time/timekeeping.c:3051
 hrtimer_update_base kernel/time/hrtimer.c:686 [inline]
 hrtimer_interrupt+0x540/0xa80 kernel/time/hrtimer.c:2297
 local_apic_timer_interrupt arch/x86/kernel/apic/apic.c:1062 [inline]
 __sysvec_apic_timer_interrupt+0x102/0x430 arch/x86/kernel/apic/apic.c:1079
 instr_sysvec_apic_timer_interrupt arch/x86/kernel/apic/apic.c:1073 [inline]
 sysvec_apic_timer_interrupt+0xa1/0xc0 arch/x86/kernel/apic/apic.c:1073
 </IRQ>
 <TASK>
 asm_sysvec_apic_timer_interrupt+0x1a/0x20 arch/x86/include/asm/idtentry.h:674
RIP: 0010:io_serial_in+0x77/0xc0 drivers/tty/serial/8250/8250_port.c:409
Code: e8 de 77 32 fc 44 89 f9 d3 e3 49 83 ee 80 4c 89 f0 48 c1 e8 03 42 80 3c 20 00 74 08 4c 89 f7 e8 0f f3 b8 fc 41 03 1e 89 da ec <0f> b6 c0 5b 41 5c 41 5e 41 5f e9 4a 78 14 06 cc 44 89 f9 80 e1 07
RSP: 0000:ffffc90000b178b8 EFLAGS: 00000202
RAX: 1ffffffff36c9000 RBX: 00000000000003fd RCX: 0000000000000000
RDX: 00000000000003fd RSI: 0000000000000000 RDI: 0000000000000020
RBP: dffffc0000000000 R08: 0000000000000000 R09: 0000000000000000
R10: dffffc0000000000 R11: ffffffff8596f3d0 R12: dffffc0000000000
R13: 0000000000000000 R14: ffffffff9b6485a0 R15: 0000000000000000
 serial_in drivers/tty/serial/8250/8250.h:133 [inline]
 serial_lsr_in drivers/tty/serial/8250/8250.h:155 [inline]
 wait_for_lsr+0x190/0x300 drivers/tty/serial/8250/8250_port.c:2019
 serial8250_fifo_wait_for_lsr_thre drivers/tty/serial/8250/8250_port.c:3270 [inline]
 __serial8250_console_fifo_write+0xd0/0x3f0 drivers/tty/serial/8250/8250_port.c:3345
 serial8250_console_fifo_write drivers/tty/serial/8250/8250_port.c:3378 [inline]
 __serial8250_console_write drivers/tty/serial/8250/8250_port.c:3432 [inline]
 serial8250_console_write+0xaa2/0x1220 drivers/tty/serial/8250/8250_port.c:3496
 nbcon_emit_next_record+0xef5/0x1a90 kernel/printk/nbcon.c:-1
 nbcon_emit_one kernel/printk/nbcon.c:1157 [inline]
 nbcon_kthread_func+0x6d9/0x8d0 kernel/printk/nbcon.c:1271
 kthread+0x38b/0x480 kernel/kthread.c:436
 ret_from_fork+0x514/0xb70 arch/x86/kernel/process.c:158
 ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245
 </TASK>
