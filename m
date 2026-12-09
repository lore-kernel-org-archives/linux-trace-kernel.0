Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841710;
	b=SL7fLrX+mPc2PjNxM0DgJV3gJ0Nt1v9pW/tEbzBHg1XkSL96AfMDd/2L1PNvtSBS/W6L
	 IvS+gt6c7p7dhsQA6VxYoVTpc/DhdXS2gNB5nBQDOIol2x7jLrVeSeVj3ijMHRV8MAdhG
	 7WwJ7CqScTJ86AWphdqTilIezvanWR4QfkNWz7aAuZFG1xo6NZUJAeY5BL4ES3F5EptCl
	 hgrDmrnX23pUkQ0JLs4NwNsCbED1Wvib2D6Yw2RCYIodOaWkIATU3fprXBgWoB4cNzkKN
	 Tm5t7LCtiOjcSmJy9szLbFXZ5lMXsBgrTlvOoZnSB5LcEGE4KkVe3ZOlTbAK1o4n6aQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841710;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:X-Scanned-By:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Transfer-Encoding:content-type;
	bh=+j1KI02i4P2LgYahQ0hA9a31LWoXR11idmWz1Te5dlM=;
	b=5GdfZjjXDi3SuuubtPc98N3kVNs/Abpk7tIjDCVFYggjqEazgXBnY4tDTrHbSS8X+Qii
	 mVrNAbP4dAeWNL6JstAEaP0aAYsWBMbzmg1LYjqLMDQMacPZmpsFSJWLduz1lDVy3AjNj
	 +18O0T6Etu+BkRXf4q/iRiq0X93Dxc7V9Py8p7sf6ypOJ/cIiubhwdcXRDzjpRsNCTIb1
	 a5gu053VJvQmnYU7ymOJaWHOwakVyuvlouYKThL1bm8yanqj4IUx3uHvAwXvqk2tXvFr+
	 S6fAAQlC5OUu3HJl92YZ6Ts7I2tM2TGD19/F347VHYNEpAKnZP0BDM2kW0YKM5oDnUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JZS9Q67U;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DF84606A31D
	for <linux-trace-kernel@vger.kernel.org>; Wed,  9 Dec 2026 18:41:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DF84606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JZS9Q67U
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796841709;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=+j1KI02i4P2LgYahQ0hA9a31LWoXR11idmWz1Te5dlM=;
	b=JZS9Q67Ub2NpFudbSZvQ8SxrulHKVPaWfpzVp3ppXFXm0ylOE6X22Ag1248rqWj8oHn2QN
	JaJeDWGgt+DSENlHw8w0sCcQblYjBurG17oGa8KyQxKCaFQ54YIfjD44TKOIFchRGhzRLP
	EeHbZ6YqWzVr9xEA7an/Ow1TVb7ORrE=
X-MC-Rep: binary re single
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-655-oTmt3kkgOaWTUeAnRbhNaw-1; Wed,
 9 Dec 2026 18:41:44 +0000
X-MC-Unique: oTmt3kkgOaWTUeAnRbhNaw-1
X-Mimecast-MFC-AGG-ID: oTmt3kkgOaWTUeAnRbhNaw_1796841702
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 43BCE1965632;
	Wed,  9 Dec 2026 18:41:41 +0000 (UTC)
Received: from deparker-thinkpadp1gen2.rmtusca.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id CB898BAD;
	Wed,  9 Dec 2026 18:41:36 +0000 (UTC)
From: Derek Parker <deparker@redhat.com>
To: bpf@vger.kernel.org
Cc: dave.hansen@intel.com,
	peterz@infradead.org,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	x86@kernel.org,
	mhiramat@kernel.org,
	oleg@redhat.com,
	rostedt@goodmis.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [RFC PATCH bpf-next 0/5] bpf: Read user floating-point registers from uprobes
Date: Wed,  9 Dec 2026 10:41:35 -0800
Message-ID: <20261209184135.2495101-1-deparker@redhat.com>
In-Reply-To: <20261208213000.2441599-1-deparker@redhat.com>
References: <20261208213000.2441599-1-deparker@redhat.com>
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
X-Mimecast-MFC-PROC-ID: Z4ne0DNqUE1u-3uEMFk2BzhB-ICymmaquDbj1bWo62Q_1796841702
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true

Hey all,

Apologies again for sending this patch series through, it was a much
earlier draft that should not have been sent out and isn't
representative of what the final series was meant to look like. To
close out this thread, I have sent the final series I meant to ship:

  https://lore.kernel.org/bpf/20261209182601.2492487-1-deparker@redhat.com/

This series should be considered abandoned and superseded by the
linked series. Sorry again for the noise here.

Thanks,
Derek

