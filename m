Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798903218;
	b=gELjtAUOkLDnKitNECtXLcvqSYtHSfTSGI4wCnyptRTNn0WepdjzDef5DTbpwvBcTKGg
	 ZKi0FM33eW5zPaPgBLQegu4mCx6R1ohqt+Wv860qfiYlDKIPNrQ0Ey68TrOgxoKfJ3e7f
	 qpydZHD5rqCJnhge+mfxKvlRnqaf6iMFdK5zDhlGke0y0TfV/C9uzLRcyCs8tCjQ++sd7
	 M82gNtMSYHDwYRnwiYAQjfXXzA/uquQvhL+mYxaj6R0EYAUCA5uiuaZSpzbsD7Q9rAfsC
	 cCSeygFvJKWA9jTxOxGXIjdKktqEXGQw9YpP/k8lOGMmmDRJurpsDnTxdBLbAl3kzZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798903218;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=9ulx+oIgXL9s/U8S4/byfPE6WN8flqWExK3yMgZ8w4w=;
	b=CAU8x6hvqtKxOfrZY8nya5Takh0R9UfTb1iof8EKi6EoJ6t1jgMbA6UP+y2+71FJCG9n
	 4vvmC5aHpIK7AlzrbZADrpjmmE5K2ehg8tuEQOQBuesJCw9whVaoP8uK8ZA0ubxEk8r+H
	 N/R9ozqZfkvkeo+RW0GBxzwQlbrslWJI+x36kJuwy4TfVwxSJHy5EkT0IOcz/TK8Js0Gq
	 yz+AzwwygmkjOXf4TAueirJd3oYcSWIU3Gz2TLvJ6/MV/l2RroJ+wH5rgTseA8NbAp21d
	 Oloc3+CTBqVMDRLtrYtbt7MUZVn28vKAJKgGSXWKL61xgf4NHUZU+6HDmlbo6Zlm+Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cd4DHT50;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C7C2606A31F
	for <linux-iio@vger.kernel.org>; Sat,  2 Jan 2027 15:20:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cd4DHT50
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B7FE1F000CA;
	Sat,  2 Jan 2027 15:20:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798903218;
	bh=9ulx+oIgXL9s/U8S4/byfPE6WN8flqWExK3yMgZ8w4w=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=cd4DHT50AzXGAbTXIlX6y5PZZnKLDtqxvDFtNT4EKRN1e8/Q5GE82eww/t0GcAfC5
	 WKbhu9av8FfXdgLPjhLHODU/8yIKXT3lqAYUnLaKH7CCBKrkJufn9e4x2V/V3BPJgx
	 7RUtP1hJL2qbJAQo8/IVW0a5oZeHwiImBnwMBJC3eFztoqK/9sJcJEiREUf+/vQJk3
	 88S7WZQpzJptWPCVXW7xdZztKxAJ1tnJkuEQ6L+4rF3X9tWkw3C0NTxu6ROK7QZXB7
	 nt6wUS6KtKj1esd/Jl4pMX4br6NOg9LEjtm/4RFl1n8CjekHsStSrbaV6xDk6DyXI0
	 BZhTgoIYl3kVQ==
Date: Sat, 2 Jan 2027 15:20:09 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Miao Li <limiao870622@163.com>
Cc: dlechner@baylibre.com, nuno.sa@analog.com, andy@kernel.org,
 crofts@kernel.org, jorijnvdgraaf@catcrafts.net, rva333@protonmail.com,
 rafael.guimaraes.dias@usp.br, u.kleine-koenig@baylibre.com,
 linux-iio@vger.kernel.org, Miao Li <limiao@kylinos.cn>
Subject: Re: [PATCH] iio: light: stk3310: add chip IDs for STK3310-SA and
 STK3311-9
Message-ID: <20270102152009.6474485e@jic23-hlaptop>
In-Reply-To: <20270102085549.290037-1-limiao870622@163.com>
References: <20270102085549.290037-1-limiao870622@163.com>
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

On Sat,  2 Jan 2027 16:55:49 +0800
Miao Li <limiao870622@163.com> wrote:

> From: Miao Li <limiao@kylinos.cn>
> 
> The STK3310 and STK3311 chips have variants called STK3310-SA and
> STK3311-9, which report different chip IDs of 0x17 and 0x11.

Hi,

Do you have datasheets, or example platforms with these on?
I'd like a bit more info to support adding them if possible.

Thanks,

Jonathan


> 
> Both variants are register-compatible with the other Sensortek
> proximity and ambient light sensors already supported by this driver,
> so only their chip IDs need to be added to the known-ID list.
> 
> Signed-off-by: Miao Li <limiao@kylinos.cn>
> ---
>  drivers/iio/light/stk3310.c | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/drivers/iio/light/stk3310.c b/drivers/iio/light/stk3310.c
> index 8f640ab10677..77e8b3b20969 100644
> --- a/drivers/iio/light/stk3310.c
> +++ b/drivers/iio/light/stk3310.c
> @@ -56,10 +56,12 @@
>  
>  #define STK3013_CHIP_ID_VAL			0x31
>  #define STK3310_CHIP_ID_VAL			0x13
> +#define STK3310SA_CHIP_ID_VAL			0x17
>  #define STK3311_CHIP_ID_VAL			0x1D
>  #define STK3311A_CHIP_ID_VAL			0x15
>  #define STK3311S34_CHIP_ID_VAL			0x1E
>  #define STK3311X_CHIP_ID_VAL			0x12
> +#define STK33119_CHIP_ID_VAL			0x11
>  #define STK3331A_CHIP_ID_VAL			0x5E
>  #define STK3335_CHIP_ID_VAL			0x51
>  #define STK3337_CHIP_ID_VAL			0x5F
> @@ -109,9 +111,11 @@ static const struct reg_field stk3310_reg_field_flag_nf =
>  static const u8 stk3310_chip_ids[] = {
>  	STK3013_CHIP_ID_VAL,
>  	STK3310_CHIP_ID_VAL,
> +	STK3310SA_CHIP_ID_VAL,
>  	STK3311A_CHIP_ID_VAL,
>  	STK3311S34_CHIP_ID_VAL,
>  	STK3311X_CHIP_ID_VAL,
> +	STK33119_CHIP_ID_VAL,
>  	STK3311_CHIP_ID_VAL,
>  	STK3331A_CHIP_ID_VAL,
>  	STK3335_CHIP_ID_VAL,

