Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796157067;
	b=bV2MpmmdxOScZzgjSEIiAEYPtUWaV/sk9deEQRKv/afsJxe0dZ+99KZetvuiGzZvXna/
	 96INJRi+C0jyiR41i9sqnqy6bKAvLsh62ImEhT0F73RqL5FpOBLSrLHw9LvHkfhtrURBK
	 Vprw83DTLV4YCed04z+TJ3p/HoWYCh5wc/gzk8O8CDNim3aBnzjDk4ljFXtELlYmgSor1
	 t9jJz3YcQlo1rVyRtEcYpkOylvlCB6E0S68l8pSAgf89wcqtFbgaXXFCvULRvvKT2rSf6
	 GAalNbfXAAYHg5/CGYyynQG4Un+3JrUbcKgiud3w8btBaIGX/vrQRMvRf5fb2Z5ha2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796157067;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Stat-Signature:X-Spam-Status:
	 X-Rspamd-Server:X-Rspamd-Queue-Id:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=60mspwL0xluomcwGcBRdO1MT8PK3+QtT6g0vBtTGEGE=;
	b=bubwDZI5VMTt9MpZuAy8zM3F++ferIV+9CR3SGP8t1WxeFWoVZyfprCxwlb1dbWAhAGL
	 ZCSIcHr2j13XKs4FasqnCUJjsBax3hvwA7XO1mVdVcj2z06bmPfvFXLAL8j3aUrqgSetV
	 p6487kEDgcdFJ0z0HJubFVzs/Tb/rmZLHgOCQM5VBGWuQN2EyLeifHr2dOQBXpuTJCIG8
	 AM3PbdGr/KPI52A2E2QjQf188zvYg8AB4keJbjucXjAnZbiTycJIhAaCQlfmJ8bjYT4nz
	 atG3AFQJAOh4gNuCVIskpJveWuF4kZp5vX/xn3hSsbi9fKoJwgMRSj6+7pEd+34KIMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=xHshdCha;
	arc=none smtp.remote-ip=216.40.44.13
Received: from relay.hostedemail.com (smtprelay0013.hostedemail.com [216.40.44.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9007F606A31A;
	Tue,  1 Dec 2026 20:31:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9007F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=xHshdCha
Received: from omf04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id DF30041041;
	Tue,  1 Dec 2026 20:30:57 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf04.hostedemail.com (Postfix) with ESMTPA id C62D820027;
	Tue,  1 Dec 2026 20:30:55 +0000 (UTC)
Date: Tue, 1 Dec 2026 15:30:54 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Vincent Donnefort <vdonnefort@google.com>
Cc: mhiramat@kernel.org, linux-trace-kernel@vger.kernel.org,
 mathieu.desnoyers@efficios.com, kernel-team@android.com,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v9 00/21] tracing/remotes: Add printk, dump_on_panic and
 boot parameters
Message-ID: <20261201153054.0d4089ff@gandalf.local.home>
In-Reply-To: <aw2VWByW1hJel7MC@google.com>
References: <20261124152845.2233401-1-vdonnefort@google.com>
	<20261125160106.01c468e2@gandalf.local.home>
	<awiSEPZdfQog3o-k@google.com>
	<aw2VWByW1hJel7MC@google.com>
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
X-Stat-Signature: 556gr1rai16dq8ma94i43iwgf54o6tc1
X-Rspamd-Server: rspamout01
X-Rspamd-Queue-Id: C62D820027
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1+2FoqJqBE+071MQxhdCc3OUcbHiHIP5VQ=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=60mspwL0xluomcwGcBRdO1MT8PK3+QtT6g0vBtTGEGE=; b=xHshdChaBL+Nj6P64yBjnNDdx4Nc9ZI7ptINAouPVp6TAUWZyHhFaZtJIpQ8b6R58gxNa0vG4K51BNvJfZDIkkcFb45XtBIq7wEWyXP9qRutOJjR06+B/vadNQJOb73Uuhyhrip24+3k+BZaYEZq1YRzzExMqDYjsWR7nK0ic1I=
X-HE-Tag: 1796157055-289809
X-HE-Meta: U2FsdGVkX1+55J6PF+6eMH32FW91NsUDKBGCD0AA0XUAt6psfH/zKOnteYktuRxpOcal1ls/fr4M3w7zV0JFYlQxWkAYH2vSoeNCjhdSfWnbb3g9xWR0mqs7FO2qIhF7d/8teAX9UAQLSdzEWQXwP6oZ0Dq+yAKw3cSyrt2ArOWkTyyOlmkQbPRUiHdE4xc/WIGE+UBasJGtUVvbsAsZneD4Yk+pgpU8ac4SkD+J8G+aLHEIScibt4eU4rOxFpQY3qU92q/F4wVI9YRxoZafWGvEv3KItlUX/JfJWlFvfL9HdVJBCtKha1txbfEE2s96l0B2Mc5/hRTz4rV6+vIwp0Smf72s12t8tfNM48L4klzEB0R0V8dIbA==

On Mon, 30 Nov 2026 15:25:12 +0000
Vincent Donnefort <vdonnefort@google.com> wrote:

> I have sent the fixes separately [1]
> 
> [1] lore.kernel.org/all/20261130152335.2304881-1-vdonnefort@google.com/

Thanks, but after looking at the entire series, I changed my mind ;-)

The series looks fine to me. I think this should be your first test of
putting together a pull request.

I have a few patches in my ring-buffer queue that I'm going to start
running my tests on, and when they finish, I'll push it to the
ring-buffer/for-next branch. Then you can base this series off of that for
your own pull request.

Thanks,

-- Steve
