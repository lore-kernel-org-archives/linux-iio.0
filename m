Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798630488;
	b=yHDQ85T5r50vxQrzw1A8JbAbku0Ei843A8uDa2x6Yz5rJl9V2jHyLlJJiYSRIJ4Cl2r+
	 KSA9N/RND49WucrhjAwfUfRvKhcWbGQslsk+07hXsCvu3KrDR/YQ2WqAt9wwqkyZHsS7y
	 ckpvukmaYEDuzS2/j2SqIalOrQYNjAa3B5rtCTo2pS0FMj4Y4ibiPoQ5U0KWJroMNC3Rl
	 m4vpno/XXWbGLzQNNY7YYIgZ4qE/azwj3mBeg041V1ftKSdI5eVvkYepu4WqNwJPTjrYV
	 r1Vg0Vyt79MpykTPPUIzQzTI7Ylj++rpwd0cVSOXPH5GlsYaPH6bgfvK/aOpAobiWBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798630488;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Gm/ZvYibgauvHkCPdpd+pHJlQctDqx/557yQ6Tzekjw=;
	b=XYPQMrfZk+B5FwWL4LalQw7CFmlBvyItH9XopCBfPr/SXAk+EFtuq1lGWLE7Fhwjz9r1
	 nVzCHCRPMvHqDBJvPG7RGGCEVm3xgKEmLkdTMTRWO//gvSYYb7C8lHoCVPvnb34XjMnwl
	 nf7E+w6DHCUOEHzvSJzG4k+PQ0UZH9Qn1sLpjsv0OBGjlLsSUUKvfC3eZ+eYVTswTijLt
	 ZzcQS5lf19jjQLy3bXrTt8fO5cod1Qk6+vOjycDdhVv0yf5/iZS86Si2jcg+3rP7qu99t
	 Rbm1WK28N7XUVvZlBZqPcMW88HnewAeIHLwXAK8s4KiMfkpBMs4JgGhidbvtRrRevBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qw2oGj5Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7E3E606A31F;
	Wed, 30 Dec 2026 11:34:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qw2oGj5Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 681981F000D9;
	Wed, 30 Dec 2026 11:34:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798630488;
	bh=Gm/ZvYibgauvHkCPdpd+pHJlQctDqx/557yQ6Tzekjw=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Qw2oGj5QZNJzcqx7pJgHHKNCts/eGEvpeeTfrGl82JAClRPwoWSlzGX5aLeESiaSD
	 Wfam8r9Db6f+3WSUEYtKhONSRWuqvmAwdX32hFxCkGcs1pDro+jXdETOaztNV3ZWm6
	 49MpUFv5A2yMK1d8I8qkC4EgNVrSC9qiiAqvgc/g0JVS2RLBK0NkPcwwHrKuenEONs
	 x/UW5ctfDuWHuGoe/Cyy8+pBJ4A7XsBpQkTQDoIEv7uPS93vxCOdoqUgHjonNTTe4p
	 X0LMU2pNJSuaMo8Mdihv+M5ACetZW0UWuLHx2veMdJ3VPtO9W1kWUF+0HigGo7koLe
	 UeF3Js8+DprjQ==
Date: Wed, 30 Dec 2026 11:34:40 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Arnav Kapoor <kapoorarnav43@gmail.com>
Cc: Michael Hennerich <Michael.Hennerich@analog.com>, David Lechner
 <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy
 Shevchenko <andy@kernel.org>, linux@analog.com, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] iio: adc: ad7779: write the fractional decimation rate
 to SRC_IF
Message-ID: <20261230113440.2f366779@jic23-hlaptop>
In-Reply-To: <20261215194803.0ee5b7bc@jic23-hlaptop>
References: <20261207224240.391130-1-kapoorarnav43@gmail.com>
	<20261215194803.0ee5b7bc@jic23-hlaptop>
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

On Tue, 15 Dec 2026 19:48:03 +0000
Jonathan Cameron <jic23@kernel.org> wrote:

