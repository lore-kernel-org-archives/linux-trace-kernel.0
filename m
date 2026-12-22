Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797934957;
	b=zaHx8So08tMyc1slmocFVIikvioO4FfY0yP4N5qY8nCHXuR7qOo6kcEjJWwTqMxc3FkL
	 nuFAEdtxvEFcydgyXsi+xug9t9XCb8c61jMe9aEQg3eUjVyBIRXKH2586oMp4/oceV0nR
	 s0S/5vlUQeOCRDfZZUKryPylxXL30RipmbHBb8rBD1IGpfCzruuWjj7m6W8xexpvNLlOy
	 0HA9Dgcx7panwWb3zWrWLqLbGEX8TicPNKGYkl96n/rfqc1UooJRZcuGQRCNC4XL57QTB
	 lE0pfV8A7OpXisuaPKTW9VXFQlhx3J4fnWr9LoIISxuCs1bHLUjMHUu471Izw+L8NNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797934957;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aMb6HbnXf8gz2+whsacISDz8AxN2rxUtZ/r2ObE7UT0=;
	b=xdSwB2nPQ5pT2rp0ORi9nLPDv2x0o4SVAiLUFdPkm+lt2icrNWxbWwxOzuefCdhEMSao
	 YNXJKifM+vl/lhOmAtUXpG4IjZSsNGe4XDtKOVd4naxFXKO0+WqrlSrEveazoXPDFLCax
	 jTTQoFC+aQJhrk48oBXfg17TZ0uwN0BuVcu2kjnOCx13X608dQK08GUxDY5wHJ0ge6aHT
	 QOVcce5g4dP+C0Xh81RzHSlK2Y0XyRRlbfDgmt0FyVE8ByoV/AfjVbfi2HkTTf8Oj7dgu
	 CSnXi+6irHoZLueupLNUxti9/YquiPUYKiqyxPl7fRJK2IGxpznPPtXPJ7QSTeWXOaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g8E7AATN;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2959606A31A
	for <linux-trace-kernel@vger.kernel.org>; Tue, 22 Dec 2026 10:22:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2959606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g8E7AATN
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8f22cb83019so348402b3a.0
        for <linux-trace-kernel@vger.kernel.org>; Tue, 22 Dec 2026 02:22:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797934956; x=1798539756; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aMb6HbnXf8gz2+whsacISDz8AxN2rxUtZ/r2ObE7UT0=;
        b=g8E7AATNu3dqpkB8bqNLelDKUgEhzc8RdINnhWhXh/JFsTrOcaUDHxjT/R575BD0in
         TSjbeOGH8izH1h2/N2kHbyA2vSmDpfUSn3BNXIfPh/dbixV9xgopWWejfW7uQlHoIw8C
         tY/uqKTOSteevf/M0ZELfXjve4ye/6GQ6KnJN02f/JeChpE+1phn5ksUlY1kvLQB+NOf
         sfG9uiKjC5mMpWMv8r//UIYj/l4MC3zXljLQjLMgQUEKtRc4OwDiA0kYwjd0h+I7eY9I
         8wf3CGs8qfgpf/oAJiVhPALTvgbjOp1VB0f4utrh9Kr+oS5KiJeX8YJHWu7nR9KmEAo6
         Rc/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797934956; x=1798539756;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aMb6HbnXf8gz2+whsacISDz8AxN2rxUtZ/r2ObE7UT0=;
        b=R52b6OeiuM98Jhm8xn6CY/T3drRQSsMlYrzZvfmIcm3OA4xPnG6wRGCXxgbIZ9tA3K
         IzWOfS293FwRs0XBGC/0DVCUNAlAEkJ90oAn3h4nnb8/Sp8x+OLw9gqEgIljdPyw2Zf5
         UMIwqDje+3Yle3CtCN2jjlR1cYsKt3XZYF6P7R2yPmZl0cxISaWnz3jztU8W9pywGCk/
         4pHyyxxmATD2zfMdpJbV6Wqt8CenSfHMnCoiXKpWvbYCZO6l9nxImoLpcIvkiv9ilRxU
         chFZaOUbI9LrjLmZcb/suuGEJMJzTq0hXEz9YsaE+wT1qtn8IwT0gT4Kbioo2cFs5WXO
         cydw==
X-Forwarded-Encrypted: i=1; AL+hErG+JQ/ENfuFQL50uBCkhA1F5mf1EdQyO4yKS2nKUDqAZEq+UHOXejM0Cdj9VXFK7w70jGnXg+TgUOPrkowclRMGTR4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGySMTXsmO7fAX606wozzwKzDubZdR1rAERvGomXxGp9PfW1gTO
	WI/Wi/gxvsO8sL2NVDgIkQtF8rbpi7v5lWuLuaqFXHDoBPPxJncr+DFz
X-Gm-Gg: AZFdTZdj+cJQt8SZuPVHIHcQ9F3hSoZiqhXAcH4tqTXZfOc7/VPTm2PI2bur8OS1ohS
	+MHJAOMNE81hOuRP82H9VMlVS8BMo8As/ioB1tg/VkBt8wPYSeabo5LvbcZL0odWZGCeQ3f5OT0
	t7utTjuG9n6qARJ103VLhhF6gFFICVRGM5y5+ZskxKdGcsST82c2mFJnfNXyhPY1LcyT4DdCQgz
	k1X+eA5vVlvJzybdS4zRZ6vQWl3/QPTqW6q2CgWZ62Mr+e+06SM4T7SkHt2d088EV04dDCm554t
	dmw7Gqe1zzGePu3LuhaaczNsG8EVADE0llRlxQGMygvyzD7zwf78tdVea5l0Lk/3dSlfl9skEUa
	J+hJ4CsfaOVT+etbbv/57KVE8/UrTLM+zsJ0usf0anU81F/7iuG1WmmjwS1/Ozi0cBaZtj4NWrK
	xcxrVXzY1TEZ0pdJ/snx7Vn/x+7C83KbZJlXrpER5T8w6qVXtKRoP5n/S4EERSOaXDvhd7wcA0g
	yFedE43wr0JGoMbjCNP5kHFlctjaBCAD40cOalPpRzzRbzLKxiqJ465zX59Je1lF6GgRarG65OC
	qGlzfuw9m2CUOBx/j08AuLiol1B+VeIAKVHUhExlLsH8JKatqexUfUv/xxk=
