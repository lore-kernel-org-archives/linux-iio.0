Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798639655;
	b=rOjmz7ZCc0VD44O9eSXqOuU8yeeToRKXeae/RDSiaJPxa6aUKSkdjX4jG25Q/oJPnX/A
	 ocjYx6gCciq9Fv/oywiWSStqUt2anRoH9ZBd3xVGl4clBSN6n2MEGV5daQd5HXA42eApE
	 7t/OafRKOnzA2/1U6ewv0a/ti3UBiisM8G9NZ+LUGUuQPXADv1LXosvaiMIK41fEmqUv6
	 PNAAQVp+mDLLDBjzJD92eHyGWnkJdmRRSGhQf+EEHcLHYfJOdFD8GtSrchOkpIPtITdoq
	 98GnpSFMTe0aCpzjk3JL80pkkENmc38HdaVtb7yvCEX5KU9DLLtfcDLGABw5Iod3rXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798639655;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ANaedzCVzbFssNZK1enNGXWzAhILnyCoHgr5KcRBi3U=;
	b=ZdU3zet1HHfzZUa/feyTND7CSKtOFf/2hW77p6NCu8RClWfAa7oWTEJyu1ytebB6N4ub
	 WNDTpdlPmTNrdTgW0PUW/UysIVE4P6yxUX4KbkocTS7mHWw5VkhH0ET/fwNT4h3CiqSQ7
	 u8GfLDmwtq9N4BSpJaPZRwMLkgNa7KDM7Zvh3sk32pH860lSx726HnzYMUoFjlVtC0Jko
	 kx/7qzDX65CZfx0yj3VLm7WbsbEpZpV0BJ4LDVING+tRl8CoWNOmpu9Rmc0kQVvQTK6ZY
	 1u8eOIUbSethtSqJ3HsknnjZRzXKX4yXETC0FVhLrAT6owHGKiMUehpGu0EXN79O0xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QZmbdkps;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ABCE606A31F;
	Wed, 30 Dec 2026 14:07:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QZmbdkps
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 97A261F000D9;
	Wed, 30 Dec 2026 14:07:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798639655;
	bh=ANaedzCVzbFssNZK1enNGXWzAhILnyCoHgr5KcRBi3U=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=QZmbdkpsjtCBSc8sf8HXBvAuh6UsUpaCPzXJjDngRlFMJpaT+sJ/c5xmZfCevog34
	 6aJvPa1edKlrxuRVknTNQmQw7H7E7Dlp1ADxvrZkLdNBttp0lUnxEDnUbeUXeiwEku
	 FJC7DvjY12dVgr2ZoTevde8gJWQ2NWuSxbcnUQPiA31qk/xN12NZUsciLIcvb9uyPV
	 pcDRf9x/wgMBrxQk41rTT5IS2AI6WNCyuU4n9uY1uq4dBMENCWLJBwRp5QvJZJ1QDc
	 6i5le2e+cYNVsHIgbpBYtQMWOr6dqf6yxN1hONAp8oh0djSdTpwGjRocywRkBzwFFI
	 PYwQCabRKtyPw==
Date: Wed, 30 Dec 2026 14:07:26 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Punnay Sharma <punnaysharma805@gmail.com>
Cc: Michael Hennerich <Michael.Hennerich@analog.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, David Lechner <dlechner@baylibre.com>, Andy
 Shevchenko <andy@kernel.org>, Greg Kroah-Hartman
 <gregkh@linuxfoundation.org>, linux-iio@vger.kernel.org,
 linux-staging@lists.linux.dev, linux@analog.com, Marcelo Schmitt
 <marcelo.schmitt1@gmail.com>
Subject: Re: [PATCH v4 1/8] staging: iio: impedance-analyzer: ad5933: fix
 swapped real and imag data
Message-ID: <20261230140726.08cf5fd6@jic23-hlaptop>
In-Reply-To: <20261214145256.196744-2-punnaysharma805@gmail.com>
References: <20261214145256.196744-1-punnaysharma805@gmail.com>
	<20261214145256.196744-2-punnaysharma805@gmail.com>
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

On Mon, 14 Dec 2026 20:22:49 +0530
Punnay Sharma <punnaysharma805@gmail.com> wrote:

> Fix inverted choice between REAL and IMAG when reading channels.
> REAL has scan index 0, IMAG scan index 1, but the code assumes they
> are the other way around.
> 
> Fixes: 32b5eecab0f2 ("staging:iio: Switch the channel masks to bitmaps so as to allow for more channels.")
> Cc: stable@vger.kernel.org
> Signed-off-by: Punnay Sharma <punnaysharma805@gmail.com>
I'm going to nibble away at this series and apply what I think is ready now.
Given there are far too many fixes floating around and this is in staging
I'm not going to rush this one in.

Applied to the testing branch of iio.git. That makes it 7.5 material.

Make sure your next version has correct base and dependencies for sashiko
to work on it. That's easiest done using b4 to prepare the series but you can
do it by hand.

Thanks,

Jonathan

> ---
> 
> Notes:
>     v4: no change.
>     
>     Tested in a virtme-ng VM with i2c-stub. I have no AD5933 hardware, so
>     there is no real sweep and no real ADC data here. The stub holds 0x1234
>     in REAL_DATA and 0x5678 in IMAG_DATA.
>     
>     Before: with only real enabled, the sample is 0x5678. With only imag
>     enabled, it is 0x1234.
>     
>     After: only real gives 0x1234, and only imag gives 0x5678. Both enabled
>     gives 0x1234 0x5678, before and after.
> 
>  drivers/staging/iio/impedance-analyzer/ad5933.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/staging/iio/impedance-analyzer/ad5933.c b/drivers/staging/iio/impedance-analyzer/ad5933.c
> index 51d73c5ab9a1..bd85cb37ca4b 100644
> --- a/drivers/staging/iio/impedance-analyzer/ad5933.c
> +++ b/drivers/staging/iio/impedance-analyzer/ad5933.c
> @@ -624,7 +624,7 @@ static void ad5933_work(struct work_struct *work)
>  		int scan_count = bitmap_weight(indio_dev->active_scan_mask,
>  					       iio_get_masklength(indio_dev));
>  		ret = ad5933_i2c_read(st->client,
> -				      test_bit(1, indio_dev->active_scan_mask) ?
> +				      test_bit(0, indio_dev->active_scan_mask) ?
>  				      AD5933_REG_REAL_DATA : AD5933_REG_IMAG_DATA,
>  				      scan_count * 2, (u8 *)buf);
>  		if (ret)

