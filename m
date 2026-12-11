Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.251.234.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796979324;
	b=b77MVNxQFvMJNMDUldMkjyYvsIk0wDcM9jGQbwrtM56HGgzICUsMHhWG7A5Vw2xYmwke
	 yBeVD/irHM3tpygWr83bVoH+cMdSchXGOUXSTyw9A8eVDqgmBcN8kmMBvdkjLxmGRxF/1
	 pbZSY5RVi+8tYt+G1I4gdJodW+UD9e6lUJBkkDFi4kJO9VLV1lD6DCI5Gr2AoeK+RaN4V
	 nrkJ9/Cx34jF6/ZG+HV0zs/C2g9YE9JPWjSAP+xhbrtQbadKfXW5x6JScaoTUw9RhNrk+
	 jz1ROytgE5DRde3OTH50iEw6IwagmUS2jWbtSm8+/gMAVzWwlupuazdJF5aZJnUCMGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979324;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:
	 Feedback-ID:X-SES-Outgoing;
	bh=lYcGBTnvF8PLGwXqaTaS036Gug+kRR7cnnTk7n270A0=;
	b=j1osw9njI2UaAVmSK6D8dPWH6QsI22VztQ68CW01U1hX7w36ogaSkjbwDNbq2O9yL8UF
	 HYctQRWi8oaBKUhfj79GSKFT6wr0sSVc0IzfxcA11rWcwMd53hIfPZ4XMDk2UugNnEjYz
	 A0avtN3Jhp3HjXhKfa+uyA9oRZXI4IYJH4LIXtRy2UsSTtXcHeSqNKjwNbR5hNz5G5+TG
	 NwDHbok1xCo2Yddk+sZbf/OE/7hsYduUIYAcpt2HenkLeWFUT7WlsFXCX9bIvrqREWwjp
	 xzDA+MJOivxS/M5OILBGGsBj30Tpu/pqC1swI+bb1mzgN8Y8UX5a5vM8WUEbaPCCt7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=chinamailservice.com;
	spf=pass smtp.mailfrom=ap-northeast-1.amazonses.com;
	dkim=pass header.d=chinamailservice.com header.i=@chinamailservice.com header.a=rsa-sha256 header.s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n header.b=K1UVVaR+;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=R04C46u+;
	arc=none smtp.remote-ip=23.251.234.3
Received: from e234-3.smtp-out.ap-northeast-1.amazonses.com (e234-3.smtp-out.ap-northeast-1.amazonses.com [23.251.234.3])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59EF0606A698
	for <linux-trace-kernel@vger.kernel.org>; Fri, 11 Dec 2026 08:55:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59EF0606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=chinamailservice.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ap-northeast-1.amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chinamailservice.com header.i=@chinamailservice.com header.a=rsa-sha256 header.s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n header.b=K1UVVaR+;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=R04C46u+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n; d=chinamailservice.com;
	t=1796979323;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date;
	bh=lYcGBTnvF8PLGwXqaTaS036Gug+kRR7cnnTk7n270A0=;
	b=K1UVVaR+xaQb5Y7XRmllycsOXXL9Fhw0gOF2zrwbhRHgYNbtjibk+Q7TQtId1xW2
	kdmjS94a/ps+u9bTHYqwZzCTL/z7UcQEViJ7NWObDZg7+0YQU8cDzEBW1iZuRNCVa6k
	vfyfd/LYupb69pKzFJYMWFlAcGeNR6Cm+/b2KtruH3T28TrGQdyhP0BTgKtP84t8SN8
	1/PwwPPJ88eF9X5zcBiR8C0AcsAS8lXb5N/9Sh5YphkA8p+xmv03hOiai5B3WH1+gMF
	ZsUkwiksSraHQyFk0eBSXyIph3ewlivCn7/vlQ2tE8bXBz3LG28xW3NFluK4wZCaf+q
	NEllhaF4ow==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=zh4gjftm6etwoq6afzugpky45synznly; d=amazonses.com; t=1796979323;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=lYcGBTnvF8PLGwXqaTaS036Gug+kRR7cnnTk7n270A0=;
	b=R04C46u+XnsrIVetSdxzq7qP66e/kqyazsgjzpL+U3XQS3BupyJc70IvSJBbUc7U
	0uiyjRXBRlwv+aKbxpYau9q2QPNgUi6UmvNOw+5MSV1AczAtEtAMu+HpHxXewAePRxf
	HhfrReo+QvHH2nQnjzfAvpm2H97oAtf+63PN9T9A=
From: Customer Care <care@chinamailservice.com>
To: linux-trace-kernel@vger.kernel.org
Subject: =?UTF-8?Q?Scheduled_suspension_of_your_AWS_account=E2=80=8D=E2=80=8C?=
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
Message-ID: <010601a264507079-83565ce0-0876-4871-a08d-c62358d88ff8-000000@ap-northeast-1.amazonses.com>
Date: Fri, 11 Dec 2026 08:55:23 +0000
Feedback-ID: ::1.ap-northeast-1.Ft7eluOYmSKQUkTcnI8PM+9Xat6Asi8qc1bS/8WgUkQ=:AmazonSES
X-SES-Outgoing: 2026.12.11-23.251.234.3

Hello,

An unpaid balance on your AWS account has placed it in the suspension queue=
. The suspension takes effect on 15 December 2026.

Sign in to your AWS console to settle the balance and remove the account fr=
om suspension.

Kind regards,
Customer Care

https://us-east-2-account-notice-4daf.s3.us-east-2.amazonaws.com/account/su=
spension.html
=E2=80=8C=E2=80=8B
