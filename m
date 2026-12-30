Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798631422;
	b=S21+UEalJhgqw7Exhj7NEUxBdqgY9OeTjG/s4Q6vLScprGTTc1udYLhCWqNUR6wvO9GA
	 wDne64nxpM8lTcfKC5Ow3+ZCuLul7j/zkz3wn1omrfPeLiGUGRFw2EtVjjxmC+92Eejzm
	 n0dJ73FwRFP1uUKXfP66R+8iE3P8ll6ZL9ywgKUCqqEjh0rhlP/kUbsmaWzY6KETUoOVk
	 C7ksFgpmLF/KVptIBxChbyHHBh9sZ8DQQw+Kr/rELZmOkRzos8zo3zvBW8QrPzsRTYuZf
	 Nw9WPQt4G8d63wop6cwEpo2EuNg3xwmKnHmyJHy6FeUa68hsD4+YrQ/nenPgN3YlZPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798631422;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Fd4gWv6oDW5ETP5ExY43X2o01fkLk8yjbXMDjMYihcE=;
	b=zxPXv3PA6+CYfdDMQeWJPimuwvAffSvBrrY6XEVYkYbMIvNBIVQP2jYS1L+FJrKFI1yC
	 9G5ZpoiRphsgyNiDfp1FKsEdvmME/x0eGHc2OvpXbcsmdFZ7OTLGA3rhlmhhO1Dx085oN
	 vaS3TVpwHj0fU5KKWTK9iyZf1kjn4MB6Mk0d0ZUmAzVLr/eS7xTUgWEv1AGmrgAPyFije
	 tKWxan9FwNXmPOgrN9pWijKM5BggqkjTNu7ckTfMU+l3dtjUBakb69M2NHxuRmePFF1tI
	 8ehmUVVKaH06sLaIaf0v6b/eb/oa1ROk+Wx9IGIEzIDiNMDVKRmFpPvY9eFbuKaY2fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gel+bQJH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06C44606A31F;
	Wed, 30 Dec 2026 11:50:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gel+bQJH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 962FE1F000D9;
	Wed, 30 Dec 2026 11:50:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798631421;
	bh=Fd4gWv6oDW5ETP5ExY43X2o01fkLk8yjbXMDjMYihcE=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Gel+bQJHCYxQh0Kthht4khCemNFoY76THGiHLfDGyn+LbJiEaATIe/HtdYCwz34Qq
	 fZuQlI9xh1nC5xlOoDMqjzYTzN/j1KV5OFtZGj2ahj/a8KwfN4VzY5Avv6Z1sukGva
	 ZuQ66dLSpktiLsCXCca1bHO5pKwYtoIfGw55kIveRx56XVx0/1h0xMqo4RTZ7gIiIH
	 5P2CMuekxgusMPQ3gifpNoHrLSE8S9ql7ZP1Uz0ufXuGEw2DSmM6thTP1DYhwZXvcG
	 iTs6tO0B7XxoMKdl2d6KgdDmQ5LXowPh3PrZB2Whr8zAcv80sHlqiGkYddjd2QLB7j
	 OIahqvJv7OBqQ==
Message-ID: <22d1ca51-fc62-4232-b197-9505add80e8f@kernel.org>
Date: Wed, 30 Dec 2026 12:50:17 +0100
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH v5 2/3] iio: accel: bmc150: take the lock before checking
 ev_enable_state
To: Gabriel Rondon <grondon@gmail.com>, Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>, =?UTF-8?Q?Nuno_S=C3=A1?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Maxwell Doose <m32285159@gmail.com>, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org, Stepan Ionichev <sozdayvek@gmail.com>,
 Yash Suthar <yashsuthar983@gmail.com>, stable@vger.kernel.org
References: <20261230092048.59286-1-grondon@gmail.com>
 <20261230092048.59286-3-grondon@gmail.com>
Content-Language: en-US
From: Joshua Crofts <crofts@kernel.org>
In-Reply-To: <20261230092048.59286-3-grondon@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 30-Dec-26 10:20, Gabriel Rondon wrote:
> bmc150_accel_write_event_config() compares the requested state against
> data->ev_enable_state before acquiring data->mutex. Each axis has its own
> event enable attribute, but all of them share ev_enable_state, so two
> concurrent writes of the same value can both pass the check and then both
> call bmc150_accel_set_interrupt(), which counts users.
> 
> After two such enables the count is 2 while ev_enable_state is 1. The next
> disable only drops the count to 1 and clears ev_enable_state, further
> disables return early, and the interrupt is left enabled.
> 
> Do the check with the lock held.
> 
> Fixes: 3e825ec98d36 ("iio: bmc150: introduce bmc150_accel_interrupt")
> Cc: stable@vger.kernel.org
> Signed-off-by: Gabriel Rondon <grondon@gmail.com>
> ---
Reviewed-by: Joshua Crofts <crofts@kernel.org>

-- 
Kind regards,
Joshua Crofts

