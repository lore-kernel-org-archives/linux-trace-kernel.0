Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797404342;
	b=bU03J74e41JFoS9z56bBGHbejDdfATxHX5/ZTqj+Dgj23d6ryi+DY92v03sM7/VGg99y
	 zz5Qi5udcASUoxgOn+4PsoG3uDFq3KCLbJ3LuF80rM/SHfFwaw6jdYY1Gp/5CctuH+XL7
	 lW1HuuIRn3knL64UaF3cLclpZct7kdP4SpIQuqNJpKiH1iONvSE8OIXQLdb6dl2NdhzIm
	 GktLNUJq5dZSdDjuX5mHHyNa2yx6XC0UgWR3lmHv8sMutDjeZTBGwbHJC90eADkAsa8q6
	 iMEDssZmJ5OLb3zbO0xA9KPdivFPUH8+mYJhF4oHuNsgTGIb+njktLf3+IcFQe5rNUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797404342;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:X-Scanned-By:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Transfer-Encoding:content-type;
	bh=L1kYTbyhah7e3ConWsTuLn9SKUqC0sdDgYlxOTImgJs=;
	b=s4ECRnF0T0pgy4rwQ1OHg71jtd3VIjAdqMibxsbpGnxHauWJAhqcLHdTioywHTrRVfQS
	 W+5qbvXcGaaGJRUZDsKNkCSPSlvkyybrQa3Kk/3+GZyEHvZI46NipsOqCj7jGG6/MFm4W
	 Co6visbz0zeJvX16hHN+cTAwhwTxY6/V7zpyo4TdM/YRc6WgcZ4dGDJJg42dh0l9RC24W
	 8S+kjCY85M2yiFKhMqcP0+G21Mnf76s4FmCyZurw/B3/XGeZI6uinRv6xmJA5sxQ34wAz
	 cBJ7U7rkF399bvaHe85h3iuUJSIOGS20kqcUYSWz+eMExvdFYPgGARgmhT3CWPRPcjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FBKYSnL1;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D9BD606A32E
	for <linux-trace-kernel@vger.kernel.org>; Wed, 16 Dec 2026 06:59:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D9BD606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FBKYSnL1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797404340;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=L1kYTbyhah7e3ConWsTuLn9SKUqC0sdDgYlxOTImgJs=;
	b=FBKYSnL1riwX3/7NRsDC8A6pUf7fBzdHUcTYF0+v6oa/HnAw3iqswOLtxB8/ja7xciEQ+h
	varrWgArpZpW3JtVQxNwqueehPbCIZPM9RWp2RMDlmpwUelTbSjYT3qEdOG7JMw93M13Vj
	Euce2l/+aUis0KAnaimO7+o3GLbbJ8E=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-101-lJcJ8jnfPlWrYBk1Bn3Gkg-1; Wed,
 16 Dec 2026 06:58:56 +0000
X-MC-Unique: lJcJ8jnfPlWrYBk1Bn3Gkg-1
X-Mimecast-MFC-AGG-ID: lJcJ8jnfPlWrYBk1Bn3Gkg_1797404335
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 304521800353;
	Wed, 16 Dec 2026 06:58:55 +0000 (UTC)
Received: from gmonaco-thinkpadt14gen3.rmtit.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 042E9421;
	Wed, 16 Dec 2026 06:58:52 +0000 (UTC)
From: Gabriele Monaco <gmonaco@redhat.com>
To: linux-kernel@vger.kernel.org,
	Tomas Glozar <tglozar@redhat.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Costa Shulyupin <costa.shul@redhat.com>
Cc: Gabriele Monaco <gmonaco@redhat.com>,
	linux-trace-kernel@vger.kernel.org
Subject: [PATCH v2 1/2] tools/build: Fix ldflags check for libcheck
Date: Wed, 16 Dec 2026 07:58:11 +0100
Message-ID: <20261216065809.74085-5-gmonaco@redhat.com>
In-Reply-To: <20261216065809.74085-4-gmonaco@redhat.com>
References: <20261216065809.74085-4-gmonaco@redhat.com>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95
X-Mimecast-MFC-PROC-ID: oIYKjkBRsMpAf9fqciVAmkGwUhhvJxg3Cj5eic4A44I_1797404335
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true

The libcheck in the feature check uses the hardcoded -lcheck, which
works fine on distros like Fedora but not on Ubuntu.

Dynamically get the correct ldflags using PKG_CONFIG to have the check
succeed also on Ubuntu and other Debian derivatives.

Reported-by: Steven Rostedt <rostedt@goodmis.org>
Closes: https://lore.kernel.org/lkml/20261211102346.6101d5ae@gandalf.local.home
Tested-by: Steven Rostedt <rostedt@goodmis.org>
Fixes: 153e211fc74a ("tools/build: Add feature test for libcheck")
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