X-Received: by 2002:a05:6a00:138e:b0:8e0:6a84:66f0 with SMTP id d2e1a72fcca58-8f274d8977amr1361592b3a.41.1797934955628;
        Tue, 22 Dec 2026 02:22:35 -0800 (PST)
Received: from [127.0.1.1] ([216.195.223.48])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b244sm7976620b3a.12.2026.12.22.02.22.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:22:35 -0800 (PST)
From: Yangxi Xiang <xyangxi5@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Gabriele Monaco <gmonaco@redhat.com>
Cc: Nam Cao <namcao@linutronix.de>,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yangxi Xiang <xyangxi5@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] rv: cancel HA timer after RCU grace period in da_destroy_storage()
Date: Tue, 22 Dec 2026 18:22:27 +0800
Message-Id: <20261222102227.2480342-1-xyangxi5@gmail.com>
X-Mailer: git-send-email 2.34.1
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

In per-object RV monitors, da_destroy_storage() cancels the hybrid-automata
(HA) timer via da_monitor_reset_hook() before unlinking the entry with
hash_del_rcu() and freeing it with kfree_rcu(). Under CONFIG_PREEMPT_RCU,
the exiting task can be preempted between da_monitor_reset_hook() and
hash_del_rcu(), and even if reordered, concurrent tracepoint readers that
already looked up mon_storage under RCU before hash_del_rcu() can still
re-arm the timer via mod_timer() or hrtimer_start() after
da_monitor_reset_hook(). As a result, kfree_rcu() can free mon_storage
while its timer is still armed, leading to timer list corruption and
use-after-free (reported under CONFIG_DEBUG_OBJECTS_TIMERS as):

  [   10.928302] ODEBUG: free active (active state 0) object: 0000000082af4b76 object type: timer_list hint: ha_monitor_timer_callback+0x0/0x4e0
  [   10.928426] WARNING: lib/debugobjects.c:629 at debug_print_object+0xd6/0x120
  [   10.961700] Call Trace:
  [   10.962269]  <IRQ>
  [   10.963898]  debug_check_no_obj_freed+0x38f/0x3f0
  [   10.969212]  __rcu_free_sheaf_prepare+0x160/0x250
  [   10.972055]  rcu_free_sheaf+0x1f/0x100
  [   10.973675]  rcu_core+0x4e7/0x1390

Unlink mon_storage with hash_del_rcu() first, cancel any pending timer
with da_monitor_reset_hook() (leaving monitoring set so a subsequent
da_monitor_reset() will not skip cancelling a re-armed timer), and defer
final teardown via call_rcu() to da_free_storage_rcu(). Once the RCU
grace period elapses, no reader can look up mon_storage or re-arm the
timer; da_free_storage_rcu() then calls da_monitor_reset() and frees
mon_storage with kfree_rcu() so any in-flight timer callback completes
before the memory is freed. In da_monitor_destroy(), call rcu_barrier()
after tracepoint_synchronize_unregister() and before da_monitor_sync_hook()
so pending da_free_storage_rcu() callbacks complete before waiting for
in-flight timer callbacks.

Fixes: 4a24127bd6cb ("rv: Add support for per-object monitors in DA/HA")
Fixes: 74e17bd6fc8e ("rv: Ensure synchronous cleanup for HA monitors")
Cc: stable@vger.kernel.org
Signed-off-by: Yangxi Xiang <xyangxi5@gmail.com>
---
 include/rv/da_monitor.h | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/include/rv/da_monitor.h b/include/rv/da_monitor.h
index 6fc5ef8..51241f3 100644
--- a/include/rv/da_monitor.h
+++ b/include/rv/da_monitor.h
@@ -543,6 +543,15 @@ static inline monitor_target da_get_target_by_id(da_id_type id)
 	return mon_storage->target;
 }
 
+static void da_free_storage_rcu(struct rcu_head *rcu)
+{
+	struct da_monitor_storage *mon_storage;
+
+	mon_storage = container_of(rcu, struct da_monitor_storage, rcu);
+	da_monitor_reset(&mon_storage->rv.da_mon);
+	kfree_rcu(mon_storage, rcu);
+}
+
 /*
  * da_destroy_storage - destroy the per-object storage
  *
@@ -562,9 +571,9 @@ static inline void da_destroy_storage(da_id_type id)
 
 	if (!mon_storage)
 		return;
-	da_monitor_reset_hook(&mon_storage->rv.da_mon);
 	hash_del_rcu(&mon_storage->node);
-	kfree_rcu(mon_storage, rcu);
+	da_monitor_reset_hook(&mon_storage->rv.da_mon);
+	call_rcu(&mon_storage->rcu, da_free_storage_rcu);
 }
 
 static void __da_monitor_reset_all(void (*reset)(struct da_monitor *))
@@ -600,6 +609,7 @@ static inline void da_monitor_destroy(void)
 	int bkt;
 
 	tracepoint_synchronize_unregister();
+	rcu_barrier();
 	da_monitor_reset_all();
 	da_monitor_sync_hook();
 	/*
-- 
2.34.1


