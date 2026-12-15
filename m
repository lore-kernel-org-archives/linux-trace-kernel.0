Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797351764;
	b=rBG/BX/q+Rk5QeCllQwWyWRT7mUpriCoZDQ+N47s68FvKpkA4KNChgc1hNwGIKylIkRb
	 lCDZTq8TKORt69bJIZKZ7bd9F0WBhRN6beJgTJyYrrnhjfy032DSZFAmb4IxLkon+q9Ay
	 HY9Y331OmSNkNGoM4S32m4cks9cKK3+Sl3LBBXMdw3UBcfiK1tUawtDeG9YG2E4MyM75+
	 CwDTz3xoeqoqq9WpRG0efe9bpp9Ei0r8yD31A+6v9OvPI2nChgpKRUKBD/Fse6BO0+8q2
	 /scEJ6TCs3H0DVDujAErocySNs7cOjxEP7yOpDxQDof3e7/1+rrp4Qg2EOnGNvqSLGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797351764;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Stat-Signature:X-Spam-Status:
	 X-Rspamd-Server:X-Rspamd-Queue-Id:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=LLkMJvWLS6MnhcOVZSVe+ESjDbniItRysDCAH3Om1hc=;
	b=mROXJ6SIsHe3Go0yVZWDjwndQJ/ZNTVOomLm/PTAnS+uSHi7WfhJ6iqK4vrVG2KM0WRC
	 9QLn61W01tgxnXcuB+1X5wkc/GRKIzw7yIUOwPcgNzILnvO/iZQtFsOy1Bo2EySunoimM
	 lXtz2CY+sEXxWk2VVm/4HqmKDsT5pGxadKGxC/g41tdw1xvtNY+V/4sw3TKTw4Z9dTpAg
	 K4hvC+qf21JQUO/mSmtaUK1PGWg+lok8vdW1eW3NvqgZzi6BwHNenrSWjulare/a7jIbU
	 w+0orI9CN2Z0t9EdPy3EDGkfaiKDrUjqTADA5Il/3RhqiU4zDr2UOSS/2xw2Z7taPfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=sdsi2Iv1;
	arc=none smtp.remote-ip=216.40.44.15
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38A1E606A31D;
	Tue, 15 Dec 2026 16:22:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38A1E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=sdsi2Iv1
Received: from omf01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id CEC6D1A0E4C;
	Tue, 15 Dec 2026 16:22:41 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf01.hostedemail.com (Postfix) with ESMTPA id 0F0ED6000C;
	Tue, 15 Dec 2026 16:22:39 +0000 (UTC)
Date: Tue, 15 Dec 2026 11:22:38 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Gabriele Monaco <gmonaco@redhat.com>
Cc: linux-kernel@vger.kernel.org, Tomas Glozar <tglozar@redhat.com>,
 linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] tools/build: Fix ldflags check for libcheck
Message-ID: <20261215112238.3c9af28f@gandalf.local.home>
In-Reply-To: <20261215153748.520313-2-gmonaco@redhat.com>
References: <20261215153748.520313-1-gmonaco@redhat.com>
	<20261215153748.520313-2-gmonaco@redhat.com>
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
X-Stat-Signature: r9ycbwa7m44fdapfskrjnb1cu39578nj
X-Rspamd-Server: rspamout02
X-Rspamd-Queue-Id: 0F0ED6000C
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1+fivlhfnZUNVqXOPS29SzVgm3/lZSYtPc=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=LLkMJvWLS6MnhcOVZSVe+ESjDbniItRysDCAH3Om1hc=; b=sdsi2Iv1nuWvxSiS8CGODVb5YjcNTn6S6ckLX8jI7aPz8F5DKal2dBklTb2l0kTqRJrz9VLmNw8TJEoHo+j5yZ5cPUJjxbF6udEMrnlNaSmOQ8bmfgdImR9zfKFVihlReeUzhLkZNrLuMaxmjW8vZpwF/6EdrW4RhvLwYgbWOBI=
X-HE-Tag: 1797351759-357960
X-HE-Meta: U2FsdGVkX19kruaLKhWDhZhh/s3YljN2uKQMUlWKBRntP5E/OJZ3nZrSX62DH/9FlGsdpEZpM/lQVuRKdY/shrHeaAUPTZnsNqzBjMoLG+Ih3NIrlwKsBT3A/neE6Ll4sI1EeN6GvP8Io4T7Wi2TRbwYKH67X0bU25SVRDHRJH7VMnle7PPfWCYsa4aknRkqfLWNdTr80D4YpqKR2FwYjSxzfqwwc+TIXFtx5YImFHLsXirEonp4711huSfjJFM/7so/mDG1Sm2DA3qxch0DqrVs8iV/COZ0zi429atOnkFwTpgdnFD3ppp6yxX0T1nwqslj86KC3MWd5DFoFOZct/jPGZP9bOeA2/raLHfoJbmL9iWiHIvzwmGYtIQsFFkzQK2v1EQIrrSEtZTSPvhhLl16B3qDoYN0pTdDj9+1DNo=

On Tue, 15 Dec 2026 16:37:47 +0100
Gabriele Monaco <gmonaco@redhat.com> wrote:

> The libcheck in the feature check uses the hardcoded -lcheck, which
> works fine on distros like Fedora but not on Ubuntu.
> 
> Dynamically get the correct ldflags using PKG_CONFIG to have the check
> succeed also on Ubuntu and other Debian derivatives.
> 
> Reported-by: Steven Rostedt <rostedt@goodmis.org>

Tested-by: Steven Rostedt <rostedt@goodmis.org>

-- Steve

> Closes: https://lore.kernel.org/lkml/20261211102346.6101d5ae@gandalf.local.home
> Signed-off-by: Gabriele Monaco <gmonaco@redhat.com>
> ---
