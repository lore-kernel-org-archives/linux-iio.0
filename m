Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797036626;
	b=imSCu+aAXq6VLKmDmFRWrVA9ede23MGJjvXSpmPI47OO0uBQZHLrtto9RuU3WTV3pI4a
	 s7iM6lgVUGD6vzJTDZpqp8wCyR+fR8IXHr1S0ec+qfibidRGiqr7+6YV9TE0sB8W3YZAl
	 310jnATY3S4WjX8dWCxx6Ju+Es/zWyio7tBWqhq8aI30r46OPVxKsdG2bkwGU0LS/IZgE
	 rkABuTYeRinpf3ug+PgiUi/MIaImbkp7OTG+IrWfNDOUfbeEPX8tHLaNb6F9c1oEvaZ17
	 G/BPhGxbglwPZ4Wu/c8a7+v4Y4PdOYY6Bdxwd2p+ArWjKB7fa2ttD47n1ANtTd3fYCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797036626;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=r1tNtVn30DUwGh5xFZtUJcbEIiOILHF1v7naK2Mbnlg=;
	b=z7wCgfS06vozb2Gb1z++a4s5cFdmpKbJwryHV/n9FivmufrDxNgWLumNI1B3SNJIc/Nk
	 ly5Pw4jZKOS2v0Oe+f6tAn50933UAhGnvsoXs1Dvqb+H31jYZpLjAYoIuCxK1SHm9T7AE
	 /k3oAAK6R1EgAMBcxRwiB4/groTkBwkf0ViaZk05wiJD0xhBo+XRafVZxBLdk9+5uiDkC
	 N6tvw2bGRQJrTR+XT2MA9moGsb9Com5KMpE27mgWKNRjIxxbNqWuXDesEYOqOqFpaymk2
	 OcqrUYzX/4dFBJ9ukosAkDXmIi42RQbl7HSHMFtG3xA8xdbpAcYd21a3ip3QP4aJipg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AzKJFw4B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC4CD606A31D;
	Sat, 12 Dec 2026 00:50:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AzKJFw4B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F13011F01562;
	Sat, 12 Dec 2026 00:50:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797036625;
	bh=r1tNtVn30DUwGh5xFZtUJcbEIiOILHF1v7naK2Mbnlg=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=AzKJFw4BOXHGjohD56iFcE1kOjVIdEkFF12rXzud5UAnPv3lPYIzIAjd6hkJLBXrx
	 KpTIr6qH0tvB0xl7oo47iO57QzDiB93VvrtJNtsIhN4mcRRajNg2/FuPExIiDuE0x/
	 l5behpXE0TNLmCe4A7I+QqQ3sj5vrIIQp5KyU9GTHfMMv7y5gFW9FqDu9XpgrogxjB
	 Wa5DFqdhxEqH2xjKh/e1D69YxYe++BYay9vnvDXsjv6afAMaXTzzvIEVh/yh7KLnrW
	 4xJG6Gkh63aDHgKMM9Prp0hwpQXxzO8zcpO7lKdAgyVRoLIyjmcZMlwy0K0HqreB0E
	 WXJqUnGNdBfCA==
Date: Sat, 12 Dec 2026 00:50:20 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Ayush Kumar <ayushkumar2.0ds@gmail.com>
Cc: dlechner@baylibre.com, nuno.sa@analog.com, andy@kernel.org,
 linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] iio: magnetometer: hmc5843: fix out-of-bounds read of
 sampling_frequency
Message-ID: <20261212005020.214e101e@jic23-hlaptop>
In-Reply-To: <20261211202737.72111-1-ayushkumar2.0ds@gmail.com>
References: <20261211202737.72111-1-ayushkumar2.0ds@gmail.com>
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

On Sat, 12 Dec 2026 01:57:37 +0530
Ayush Kumar <ayushkumar2.0ds@gmail.com> wrote:

> hmc5843_read_raw() reads CONFIG_REG_A and shifts it right by
> HMC5843_RATE_OFFSET to index regval_to_samp_freq[], without masking
> the rate field (HMC5843_RATE_MASK, bits 4:2) first, so bits 7:5 of the
> register stay in the index. On HMC5883L and HMC5983 bits 6:5 set the
> number of samples averaged, and on HMC5983 bit 7 enables temperature
> compensation. With any of them set, for example by firmware before the
> driver probed, the index is 8 or more, past the end of the table, and
> sysfs reports whatever follows it. A rate field of 7, which HMC5843 and
> HMC5883L do not use, also reads one row past their 7-row tables.
> 
> The table is reached through a pointer in struct hmc5843_chip_info, so
> UBSAN does not see the access.
> 
> Mask the rate field, and return -EINVAL for a rate the table does not
> describe.
> 
> Found by running the driver's unmodified source on Linux and, as a
> user-space process, on another OS against the same random register
> contents, and comparing the two: the values read past the table
> differed.
> 
> Tested on Linux 6.8 with a simulated chip, with and without the fix:
> with bits 7:5 of CONFIG_REG_A set, sampling_frequency read values such
> as -1461469528.020621, and now reads the 10 Hz the driver set at probe.
> Not tested on hardware.
> 
> The patch was written with the help of an AI coding assistant (Claude),
> which also found the bug with a test harness that runs the driver's
> own source against simulated chips.

this is way too much info. Testing and LLM bit below the ---
and generally cut the description down to why it can be out of bounds.

More relevant perhaps is this is the second fix for this bug this week and
I've just review the other one.

> 
> Fixes: f326a5250611 ("staging:iio:hmc5843: Added regmap support")
> Signed-off-by: Ayush Kumar <ayushkumar2.0ds@gmail.com>
> ---
>  drivers/iio/magnetometer/hmc5843_core.c | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/iio/magnetometer/hmc5843_core.c b/drivers/iio/magnetometer/hmc5843_core.c
> index fc16ebd31..537ef25ba 100644
> --- a/drivers/iio/magnetometer/hmc5843_core.c
> +++ b/drivers/iio/magnetometer/hmc5843_core.c
> @@ -384,7 +384,9 @@ static int hmc5843_read_raw(struct iio_dev *indio_dev,
>  		ret = regmap_read(data->regmap, HMC5843_CONFIG_REG_A, &rval);
>  		if (ret < 0)
>  			return ret;
> -		rval >>= HMC5843_RATE_OFFSET;
> +		rval = (rval & HMC5843_RATE_MASK) >> HMC5843_RATE_OFFSET;
> +		if (rval >= data->variant->n_regval_to_samp_freq)
> +			return -EINVAL;
>  		*val = data->variant->regval_to_samp_freq[rval][0];
>  		*val2 = data->variant->regval_to_samp_freq[rval][1];
>  		return IIO_VAL_INT_PLUS_MICRO;

