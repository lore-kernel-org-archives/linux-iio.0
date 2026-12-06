Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796601492;
	b=ugH9UpxIa5plQ1aoKPPB7Pf4ggrkF44/2UOSacQivw4Fzbes0Hu9jf6PCCk5f1eouHC0
	 ZySek5ah0u9tq6v+0rPdQ5knuTnggHADRsuLrO12ryq3Nlj6uhAVOssKTvNTW3Rs367zj
	 7bbTubLBPZZaG3fxfeyroIYa4OOKE0c3K3gBp/8wuS6Qe5PXZdps59OQrWAmCNb334IxS
	 +IoHu48VGOHNJonFiIAutG7NRJwKpkvgZBLdkYsPfwjE073f/kZY8gAIgimIUEQr6NUI3
	 Clh7tG/9l2/kFAMX9HvQuc/0sAqrFDQ1ndLtwhZ9UmV3XUkal65qQ+yOc3QOb468bTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796601492;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=t4Xep8jqZvWAOnHMM4yYlLxGveICgmVzXiyQr5Z1hhk=;
	b=AnvfTAEjlhjDK6X2GfvcVun8NjXpeeJrCJn467vH4PjNRcHrxspBIRqj2mHcQUXJTmBy
	 JKLBXHBcC4Nn3zyjHQvslMo9MP5K8acHv0mZXPw3wxPOjoiDJIBK3u7idD6Wq9/Mu/y3u
	 K436xDU0kvqJUYh7uunfDvFmJt1cY+6nnI8hv99omLC6JW2NB+X7VzFrZgDqXvQspzuCt
	 TbrQ2q9axGSSMki8Oo/Lj1KBfS/3u88AaFDfX4SPN9StDbeyQWE9SGWZDYgjxLLN9AGCR
	 cEGVH7aDC5XawrHdzFdYzkrOpyVXC7WmIGIZ37tocMfKgrdB65UU2UMjuUb4Q47re0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CQUeNCit;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78CD9606A31F;
	Sun,  6 Dec 2026 23:58:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CQUeNCit
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 430DC1F00A07;
	Sun,  6 Dec 2026 23:58:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796601492;
	bh=t4Xep8jqZvWAOnHMM4yYlLxGveICgmVzXiyQr5Z1hhk=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=CQUeNCitb5T8Pkaimjfz6gZD15VehDHB4k9SGwS/n2rlGYasswGrFiZEFzsk3wFz+
	 GEHeo8UUo8VCA1iRMLL7TYwnEClHE+D/Jyw49YYf7rt0zZyGV0UH8kHX9wmBLDRBB4
	 rclmGli6s/3Id7UJYzMRHqg/5qGd9wT6KY5g1Vqbe9QV93Wq251GWHDSEAJ5TJQ17F
	 db3YGrHPcR7ZMuGfs1NyM86xNT7+975bphqLESds/3QSF/Wb2Cw/+lBSOTRfiuizgh
	 bak48rACsAo/WKC48PTV4KFf4qKApY7baj+X1QkqdFqCZOxmqlD+6ulRXIR9tF5aIG
	 RKHz1YDKst1OQ==
Date: Sun, 6 Dec 2026 23:58:06 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Punnay Sharma <punnaysharma805@gmail.com>
Cc: Michael Hennerich <Michael.Hennerich@analog.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, David Lechner <dlechner@baylibre.com>, Andy
 Shevchenko <andy@kernel.org>, Greg Kroah-Hartman
 <gregkh@linuxfoundation.org>, linux-iio@vger.kernel.org,
 linux-staging@lists.linux.dev, linux@analog.com, Marcelo Schmitt
 <marcelo.schmitt1@gmail.com>
Subject: Re: [PATCH v2 1/7] staging: iio: impedance-analyzer: ad5933: fix
 swapped real and imag data
Message-ID: <20261206235806.29ffcc6c@jic23-hlaptop>
In-Reply-To: <20261205072727.72026-2-punnaysharma805@gmail.com>
References: <20261205072727.72026-1-punnaysharma805@gmail.com>
	<20261205072727.72026-2-punnaysharma805@gmail.com>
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

On Sat,  5 Dec 2026 12:57:21 +0530
Punnay Sharma <punnaysharma805@gmail.com> wrote:

> With only in_voltage_real enabled, every buffer sample is the imag
> value. With only in_voltage_imag enabled, every sample is the real
> value. Nothing reports an error.
> 
> ad5933_work() picks the register to read with
> test_bit(1, indio_dev->active_scan_mask). But real is scan index 0 and
> imag is scan index 1. With only real enabled, bit 1 is clear, so the
> driver reads AD5933_REG_IMAG_DATA (0x96). With only imag enabled, bit 1
> is set, so it reads AD5933_REG_REAL_DATA (0x94). With both enabled, the
> read starts at 0x94 and covers both registers, so that case works.
> 
> The driver tested bit 0 until the bitmap conversion in the commit
> below changed it to bit 1.
> 
> Test bit 0 instead.

Too much info.   Simplify to something like

Fix inverted choice between REAL and IMAG when reading channels.
REAL has scan index 0, IMAG scan index 1, but code assumes they are
the other way around.


> 
> Fixes: 32b5eecab0f2 ("staging:iio: Switch the channel masks to bitmaps so as to allow for more channels.")
> Cc: stable@vger.kernel.org
> Signed-off-by: Punnay Sharma <punnaysharma805@gmail.com>
> ---
> 
> Notes:
>     v2: no changes.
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

