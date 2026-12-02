Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796229248;
	b=WR2upd3Ar+KeNwkwIkF+/1cR+I3PzBj/Yh6c/DjhpPlQuEPx6rSRtxuzl8sGgFqIoxGU
	 C2n4NfEQQAZIrWixG8oDbiu9V/WOk5aeJbOtKYPkhr2FxwTvtGBK9L2gw3kD3fFhWJ9A9
	 6/CmXKFNJp9fgdA437p/mMC/7EZJtbSX80L0w/uNIlS/fS/yX8GBwjGV7CVsw5B/f56xc
	 II9JEs1u8WCF7hbo9hnCnRoIDzMxakl2r6gAa9SQqu/toS9kGtD0wBWQkQPnQDYFaO8V6
	 6uYMzOKHlKUwaR0AckjSXzrA4NpFHH1QCJ4yYMnhqhtJ1Qhhhck03YRK0/jzGj0g07A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229248;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id:X-Stat-Signature:
	 X-Spam-Status:X-Rspamd-Server:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=jTH+kKJXP/YJGpjMTseZlETtpKWtQxtLjZ8J4sL3b6g=;
	b=I1IXyh3Q+KJWT6k2lPpl1EmUFtJO3utoZJBQsVEqOl/AowhC1jYlScQ7M7IoEqb8aykC
	 tR5oLvOMZ04+YEh36B6Vuz4fJGkl4JZjsblY5BNBdyPrc6fG27hL9noq9ZeD9xAv5htHE
	 ss5bhzxn21Ck0GgyNJN9wQjntuePlqEOkVbcfHOILw0Bsi1KOJwGeoA72GQvh8dWdqBu1
	 End4FmvBP/9jjGCNpKOjzvph33SR3gIBetQUSDeavSnPD2HZ61xyjA+bzqLOoZbCHGtbt
	 OW4DQx8nsR2zJuwywA0k7323rLr47MysFrYHV5Z7K0w9nz5NpPd1CCyISF3x4wwB4ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=ZDWydMHT;
	arc=none smtp.remote-ip=216.40.44.13
Received: from relay.hostedemail.com (smtprelay0013.hostedemail.com [216.40.44.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F18D0606A31A;
	Wed,  2 Dec 2026 16:34:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F18D0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=ZDWydMHT
Received: from omf15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id C3FC0403C7;
	Wed,  2 Dec 2026 16:34:03 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf15.hostedemail.com (Postfix) with ESMTPA id 68EA21A;
	Wed,  2 Dec 2026 16:34:01 +0000 (UTC)
Date: Wed, 2 Dec 2026 11:33:56 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Antoine Tenart <atenart@kernel.org>
Cc: mhiramat@kernel.org, mathieu.desnoyers@efficios.com, vmalik@redhat.com,
 linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
 "Uladzislau Rezki (Sony)" <urezki@gmail.com>
Subject: Re: [PATCH v2] tracing/probes: fix race between probe execution and
 event file removal
Message-ID: <20261202113356.744159fc@gandalf.local.home>
In-Reply-To: <20261202162333.168965-1-atenart@kernel.org>
References: <20261202162333.168965-1-atenart@kernel.org>
X-Mailer: Claws Mail 3.20.0git84 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: 68EA21A
X-Stat-Signature: foeu6mjkmbr36t9x1zf7rxiqs7eb7xi9
X-Rspamd-Server: rspamout03
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1/C2YDeUFpPYwK5+tNoUxfoJWNITMrdOLE=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=jTH+kKJXP/YJGpjMTseZlETtpKWtQxtLjZ8J4sL3b6g=; b=ZDWydMHTiC08+NuEKYZFYGZuQSmE3Yp/KIPBdH9bTmf3dHqtdI6Zu/V1Y2ZRvlqfg88KYP/NwZ/uR1ZikCYXjWQNI0UoqS/VSgJ908bRonqiEwE3tMdCRXoYes+in9TgSOh8XHAtqAFBsfYvLyUdq34D4tNVWMifLYINkWiuMJY=
X-HE-Tag: 1796229241-678985
X-HE-Meta: U2FsdGVkX18tz1Zb7j6nCOIIR5+vjXOnWAusohvgRbEbXHw5zqdA9lIWButm7BnKeItyhUiHVe4xiOLusk4bPWN6nzjWA3yt7+OKfMYTuj6NWApzRL+Y8/mKfnQAFnq7vnFn0PChJmj7bhMzg25twDTdDnTKQPs6h+uVkzQtTwfNlnD/80Pi7PFgj/tPqhhXdSV2XD5nG9DnhTDDW8cLKk0Nz9q7Uhfvcq+IdmNLWqRmitMKQBZy8VhE1Q8mYRg5TXHHaCIAA5LNvHYZIkum/+zntGwf+CNQPyerke1LJmG9pSs3VgZytmfH53YGqo/GtNyBw+sLD9uWor9+nmqLRPzllmQVZdFU

On Wed,  2 Dec 2026 17:23:07 +0100
Antoine Tenart <atenart@kernel.org> wrote:


> Since v1:
> - Do not add back the synchronize_rcu() call and use Steven's suggestion
>   instead (freeing the object after an RCU grace period).

Masami,

If you ack this, I can take this and my patch through the trace/urgent push
I'm working on. Otherwise, you can push this through your branch (if you
have something already brewing) and I'll push my patch through my branch.

-- Steve
