Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798638901;
	b=MJ0m+Ik9IdxJWLW0T39gj7M8bjhNb1QNs9JZ6qRpV+fTuoUJSyCrWkNht8EmyiS+hL1H
	 X80/wpu5JJ0/ckSXPDUKUEMfCtCKG1TO0+ZC5Z8yyxerpcd4l9THe/eVjLmyl7EWNQ/Z9
	 FNMJAdKURiJSa3rSB9lmWYj4kE5EvR24xuUC15mW1Kx9dTyRcNfTTaxLH5fmeXPqylZP1
	 Ek+gTcu28kXaq7ObqJlCmhLSwc/u1iA326/5beELR81GhrBFtwxDcq+sKGaIifUJBVJ6D
	 rqAJUONzw7FTOMCrBpQ4GgORiaQTBy1c3Xct1Sq+SucmTcmCqT9SIEH/1t5ejHvE9pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798638901;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=UaomBP/1A1ZEdzidyD4BQdNSeo43uPeG8aMB6p24BgU=;
	b=YJ+Snj4X0ZLCvrvxxX8Z2mnph21bklHSseli24lh1a0mMcKi7Mrt8Db9s1ca72NsfdJt
	 tbCqnoj6iPQ/vHH7Lp5pR7M9+Yowvl6wRiWUDjOLJNYIzgQou/SZTQbUe627lKXBwiCTV
	 crJWUiQG8V3ekOQ0zsTEkTHSDq3LWy/iDSThkFVRseiumFKah/aUsirYLyfoaLN+7+KWj
	 evKXBlZSVFRvG//k8hNHdza5hMKCpOq39AjAYny7OyRAeHWA8JDw6N9UQh1ayjEzYXgxr
	 Pes7do3WYZGywcjBN+FmcYuYQP3QeIetl8wKv+sEqGE0jlCJgoRUfdmO4njJfitcUQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bx9SVftf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD837606A31F
	for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 13:55:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bx9SVftf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD4991F000DB;
	Wed, 30 Dec 2026 13:54:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798638901;
	bh=UaomBP/1A1ZEdzidyD4BQdNSeo43uPeG8aMB6p24BgU=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Bx9SVftfqxzrwmqAh5FjwJsg/B1aMd+0U2+aKx53zMpUd7cGoNL7eZp4/GRRsbgWr
	 ZGtICqkp97mGrrnbTv5UNvIxJO4dC+PtKrA2YkR8kvawhomv0MDbRdWJFb0Qpsl2pP
	 1Jmft1FcHgh1DXMVKx9fbD6NHBfHO9JsJnDYvRegEG44CcBhBlMHCZ9/uUxW1n29A5
	 caGj/BkJGnJUK4pO9+W6hgycTP5mbzKkJx1GmY0RBjSEb4JbkhwTAv8ZfqywBq8iwO
	 5/4oljPEP6ob6A6XSrvf4ckAkziYnnOmxi/DkMvHM86LSfsVCQVPIYNkpeNh7vS0oC
	 gSi12JGnbhVSA==
Date: Wed, 30 Dec 2026 13:54:50 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Cc: maoyixie.tju@gmail.com, Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy
 Shevchenko <andy@kernel.org>, Denis Rastyogin <gerben@altlinux.org>,
 Nishant Malpani <nish.malpani25@gmail.com>, David Lechner
 <dlechner@baylibre.com>, Michael Hennerich <Michael.Hennerich@analog.com>,
 Crt Mori <cmo@melexis.com>, Antoniu Miclaus <antoniu.miclaus@analog.com>,
 Jagath Jog J <jagathjog1996@gmail.com>, Marcelo Schmitt
 <marcelo.schmitt@analog.com>, Marek Vasut <marek.vasut@mailbox.org>,
 Jean-Baptiste Maneyrol <jean-baptiste.maneyrol@tdk.com>, linux@analog.com,
 linux-iio@vger.kernel.org
Subject: Re: [PATCH 3/8] iio: temperature: mlx90614: check the IIR code in
 mlx90614_read_raw()
Message-ID: <20261230135450.639aed37@jic23-hlaptop>
In-Reply-To: <20261214-iio-register-value-checks-v1-3-2b1df35ea10b@gmail.com>
References: <20261214-iio-register-value-checks-v1-0-2b1df35ea10b@gmail.com>
	<20261214-iio-register-value-checks-v1-3-2b1df35ea10b@gmail.com>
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

On Mon, 14 Dec 2026 14:44:03 +0800
Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org> wrote:

> From: Maoyi Xie <maoyixie.tju@gmail.com>
> 
> mlx90614_read_raw() reads the IIR code from the EEPROM config register
> and subtracts iir_valid_offset to index iir_values[]. On the MLX90615
> the offset is 1, since code 0 is forbidden. A code of 0 wraps the u8
> index to 255 and reads past the end of iir_values[]. The driver only
> writes codes 1 to 7 in mlx90614_iir_search(), so this needs a chip or
> bus that returns a value it should not.
> 
> Check the code against iir_valid_offset and return -ERANGE.
> 
> Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
Applied patches 1-3 to the testing branch of iio.git.

Thanks,

Jonathan

> ---
> Found with a CodeQL-based static analysis tool that we are developing.
> Reproduced in a userspace harness under UBSan. Not tested on hardware.
> 
> I used an LLM to help write the harness and this patch.
> ---
>  drivers/iio/temperature/mlx90614.c | 6 ++++--
>  1 file changed, 4 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/iio/temperature/mlx90614.c b/drivers/iio/temperature/mlx90614.c
> index df7dacc59fde..866e2748949d 100644
> --- a/drivers/iio/temperature/mlx90614.c
> +++ b/drivers/iio/temperature/mlx90614.c
> @@ -327,8 +327,10 @@ static int mlx90614_read_raw(struct iio_dev *indio_dev,
>  		if (ret < 0)
>  			return ret;
>  
> -		idx = field_get(chip_info->iir_config_mask, ret) -
> -		      chip_info->iir_valid_offset;
> +		idx = field_get(chip_info->iir_config_mask, ret);
> +		if (idx < chip_info->iir_valid_offset)
> +			return -ERANGE;
> +		idx -= chip_info->iir_valid_offset;
>  
>  		*val = chip_info->iir_values[idx] / 100;
>  		*val2 = (chip_info->iir_values[idx] % 100) * 10000;
> 

