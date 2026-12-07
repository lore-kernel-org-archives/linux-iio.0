Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796601664;
	b=3a33tOQNNVTzJdBXwbCa+QT40ZhFHgttbRjKslu2iey0G/tyhrsHPy6sy82YanBnHoTc
	 Om5bzxcrJagCioY7SJn6dFmUGtstcSsDGp062uJt1mDtspLaHjzh3UjDPdfIWfVQX4OKN
	 FvakUwXC2wTieYdQ70j16WeVv8lD9XWj1xvYa8Zz6Anf/ovUYtotHvEdEwpFzsmxU73zJ
	 bbq6O+gnBpOSKe/qkf+INroynYAfDZQSnRQo6Rx2qIK29o7Yw83w4LuBegYpzaaQDTq5E
	 Hlsjk43nBkKTXq6WkWtubqkOg4qlUY851awhpVfrmSacTy/qKD8HwqE3ebYLf9Gq26Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796601664;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=fr4J+iHll+hDNmy4UU8DS8t8M20gykn7/dx8o3A2+nc=;
	b=pIMjXa0MKrLxllbSO0Xuf98uHM36JZAkMhnwytgPJqOZqYNgi/6DbXrfoLYNO5bAaeEe
	 J5Inx8YEX02NCD/147EsITDA8fKZu+Yo18tjfzpMovdm7aKqE10WKBdzhTaAfogOx+sbc
	 mYsP2BM7s0t5oZtFdm6FQRpercvLUFfEJStglIyyyVCvuTCS7xpe/5B8eL5q6l7W1uYz1
	 j7w4IQs4uBdjksJZiPR1dUMr0quu8uw3xng8/vhrWl4tlipLesz+6f6WEStEDjchR3NjP
	 s9uiGw05VltSaKPeq4SiO2PLZ88FXIHkyICNm1+Tq7gWav5x/e2fNvdxgMeaiy7b8cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hx9BQQNI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CA68606A31F;
	Mon,  7 Dec 2026 00:01:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hx9BQQNI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C2CB1F0093B;
	Mon,  7 Dec 2026 00:01:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796601664;
	bh=fr4J+iHll+hDNmy4UU8DS8t8M20gykn7/dx8o3A2+nc=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=hx9BQQNIevH6SgcWvXkqhvtFnY/O1sAQI6wtvcG+2dGSohB4BjcuFbHdRy4v1tcWf
	 6AfCObEV8GUBoZROLLoF9WXuMRr47h2EoBJfQ5HhgYChXkdpHdXM6BcB716icgpHD1
	 N8ivaYprB2DxxJLEoyRTMZHICqZbLsMxuhQ0Lvi6zotFPZFZy2K8bsUSTHjO2Fh7Kw
	 AVNNMse3XhfVhzuQpzVDFkKhTPrjxDZNAqbObrYq+agZGcjIrRIMtLaAW7kwmJAhUm
	 m+gm5LEBaKaw9Xjp3mXSq33Mx5MVXOebfRkLUtxjahcF6qJ79lDje0fM+rQp8xEzGv
	 /thsi4vCDxeeg==
Date: Mon, 7 Dec 2026 00:00:59 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Punnay Sharma <punnaysharma805@gmail.com>
Cc: Michael Hennerich <Michael.Hennerich@analog.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, David Lechner <dlechner@baylibre.com>, Andy
 Shevchenko <andy@kernel.org>, Greg Kroah-Hartman
 <gregkh@linuxfoundation.org>, linux-iio@vger.kernel.org,
 linux-staging@lists.linux.dev, linux@analog.com, Marcelo Schmitt
 <marcelo.schmitt1@gmail.com>
Subject: Re: [PATCH v2 3/7] staging: iio: impedance-analyzer: ad5933: fix
 settling cycles readback
