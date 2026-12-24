Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798112889;
	b=fZEWtpPnmuklyLrorIcY4qO55G5Oiql2er9TPdvnS+oPBwhgFj/DncS5lvt0+SFB1E0+
	 qKBjTuIbwZWfi0QeqPqLrM3b/54Zz28S4ZDdSOx2b1TxPXQjSCpa3/YbpvrTh9vGw2coD
	 vhU+ELh9/G0SXwPe96MudK4ARW8tzFWHLHgdeGIwWFyBf/XkOdRJgfUp+qu1bxbnrorpO
	 WsRg/F5FTaRqhJ5LzKJWqTuPIm0gdYHkr1YZg+0CDiLNyfl1deOrt7LjD4wK9yUxY2fHC
	 gMCRk2JhmVVzZ6Ai0oyWUB8Bgq6OEiCKh3yGZeK2/99HtQjz5IuIjqzabr7MtcdC6pA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798112889;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lApbpU0lQq6Z5LUYRIk22HMPiXNAEf0HDh1bxoZZARg=;
	b=aEhfvkl/NAQZX0bg0fED/DxLxagHSe2bB/Ta9BDx80Zm5Rey+Wxc/+84iFiRO8BeOzJk
	 BZfkIdGxazuAWe3TC/TL4pIo77jPorbrvGja2YJlzrkApqQGEe6Bq0fMgLVcm/BNW4fLF
	 SY9WlGjD5ORR8ryUhiCflHAJPZ+P3JUw7CrK9wN9mopI9/H/pxqFrzhDZIdBDTnv7RawW
	 LUzhlHvTocyley1pp2AXQ83+FZVG7aWWmdF1RoYWHLGO/lDKon717xWsrDFFP0xXwBylw
	 Y8xfQh8DlhI3/tdBrvCqqiOyFVC48nca5dqAz9MW8K8C5I1XYNJZcK4DKFvR85JtkLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RNYWHPy6;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6C4F606A320
	for <linux-trace-kernel@vger.kernel.org>; Thu, 24 Dec 2026 11:48:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6C4F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RNYWHPy6
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3bb81a06d39so1300897a91.2
        for <linux-trace-kernel@vger.kernel.org>; Thu, 24 Dec 2026 03:48:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798112888; x=1798717688; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lApbpU0lQq6Z5LUYRIk22HMPiXNAEf0HDh1bxoZZARg=;
        b=RNYWHPy6MotoCJwbjFPVWl5KbFgGNH6wkzm9+EnwTs78jaQO1d1To68oPyg/aTolV2
         vhLG2eSidCxFr380QdIOQOE46o/mgRCCyI7SEHlQVe9+fUKJrCKqwBwqOstzEw9nQYe1
         MY5015EAxd7Ep11u7zEzD7Uly5zkqhAT59ZcVPtb/neysGfOiHsa/Llv9BOkDjTZttGc
         zLeiai92Ogr6w9dxQhcdelIXrIuA73mJSt7QlTz1+EbWD0dNIT6rxNx9hLYE4gAG2Cgo
         l4XTN1sMNixnlGv7CNZdWXoCK1Qf5AOV9wv6bo1eOBBhOQFVQEDcYKKnDgtuyb/sDPDm
         1s+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798112888; x=1798717688;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lApbpU0lQq6Z5LUYRIk22HMPiXNAEf0HDh1bxoZZARg=;
        b=uQHv2NnTuUi2sD4dT8zWWaCCsa2cpPpAnkpFk3nS7NH5NzOtcaUqE+wdXTN0QJzggC
         IJU5D+Kzr/BWjXKixTsQr1m2dJ7DEKvQGVmlSlGp3L9nPzh8eKPQw4p2AH+y9Vz6v9Va
         MwLBhjJHWGsCsLhKaGGdueaNBnExFEcEFlHs3lf1WLaLUGdWgZ2wshpVxFNC2aj2ZvSv
         N2yBZHeN4ujYyRpJQrTZN/RSpuSsh6NpE/dsZc+NeBlZU7mOMYjgfZcl6SPNWN3WDIdh
         +lYJCF3nw+RISKPK0mvQcsLhzgIacFHTodK/pB4UxkBFr/iGi9AdKibztPainXstq/Az
         pTQg==