> On Tue,  8 Dec 2026 04:12:39 +0530
> Arnav Kapoor <kapoorarnav43@gmail.com> wrote:
> 
> > ad7779_set_sampling_frequency() writes the integer part of the
> > decimation rate to SRC_N_MSB/LSB, and then writes the fractional part
> > (or zero, for an integer rate) to SRC_N_MSB/LSB again instead of to
> > SRC_IF_MSB/LSB. So every sampling frequency change loads N = 0 for an
> > integer rate, such as the 8 kHz default (2048 / 8 = 256), or N = the
> > fractional part otherwise, and SRC_IF is never written.
> > 
> > Write the fractional part to SRC_IF_MSB/LSB, as ADI's no-OS driver
> > does in ad7779_set_dec_rate().
> > 
> > Fixes: c9a3f8c7bfcb ("drivers: iio: adc: add support for ad777x family")
> > Signed-off-by: Arnav Kapoor <kapoorarnav43@gmail.com>
> > ---
> > Compile-tested only (W=1, checkpatch --strict clean); I don't have
> > AD7779 hardware. The register names (SRC_N = integer part, SRC_IF =
> > fractional part) and ADI's no-OS driver agree, but Nuno or Michael,
> > could you confirm against the datasheet? I first raised this in review:
> > https://lore.kernel.org/all/20261205091856.59696-1-kapoorarnav43@gmail.com/  
> Whilst this seems fine, I'm waiting on an review from one of the analog
> folk as Arnav is asking for here.
This had a few weeks pre typical holidays so I'm going to queue it up now.
Note I'll be rebasing on rc1 once it is available so if anyone does have time
to take a look before that perfect.

Applied to the fixes-togreg branch of iio.git and marked for stable.

Thanks,

Jonathan

> 
> Thanks
> 
> Jonathan
> 
> > 
> >  drivers/iio/adc/ad7779.c | 8 ++++----
> >  1 file changed, 4 insertions(+), 4 deletions(-)
> > 
> > diff --git a/drivers/iio/adc/ad7779.c b/drivers/iio/adc/ad7779.c
> > index 53e4a9a19b60..579bc703e36c 100644
> > --- a/drivers/iio/adc/ad7779.c
> > +++ b/drivers/iio/adc/ad7779.c
> > @@ -301,20 +301,20 @@ static int ad7779_set_sampling_frequency(struct ad7779_state *st,
> >  		 */
> >  		decimal = ((mult_frac(div, KILO, freq_khz) - dec * KILO) << 16)
> >  			  / KILO;
> > -		ret = ad7779_spi_write(st, AD7779_REG_SRC_N_MSB,
> > +		ret = ad7779_spi_write(st, AD7779_REG_SRC_IF_MSB,
> >  				       FIELD_GET(AD7779_FREQ_MSB_MSK, decimal));
> >  		if (ret)
> >  			return ret;
> > -		ret = ad7779_spi_write(st, AD7779_REG_SRC_N_LSB,
> > +		ret = ad7779_spi_write(st, AD7779_REG_SRC_IF_LSB,
> >  				       FIELD_GET(AD7779_FREQ_LSB_MSK, decimal));
> >  		if (ret)
> >  			return ret;
> >  	} else {
> > -		ret = ad7779_spi_write(st, AD7779_REG_SRC_N_MSB,
> > +		ret = ad7779_spi_write(st, AD7779_REG_SRC_IF_MSB,
> >  				       FIELD_GET(AD7779_FREQ_MSB_MSK, 0x0));
> >  		if (ret)
> >  			return ret;
> > -		ret = ad7779_spi_write(st, AD7779_REG_SRC_N_LSB,
> > +		ret = ad7779_spi_write(st, AD7779_REG_SRC_IF_LSB,
> >  				       FIELD_GET(AD7779_FREQ_LSB_MSK, 0x0));
> >  		if (ret)
> >  			return ret;
> > 
> > base-commit: 27bae9cc834c13108eb5f362da8f3fa5904a4955  
> 
> 

