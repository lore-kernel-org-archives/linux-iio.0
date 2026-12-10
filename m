Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796870374;
	b=y9pvJqWuEfJuk0U5SyOzc61el3FMCWsmK7CNZoZxMwhZsTEVcI4G5nQ3bBQc4EytTfaX
	 MCYlbMLJFeT+JJCtMJ9I48mVeAJnNQKJ5DkkJ0M21rmxLPTmXmd9dAN4doQ7jnKuBI4n5
	 nKqwjbWaL28i8axt/pzApaHuewuYOy4EAnnG4LIJxogJ3XhxMNN33CEdV8Usryy4HcBNh
	 QyMdHQcG2fKn5arEf/Dre8dOzd44Mfag2ivuFuoGDwQCspLMRL10YMGtEvkJtIgfHSgTJ
	 T9km4CgCo59hRzsbL1ehgEmRLI1EcCzcu8utnHMr8Y5VvPgKl87Xq/pX1JyGwIo/mMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796870374;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=b4XcemCxvl9BUPGRmwgniNz/LG5cBzV77XoInD7zzSg=;
	b=LZqqx4SsR/ZWxilqt2hGD4Gc+16k2qJmiczk6Q6nRAIZqRqneS4tO7GDZPBkbx6gMbUb
	 vPGJ4C8xpHStBND/Xo9pVyvn7uywUOOqi8qVKT6CwODBsRmbcZpKRPDGORPluxVMZGMg/
	 xyVLhpgByU8HVAT5zdKe/p25dXLw+j/O6Zxax0nkBeay1InIXjg3oBdmjMBpPUTv0Nq2J
	 /dAyqkYXm/vDe2Y+rNCf/g7rR83tlHdXJI75j0nUeMN+n+4fdEPOwZ9QOC7gTPEsHFpzX
	 w6Di5q7JeGMmdTeWXh4A+1tn7q6fm0cqvszZn5kvJGN5ex/T4559B3dTHLBpAMvgncQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D5OeGAYr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69F55606A31D;
	Thu, 10 Dec 2026 02:39:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D5OeGAYr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E000A1F0092B;
	Thu, 10 Dec 2026 02:39:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796870373;
	bh=b4XcemCxvl9BUPGRmwgniNz/LG5cBzV77XoInD7zzSg=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=D5OeGAYrVpzUQCyzdq4dsEN3/sGz6IpwqPDmI6h2IIXcUSMfMRr1Gb1FHVsino+8N
	 p5L71O8GL7pnoMfg7w8WXz0cJ3W+ElU0YE3MD3nonQCxU2g7OliWMbS24C4KnhSc8n
	 MbjJVEOJBM5MqgTOMXY3q2x9un0jca78Szmmk4+zV3XiwHDfcqSfSMIuiiTixhHAhX
	 f2E1rDTA4w2JH+jDLkKyQRTzYDykVAyHFIFmA67AUy9fyeOrdbzY0wH6XT7Dxb/IRc
	 n0wv8XLjdj0c9X3FMt27LpWhswatuCiF52HBBgULi68gHNVccIQubzIvghaSHbmBNz
	 vND7jfX1TnRhg==
Date: Thu, 10 Dec 2026 02:39:25 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Arnav Kapoor <kapoorarnav43@gmail.com>, David Lechner
 <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy
 Shevchenko <andy@kernel.org>, Gwendal Grignou <gwendal@chromium.org>,
 Stephen Boyd <swboyd@chromium.org>, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] iio: proximity: sx9324: use an int array for the
 sampling frequency table
Message-ID: <20261210023925.300e2f8a@jic23-hlaptop>
In-Reply-To: <axlupsjQOIIpwrs1@ashevche-desk.local>
References: <20261209094636.7679-1-kapoorarnav43@gmail.com>
	<20261209094636.7679-3-kapoorarnav43@gmail.com>
	<axlupsjQOIIpwrs1@ashevche-desk.local>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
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

On Wed, 9 Dec 2026 17:07:18 +0200
Andy Shevchenko <andriy.shevchenko@intel.com> wrote:

> On Wed, Dec 09, 2026 at 03:15:36PM +0530, Arnav Kapoor wrote:
> > sx9324_samp_freq_table[] is an array of struct { int val; int val2; }
> > that read_avail() hands to the IIO core by casting it to int *. That
> > relies on the struct having no padding, and the cast drops const.
> > Declare it as an array of int[2], as commit ca86ac56df73 ("iio:
> > proximity: sx9360: use an int array for the sampling frequency range")
> > did for sx9360.
> > 
> > No functional change.  
> 
> Same issue.
> 
Helpfully seems like b4 tidies that up for us.

Both applied to the togreg branch of iio.git


> > Signed-off-by: Arnav Kapoor <kapoorarnav43@gmail.com>  
> 