Message-ID: <20261207000059.5ff0d797@jic23-hlaptop>
In-Reply-To: <20261205072727.72026-4-punnaysharma805@gmail.com>
References: <20261205072727.72026-1-punnaysharma805@gmail.com>
	<20261205072727.72026-4-punnaysharma805@gmail.com>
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

On Sat,  5 Dec 2026 12:57:23 +0530
Punnay Sharma <punnaysharma805@gmail.com> wrote:

> Writing 1023 to out_altvoltage0_settling_cycles reads back 1023, but
> the chip uses 1020. The cycle count in the register is 9 bits, so the
> driver programs 255 with the x4 multiplier. Odd values from 513 to
> 1021 read back 1 too high. Values from 1023 to 2044 that are not a
> multiple of 4 read back up to 3 too high.
> 
> ad5933_store() saves the value in st->settling_cycles before it
> divides it by 2 or 4 for the register. ad5933_show() then returns the
> saved value, not the count the chip uses. The ABI says the attribute
> is the number of cycles before the ADC starts a conversion.
> 
> The 511 and 1022 limits follow from the register layout in Table 13 of
> the datasheet. The count is 9 bits, so it holds up to 511, and 1022
> (511 * 2) is the most the x2 multiplier gives before the driver
> switches to x4.
> 
> Save the value rounded down to a multiple of 2 or 4, which is the
> count the chip uses.
Again, simplify this a lot.  Something like

Read back of settling cycles does not take into account rounding that
occurs due to register value having an integer multiplier. Store
the adjusted value so that readback reflects actual hardware state.

> 
> Fixes: f94aa354d676 ("iio: impedance-analyzer: New driver for AD5933/4 Impedance Converter, Network Analyzer")
> Signed-off-by: Punnay Sharma <punnaysharma805@gmail.com>
> ---
> 
> Notes:
>     v2: say in the message where 511 and 1022 come from. The code is
>     unchanged. The casts and the plain numbers are handled in patches 6 and
>     7, after the fixes.
>     
>     Tested in a virtme-ng VM with i2c-stub. I have no AD5933 hardware, so
>     this checks the register value with i2cget but not the real settling
>     time.
>     
>     Before: 1023 reads back 1023, but 0x8A/0x8B hold 0x06FF, which is
>     255 x 4 = 1020. A write of 513 reads back 513, but the chip uses 512.
>     
>     After: 1023 reads back 1020, and 513 reads back 512. 1022 and 2044 read
>     back the same as before.
>     
>     I also wrote every value from 0 to 65535. Before, 1021 of them read
>     back a count that does not match 0x8A/0x8B. After, all of them match.
>     The values in 0x8A/0x8B are the same before and after.
> 
>  drivers/staging/iio/impedance-analyzer/ad5933.c | 10 +++++++---
>  1 file changed, 7 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/staging/iio/impedance-analyzer/ad5933.c b/drivers/staging/iio/impedance-analyzer/ad5933.c
> index f675b52eecc4..f92dbcaaf034 100644
> --- a/drivers/staging/iio/impedance-analyzer/ad5933.c
> +++ b/drivers/staging/iio/impedance-analyzer/ad5933.c
> @@ -414,13 +414,17 @@ static ssize_t ad5933_store(struct device *dev,
>  		break;
>  	case AD5933_OUT_SETTLING_CYCLES:
>  		val = clamp(val, (u16)0, (u16)0x7FC);
> -		st->settling_cycles = val;
>  
>  		/* 2x, 4x handling, see datasheet */
> -		if (val > 1022)
> +		if (val > 1022) {
> +			st->settling_cycles = round_down(val, 4);
>  			val = (val >> 2) | (3 << 9);
> -		else if (val > 511)
> +		} else if (val > 511) {
> +			st->settling_cycles = round_down(val, 2);
>  			val = (val >> 1) | BIT(9);
> +		} else {
> +			st->settling_cycles = val;
> +		}
>  
>  		dat = cpu_to_be16(val);
>  		ret = ad5933_i2c_write(st->client,

