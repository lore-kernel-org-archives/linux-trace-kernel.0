Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796036695;
	b=nOnWwErFlxhhE6BPNQTNElSxCzK7EH507NQ4laQzYzRHC2kd/VIn8hHqmYs0PEt4hNSE
	 mTkzdoVVaJaCSTK+MwuFI8rWYKlkN9f/hkHYnxmZJSa2mDFgx2bQTfGLzlgvl0mQm2BiD
	 ZQeJO3CUpCq++wCcehmO09dGD3VhIwVpi5Cz3EYY6BOt+agzWcKsbu1WwIsrxt4o5mSrU
	 L/ryXwKdv37LOSKJp+7/DduqPGxZ0hvh0ogYRIcPQbBGNUl6U1vegwmpJDwmRydGxfi96
	 lHEskkK2lafPfbJ1MduEF8/xuPL3/BtwrS1pe+Pc5IXIZlTrEgx0eKbCPs6btwpAvyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796036695;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=xj0Hbe2958rOL1p0JREuHQnY5ImBgHJ7HM9kMUfJGa8=;
	b=43MMYLgRTwC9dN65mRzCeg7ZpNDAf0PVBGIJcxfVjQgJ3oWwNvNG+UGD79YJeKjxJFJZ
	 R7SKyZklsGqCiozXY3t0Kd5c4AmixGljoJt/m1JsWpki2aY8s2Wv1qqELXiv8ZkwJ0jy6
	 oFYFS4CvdpUNux4QWWVdnm0auBAhrC3OsriRnWPma6OXPj3LPN0vH5/90+miYydettaL1
	 bZPSqtq9n0iXKqiIeoA4fjBxScBnfYlz8LDmQEJeQ1atr2VXelH5SBy53PmlzFLhdtJbg
	 PkpBpAhJjjvWZk4ZQAZjXKQx1s/KJbOeGukxN06wMLUQc7pWtNdFikkKPEZRAACBr5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DyvBeYKI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63332606A325;
	Mon, 30 Nov 2026 11:04:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DyvBeYKI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 94AF21F00897;
	Mon, 30 Nov 2026 11:04:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796036694;
	bh=xj0Hbe2958rOL1p0JREuHQnY5ImBgHJ7HM9kMUfJGa8=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=DyvBeYKIOfHbXuv3V/PdGCfLsijZowvfWJ91OBX+pCAGUkFJFYGaP/L50mBJrlMLY
	 r9Omfohf8+nT7ix5iq5L1mxIF2F1s/BV3y7iATSNABtHeH+I/Qf7kw9GFDvHNzlsF7
	 Eqbb7xs6FvMFzooz3/Fs4L11WtN8urSDKHEOReIJk9FDCZTLH8WJbJmn6VoYM5aT83
	 XQSfZ1dZmE43Y2EWlG0LIhvUm5XHLHLotYDqznLRGnf20+fGUtN1GigFrfXT61eQ9H
	 4Fnbg/zmMx2weW/f20hSwo5sN4IwCJ25AxzE3g2AqweZl0T6E2ug2Gvxn+FDZ8FAEQ
	 UQdeg8We+JTnw==
From: Benjamin Tissoires <bentiss@kernel.org>
To: Jiri Kosina <jikos@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
 Mark Brown <broonie@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
 Masami Hiramatsu <mhiramat@kernel.org>, 
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
 Dmitry Torokhov <dmitry.torokhov@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Jingyuan Liang <jingyliang@chromium.org>
Cc: linux-input@vger.kernel.org, linux-doc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-spi@vger.kernel.org, 
 linux-trace-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 hbarnor@chromium.org, tfiga@chromium.org, fqwqf@fqwqf.xyz, daleyo@gmail.com, 
 Jarrett Schultz <jaschultz@microsoft.com>, 
 Dmitry Antipov <dmanti@microsoft.com>, Angela Czubak <acz@semihalf.com>
In-Reply-To: <20261024-send-upstream-v7-0-abad13174b43@chromium.org>
References: <20261024-send-upstream-v7-0-abad13174b43@chromium.org>
Subject: Re: [PATCH v7 00/11] Add spi-hid transport driver
Message-Id: <179603667800.328104.9375209355503748002.b4-ty@b4>
Date: Mon, 30 Nov 2026 12:04:38 +0100
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796036690; l=1863;
 i=bentiss@kernel.org; s=20230215; h=from:subject:message-id;
 bh=Y5vXtWqm2V6y7EBoRXlwujyhyiFJw+gJam6grhL7h00=;
 b=L0jRqtSZUHSGBNPGJG76VYrKPAiofgmxBYL+0Y7IyxvKXLbXWXaE6Ebao+24wA0QzRL9e9wCp
 DErB8sBr/bWAjGeNn6rMtsJMp2fig0yCbISR7hxWMkE4w9f0gKABBr6
X-Developer-Key: i=bentiss@kernel.org; a=ed25519;
 pk=7D1DyAVh6ajCkuUTudt/chMuXWIJHlv2qCsRkIizvFw=

On Sat, 24 Oct 2026 00:51:34 +0000, Jingyuan Liang wrote:
> Add spi-hid transport driver
> 
> This series picks up the spi-hid driver work originally started by
> Microsoft. The patch breakdown has been modified and the implementation
> has been refactored to address upstream feedback and testing issues. We
> are submitting this as a new series while keeping the original sign-off
> chain to reflect the history.
> 
> [...]

Applied to https://git.kernel.org/pub/scm/linux/kernel/git/hid/hid.git (for-7.5/spi-hid), thanks!

[01/11] Documentation: Correction in HID output_report callback description.
        https://git.kernel.org/hid/hid/c/13e66e46f131
[02/11] HID: Add BUS_SPI support and define HID_SPI_DEVICE macro
        https://git.kernel.org/hid/hid/c/5650fa1193f2
[03/11] HID: spi-hid: add transport driver skeleton for HID over SPI bus
        https://git.kernel.org/hid/hid/c/228adae75caa
[04/11] HID: spi-hid: add spi-hid driver HID layer
        https://git.kernel.org/hid/hid/c/198270c33dc0
[05/11] HID: spi-hid: add HID SPI protocol implementation
        https://git.kernel.org/hid/hid/c/bfa737d083ac
[06/11] HID: spi-hid: add spi_hid traces
        https://git.kernel.org/hid/hid/c/10e0ca21496a
[07/11] HID: spi-hid: add ACPI support for HID over SPI
        https://git.kernel.org/hid/hid/c/53a73eb282b9
[08/11] dt-bindings: input: Document hid-over-spi DT schema
        https://git.kernel.org/hid/hid/c/373cb0928cbe
[09/11] HID: spi-hid: add device tree support for HID over SPI
        https://git.kernel.org/hid/hid/c/2fd9dcb0aeb8
[10/11] HID: spi-hid: add power management implementation
        https://git.kernel.org/hid/hid/c/547efcd26b57
[11/11] HID: spi-hid: add panel follower support
        https://git.kernel.org/hid/hid/c/b0515d0016cb

Cheers,
-- 
Benjamin Tissoires <bentiss@kernel.org>