X-Forwarded-Encrypted: i=1; AL+hErEoZ8WMB+uo2XK2E8c9MNgV1sbi6LYP8vEhYGJuXENwDI91lgwVBrGv7BJc7iguwUcmye0eaLbZFsyCJuoPpXPSiKc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGjUqBqtMn3Y1lt0wmez4SYzNyh41P/fXuvpZaWU2dux8eMBTdk
	/oqonei1GcNx1xjXR5LzTCRGUjvJ9rUm+Z31IlEenFP0b86xAqoOrn9iNBoytg==
X-Gm-Gg: AZFdTZdcyJY8oDxlZLP3F3LEJadMUZwfa78lmljFu9KnVewWisYqi9ndlRbcD3S/U/V
	shXRcwSAIHAkUQrHwmqVwQflQrzI9UkiFxK0HCMtjlToA8t7oxO+/JygjX7ZdkmWuqRApBOUgh+
	8Zxc+ZKOtK7Gs6qwJ5olh7RbiQ18lwExbZttyeoDWbWLIWjAoz/BrO+oe/GIByzzCg+AcEdBwhl
	oezJz9DWlT9Ln50DO4SR++6KP5YOdGnsG/rw1FOl7gpk4VwRLNHcEhx0Ww0zRLOfZZsHVVUeqNR
	Llt8EFftPPHsmZNP4hEax89Ueq8enNbd3ztMvIUGSXv28/qYiVkZAwxsnns6DQk5GU/5NDBfI2H
	5+zn2paWK48Zko/BIP7d0a7zx4LS8hy16Vut5tK/fSVMacL6IEMMl7D8TR8LfZIj/3W8Hczpc8b
	80ZYC7dHiH0xatFHYfnih1SCPxyTRkMApkhciCirIWqnnvUpU5L9Vf7qy4pwZFN+RHuMDiD6+IX
	F7B0ejzIeXxktywfsT1cgWRpnROExCvXufV9aoO2zArLt4DftTYvGOEagkUTwjcuXQ7IxGDc0gq
	JNB5SdymKPMxYxAsK+bSzntc1hYiKQmHfudOJwiFI75Kl75FN7LLP/+FAxm+rMjs+cYdaCPXJQo
	CA9Gl5sil+SuHlvHFC8S+lWqfzlGtC6z6
X-Received: by 2002:a17:90b:2781:b0:3b9:9380:7b5f with SMTP id 98e67ed59e1d1-3bbbb48b384mr6979392a91.16.1798112888248;
        Thu, 24 Dec 2026 03:48:08 -0800 (PST)
Received: from yafangs-Air ([240e:46e:1b00:3f6e:3498:76f4:97ae:214d])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd176597dsm11680222a91.11.2026.12.24.03.48.01
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 03:48:07 -0800 (PST)
From: Yafang Shao <laoar.shao@gmail.com>
To: peterz@infradead.org,
	mingo@redhat.com,
	will@kernel.org,
	boqun@kernel.org,
	longman@redhat.com,
	rostedt@goodmis.org,
	mhiramat@kernel.org,
	mark.rutland@arm.com,
	mathieu.desnoyers@efficios.com
Cc: linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	Yafang Shao <laoar.shao@gmail.com>
Subject: [PATCH] locking: yield optimistic spinning to sleep when local rq is congested
Date: Thu, 24 Dec 2026 19:47:44 +0800
Message-ID: <20261224114744.51171-1-laoar.shao@gmail.com>
X-Mailer: git-send-email 2.50.1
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

Since the last latency spikes caused by the optimistic spinning [0], we
recently encounter another case that was caused by the
os_acquire_rwlock_write() in the nvidia driver[1]. The detail for this
case is:

