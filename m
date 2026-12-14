Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797218242;
	b=Eq668D7g8VIV+mQSJIDSZ8vPzeexfgzMLf9EQHTVw5tqudWc3m8Jk5IbEN4s+GHzF/p6
	 suSvV1/hZKpvXWMS3yWMQQF3+5voeLvQTAtwoGcsJUmDeu9u9cQd2afIW025iKietlQ0t
	 5Gn2vQ7qPV61q5wom/KzU4HkSHATUtJ8HK2LrzYpPhN8PonEiwJQhd1kJi6DEdR2K+jzw
	 OBuUGH//mf4k544iYe1VY4a5vC/GfhcQ9++coNaATQuX38FWglMYZyaSi9nHiQgL3knnp
	 BwH2sucjBN7AXLXlxqdH1kQs5/d/nglVYw3W4VZOY4TNGtYs0gBdE3I7BR4IT02LH9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797218242;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=3CDYSSOB1cTrmiBSRr/0AtCLz4VnXR9TTI6fmyElM9I=;
	b=w50je7t7V3ljAbweKcfZHSBQRl8iD0BiSGFi+OfReRtQg4Mxs90v1e8BcT9FEvjoNY/2
	 Q7+YInWODDSXrJUuiEAyrMOeQV8cEgJ6RGF3y6MQSUdENeBRniK2F+7+jGNrpvwAeZX7j
	 vWa246Ub7s5kxJEBj0L4eSCQs0hcmsYYmmDKUlbzbTtCVcYjEXM+C5MtxGTVqfVK51yEU
	 tVD4XXw/azZZWqmbVjsO8P+4eP1ScCBa37jIUQUuH5R9PDr/Elb/mGeRT6xBNZxXN5eTu
	 S9mLBbtTZcCfQr3/xBo6nfMxCraarmc0cP2VMHpjSsfZNKkHQbBFISJrGU6vwZ7mR6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TqYVFq7Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AD56606A31D;
	Mon, 14 Dec 2026 03:17:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TqYVFq7Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACFAC1F00936;
	Mon, 14 Dec 2026 03:17:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797218241;
	bh=3CDYSSOB1cTrmiBSRr/0AtCLz4VnXR9TTI6fmyElM9I=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=TqYVFq7Q4eS1K2rCIZ8TZy51VA+oY+zSg4mj1L7cRzujtoWKH1B8exRjjM5D6aFT+
	 +CZanGh2ut2iOAsZcQJ9jk+xjuXCXd8OhNO/Jhh9/0Fsng6seh1/QyZTFYYdAjPkDY
	 s2S/Kqpng/myztobrNJKHLcwN5SdGTrkrZyQav0SSSw65D6Fg6sYyGLlLlqT5ZeUU7
	 RAAjNz/Geq1GnqSMV2YgntevhNJMoFxqLl9+iNfdmPlNE1sQBsezBXeNuL9boUAcW3
	 G14AOK57EDvOE4oxtCr3TAhfj37RW8rX4PqVmJSUbsUdlWhGTTNLRQ8rkIA+KyX5Xb
	 khaZ9Tz6zsefw==
Date: Mon, 14 Dec 2026 03:17:16 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Matti Vaittinen <matti.vaittinen@linux.dev>
Cc: Matti Vaittinen <mazziesaccount@gmail.com>, Matti Vaittinen
 <matti.vaittinen@fi.rohmeurope.com>, David Lechner <dlechner@baylibre.com>,
 Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko
 <andy@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski
 <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Rodrigo Alencar
 <rodrigo.alencar@analog.com>, Joshua Crofts <joshua.crofts1@gmail.com>, Kim
 Seer Paller <kimseer.paller@analog.com>, Ariana Lazar
 <ariana.lazar@microchip.com>, Janani Sunil <janani.sunil@analog.com>,
 Angelo Dureghello <adureghello@baylibre.com>, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/5] Support ROHM BD7971x family of DACs
Message-ID: <20261214031716.0b4ede95@jic23-hlaptop>
In-Reply-To: <cover.1796797097.git.mazziesaccount@gmail.com>
References: <cover.1796797097.git.mazziesaccount@gmail.com>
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

On Wed, 9 Dec 2026 08:29:07 +0200
Matti Vaittinen <matti.vaittinen@linux.dev> wrote:

> Support ROHM BD7971x family of DACs (and fix existing binding doc)
Applied the lot to the testing branch of iio.git.

That means they are now lined up for the 7.6 merge window.

I could split them up, but guessing no rush for the dt fixes.
Shout if you want me to jump through those hoops and send those
sooner.

Thanks,

Jonathan
