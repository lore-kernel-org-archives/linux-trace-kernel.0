Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432249;
	b=BloQxybRUmyceUzOGrHTt2U5rRAefu5IU4MnM88y/KBTQSx/I+sGBIfs5v2qnkyJy/+k
	 G+97gCKur3Fc8Cf4Xgy7p2rmU9MVgxsPENZc0MifEMpaofW6euCFZ5kjEJt0zkE5H3n9u
	 XQ3e0IUQJMBo3wgt68spj27ccb2Qdin06SudtSYhV6QISE175BtKN/IIYyD9cxnUhPbgM
	 N9wsXRK/kwi4uEUePfs0UnPVHODs6I5sINtvcw/Obll+N230NhkNHocbmsLkUiERayEM4
	 eqBIaRPDybloYHBea0a4vfYmi/CJLkOltma7FrZ091bvXxuG5hh0NO0kpMOHqZdnNng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432249;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:X-Scanned-By:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Transfer-Encoding;
	bh=WL5W3XUs72/qR0RRH5748mLL3nbW/qx8Cd8QqGVBfww=;
	b=b/lepOlxAkHjat/DHKmhs1b6e09wtDdloNfvDocuWLYTbtN5A2SgbjH2quGuHMSa+paN
	 q9A/jR0lZ3Qj6+7/0R3r3fnglzBrSR1uI38U9Yrk4CNRFrD+deMDNiGufB3fSD07yGMND
	 k6+c8iCDNyuYFWJHpEzUi4r3ZaoIP3yRXlxuZLPMXsdJ/nbCpG6OPvdkX+3Ye1YjFGckW
	 scecuYELdZjUW5SNN8kYUO8SvHuVf5OsZfizlU6aR5aFkAXqBa978p8eozX3JOk0ckPED
	 SBxn5G+MF/Yg+aWkmAczg5MZWZXhX1gXGfigTT9Ra9K6ab5LwQ68blJfU85gkvcHLKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=TbHUP9Z0;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2218A606A321
	for <linux-trace-kernel@vger.kernel.org>; Wed, 16 Dec 2026 14:44:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2218A606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=TbHUP9Z0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797432248;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=WL5W3XUs72/qR0RRH5748mLL3nbW/qx8Cd8QqGVBfww=;
	b=TbHUP9Z0S0Pxk6FDM/u0AKF9GjB1h4oBsjXZSjIat7vaJ3yRtJesxNWP1wwolrLo39pGxH
	q6ntglrDVWYeqJ+9HcLz7lQJFNzpCtytrwGKd1HIwvnQuuZ7TWWwDw1dfOS95G8cY6DD9b
	mhlnmVlk6Pcw4e+Irk52boeJQln4rtE=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-686-1-GlNVQpPlyW2mHfV1tgSA-1; Wed,
 16 Dec 2026 14:44:03 +0000
X-MC-Unique: 1-GlNVQpPlyW2mHfV1tgSA-1
X-Mimecast-MFC-AGG-ID: 1-GlNVQpPlyW2mHfV1tgSA_1797432241
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 3ACB41800476;
	Wed, 16 Dec 2026 14:44:01 +0000 (UTC)
Received: from tglozar-thinkpadt14gen5.tpbc.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id F33F2180047A;
	Wed, 16 Dec 2026 14:43:57 +0000 (UTC)
From: Tomas Glozar <tglozar@redhat.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Tomas Glozar <tglozar@redhat.com>,
	Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	John Kacur <jkacur@redhat.com>,
	Luis Goncalves <lgoncalv@redhat.com>,
	Crystal Wood <crwood@redhat.com>,
	Costa Shulyupin <costa.shul@redhat.com>,
	Wander Lairson Costa <wander@redhat.com>,
	linux-trace-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org
Subject: [PATCH 0/4] Documentation/rtla: Improve structure and expand content
Date: Wed, 16 Dec 2026 15:41:35 +0100
Message-ID: <20261216144139.352716-1-tglozar@redhat.com>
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
X-Mimecast-MFC-PROC-ID: DGTWCyiKYnyjBbw_M9fCFFoT202T7cYHOO6CdhoxzJI_1797432241
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The rtla documentation, which is used to produce rtla manpages, has
structural issues that make it hard to read, especially for new users.

This patchset re-organizes and extends it to address three problems:

- Information is concentrated in mode-level manpages
  (rtla-osnoise-top(1), rtla-timerlat-hist(1), ...); on the other hand,
  rtla(1) has almost no information, only references to other manpages.

- The description of the tools (hwnoise, osnoise, timerlat) are not
  detailed enough to allow the user to understand what is measured by
  the tools; one needs to read the low-level osnoise and timerlat tracer
  documentation for that, and these are too complex for a new user to
  comprehend.

- Examples are located at the bottom of the page, after an exhaustive
  option reference.

The suggestion to improve the documentation came from Steven Rostedt,
as well as the original idea of the timerlat diagram featured in the
re-worked rtla-timerlat(1) manpage, which is based on a diagram
presented at the LPC 2026 RT Microconference [1].

[1] https://youtu.be/oA0cGsboxok?si=JG42hVdDlgFu6-BX&t=616

Tomas Glozar (4):
  Documentation/rtla: Expand main rtla manpage
  Documentation/rtla: Reorganize and expand tool manpages
  Documentation/rtla: Move example section before options
  Documentation/rtla: Standardize and update timerlat examples

 .../tools/rtla/common_osnoise_description.txt | 10 +---
 .../rtla/common_timerlat_description.txt      | 20 +------
 Documentation/tools/rtla/rtla-hwnoise.rst     | 23 +++++---
 .../tools/rtla/rtla-osnoise-hist.rst          | 17 +++---
 Documentation/tools/rtla/rtla-osnoise-top.rst | 25 ++++----
 Documentation/tools/rtla/rtla-osnoise.rst     | 40 +++++++++----
 .../tools/rtla/rtla-timerlat-hist.rst         | 26 ++++-----
 .../tools/rtla/rtla-timerlat-top.rst          | 40 ++++++-------
 Documentation/tools/rtla/rtla-timerlat.rst    | 57 ++++++++++++++++++-
 Documentation/tools/rtla/rtla.rst             | 50 ++++++++++++----
 10 files changed, 198 insertions(+), 110 deletions(-)

-- 
2.56.1

