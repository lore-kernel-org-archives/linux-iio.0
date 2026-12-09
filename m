Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796816113;
	b=VtA9zzAHgnS4zDuVPilD3nLwbtpEQM4PHPcLb9xohz+zVfieDXGex2xVFpVmlDf7jPkL
	 2ZlUb5gN2XmR6o8d6iR9XJFUoHjGQQq24JWqT2inID4OmHA1CjMK5l4XS4jj8TXoTCXyP
	 F9Ku4QUTKNwmpWsNdXazF0Ek19nHao913rSGfOqiJGTWMvKGpCYSGBCPZbx7bv2koCiLg
	 j218zJz0Fb0MpPfHGPOWJBiZUeukkNFlvcdz6gH7spZ6lF5APadMRJdAcccXmNOceH9QQ
	 jx5yJ9uu7u1+nUejDOyDvKehDgBg27xRA7/k4d6NXWRgHzAv0r9TmH2It0Lj2DHrNMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816113;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=qQEmXVXOGEzpIMbofzje1hQJFMz14WvS6EUTULJ4As8=;
	b=DQ/i11wU7qveWoM+fZgdOYUBT7tqvTeq9/nMQiLVD2f/XZ8FVczXs7bHM837i7+ntNZB
	 od/dwvYYMrBne3yiAuG+Sb3YKkVTt2wImSQlN5vFND3Xp8NkD97IXvCAxsGpBFAbt1bEJ
	 Z8V42ymLSyVeDYM7j66MJiIa/+QtlGJzGNReEMiyF3qWuNOd/SaLQq7JSe8bNS08SU9GT
	 oiLzUZX5Fd5/HqNtpJJ+slAdRkf0iEwV6M/X5husDg93IVb0TStHzXnv9or7w6yTpuScC
	 WYYLhtUjfgxIW6yybLPJaw8VuPNnxljAXOMM+UGL6MivkGLBpVVH6/oxMtFUHeELCoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dB9nXyvc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE778606A31D;
	Wed,  9 Dec 2026 11:35:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dB9nXyvc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E105E1F00936;
	Wed,  9 Dec 2026 11:35:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796816113;
	bh=qQEmXVXOGEzpIMbofzje1hQJFMz14WvS6EUTULJ4As8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dB9nXyvcIiECFOmNyQGZD8WpoH3uiegbX2uieNIe/cekVsHyPN96JftW5FHNtAVzQ
	 OP+sBsc8zc4lcVgwWQ0ZG/k+jXr9+fMR1wW32Wcy4TcUqmbDhmrV0HxzQGKjSs1aW0
	 VzMTCPLPUABd7fldjfEIbBYqRJ5459i2FdRwm5FGx1FTW++q01Scw1ya3g4nh5d6Ea
	 H05SVBNBD1kSuetiCwpKeeRL3C/JrFPqyboOvzidG+r8vjVOeTdXOO5Goli1/bG8yY
	 HaPgMVYt552YxqoUXcPtzxTDF9LTA82on01A32NYtqJz4jG9fChcFDxwG91Jex7P6n
	 5GsJ4kiBtYx4Q==
Date: Wed, 9 Dec 2026 19:35:08 +0800
From: Tzung-Bi Shih <tzungbi@kernel.org>
To: Daniel Balint <dbalint@google.com>
Cc: Jonathan Cameron <jic23@kernel.org>, Lee Jones <lee@kernel.org>,
	Benson Leung <bleung@chromium.org>,
	Guenter Roeck <groeck@chromium.org>,
	Gwendal Grignou <gwendal@chromium.org>, mwojtas@google.com,
	linux-iio@vger.kernel.org, chrome-platform@lists.linux.dev,
	mfd@lists.linux.dev, linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 1/2] iio: adc: add cros_ec_pwrmon driver
Message-ID: <axk87KPkjKPdnHep@tzungbi-laptop>
References: <20261208115556.3427527-1-dbalint@google.com>
 <20261208115556.3427527-2-dbalint@google.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208115556.3427527-2-dbalint@google.com>

On Tue, Dec 08, 2026 at 11:55:55AM +0000, Daniel Balint wrote:
> Add the ChromeOS EC On-Device Power Monitoring (ODPM) driver to read
> onboard power-monitoring ADCs (such as PAC194x) wired through the EC.
> 
> The driver interfaces with the EC via the existing EC_CMD_PWRMON host
> command API and EC_MKBP_EVENT_PWRMON events to start/stop accumulation,
> latch ADC accumulators, and expose cumulative per-rail energy through
> IIO energy channels and a triggered buffer.
> 
> The driver is intentionally buffer-only (no single-shot RAW reads), as
> EC_PWRMON_LATCH snapshots all rails simultaneously into a timestamped
> frame.

The patch looks good to me, but Sashiko raised [1] a few issues worth
addressing:

- [Medium] iio: adc: cros_ec_pwrmon: stale MKBP events corrupt subsequent
  latches
  - I'm not sure there is a good way to prevent delayed MKBP events from
    corrupting subsequent latches given the current protocol.
  - Skipping in cros_ec_pwrmon_notify() when queued_during_suspend is a way
    to handle the suspend/resume case.

- [Medium] iio: adc: cros_ec_pwrmon: PWRMON MKBP events trigger spurious
  wakeups
  - Avoid treating EC_MKBP_EVENT_PWRMON as a wakeup source.

- [Medium] iio: adc: cros_ec_pwrmon: missing PM ops allows latch during
  EC suspend
  - Stop latching during system suspend.

- [Low] iio: adc: cros_ec_pwrmon: timeout race discards complete latch
  snapshot
  - Check received < st->num_channels instead of !ret, in case the last
    event arrives right at the timeout.

[1] https://lore.kernel.org/all/sashiko-outbox-256451@kernel.org
