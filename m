Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797782472;
	b=XPOym9xHYS508NbhyNDZPs5HA6DFI9B4OY3rwIboXKZd41tg+8LSwT9fOwbyWdPoUQdD
	 JX3XYeeaBU2pu5svwbgf20/3DBKazOiCwbnWk3yYama41YEZNtuoAlzp7zDsXOFTHf6BZ
	 c43M8Qm0u3rG8JetqktledVc1xaQtSfqlYH/JDbuDO5aQbKxGNPpx20BsN9zFtx7JfPDk
	 CLrsTYGhmlzNtiKUGDo0S7KWriaeIGg5KIv0ZRObJ2JuRY7fV+DZJSLdhru0hyMpQnW5R
	 Te7qAZS6l3DetGhP/aLK2mQf7BzUTNyvbHQoZ9IovX8/fjFF3/kC83pcGPD5V9X7edQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797782472;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=BXEgZEvGpm3Vu+fV5AabU+OvmfdDZTc2BTXLoZ6v3bU=;
	b=34ggs7tkDxS1tmERlaGHAU+HGsK+ExnP2HFNQZfWp4+6kh6NmJNYYWpxaDRW8c5WeWHj
	 gqCan0Z1ydWsBiiDshr9Z46XyBaA4+V39iS+shF+l873tTzaaoLoG3eHwHqP3wu93nBIs
	 Tz6TrOC/VLanTDG6DrgE4TD3bTksZ2DXJfHJntxVeXN03vyJQFc41TvENYUT0UVujRu47
	 zbdKG2H036c3L7AM7lQXD7Mnel1uHsun8x2c0vTZD4tNOalRsUcYmun0KDKXqg/0Eeqgi
	 /s0WgMjulX9Sg61pciI5YZrWR7sOHgDyNpSCeJeMsxhCK6VDXtwiCPJSA2ZAEXtcIzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XM6g4NUP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B32C6606A31A;
	Sun, 20 Dec 2026 16:01:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XM6g4NUP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AAAFF1F000D9;
	Sun, 20 Dec 2026 16:01:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797782472;
	bh=BXEgZEvGpm3Vu+fV5AabU+OvmfdDZTc2BTXLoZ6v3bU=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=XM6g4NUP79lgUXc6dvzwB4KTEzw3vZ1cUBTDgpRQyRSBw0l1dkDTztPrNIJFVK1jm
	 27SfUuJbrSfc9CJh+GLIP4UqEiKm56qPYpgM9lvFhjxuAubT4CR8GjYIVU7R7ZSoT7
	 cH4HzzYAS28KQb+LzpBc5VunkLx+OBnQT4TRnmJKQBxGk1hkeEleT6XSDrWs/g5uzW
	 PsWTLQSkveD4yM7XIJ1lUX29ledWqpbp4h2cmR+DtEURHzbA3jxPQS9y/6bejzv60E
	 XQg7uJWh1uhhBLSxnvGT6ssMFoRwNbZWcgKxB1BWuzZ/FvFUu0VVRZj1YoxbKiZ9Hr
	 E5wdohLNgVQKQ==
Date: Sun, 20 Dec 2026 16:01:02 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Janani Sunil <janani.sunil@analog.com>
Cc: Marcelo Schmitt <marcelo.schmitt@analog.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Michael Hennerich <Michael.Hennerich@analog.com>,
 David Lechner <dlechner@baylibre.com>, Andy Shevchenko <andy@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Ana-Maria Cusco
 <ana-maria.cusco@analog.com>, Conor Dooley <conor.dooley@microchip.com>,
 <linux-iio@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <linux@analog.com>, <devicetree@vger.kernel.org>, Janani Sunil
 <jananisunil.dev@gmail.com>
Subject: Re: [PATCH v3 20/21] iio: adc: ad4170-4: Prepare for per-device
 analog input layouts
Message-ID: <20261220160102.385be2b8@jic23-hlaptop>
In-Reply-To: <20261218-ad419x-release-v3-20-8c0cc98464b5@analog.com>
References: <20261218-ad419x-release-v3-0-8c0cc98464b5@analog.com>
	<20261218-ad419x-release-v3-20-8c0cc98464b5@analog.com>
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

On Fri, 18 Dec 2026 16:10:40 +0100
Janani Sunil <janani.sunil@analog.com> wrote:

> Move the number of analog input pins into chip_info and use it to
> validate channel inputs, excitation outputs and voltage bias pins.
> Size the pin tracking and voltage bias arrays for up to 16 ordinary
> analog inputs.
> 
> Track AINCOM separately and make its availability a per-device
> property. Keep all existing parts at nine analog inputs with AINCOM
> disabled, preserving their pin validation behavior.
> 
> Signed-off-by: Janani Sunil <janani.sunil@analog.com>
Applied. Thanks,

J
