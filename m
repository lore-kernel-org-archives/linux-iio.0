Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797119580;
	b=BAzGr7S+3fWc7Aw5uAm+H4DqpqwongKhH/P/tWwTnNG6m+DncQ1NixqoSO1DD03mkOn+
	 hUWnPQZaZXNAvaZDg5jPzSTe9ogytk8LuKWjRY0cI0y99I7or7ihdTHE1I8wxa8eqaBRE
	 OK2z0XE6SSmvEFzanr/tvBqM8ZeskfX7pQqjfR5iPOgy84EWAEa+7odD8sLziSfFczaku
	 INf//IWCPw3MUMr/RDFC5cXd525Tj0gAnDUnUJnLvDUOygePrgXcTifd6f9Kaw6KB9Ye7
	 o7P02SfvGSf9Y8bT20HcNwja4JO+VjUMRxNQnGhE6nXk9pSnr8fTw+7B8pjV47CnF6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797119580;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=1kXTnz+jp5HeddU/I8+HqYTfRRcflHAGZQeXst4fivU=;
	b=pZ/GcFc70mpbAXraFl4VruApNo05nj+xZE9ZE9cwUatQQwvFrmOZGvEQlzTrKIsVE7T1
	 jlibrYyhJ11CIMRmzsZTZXhaJYrwMYy3fKfrcogvFln6yaiZAknSiSPugB3jb5+skiNSn
	 PTXeRuPMuphgvSpUMdxzqSwxAy0CX5qaiI1UJU5yGIZ8qdedoNYDjx06h/tGgQhsULXji
	 aIYeKkXppG6KVO2GZuCUO9yE9jfGvnlGHA4jtyXH+jsZIKnN8IszzUnfGEbxe9w2TAs38
	 9vQzGmq3NOzYM9g7SJiYt/6Vb1hbLY/g8iih2KKlCxA0X1boeLNBcS+1I2V4u8tq9FQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ap+OhHs5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 292A1606A31A;
	Sat, 12 Dec 2026 23:52:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ap+OhHs5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 276FD1F00936;
	Sat, 12 Dec 2026 23:52:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797119579;
	bh=1kXTnz+jp5HeddU/I8+HqYTfRRcflHAGZQeXst4fivU=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=ap+OhHs50tGzuTvkbmFkbVKaXZ21mmHDI7rOjPbHg/z7VY6nnwdae7oPEr9Okchla
	 7Z+5Is5rBj48ghraqi+FV75Vv8oZH3H8PVF5squVwof3L+RZOXVytKKCswnaBhQMUz
	 DP22Gm731ojg1ZztBZuR0KnNnEnf8BAHXF/s0iPaYNKxGk44I8Jbw7lBpzXu5XDvyG
	 4DoidPoX4AEcWNgPsK9yMFHSKIEaJjA5uJ/Iq7aE7eSqihRgKEXvhef/w/2T4j0w4m
	 NcXw4v7vv2xcYvVkNj340gEEfK4XdNILe7Z7WtCQYxshNhnKymeiI9bBrnCtjV4BgW
	 1saL70D37OA2A==
Date: Sat, 12 Dec 2026 23:52:56 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Rupesh Majhi <zoone.rupert@gmail.com>
Cc: Andy Shevchenko <andy@kernel.org>, Antoniu Miclaus
 <antoniu.miclaus@analog.com>, David Lechner <dlechner@baylibre.com>, Eddie
 James <eajames@linux.ibm.com>, Jonathan Corbet <corbet@lwn.net>, Lucas
 Stankus <lucas.p.stankus@gmail.com>, Marcelo Schmitt
 <marcelo.schmitt@analog.com>, Michael Hennerich
 <Michael.Hennerich@analog.com>, Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>,
 Petre Rodan <petre.rodan@subdimension.ro>, Randy Dunlap
 <rdunlap@infradead.org>, Shuah Khan <skhan@linuxfoundation.org>,
 linux@analog.com, linux-doc@vger.kernel.org, linux-iio@vger.kernel.org,
 Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH v5 7/8] iio: pressure: dps310: mark FIFO_STS and RESET
 volatile
Message-ID: <20261212235256.62b4cdc9@jic23-hlaptop>
In-Reply-To: <20261212095408.134360-8-zoone.rupert@gmail.com>
References: <20261212095408.134360-1-zoone.rupert@gmail.com>
	<20261212095408.134360-8-zoone.rupert@gmail.com>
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

On Sat, 12 Dec 2026 11:54:07 +0200
Rupesh Majhi <zoone.rupert@gmail.com> wrote:

> FIFO_STS follows the FIFO fill level and RESET is write-only, but
> neither is in the volatile list, so regmap answers reads of them from
> its cache: FIFO_STS with the first value read, RESET with the last
> value written.
> 
> The driver reads neither register, so this only shows in debugfs. Mark
> both volatile.
> 
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/#/patchset/20261206100326.45569-1-zoone.rupert%40gmail.com
> Signed-off-by: Rupesh Majhi <zoone.rupert@gmail.com>

Is this one technically a fix given regmap has it's own
debugfs path for reading registers (writes are disabled
without hacking the kernel).

Perhaps needs a fixes tag, though I'm not going to encourage
anyone to backport this particular fix.

Other than the changes you've already said you'll make to patch
1 this series looks good to me.

No rush though as new material / cleanup is now 7.6 material which
is ages away.

Thanks,

Jonathan


> ---
> readable_reg would not help with RESET: regmap answers a read from the
> cache before it checks readable_reg, and the driver's writes put RESET
> in the cache.
> 
> Tested on a BeagleBone Black with patch 8, direct_reg_access against
> i2cget during a FIFO capture at 1 Hz. Before: FIFO_STS read 0x0 in all
> 40 reads while the bus showed 0x01 in 17, RESET read 0x9 or 0x80.
> After: FIFO_STS matched the bus in 39 of 40, RESET read 0x00 as on the
> bus.
> 
>  drivers/iio/pressure/dps310.c | 3 +++
>  1 file changed, 3 insertions(+)
> 
> diff --git a/drivers/iio/pressure/dps310.c b/drivers/iio/pressure/dps310.c
> index 74d4111b5e29..52d26413b3f3 100644
> --- a/drivers/iio/pressure/dps310.c
> +++ b/drivers/iio/pressure/dps310.c
> @@ -90,6 +90,7 @@
>  #define DPS310_INT_STS		0x0a
>  #define  DPS310_INT_STS_TMP	BIT(1)
>  #define  DPS310_INT_STS_PRS	BIT(0)
> +#define DPS310_FIFO_STS		0x0b
>  #define DPS310_RESET		0x0c
>  #define  DPS310_FIFO_FLUSH	BIT(7)
>  #define  DPS310_RESET_MAGIC	0x09
> @@ -734,6 +735,8 @@ static bool dps310_is_volatile_reg(struct device *dev, unsigned int reg)
>  	case DPS310_TMP_B2:
>  	case DPS310_MEAS_CFG:
>  	case DPS310_INT_STS:
> +	case DPS310_FIFO_STS:
> +	case DPS310_RESET:
>  	case 0x32:	/* No documentation available on this register */
>  		return true;
>  	default:

