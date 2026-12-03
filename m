Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796304790;
	b=tdZGZeqkUgeC996yHF2GEqR+/B44f69JAg8RNrY1ChGhiYZyI6bpNAFdwIwEk785ITSS
	 GCS+kZp0rtyaqm1KNffPU5Q1z7sJmxULIdqw1BTaoM87kAccjfcsmClt5VS8273YUgIN8
	 Qk2v/1v1hHWlTm/tWEPSTvudi+8+Gy5h1IiH+swz1ruxmrF/YWbMKV3nqyQ+nMse/p/Ow
	 WHB3mQ+XrdLnPo7y57K7E9BQgO7ULjycdf/5qUW410/9JSqUb5je75Mz4sB524lCSAZY1
	 v24BZNeZAuJSM2P8lX17gNEUj4OxCU6MY4jTvKR8KicWc/a5VjBAse4VH4cZ86Qw8QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796304790;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Stat-Signature:X-Spam-Status:
	 X-Rspamd-Server:X-Rspamd-Queue-Id:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=nAyjIsqn25sOnLsaaNBzTrtS2kSGf3T/0m9TcGbN5iY=;
	b=EDKyYyXUZ88xazQIRcQZ9sGKBWP9IxfiX++LsqZd1vyonCuai1J0h0NomzqFWmaCsmTI
	 2oKFsBTm5M+Hc5B1DC6ZIAjEOu3bvkwNGnDl+s0Z+0AoxhnHYKZngid9DySGIA/OiNz6O
	 wRMpOHcQGVrPAqculXKW/2yuOMp4JWuwboOu1vEXqWU2PZ7wgMhSfJYg6NT26Tp7TNg8V
	 8swzSc7k7jsxAv7xDuGtM5Kkva87JMsbUBlCSaFRzU9K3bvRYBBirD7tZtfIwM4kag10G
	 6hGJk1TW8yDvyv63uubRswQKZBG49edJDEwW6cAxbJ3llNorIIn0Q4uuQyX5EOihx3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=LgVkMlww;
	arc=none smtp.remote-ip=216.40.44.15
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44C54606A322;
	Thu,  3 Dec 2026 13:33:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44C54606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=LgVkMlww
Received: from omf08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id E29C61A0674;
	Thu,  3 Dec 2026 13:33:02 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf08.hostedemail.com (Postfix) with ESMTPA id 18EEA20025;
	Thu,  3 Dec 2026 13:33:01 +0000 (UTC)
Date: Thu, 3 Dec 2026 08:33:00 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Jaewon Jung <jaewon8868@gmail.com>
Cc: Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers
 <mathieu.desnoyers@efficios.com>, linux-kernel@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH] tracing: Make event_enable_count_probe() count atomic
Message-ID: <20261203083300.7c042643@gandalf.local.home>
In-Reply-To: <20261203045851.2243395-1-jaewon8868@gmail.com>
References: <20261203025249.2117813-1-jaewon8868@gmail.com>
	<20261203045851.2243395-1-jaewon8868@gmail.com>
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
X-Stat-Signature: jy7jfj6px3a7y9d1b4nqkhf8tidpziri
X-Rspamd-Server: rspamout01
X-Rspamd-Queue-Id: 18EEA20025
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1/Fb2DCCE6Uaux0y05owFsyFlgga/jlm0A=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=nAyjIsqn25sOnLsaaNBzTrtS2kSGf3T/0m9TcGbN5iY=; b=LgVkMlww7caI3QdkD+Ek2hWvWeyyZ5K2R/A47nCFaZcPCM5E20qG2jk6jLk2/Wksme14eGr4ffGSsCSwF4hYKFsYw7wgaxy4t7JPUYAGAzIde402Mt7G8f9Q3Yf0JVBKSb9rSI5WOnLGjf43s/fkmb2mVjyrbyDti2oQ9+UaxkI=
X-HE-Tag: 1796304780-879694
X-HE-Meta: U2FsdGVkX19vwuKA95KKuiiH6M0dE1UucuGXP5t77YDNHm8Nz8RCfx4/+GkH8w0ws3WqCqHeyko9FZK8MYbMudqY2zeS/pEZ64o+hcdiAA9sb0BxLb+rjWCMj1sBRbw3ce05j/+KtHizkVwRsVhI8uyq6drdVneh+DdlPwgtokqeRoqIKaLINmNc7FNfzemQ6Ubk9gl6MQ0qEJYdVfwnVqXuRUD/b5Ju1frhRmLpL/XefPEhMgBnw5+c6nzhtgmrjtN+cuVgz+QHjVwp4xG4TqVTFWQ9mL1mLrWhKc+833FrDgQOu1PjyyNImXxvQyjqaaaj7buKszGzNpYi/OD/KxgWmzJJk2MO

On Thu,  3 Dec 2026 13:58:44 +0900
Jaewon Jung <jaewon8868@gmail.com> wrote:

> Concurrent callbacks race on the plain count read and decrement.  This can
> lose updates or turn 0 into -1 (unlimited).  Use atomic_long_t and cmpxchg
> for the decrement.

I'm curious, do you actually use this feature. It's been something I've
been wanting to deprecate.

-- Steve
