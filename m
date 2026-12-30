Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798640094;
	b=Da+m7R62scn6Ispeu6f0O3l8RqvafZxzv45ag4PYkjx7u/9K7yyuWrxbUlCLSA0kHMDE
	 vK6X62jMI6LN71JIwS9jCoh4j/2G99uJlmrMpztBPYmGEqTAv+tqnjU9E7O6ben59N7K2
	 dINNd3qCpKTlx29V5whNrJScJ8AKlL7PjmkdZi9GRUezoYeR2z2KjALHtMxTJU15ajk75
	 trlYx9/MaWR7ItslgRuyotBrdYljXEu5jMRRgE01plAtl2AB9M/b+Vt0WrA+dfX2u5B1I
	 2WxedaCLxacpXcD5XfESEOPyda8Ba2HvaEttiV6pS/Yox2T1FCN16ySCsUUk4vV4iCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798640094;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Z+nPzlh+LRDg2BI7k9EzA/9Rtx1Z9i4kXTy9TPxpdc0=;
	b=PkY7SI68zknvUKcPyKFBzy/EPZtDyG9ibA8XN+eTo+ClkyFdvIOKrOOhQ1u6g7subUu6
	 ExzN9sB0dF49Tuu2o6cBG+Tfa33d0dDwJiuPA12/2ajJ3n/I/2n5KK2FOEBhIkX31SxeR
	 kBSj5RzLFPayIyJctxKjfkaysz5DuA1PX/P9rAatTwPgSpiHWmt3Oyt4zfywcpIA6/8b5
	 XT6dbnLgiR68vWZYi3sKtyXwW0KbGqH9pq5d9mpqjDuGnePqsfOq5IeA4cKIdfz221TIc
	 dOw/o1GbbWczFCVd40zTqCvZ5RmVyeOxtKIo/X1iK8WQ3OjmpQfaxZrQaaTjz4bN6zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="PBn/jvBq";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61925606A335;
	Wed, 30 Dec 2026 14:14:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PBn/jvBq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B65C1F000D9;
	Wed, 30 Dec 2026 14:14:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798640094;
	bh=Z+nPzlh+LRDg2BI7k9EzA/9Rtx1Z9i4kXTy9TPxpdc0=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=PBn/jvBqj43Q3H7OFNkkU2eBAR+xHVSBwrNlkfJoV+AP6xjvIV8N5LMmZl6/IHFoE
	 M/v9hgSjB6i26Kn+GZ2r5qatRgtfp+SGSAnz08zOTGVdIs38SCKaLvrl98J9iCe9BZ
	 GwsKuKOZEpGxM1uFK62D1zu47UleP+BRmF1kOaJ39naRpDZwbFQCXMcGBsqgRsoj/I
	 insdgV7UuDDPnV1qZz22ZRwsZobzm604aQXeJfMlsTYtcEFHE/SihCe/2h4x76egXe
	 AyKD6X5nm093j9fT0zt6exZqlrhOj0x7cO+93hEqo4sZiwA2srtzSK5JBa2Jt79i2/
	 dg4zKCH4vXlPg==
Date: Wed, 30 Dec 2026 14:14:44 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Punnay Sharma <punnaysharma805@gmail.com>
Cc: Michael Hennerich <Michael.Hennerich@analog.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, David Lechner <dlechner@baylibre.com>, Andy
 Shevchenko <andy@kernel.org>, Greg Kroah-Hartman
 <gregkh@linuxfoundation.org>, linux-iio@vger.kernel.org,
 linux-staging@lists.linux.dev, linux@analog.com, Marcelo Schmitt
 <marcelo.schmitt1@gmail.com>
Subject: Re: [PATCH v4 4/8] staging: iio: impedance-analyzer: ad5933: keep
 old values on failed writes
Message-ID: <20261230141444.7041f249@jic23-hlaptop>
In-Reply-To: <20261214145256.196744-5-punnaysharma805@gmail.com>
References: <20261214145256.196744-1-punnaysharma805@gmail.com>
	<20261214145256.196744-5-punnaysharma805@gmail.com>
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

On Mon, 14 Dec 2026 20:22:52 +0530
Punnay Sharma <punnaysharma805@gmail.com> wrote:

> ad5933_store() updates the driver's copy of a setting before writing it
> to the chip, and keeps it if the write fails. The attribute then reads
> back a value the chip never got. For the output range and PGA gain,
> ad5933_cmd() also sends the failed bits in ctrl_hb with every later
> command, so the next buffer enable applies them anyway.
> 
> Work out the new value in a local and only store it once the write has
> succeeded. Use IIO_DEV_ACQUIRE_DIRECT_MODE() and guard() for the mutex
> at the same time, so the error paths can return directly.
> 
> Fixes: f94aa354d676 ("iio: impedance-analyzer: New driver for AD5933/4 Impedance Converter, Network Analyzer")
> Signed-off-by: Punnay Sharma <punnaysharma805@gmail.com>
> ---
> 
> Notes:
>     v4: no change. Andy pointed out that this gets smaller if the settling
>     cycles math is reworked first. I kept the fixes first instead. Patches
>     1 to 4 have Fixes: tags and patch 1 is Cc: stable, so they must apply
>     without the cleanups. Andy wrote the same in an si1133 review in April:
>     "Also note, fixes should go first in the series."
>     https://lore.kernel.org/linux-iio/afJbshe8SURhqKqA@ashevche-desk.local/
>     
>     Tested in a virtme-ng VM with a throwaway copy of i2c-stub that makes
>     the next write fail with -EIO. The copy is test code only. I have no
>     AD5933 hardware, so this does not show a real bus error.
>     
>     Before: echo 198 > out_altvoltage0_raw fails with -EIO but reads back
>     198. echo 1 > in_voltage0_scale fails but reads back 1. After a buffer
>     enable and disable, 0x80 is 0xa3, so the chip got both failed settings.
>     A failed settling_cycles write of 1023 reads back 1020, but 0x8A/0x8B
>     still hold 100. A failed freq_points write of 200 reads back 200,
>     but 0x88/0x89 still hold 100.
>     
>     After: each failed write reads back the old value, and 0x80 stays 0xa0.
>     The same writes without a failure give the same results as before. I
>     also wrote every value from 0 to 65535 to settling_cycles and
>     freq_points. The return codes, readback and register bytes are the
>     same as with patch 3.
>     
>     I also wrote each attribute 10 times with the buffer enabled (all
>     -EBUSY), then invalid values (all -EINVAL), then valid values, which
>     all worked. So direct mode and the lock are released on every path.
>     The base tree gives the same results. No lockdep or KASAN reports.
>     
>     smatch prints one warning for this patch, from the helper itself:
>     include/linux/iio/iio.h:792 "passing zero to 'ERR_PTR'". ad7768.c,
>     which already uses IIO_DEV_ACQUIRE_DIRECT_MODE(), gets the same line.
>     
>     Not covered: a write that fails halfway. settling_cycles and
>     freq_points are two bytes each, and ad5933_i2c_write() sends them one
>     byte at a time. If only the second byte fails, the chip keeps the new
>     first byte until the next good write to that attribute. The driver did
>     the same before. With byte 2 failing, settling_cycles 100 -> 1023
>     leaves 0x0664 in 0x8A/0x8B (400 cycles), and points 100 -> 511 leaves
>     0x0164 (356) in 0x88/0x89. Both attributes read back 100. The registers
>     are the same on the base tree, but the attributes read back 1023 and
>     511 there.
> 
>  .../staging/iio/impedance-analyzer/ad5933.c   | 73 ++++++++++++-------
>  1 file changed, 45 insertions(+), 28 deletions(-)
> 
> diff --git a/drivers/staging/iio/impedance-analyzer/ad5933.c b/drivers/staging/iio/impedance-analyzer/ad5933.c
> index 048898a6fa2f..b58acae62042 100644
> --- a/drivers/staging/iio/impedance-analyzer/ad5933.c
> +++ b/drivers/staging/iio/impedance-analyzer/ad5933.c
> @@ -397,8 +397,9 @@ static ssize_t ad5933_store(struct device *dev,
>  	struct iio_dev *indio_dev = dev_to_iio_dev(dev);
>  	struct ad5933_state *st = iio_priv(indio_dev);
>  	struct iio_dev_attr *this_attr = to_iio_dev_attr(attr);
> -	u16 val;
> -	int i, ret = 0;
> +	unsigned char ctrl_hb;
> +	u16 val, cycles;
> +	int i, ret;
>  	__be16 dat;
>  
>  	if (this_attr->address != AD5933_IN_PGA_GAIN) {
> @@ -407,67 +408,83 @@ static ssize_t ad5933_store(struct device *dev,
>  			return ret;
>  	}
>  
> -	if (!iio_device_claim_direct(indio_dev))
> +	IIO_DEV_ACQUIRE_DIRECT_MODE(indio_dev, claim);
> +	if (IIO_DEV_ACQUIRE_FAILED(claim))
>  		return -EBUSY;
>  
> -	mutex_lock(&st->lock);
> +	guard(mutex)(&st->lock);
> +
>  	switch ((u32)this_attr->address) {
>  	case AD5933_OUT_RANGE:
> -		ret = -EINVAL;
>  		for (i = 0; i < 4; i++)

Use ARRAY_SIZE(st->range_avail) instead of the magic 4.

> -			if (val == st->range_avail[i]) {
> -				st->ctrl_hb &= ~AD5933_CTRL_RANGE(0x3);
> -				st->ctrl_hb |= AD5933_CTRL_RANGE(i);
> -				ret = ad5933_cmd(st, 0);
> +			if (val == st->range_avail[i])
>  				break;
> -			}
> +		if (i == 4)
here as well.

Then the reviewer doesn't need to go look to see if this overruns.

> +			return -EINVAL;
> +
> +		ctrl_hb = st->ctrl_hb & ~AD5933_CTRL_RANGE(0x3);
> +		ctrl_hb |= AD5933_CTRL_RANGE(i);

You could field modify and define an appropriate mask for CTRL_RANGE(3)
At someone point this driver should move to a mask + field value scheme
rather than macros that involve the shift, but that is a much larger
change.  That would then make this

FIELD_MODIFY(AD5933_CTRL_RANGE_MSK, i, &ctrl_hb);
Anyhow, this is stuff for a separate patch not this one.


Rest looks good to me.

thanks,

Jonathan


