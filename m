Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795891507;
	b=S2WalxdoZxRR8SjbOt6Uf0OFaLlPQDjGthZWDCjz8pEeugJef01KtPq+s9Uh54bn0exf
	 yuZDsyDmhSdDDRbJb7sOuquW23Oh5+qMcPOSSVWNxBc5cmEf6zS2X6lSEBPe92zpOl3Fk
	 gcXW8NF7FUopGeDefMSHSB7K0/V7Vhqvc/DjPnazTQjCeqOqIu18FVtPkTSjYHSM+BMaw
	 ibvK24GpHt3Tiedin/GfcK4zYe/qU/EZpVzM2Iy2DDUJqgSTCS7CjlB/1Dnvrapg5b5if
	 w5D8NqyCW40Z/+mC45xT9TPIzkkw5IcJB/8UGh7IQWGRYIe6GtbNgZUx+3n83reyEHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795891507;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=lnaj6lxYW86LrI7ngHYtpxtIDnkhkjCb55nv5AYNma8=;
	b=wGxjsD+tcc0srFi5vlx/UkYlBE5Rv3KP0d80s1vDBd4r2zJTYnifh3kgvxUBhhsB9KVQ
	 w/Y8/XXXfYz9GW9hAwOlq1JRS6J2SLC7MkwGsRjPnNYFZRP+I886T5WXa0L79QR7fgL0G
	 Mel1AbpBQ+yWrjDE+ddPAHItKKZsqXnGul0wDTD4vuleLey1tmikoAo6YnG4ro5rtW5qR
	 0WGgEACz+yYXsffRHoqbei0nUQx3fxDKQvgz1n7Jed7mCkx9bKedyCf/oRR/L4Em5rqbA
	 T7Ap3ZfM9o4Jl3Y9xJfl7eaODosLbtFlEGYtYJXo6+sjXqewuLjIZXa8nohzLv/DQhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ent5ESbf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B660E606A321
	for <linux-iio@vger.kernel.org>; Sat, 28 Nov 2026 18:45:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ent5ESbf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 33E1D1F00893;
	Sat, 28 Nov 2026 18:45:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795891507;
	bh=lnaj6lxYW86LrI7ngHYtpxtIDnkhkjCb55nv5AYNma8=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Ent5ESbf5mKfItb4hQ/iocpBk4w/6fM3qKEGeoj3Eb8Crn78SjDeYYSrKeYCm4Z0c
	 GwLmjU8tyQEh29NYvYbn+Qqp+Vscth49qEqNhGvKRLTDEsmg+IHnQFx77UBeEjy1yv
	 6T7rIpQ0wmAZb5xv4gD2SngZhx/cXVAmJwkNCmDiIujiC3Kanw8b3FkoCGeHFoLrzO
	 cr+PUv+wDMrbfkfjC4WHj814RtJctVdVGwsyeCtlVJ/1VpkxzLxt7FgvPjZr3umVgN
	 mlCHHP1Z/IZ5e/sUGrTJOtrR2pk8n7J7hFIspWlme+a18Yr8ovN/NoZiG9CYpTaxfl
	 /w+ojmJCzmafw==
Date: Sat, 28 Nov 2026 18:45:01 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Mohammed Rayan <mohammedrah1289@gmail.com>
Cc: linux-iio@vger.kernel.org, songqiang1304521@gmail.com,
 dlechner@baylibre.com, nuno.sa@analog.com, andy@kernel.org
Subject: Re: [PATCH] iio: magnetometer: rm3100: correct TMRC 0x9e sampling
 frequency
Message-ID: <20261128184501.3d9a8442@jic23-hlaptop>
In-Reply-To: <20261128145535.17308-1-mohammedrah1289@gmail.com>
References: <20261128034156.773f1e07@jic23-hlaptop>
	<20261128145535.17308-1-mohammedrah1289@gmail.com>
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

On Sat, 28 Nov 2026 20:25:35 +0530
Mohammed Rayan <mohammedrah1289@gmail.com> wrote:

> PNI's RM3100 Breakout Board User Manual lists an update rate of
> approximately 0.15 Hz for TMRC 0x9e, with a 6.7-second interval.
> The driver already stores 6700 ms but exposes the rate as 0.015 Hz.
> 
> Correct the advertised rate and the lookup table to 0.15 Hz. The
> register value and timing stay the same. As discussed on linux-iio,
> writes of the old 0.015 value now return -EINVAL.
> 
> The RM3100 core, I2C and SPI objects built with W=1. A host test
> using simulated registers verified the rate mappings. No hardware
> testing was performed. Codex assisted with source analysis.
This paragraph belongs below the --- It isn't of long term interest.
> 
> Fixes: 121354b2eceb ("iio: magnetometer: Add driver support for PNI RM3100")
> 

No blank lines in tags blocks. It breaks tooling that uses that as a heuristic
to distinguish things that are intended to be tags form freeform text
that happens to have the right format.

I'll fix that up whilst applying. Not going to rush this one in given it's
been around a while and we may see regressions so applied to the testing branch
of iio.git (ready for the next merge window).


> Signed-off-by: Mohammed Rayan <mohammedrah1289@gmail.com>
> ---
>  drivers/iio/magnetometer/rm3100-core.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/iio/magnetometer/rm3100-core.c b/drivers/iio/magnetometer/rm3100-core.c
> index 8e80cf679..4e13921f0 100644
> --- a/drivers/iio/magnetometer/rm3100-core.c
> +++ b/drivers/iio/magnetometer/rm3100-core.c
> @@ -249,7 +249,7 @@ static const struct iio_chan_spec rm3100_channels[] = {
>  };
>  
>  static IIO_CONST_ATTR_SAMP_FREQ_AVAIL(
> -	"600 300 150 75 37 18 9 4.5 2.3 1.2 0.6 0.3 0.015 0.075"
> +	"600 300 150 75 37 18 9 4.5 2.3 1.2 0.6 0.3 0.15 0.075"
>  );
>  
>  static struct attribute *rm3100_attributes[] = {
> @@ -272,7 +272,7 @@ static const int rm3100_samp_rates[RM3100_SAMP_NUM][3] = {
>  	{600, 0, 2}, {300, 0, 3}, {150, 0, 7}, {75, 0, 13}, {37, 0, 27},
>  	{18, 0, 55}, {9, 0, 110}, {4, 500000, 220}, {2, 300000, 440},
>  	{1, 200000, 800}, {0, 600000, 1600}, {0, 300000, 3300},
> -	{0, 15000, 6700},  {0, 75000, 13000}
> +	{0, 150000, 6700},  {0, 75000, 13000}
>  };
>  
>  static int rm3100_get_samp_freq(struct rm3100_data *data, int *val, int *val2)
> 
> base-commit: 39508411b82d4dc29dd245bb471ec9ecc1111c9d

