Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797382701;
	b=zPNlEYl9aS/jsjbIa3o6w8oJXr2lv3jw3Kxmx1gp9DJC8+LzlWwhorXjPES24mNfzWsx
	 3ylWQtpaGiwbyMjD0SE/e1+HrTnGzxNzpEO1/8xrK+DFX1kcQbRLMIV+gAKBgIZdl4L9H
	 ukF3uCTujn+OqasNQBH7QH99VzQ2jSk8lBXkoQnW0hbzLkd2V9S7KWeUBUzzhX6B4Pwjp
	 kmkz5jTQipLQWlkwX9fweefFt7KHkvu13rMsbFZ9tSJxoHwWcxqomZKtihTeR/PWsQ5lt
	 opMseCwRPmYZg++46kkP2FqrViSN68eGH5ajKkB3ZM6S+yUlLdQfTn9m8mfh++c2BXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797382701;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=4LVIJgCgKWIM5iO8MsiEIGTFpeFQt7coORpLGVohm6U=;
	b=AkvIyOhTaNx92zsAcqb9wztTMzVNlkDN/pwuC9aY04dOjdzuqhzP6JlQAXTVm+YMIqPW
	 xAvpI2O36BGOzU/Zu/uC2iOZgtn2mZy2Ad9MxRvlQYCLC7sJg4jMwc/0PGFQaRympJwIz
	 tsdZevcwIZCakxLibQoKs+sakqUce5QO9HAM8pVhf1IT6TtTJBy0JgEL8xYn+VqS2gu1l
	 clkBr5zobh6ygIyQ0rd5ad7g6SksGAzJ2wg23CpU0Q6j0ooYJ2Kk1eSd7NY0EFJEEXNKa
	 MDNPoMgLoVU+aywExp/uDU5bQTR+2PnmvMD/1IrtAizXjrJanNtv2h1LV2Z9LxQQPpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HKkeEwmf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDD95606A32D
	for <linux-iio@vger.kernel.org>; Wed, 16 Dec 2026 00:58:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HKkeEwmf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CD511F01566;
	Wed, 16 Dec 2026 00:58:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797382701;
	bh=4LVIJgCgKWIM5iO8MsiEIGTFpeFQt7coORpLGVohm6U=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=HKkeEwmfcpdRW7wFcY2G5m/BwzovuhdXKPA+Rqy2fYR8qw0UoZw/giJ8CuZNnllgW
	 2LiW01f1XoTxGWYV1I1oyz+A1BXPyKNdiZX43rnrcRUBtcv9XFBHUpKnw6Jm7s29w1
	 o2deBKrF1Eq03MsMFAxT6YxF0JDV2nG+Ryxbb6MZlaEzq5rx7bG/RmKdlm8sgmdWtv
	 29Mb5QAiC637cW1CzWkkKhgzhJpQcNDDn8bm+ggEe3dV69R8IFSfIscm365kbiD/da
	 xODUYm33B/2ofEU7UkQLTRCDElDu/qcfrs6phg1KllQODsfN1Gc0LCz19th9zBS6+c
	 6kDuoc0hPAV0A==
Date: Wed, 16 Dec 2026 00:58:17 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: "Kurt Borja" <kuurtb@gmail.com>
Cc: "David Lechner (TI)" <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, "Andy Shevchenko" <andy@kernel.org>,
 <linux-iio@vger.kernel.org>
Subject: Re: [PATCH] iio: adc: ti-ads1018: use sampling_frequency for direct
 reads
Message-ID: <20261216005817.0523e555@jic23-hlaptop>
In-Reply-To: <DNKVMQS72YY1.DF5WYMG2OBXD@gmail.com>
References: <20261209-ti-ads1018-single-shot-samp-freq-v1-1-807334b481d8@baylibre.com>
	<DNKVMQS72YY1.DF5WYMG2OBXD@gmail.com>
X-Mailer: Claws Mail 4.4.1 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon, 14 Dec 2026 21:23:49 -0300
"Kurt Borja" <kuurtb@gmail.com> wrote:

> Hi David,
> 
> On Wed Dec 9, 2026 at 6:23 PM -03, David Lechner (TI) wrote:
> > Use the data rate of the channel for single-shot conversions.
> >
> > Previously, direct reads of in_*_raw always converted at the fastest data
> > rate of the chip and ignored the per-channel sampling_frequency attribute,
> > which only took effect for buffered reads.
> >
> > On these delta-sigma ADCs the data rate sets how much the modulator output
> > is averaged, so ignoring it makes direct reads noisier than requested. On
> > an ADS1118 using the +/-0.256 V range with both inputs tied to GND and
> > sampling_frequency at the default 128 SPS, direct reads had 24.0 uVrms of
> > noise. With this change, they have 3.9 uVrms, the same as a buffered
> > capture at 128 SPS.  
> 
> Thanks! This makes a lot of sense.
> 
> >
> > The conversion delay was the delay of the first SPI transfer, in
> > microseconds. At 8 and 16 SPS the delay is 142858 and 71429 us, which
> > does not fit in the u16 value field of struct spi_delay and would wrap to
> > a much shorter delay. This could be made to work by chaining several
> > delays, but that would make the code more complex. Instead, split the
> > operation into a config write and a data read with fsleep() in between.
> >
> > On ADS1118, direct reads at the default 128 SPS now take about 9 ms
> > instead of about 1.3 ms. Setting sampling_frequency to the maximum
> > restores the old speed.
> >
> > Fixes: bf0bba486b5b ("iio: adc: Add ti-ads1018 driver")
> > Signed-off-by: David Lechner (TI) <dlechner@baylibre.com>  
> 
> Reviewed-by: Kurt Borja <kuurtb@gmail.com>

Added.

Thanks,

Jonathan
