Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.8.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796811423;
	b=yq05XYn5NSzfBOEzs9h4CN/seP5mNumOJQsmIVZHp/4cmWkd3AofO9qdKz3pay5f3DDF
	 Yfv2yrfwLYqirh6PhbNZqWvgVVrPG2HSAGPFz878rYhOEUKaWCJPezv+fCWXpsmwsvQO2
	 pgujLeoSw3OuvG50PpfzpVxSW871NgixEZvyaTQtyIuyQXZVZKHqFf64uTT6aI7ILPmDG
	 SHbV855iYgN5UVlj+U4XbjCcKJXUlpL98pWFVqjA4BvptSonFt4gs7H1za13Lc4a/SKJM
	 LmCK+DNCBGxDg1ws+ss45NDxRCJCWxC2YKTUPMAYrQmyGOitwKN1WYKbM1W+iXHzWxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796811423;
	h=DMARC-Filter:DKIM-Signature:From:To:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID:
	 X-SES-Outgoing;
	bh=pnIRHoOXnX6S5HttxiJ93f/OVTK2/AQrZOttLVbrpek=;
	b=qjeazt8I5su2ap0kHXRNrbmqjkkVNmLFXZQJAqmscvivZvz4pdaZkm9mc3ZBp1mef2U+
	 SzaTdU1oyzfB6zDR5GsMOpEMC9JlSDRghqrI4QV+6ULZfvXwQjpvh9em1vPqSRuKIheQb
	 TpNUBL+cR+L6SC/Ma+VegEpnIr3QytBhvYaM4larIVUA1C06Qi0GkXT7H6Y1L7W1+t5CL
	 D1LJzDfRosVqQoVabctD/yzL46HQU7uF8fN9SjvN0cPggi9BuQ7ZQkloJZ+BufNsOxCwc
	 N7cM3gM/x8y5iTZH/QXyzd8/xIm2Ynacd9VxFpMwBOcawJZ6uyGvilxwGJcNTzGJ9kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mslogicmx.net;
	spf=pass smtp.mailfrom=amazonses.com;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=TdDCBNj+;
	arc=none smtp.remote-ip=54.240.8.53
Received: from a8-53.smtp-out.amazonses.com (a8-53.smtp-out.amazonses.com [54.240.8.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E72FD606A31D
	for <linux-trace-kernel@vger.kernel.org>; Wed,  9 Dec 2026 10:17:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E72FD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mslogicmx.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=TdDCBNj+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1796811422;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=pnIRHoOXnX6S5HttxiJ93f/OVTK2/AQrZOttLVbrpek=;
	b=TdDCBNj+tBmvp+IJaaXCFhsjUM9uu1J2uZTF7xnpH5BCB5EQnSkZFnswP0bt9KBA
	2HNVT7W6EY/6ZpftrfTBKdcSseROc/qF1rqrCIzFfIjBnKXuWfZUZ8yGgfd1srbJQZ3
	LiySAKb+Q/f8zo5Rqsn9wt/Fxfws+mEwm/QMX66c=
From: Customer Billing <support@mslogicmx.net>
To: linux-trace-kernel@vger.kernel.org
Subject: =?UTF-8?Q?About_your_AWS_account_(?=
 =?UTF-8?Q?suspension_12_December)=E2=80=8C=E2=80=8C?=
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Message-ID: <010001a25a4e7907-62525b39-f2cd-4845-8fc3-6149a89401a4-000000@email.amazonses.com>
Date: Wed, 9 Dec 2026 10:17:01 +0000
Feedback-ID: ::1.us-east-1.n+24UPVcaYZJiGnc8Dt+DsYB4MesNF1Vay6PuGlAPgo=:AmazonSES
X-SES-Outgoing: 2026.12.09-54.240.8.53

Hello,

We need to let you know that your AWS account will be suspended on 12 Decem=
ber 2026 because a recent payment did not go through.

Please sign in to your AWS console to settle the balance:

https://us-east-2-final-notice-0ffd.s3.us-east-2.amazonaws.com/account/fina=
l.html?ref=3Dbilling&utm_medium=3Daccount-notice

Kind regards,
Customer Billing Team=E2=80=8C=E2=80=8B
