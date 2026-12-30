Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798631235;
	b=BOnN3+9SVl7VjfnPVVwYmLwIP5a5TZ7m2RT5QXKXkYu7GBSQimqhb0pK7z6kgN4b1yzq
	 HJhpjg4qeoPckIE8hRUqgLTZXm+1xvVnimgwQJGscln0ardRmtz+gLXP5tDqHA3cvVbc/
	 rmbQolbIPsEYg4QAaye0UJ9JyYA8ARSORDGZLGG69RPHWsk/EmU8PfOvf9A9TLYnkbHU1
	 aGpyZuavhBlEZcNgg7jM+/XxYf8VOsVd+RSO2Y0R45e8McLIFyM3oFl0ByghXyYtPOlOY
	 pyvoFJr+Mnb0IxfCUjtINH9vGC8zwpqi+sgakFivLmA5RA80AuGhZbs6neRdRv1MR1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798631235;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=JdnUdT2bvIQdLnTG/TJ96xdmiRaK447YVyxB1rCZRH8=;
	b=OQ+pggtbj0pJBAWO+nOr5/AlSLzPX/AlUTKYk5clP35chLwgCtbi2qMADQj4tMXDaXy4
	 dI7xZBiq6O5xMUaZgYKw8OL7sznOzY0JSdKqE8fV23PxAAfNUVDTLyZGIWP3r8CGCgzNL
	 Y24zNYkIYnCg0fDtW2m71rkqsqTQT4qbO7ITIbR0qoHMZ8MJ5abbqHa+GbxiF3K4ur0TI
	 rEfNNTyafUdiRw53wFAZJ4LOCqEZ0JiOqxzYkaNQBadb9FzTesehP9/DUVfgJrw/TfQ12
	 023GjEGH7serB+Ce7fQw7gVhzxADX5Gb+1mjMTvboEaEUfFVRkSDQ3y97jZCoIa5HTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g1zdgVFM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FEC7606A31F
	for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 11:47:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g1zdgVFM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E0961F000D9;
	Wed, 30 Dec 2026 11:47:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798631235;
	bh=JdnUdT2bvIQdLnTG/TJ96xdmiRaK447YVyxB1rCZRH8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=g1zdgVFM6X/yaw2YdMeZt6S7rXTkQ+wMZ1Xp40a8jqRQO0trhnaOq1vNSCffyfmEJ
	 e4jLjf7NL2nwdHTsHXeTy7vtnNW+oGoiN7OSBMtxwLbQz1Y3md8A99G/CstkhijJ23
	 N7oEHZT+zFzQCI3I/HJNUlMpVBpvtf1lXxzeC7y3Z6VxVEJX4w23fTqMZLXHpIKcbu
	 Rqw2b7Y6aY8nLnq6H8Vh80n/Bi/CY33Pq+wOu/oTRu0cpzscQCghh0wrwAwYf+0S2h
	 G24svAfS5KEtW6U9MhMnwUL7NXwrVprJB0owMA4rpFk1gTtXp34Ock7DmSR3s10/Uv
	 kxZBRvZ0J6csA==
Message-ID: <67b9827a-64c0-4b71-a439-4f147e91daeb@kernel.org>
Date: Wed, 30 Dec 2026 12:47:11 +0100
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH] iio: chemical: sgp40: fix whitespace issues
To: Andy Shevchenko <andriy.shevchenko@intel.com>,
 Congqiang Gao <2653430692@qq.com>
Cc: Andreas Klinger <ak@it-klinger.de>, Jonathan Cameron <jic23@kernel.org>,
 David Lechner <dlechner@baylibre.com>, =?UTF-8?Q?Nuno_S=C3=A1?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 linux-iio@vger.kernel.org
References: <tencent_78EBF66094F45B49010EB3E42BD5BF858305@qq.com>
 <azPABT4oBpiZrRh3@ashevche-desk.local>
Content-Language: en-US
From: Joshua Crofts <crofts@kernel.org>
In-Reply-To: <azPABT4oBpiZrRh3@ashevche-desk.local>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 29-Dec-26 15:13, Andy Shevchenko wrote:
> I have a mixing feeling about this. The code can be improved in other aspects,
> such as use of BIT() instead of plain (1 << ...) cases. So, gradually it may be
> moved towards better indentation while doing real improvements.

I'd be a bit weary of using BIT() here, as these are calculations, not masks.

Sashiko also points out that this causes type promotion as BIT() expands to unsigned
long, promoting and messing up signed types.

-- 
Kind regards,
Joshua Crofts

