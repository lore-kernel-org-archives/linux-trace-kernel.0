Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796804208;
	b=ZuuEbQifCGdWw6XpbW9wo9jUyqtZ4hfH456kIIEVOkO/HhMM5WHPnwzkD72JfgMcXkub
	 nWH82P1wGS2uPDETJxDzL4wOGP18hW8LqiomMAJHmDETgn2hqJeDS16K9eeY6xFpOKbae
	 tbcmlHGiEzuuNuRlXUsLrSHH9vhq41HtbVdX3GRa3khaPELCxV+LJmQmQ6phHz6p/J6Za
	 xjWhKfw4QnHyfpCCGBeYJ3B3kdvVrvPpr93upQGzK4nX4B8GnN0WTsIZpj5BXHLiblZd7
	 G9dOuBorsx2lFVWgsGl6AebX57S5HR6RunBP7I2VBxTcpoWkqDkt5KZCWnCotpTdfkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796804208;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=EYR3vSUKkxps9MbQqXnaxlRUnFDN/+uO33EREsTP85o=;
	b=Dgcic7ZadEwLeJCKrWxvCb/XEuwi8b0DEK19C/HQYENj9hubsBAUuPHqlsVQprhXbpgG
	 59+YOpPZrb99f1Pq5zLpLGyc3wJ1tTrlYp3MOaxHD1dsq18mYTgYjwzrs94zDoafcvrZX
	 15HkF2XQKHOrhFTSktL5oyKG4AEKlYje4UQaL8q0flAFQrpCXEhxQjbQ/pEHom9jOyvxP
	 pzHaYTYoN8mU9R3WwfjWD9aTQ6h5+1zhBk2UN45BvtJ3Sftbi/q4PDWvYusX0PpZmNfJG
	 FdC9Z5QkxyyTZOsOX82bU5ZPEtWdjazgVOFH8Zi5/2H/utvhfYsCFy1DcOxMy8/xMJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=oJAhdayp;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=r5cwgs8W;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEA42606A32D;
	Wed,  9 Dec 2026 08:16:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEA42606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=oJAhdayp;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=r5cwgs8W
Date: Wed, 9 Dec 2026 09:16:44 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796804205;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=EYR3vSUKkxps9MbQqXnaxlRUnFDN/+uO33EREsTP85o=;
	b=oJAhdaypP+7rUMdU6X6InGi2bRwEFqEeT/0HGd90ekqcmZ3CccVFopg2+zBquwW0Nr2uO7
	OKurC+aFM11fHOXCyT7NdaBnC1pUsUClTvoDg7pLS0xWdZAFCJSId93f+vwBRitNZ4RLKO
	yP+Dx2Ua2eWrU4+tKM+VbCyjANazOVQ6RzevXMx3AesLnxwdE9O8TJjkBg3OGhL8AtU490
	z0PvFOZ5I1TbuC1OZV80q84OQWmBkI/F457V104kjITk+iMIXgkHoP8BvwIrnHTfR7hpaZ
	nSvNw1YUScIi6q0OhVEuaBf0t7lKrAFXZcNHbs9ge55FrxXo8veYwjmRD0fhBQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796804205;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=EYR3vSUKkxps9MbQqXnaxlRUnFDN/+uO33EREsTP85o=;
	b=r5cwgs8WvEAeWQKCnY2UlF1mcdflYe4g5rSg+oIN4y5jgaBq+rUW5AaM1OorrwW0LcJf4C
	XMkze2vVhnXfUgBw==
From: Thomas =?utf-8?Q?Wei=C3=9Fschuh_=28Schneider_Electric=29?= <thomas.weissschuh@linutronix.de>
To: John Stultz <jstultz@google.com>, Thomas Gleixner <tglx@kernel.org>, 
	Stephen Boyd <sboyd@kernel.org>, Miroslav Lichvar <mlichvar@redhat.com>, 
	Anna-Maria Behnsen <anna-maria@linutronix.de>, Frederic Weisbecker <frederic@kernel.org>, 
	Ingo Molnar <mingo@kernel.org>
Cc: Jan Kiszka <jan.kiszka@siemens.com>, 
	Kieran Bingham <kbingham@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
	Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
	linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH 00/40] hrtimer, timekeeping: clock_nanosleep() and
 hrtimer support for auxiliary clocks
Message-ID: <20261209091135-15e2ec03-c766-45a8-ac47-ecb31917d5eb@linutronix.de>
References: <20261207-auxclock-nanosleep-v1-0-0cd360894879@linutronix.de>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261207-auxclock-nanosleep-v1-0-0cd360894879@linutronix.de>

On Mon, Dec 07, 2026 at 05:10:01PM +0100, Thomas Weißschuh (Schneider Electric) wrote:
> To use auxiliary clocks in application control loops they need to be
> supported by clock_nanosleep(). clock_nanosleep() in turn is backed by
> hrtimers.  Implement CLOCK_AUX support in the hrtimers subsystem and use
> it to implement clock_nanosleep().

FYI: Sashiko found various issues. I am working through those.

https://sashiko.dev/#/patchset/20261207-auxclock-nanosleep-v1-0-0cd360894879@linutronix.de


Thomas
