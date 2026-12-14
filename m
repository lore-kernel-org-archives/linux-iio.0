Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214451;
	b=iBPk9JeqfLwvzBGbVFfiimo0GC7W9S2bywBrpvE/dZDwU4UG1rb+ntTTQxUmS0c0uPuk
	 ImzabqMwF30U+a5qoBgQ3FiYdZ/gCFMV7jXrswnltc8MSV4X6xLZy0UQfu3sVBwd0wcWf
	 ss3AbtjjvVuwwf4FvRY2ykt5kMnmnBCKQYSCCbBAYOmPPP07JcaUfCQF+Xm3HlhRmep2Y
	 nDLjpAoLlu885DMcSBccahg2BBWlKYf7gA3KRQgYRHxUkqebN7L2azE+zh4JQHeWfmdIb
	 /jyPvyAi8+fBouJ3jX3qzI+0sMR1O+/FLSA00f5czUp/rlcgsMSZxH7zNJN7Nd1kLgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214451;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=U7r6MqtF7NPeIZ/MkNTPLbKAtFYVkEsvzvTrc8UNegI=;
	b=myh6vw8uy8uVT8YwSOK0M0jsSiWtT+WmowzE3PGK9OFEMKlSFLYVIUZX67eugw54NOu/
	 pjZBq/XFja7DpT9sNP55hrMRoWqZDh+PIrEffXkNp8ZbuOxH5uXdMNqbnrK3NDWDSpZDi
	 aHjKzptPzD5Z2ktJRyqbvXmdAsZ7Wi0fC5738JPQsgvsTQqu5WlyhrxRDlp5qsKkRctkd
	 ekYdlYdOCgyuE+CNkWvO/Hh7Of3HtFiIQItkKFjL+5wyjLwMxH4FvbHsE03LWS2tmSruJ
	 GEC4nc6Dpb+I1xZ/u1YVmBtJ8bBjE3Dvp7jT2n7fnY8ilht9ZBbESH+CPAZO8OO0X0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AoS0LIpR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DD80606A31D
	for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 02:14:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AoS0LIpR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 192951F00936;
	Mon, 14 Dec 2026 02:14:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797214450;
	bh=U7r6MqtF7NPeIZ/MkNTPLbKAtFYVkEsvzvTrc8UNegI=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=AoS0LIpRScCssZ/frI3gTmh6zpkp9WCqxDXFkbk2iM3MuNbxX6ZG0xBCHzk2VrMmO
	 k2mQo6qBj7O9JIxhCDegeD2czh2ANtO4c7CWKDx12WbfpzFLrjPQYjBOSmsfr3UKYE
	 WG7xVjli7EJVp6bXU13FGs628MhOVH9DwbhM5ya5PAOTun7fS3iYqqqVqL1RDcxraG
	 kc1K1jSJ+Fs80urKO8RgzYke36EJHnXdY9LZvR0ByDWJc9XgauiZr9Vj+aut/7SoiT
	 9VHGcHdu6KvrJHCFDGBPuCNf88SPyE/+OWETUn3SDYlNbrK2dpwUdYEo9JlyKDMuuX
	 zNUh6CIoXu2nA==
Date: Mon, 14 Dec 2026 02:14:03 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: David Lechner <dlechner@baylibre.com>
Cc: Andy Shevchenko <andriy.shevchenko@intel.com>, Kurt Borja
 <kuurtb@gmail.com>, Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy
 Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org
Subject: Re: [PATCH] iio: adc: ti-ads1018: use sampling_frequency for direct
 reads
Message-ID: <20261214021403.1648d353@jic23-hlaptop>
In-Reply-To: <08ed6ce5-073c-4f89-8585-43cda6b27ae7@baylibre.com>
References: <20261209-ti-ads1018-single-shot-samp-freq-v1-1-807334b481d8@baylibre.com>
	<axq2iOPjhGTMc17q@ashevche-desk.local>
	<08ed6ce5-073c-4f89-8585-43cda6b27ae7@baylibre.com>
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

On Thu, 10 Dec 2026 15:29:38 -0600
David Lechner <dlechner@baylibre.com> wrote:

> On 12/10/26 8:26 AM, Andy Shevchenko wrote:
> > On Wed, Dec 09, 2026 at 03:23:55PM -0600, David Lechner (TI) wrote:  
> >> Use the data rate of the channel for single-shot conversions.
> >>
> >> Previously, direct reads of in_*_raw always converted at the fastest data
> >> rate of the chip and ignored the per-channel sampling_frequency attribute,
> >> which only took effect for buffered reads.
> >>
> >> On these delta-sigma ADCs the data rate sets how much the modulator output
> >> is averaged, so ignoring it makes direct reads noisier than requested. On
> >> an ADS1118 using the +/-0.256 V range with both inputs tied to GND and
> >> sampling_frequency at the default 128 SPS, direct reads had 24.0 uVrms of
> >> noise. With this change, they have 3.9 uVrms, the same as a buffered
> >> capture at 128 SPS.
> >>
> >> The conversion delay was the delay of the first SPI transfer, in
> >> microseconds. At 8 and 16 SPS the delay is 142858 and 71429 us, which
> >> does not fit in the u16 value field of struct spi_delay and would wrap to
> >> a much shorter delay. This could be made to work by chaining several
> >> delays, but that would make the code more complex. Instead, split the
> >> operation into a config write and a data read with fsleep() in between.
> >>
> >> On ADS1118, direct reads at the default 128 SPS now take about 9 ms
> >> instead of about 1.3 ms. Setting sampling_frequency to the maximum
> >> restores the old speed.  
> > 
> > Can we use spi_write_then_read()?
> >   
> 
> No, we need a time delay between the write and the read.
> 
> 
Applied to the temporary fixes branch I'm using until the merge
window.
