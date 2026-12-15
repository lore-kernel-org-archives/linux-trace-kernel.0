Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349080;
	b=eVc489qJ9GYv5XpoWM1BHCDujNz2cNLWUIOrW5tWmuL0RAXqC9MSJTr4NQ/OgrYCtivz
	 TPdYoAB4NKleIHXaP7Q9PJU+JJm7lfQfRdaKu3ctdDU/bIXHZMbcHUDcONVmk4cI12L/K
	 hasgkPnLJB7Sv/ITlhcNIADMYJKbOfYTtPDUe6vGkJrkn2Dmdp6IvDfj2xLqdBasv/Cfb
	 tsQqWyr3ztYViL5YS2d6BJQk8WqtJQfqXGyhR1UiqgIEXKHJplmAoLCCquz6zG/fV9qlV
	 Dhp6YSNmUoFgU/u8MvpOer66AbOGo7Ha7VSjBeMWpdpybnuswrpwLreEet8qIFaIJJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349080;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:X-Scanned-By:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Transfer-Encoding:content-type;
	bh=y+jxUvNN9i480WmHKuSdk68UelQBYXkpumyqRw8s71s=;
	b=VOmyLeGH/MRpiG6gLuzxu1JL8tWQtq+FnMlki6XwwQB5f96u+TBwShQsJwrbADrd6zVp
	 SYFFhZSpoclW2FiaWjUy7nrWqsNuJFSxlf6NkhAgpmts5ufXuEwBTlgX07VAXDxirCoj1
	 d9rwB4rjSK/9Ut9fYZ84QxPtPHlgL4mqVZVO6vakQB/gVPbw0JXB57OnL1iFh7kugSJCv
	 La7saA7BQuLk5LpzZnK15m2Dk8I6+yOz27shds5pj2zfVfoiNtQ0sseTuKPqGtuksOaJq
	 uQiHt9DlmvCiWCGRhjt7wrrAsxaE2gDRLBJ+DvzbUqH4bvweA/cvUPPU7g/FMrkMFRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WV8RS4L3;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26E00606A331
	for <linux-trace-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:37:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26E00606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WV8RS4L3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797349079;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=y+jxUvNN9i480WmHKuSdk68UelQBYXkpumyqRw8s71s=;
	b=WV8RS4L3HhDEQpzOyI/8nNsf17eS2sBdWRN82cxDYCnLLGxMqCL+tMvGIQewMJzq1s/XIg
	ooS3MXG96HJqEMqbr2t2ZXq8sEpbiA9uX0Hz0+zBJB7daUUCDJ+MuV8bpPZmFvHjzL16X8
	KWeq+VlyLOiA3CIXILv+TtaXAvD9S9o=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-55-bfGjTMWVOsuxBQ4EaC5eTA-1; Tue,
 15 Dec 2026 15:37:56 +0000
X-MC-Unique: bfGjTMWVOsuxBQ4EaC5eTA-1
X-Mimecast-MFC-AGG-ID: bfGjTMWVOsuxBQ4EaC5eTA_1797349075
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 252BF1956088;
	Tue, 15 Dec 2026 15:37:55 +0000 (UTC)
Received: from gmonaco-thinkpadt14gen3.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 79397180034F;
	Tue, 15 Dec 2026 15:37:53 +0000 (UTC)
From: Gabriele Monaco <gmonaco@redhat.com>
To: linux-kernel@vger.kernel.org,
	Tomas Glozar <tglozar@redhat.com>,
	Steven Rostedt <rostedt@goodmis.org>
Cc: Gabriele Monaco <gmonaco@redhat.com>,
	linux-trace-kernel@vger.kernel.org
Subject: [PATCH 1/2] tools/build: Fix ldflags check for libcheck
Date: Tue, 15 Dec 2026 16:37:47 +0100
Message-ID: <20261215153748.520313-2-gmonaco@redhat.com>
In-Reply-To: <20261215153748.520313-1-gmonaco@redhat.com>
References: <20261215153748.520313-1-gmonaco@redhat.com>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
X-Mimecast-MFC-PROC-ID: ZO9oxCabTUeqGug24jnDOB7wjNGGtxDQzRuF1wQZICE_1797349075
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true

The libcheck in the feature check uses the hardcoded -lcheck, which
works fine on distros like Fedora but not on Ubuntu.

Dynamically get the correct ldflags using PKG_CONFIG to have the check
succeed also on Ubuntu and other Debian derivatives.

Reported-by: Steven Rostedt <rostedt@goodmis.org>
Closes: https://lore.kernel.org/lkml/20261211102346.6101d5ae@gandalf.local.home
Signed-off-by: Gabriele Monaco <gmonaco@redhat.com>
---
 tools/build/Makefile.feature | 2 --
 tools/build/feature/Makefile | 2 +-
 2 files changed, 1 insertion(+), 3 deletions(-)

diff --git a/tools/build/Makefile.feature b/tools/build/Makefile.feature
index c010049d9720..0aa394f8683d 100644
--- a/tools/build/Makefile.feature
+++ b/tools/build/Makefile.feature
@@ -182,8 +182,6 @@ ifneq ($(PKG_CONFIG),)
   $(foreach package,$(FEATURE_PKG_CONFIG),$(call feature_pkg_config,$(package)))
 endif
 
-FEATURE_CHECK_LDFLAGS-libcheck = -lcheck
-
 # Set FEATURE_CHECK_(C|LD)FLAGS-all for all FEATURE_TESTS features.
 # If in the future we need per-feature checks/flags for features not
 # mentioned in this list we need to refactor this ;-).
diff --git a/tools/build/feature/Makefile b/tools/build/feature/Makefile
index 359da8b98bc5..83b704a9fb5c 100644
--- a/tools/build/feature/Makefile
+++ b/tools/build/feature/Makefile
@@ -297,7 +297,7 @@ $(OUTPUT)test-libcapstone.bin:
 	$(BUILD) # -lcapstone provided by $(FEATURE_CHECK_LDFLAGS-libcapstone)
 
 $(OUTPUT)test-libcheck.bin:
-	$(BUILD) # -lcheck is provided by $(FEATURE_CHECK_LDFLAGS-libcheck)
+	$(BUILD) $(shell $(PKG_CONFIG) --libs --cflags check 2>/dev/null)
 
 $(OUTPUT)test-compile-32.bin:
 	$(CC) -m32 -Wall -Werror -o $@ test-compile.c
-- 
2.56.1

