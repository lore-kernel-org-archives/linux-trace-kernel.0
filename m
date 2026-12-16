Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797404337;
	b=T/nRtTM15Z3ZcYDXyBSUoUuuLg2LvpPJngL3q9nnc5TCdkUv/u8GSjxIzYnj2dB9zgEz
	 J7jsI0FivzWcCu/1YDerNaSCDhYGuLXe5of5hfZEg+cMxnXktYaCMpu6tmG0CAwcg7R2/
	 VOrl7bnV3iBbQ2DSBvxm2iwkrjQLPgwHjKZJj3kUTB4dHidqj1SfgW0a61aLyKVUaB0WK
	 gOPs4QCyIHMlsw5+cDYPVb5SvQ9FVkysN4pjQtiRb5rtNSUPNRCety1o3/IeiqAFJWNlG
	 grClFBHrJnheL1OzYyQgz6bxcyHYeJpnQ+c/7xaPjFBfpeOQstRED+ZYIViKcJcYLVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797404337;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:X-Scanned-By:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Transfer-Encoding:content-type;
	bh=TSfQ723/Av1zTmMbG/nO5HLkmR9+MMTjrhOQPPeQ7+4=;
	b=gtoikLYssgYii124sqqOfXeqpxsikqtE1E9Z+SKB0zNvq0sr7qZzmZayemyWHXjFbm9s
	 /ytneJwcExIC7UKH8iEW6XJFoms5qv5WMttxl+pW5h8SNWQK3xcgoBev6eraJnVjRRkh1
	 Jw6nhZ8THNaU3Cz5T72Gy8XttpRHze/fbC0UCCvXJEScFGlK7y5r8Ebn08zCGB3Oms2Sw
	 9jlUIVCQgU9QLEvogOji2tjX701qxTvb42cb2aB8HSNPNwL+vBlNl3EK0gaebS8JEDVMV
	 24Iv79U/R6pzeqifCiuDuqrSan1GHza1djWuK+pb7vd+NydV6qptz2LQfievBO3S3Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eyO8q+Wb;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 735E0606A31D
	for <linux-trace-kernel@vger.kernel.org>; Wed, 16 Dec 2026 06:58:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 735E0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eyO8q+Wb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797404335;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=TSfQ723/Av1zTmMbG/nO5HLkmR9+MMTjrhOQPPeQ7+4=;
	b=eyO8q+Wb0GlKI4ulKPufVC5EcrFUFJkSR7CjWHIQGa07tVzBjQoK6l92awB9MwFMFdxgi1
	Zz3HKbIC/91sDsikknR69dxRnsDdumanHPbS21eAqcbFQxgP2e/CzvqeCudYeFhFFRMR2V
	YZan7Y0MveUJD+cg45yr63pJJ3FO9c8=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-592-rKocikYJPFiEGWZSs8GhKQ-1; Wed,
 16 Dec 2026 06:58:53 +0000
X-MC-Unique: rKocikYJPFiEGWZSs8GhKQ-1
X-Mimecast-MFC-AGG-ID: rKocikYJPFiEGWZSs8GhKQ_1797404332
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id DCEE21800488;
	Wed, 16 Dec 2026 06:58:51 +0000 (UTC)
Received: from gmonaco-thinkpadt14gen3.rmtit.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 0991F420;
	Wed, 16 Dec 2026 06:58:49 +0000 (UTC)
From: Gabriele Monaco <gmonaco@redhat.com>
To: linux-kernel@vger.kernel.org,
	Tomas Glozar <tglozar@redhat.com>,
	Steven Rostedt <rostedt@goodmis.org>
Cc: Gabriele Monaco <gmonaco@redhat.com>,
	linux-trace-kernel@vger.kernel.org
Subject: [PATCH v2 0/2] tests/rtla: Fix unit tests build on Debian derivatives
Date: Wed, 16 Dec 2026 07:58:10 +0100
Message-ID: <20261216065809.74085-4-gmonaco@redhat.com>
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
X-Mimecast-MFC-PROC-ID: 0ULtwB53g2RsQsgSQwqc-Iq7vv1aysGCZr0t65lq9kw_1797404332
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true

Steve reported that rtla unit tests don't build on Debian although check
is installed, this is because the build system assumes -lcheck is enough
to build, which oddly isn't on Debian.

Changes since V1 [1]:
* Add the ldflags/cflags target-local to avoid them in the rtla build

[1] - https://lore.kernel.org/lkml/20261215153748.520313-1-gmonaco@redhat.com

To: Tomas Glozar <tglozar@redhat.com>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: linux-trace-kernel@vger.kernel.org

Gabriele Monaco (2):
  tools/build: Fix ldflags check for libcheck
  rtla/tests: Fix ldflags for unit tests

 tools/build/Makefile.feature                | 2 --
 tools/build/feature/Makefile                | 2 +-
 tools/tracing/rtla/tests/unit/Makefile.unit | 5 ++++-
 3 files changed, 5 insertions(+), 4 deletions(-)


base-commit: 07aa4b02beee4a457f4d96b3a26d1a51faa2538f
-- 
2.56.1