When user tasks are running on the GPUs, another monitor tool is trying
to collect the GPU util. Since the os_acquire_rwlock_write is already
held by the user tasks and it is running, the monitor tool has to
spinning for a long time. However, the CPU of the monitor tool is
running on is pinned by anther user task and this tasks is pinned on the
single CPU, so the user task can't be migrated and has to wait on the
rq. Although there is cond_resched() in the optimistic spinning, the
user task still has to wait for at most base_slice_ns. Each time the
user task is running with a small slice and sleep, and then the monitor
tool will be runing again, and next time the user task is waked up, it
will wait for anothr base_slice_ns. Finnaly, the latency spike occurred.

To improve this situation, the nr running is also checked in optimistic
spinning. When the local CPU runqueue has other runnable tasks (!single_task_running()),
immediately abort optimistic spinning for the current task across mutex and
rwsem (both writer and reader owner paths) so it enters the sleep queue and
yields the CPU without affecting lock-wide spin flags or other idle CPUs.

The result is as follows with my reproducer,

With the default base_slice_ns (2.8ms)

- before this change

  test_spin_yield result: samples=5134, avg_lat=738 us, max_lat=2760 us

- after this change

  test_spin_yield result: samples=6670, avg_lat=16 us, max_lat=222 u

And after adjust the base_slice_ns to 10ms

- before this change

  test_spin_yield result: samples=1994, avg_lat=3685 us, max_lat=10019 us

- after this change

  test_spin_yield result: samples=6670, avg_lat=13 us, max_lat=215 us

Link: https://lore.kernel.org/all/20260311115250.78488-1-laoar.shao@gmail.com/ [0]
Link: https://github.com/NVIDIA/open-gpu-kernel-modules [1]
Signed-off-by: Yafang Shao <laoar.shao@gmail.com>
---
 kernel/locking/mutex.c | 3 ++-
 kernel/locking/rwsem.c | 7 ++++++-
 2 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/kernel/locking/mutex.c b/kernel/locking/mutex.c
index 942a939cee95..22e92262dc47 100644
--- a/kernel/locking/mutex.c
+++ b/kernel/locking/mutex.c
@@ -24,6 +24,7 @@
 #include <linux/sched/rt.h>
 #include <linux/sched/wake_q.h>
 #include <linux/sched/debug.h>
+#include <linux/sched/stat.h>
 #include <linux/export.h>
 #include <linux/spinlock.h>
 #include <linux/interrupt.h>
@@ -403,7 +404,7 @@ bool mutex_spin_on_owner(struct mutex *lock, struct task_struct *owner,
 		/*
 		 * Use vcpu_is_preempted to detect lock holder preemption issue.
 		 */
-		if (!owner_on_cpu(owner) || need_resched()) {
+		if (!owner_on_cpu(owner) || need_resched() || !single_task_running()) {
 			ret = false;
 			break;
 		}
diff --git a/kernel/locking/rwsem.c b/kernel/locking/rwsem.c
index b9c180ac1eee..a215e9127cfb 100644
--- a/kernel/locking/rwsem.c
+++ b/kernel/locking/rwsem.c
@@ -24,6 +24,7 @@
 #include <linux/sched/wake_q.h>
 #include <linux/sched/signal.h>
 #include <linux/sched/clock.h>
+#include <linux/sched/stat.h>
 #include <linux/export.h>
 #include <linux/rwsem.h>
 #include <linux/atomic.h>
@@ -801,7 +802,7 @@ rwsem_spin_on_owner(struct rw_semaphore *sem)
 		 */
 		barrier();
 
-		if (need_resched() || !owner_on_cpu(owner)) {
+		if (need_resched() || !owner_on_cpu(owner) || !single_task_running()) {
 			state = OWNER_NONSPINNABLE;
 			break;
 		}
@@ -941,6 +942,10 @@ static bool rwsem_optimistic_spin(struct rw_semaphore *sem)
 		}
 		prev_owner_state = owner_state;
 
+		if (!single_task_running()) {
+			break;
+		}
+
 		/*
 		 * The cpu_relax() call is a compiler barrier which forces
 		 * everything in this loop to be re-loaded. We don't need
-- 
2.52.0

