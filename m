Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796052223;
	b=DhXg4dMrmvOtEVk/T6VrEh9VBu6DqmpEx+a7oq4C6fyFuDzeRhTR1NAy3atxvyPcWrta
	 AR3CZmitAW5qDj6juza9j3nGAODBSikTbNvEyB3WRxyF1MVBaReKq7HHa05oZi/ghmcZ7
	 vx1acY19IN2r7CwMjiBhWAiQqGL034FqrXNeFl/0shEk6NSRl6bvIidwXFfz4m6PWNa80
	 uf4/WPJKmA7T3cXryGYdad8gKlKby6mADJn4d/LafaKvRg6ztdhZSsb1IX3IvhtCZjRYI
	 g15AnI2BseogThgOgHsR34Z2Cb5CRbistaZf5RMW4lo6xqAFbbn504rPQejRW3U95FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796052223;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=0FXpIDKYGUp1xIOj/pKJ+gHVVvoTNkLiawUzkoaxX2A=;
	b=bK95QPszloUnuUXYiMBgWTuY+T7csZAfGlBHsgiFPHzsUO47GNNnC7GDt6IT2+WJNbPe
	 CDbs1RWhGmgy2YoMEBCjNEL3djEjdosBa2kVv6gPHB5P5G2KSqEIkokFyVdLRpFbRyFGZ
	 RkyVxeWNdfqX0BK0RrxxJ5MmoWZzwa4cFUJRqO91XjmUUVg8pDVGHl13EF8UGCI/7cWID
	 J/wxkT5mf1l5TuMb/947UByd3uba2VxwYRrQuoDveMiUZnHJkuSQ82x0GiqnMGR8iAe3W
	 0KI6AQ0bamvAmacOpx6vwn9PuDkaE8njMWLkU42+D659h+mzsSxRzAhCXC2Urqj6Dww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WpXb33CK;
	arc=none smtp.remote-ip=209.85.128.71
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com [209.85.128.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7956606A331
	for <linux-trace-kernel@vger.kernel.org>; Mon, 30 Nov 2026 15:23:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7956606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WpXb33CK
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bbb2a62535so21813295e9.2
        for <linux-trace-kernel@vger.kernel.org>; Mon, 30 Nov 2026 07:23:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796052221; x=1796657021; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0FXpIDKYGUp1xIOj/pKJ+gHVVvoTNkLiawUzkoaxX2A=;
        b=WpXb33CKAnXA0YmHj1LbKD7b5/Ea57WOPBdGWyXx1HlpzMRuHtzEIOkYtHggW0g6u4
         Cu3iAAk8fX5MEaAOSaOjtAZb4CdHhpFX2cemlMpJzYaKgXi/TakeOEtl6AhqlR6QVcKw
         HvcsnU3oe6aM0h9kbmsf9NTE9uX4eVWjzUjftOYWj43LLBURg4DSK7PVHTabsScKnysg
         ljpKuzFamoKdMVqC99C2kuacwcuAOVeL3v3Jzuqtqo1KKlg+auiI/Xp77+Ln2p9ejnp1
         DZEBpDiEkX91cYMqzd7T5Nn5zMtNuSks1vFqdyFcC+s78mpE9nRnzVs6kAtPQzjpkWVr
         O/bQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796052221; x=1796657021;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0FXpIDKYGUp1xIOj/pKJ+gHVVvoTNkLiawUzkoaxX2A=;
        b=VRoMRb7LSriyZFfHTWfuqZOxFZ3lnzIgPH31UDNSvjKHWPs07cOxuCNNqrSfi6TKtl
         FzeMr0gsmt/p0mFr6uZhO+sQVf9gnZqU3s9kAx/3YyE3a8twtqbjfp2tPVoEOHgnHiai
         UJZSH63qD/z3f8/JkTiUMK4XY3YLu5mYWvfsI/22iP9GUd9YChqu3jmwdypRQpJZrSHo
         SRdb/+GHvNkEbVLG8AyQlbSS7TDOj+L1ZGqtySpmAVhi2AQLS3Bh2a1AGHQ42L5f84e8
         GFluFU632LHoUhkA6AHAi33Duw4DGLYd5M9S7rAwcoV3JMaa5bWh7s6QZOB0UGMgIuR0
         b7Fg==
X-Forwarded-Encrypted: i=1; AL+hErENqKSg9QKxWHKp+ocXCYRL68usY2iuyCmWtp9x01OkhMbfStxqEli16x6Ok/efDDdKQp2fJF/UVNyOavr8SRPRvzo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/3FrkJON3H0vmDQdWAS7wdFt7/IHmSM8uPNphWQe/FpMHPru1Q
	yQFRPhU7u6dD37LVjd6MNASdR2MZP6hBQ548LLrM/Cb5c7feWepKu8e5nlSaVL+lhs/4lZGNJOf
	aFJCjztrC1LBXFN/aGTCZvw==
X-Received: from wmg25.prod.google.com ([2002:a05:600c:22d9:b0:4b6:4096:72ad])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:a08e:b0:4bb:647d:dabe with SMTP id 5b1f17b1804b1-4bb887c3afamr722564415e9.3.1796052220856;
 Mon, 30 Nov 2026 07:23:40 -0800 (PST)
Date: Mon, 30 Nov 2026 15:23:35 +0000
In-Reply-To: <20261130152335.2304881-1-vdonnefort@google.com>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261130152335.2304881-1-vdonnefort@google.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261130152335.2304881-3-vdonnefort@google.com>
Subject: [PATCH v1 2/2] ring-buffer: Avoid reader_lock deadlock during panic
From: Vincent Donnefort <vdonnefort@google.com>
To: rostedt@goodmis.org, mhiramat@kernel.org, 
	linux-trace-kernel@vger.kernel.org
Cc: mathieu.desnoyers@efficios.com, kernel-team@android.com, 
	linux-kernel@vger.kernel.org, Vincent Donnefort <vdonnefort@google.com>, 
	Sashiko <sashiko-bot@kernel.org>
Content-Type: text/plain; charset="UTF-8"

Although reader_lock is taken with IRQs disabled, panic shutdown can
stop CPUs with NMIs (most likely if the first attempt with maskable
interrupts failed). Those NMIs may stop a CPU while it holds the
reader_lock. Use trylock when panic_on_this_cpu() just like in_nmi().

Fixes: 289a5a25c5d0 ("ring-buffer: Give NMIs a chance to lock the reader_lock")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/linux-trace-kernel/20260924151509.23AEE1F000FF@smtp.kernel.org/
Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
---
 kernel/trace/ring_buffer.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/kernel/trace/ring_buffer.c b/kernel/trace/ring_buffer.c
index 9a268361762a..59ea54990d93 100644
--- a/kernel/trace/ring_buffer.c
+++ b/kernel/trace/ring_buffer.c
@@ -22,6 +22,7 @@
 #include <linux/kthread.h>	/* for self test */
 #include <linux/module.h>
 #include <linux/percpu.h>
+#include <linux/panic.h>
 #include <linux/mutex.h>
 #include <linux/delay.h>
 #include <linux/slab.h>
@@ -6323,7 +6324,7 @@ EXPORT_SYMBOL_GPL(ring_buffer_iter_peek);
 
 static inline bool rb_reader_lock(struct ring_buffer_per_cpu *cpu_buffer)
 {
-	if (likely(!in_nmi())) {
+	if (likely(!in_nmi() && !panic_on_this_cpu())) {
 		raw_spin_lock(&cpu_buffer->reader_lock);
 		return true;
 	}
-- 
2.56.1.839.g22a8290db9-goog

