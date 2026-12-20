Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797771773;
	b=YBt+XlN3TQTZ+G0HagCAHM2mMmc8tmCPtjVDbDh8uRSyWrPIoskDEKfMfz6CU64cb2vB
	 3ReLBQtNL1Q/2yhXXOe3ucvdzDVvANmHYiLrHZscMbRNW2RGDLSsgeYf+tmQgzgKrsgT+
	 7tPjB4ZEl1phCzzo9dG5sNr8HcNFC0BZzCjodHXk53KjrvWPFMGwDCxGpdl4ou3v+VVhk
	 nI00KEAE37u9ZhMfSK4phiF201ZyoXTU4oe5MgtC6FGKRKN5QJFlYUmROMMxITusU9EnM
	 UwQrQYnA7J3xlYIPlH5MQWw09ROaZgWZ5kwNvHk755GomsAoqLh8TpO6fsu7Y6bswTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797771773;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=bFak4C1xNQ5klBigdpmIfjYDS9wmpSLItr2M/7vX4eY=;
	b=x8HjCNkqyWanm9BG3Vki99NDTRGTe7IxoFOGJRDL7dEv7OD5IjdNF/jUzfzp4bnzvsF4
	 C+bsnlsW8If8pvcZrKbo/K0+mQSMKRTyijO5lJG6trAXVcKzL8aOH9FS7ckoW9Yuxs/dI
	 nr9BOg6w8z3xGzZb8L3QkUPQKV1152XcHatKz+4292K/sOX7qmRi+dmhtJLc+39J6igY9
	 Kr/22Rgf6VT+gCm8cN7pKw2CcXVrvKkA2bf698cg/0Ym2j8RnwlASyrbAyfk9bs2+3rq/
	 UGumXGo8AUp4ex2FjecaZsCxQBkhj4wIir6+jkjekqqv71HJCR3HcUyGXWlpsdQFr7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rgqr3Qpo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07900606A31A;
	Sun, 20 Dec 2026 13:02:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rgqr3Qpo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 983651F000D9;
	Sun, 20 Dec 2026 13:02:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797771772;
	bh=bFak4C1xNQ5klBigdpmIfjYDS9wmpSLItr2M/7vX4eY=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Rgqr3QporWaA9hyACHpimY60t66dzx2gzKhVVX6myiK1HPGcKhZNFtLo3wh9+SF1i
	 rHtSsabO6259okAPHfteR4X3TFZbFoVNHTxUCw8Aj5B1OGfWQCk0c9rFnnAYhifPu8
	 eORmsrsx3OouNgCL8rPDXoMmbaOv5WPf6dRN9uLefXHPf+tOzBLpsNPoJQDsTy9ice
	 +VZ5jsF7tq/HjDE4poUpcMxl8u8UsPeVKUQXUSuNtybTADEa7KJl/FqhRO4gPZpVdM
	 kMrUK5b9/chkbINLYRNZtFnpmpxUhfFomvYzM/2jivyo5u5wLAoKKPIJTv3yG+T9PA
	 xUJPBQrqK0PjA==
Date: Sun, 20 Dec 2026 13:02:40 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Nicolas Ferre
 <nicolas.ferre@microchip.com>, Alexandre Belloni
 <alexandre.belloni@bootlin.com>, Claudiu Beznea <claudiu.beznea@tuxon.dev>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Maxime Ripard
 <mripard@kernel.org>, linux-iio@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, stable@vger.kernel.org, Joshua Crofts
 <crofts@kernel.org>, Andy Shevchenko <andriy.shevchenko@intel.com>
Subject: Re: [PATCH v7 00/10] iio: adc: at91_adc: cleanups and
 device-managed resources
Message-ID: <20261220130240.77a0ec79@jic23-hlaptop>
In-Reply-To: <20261220-at91-adc-v7-v7-0-9ef936d4e3d9@gmail.com>
References: <20261220-at91-adc-v7-v7-0-9ef936d4e3d9@gmail.com>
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

On Sun, 20 Dec 2026 14:21:14 +0200
Abdelnasser Hussein <abdelnasserhussein11@gmail.com> wrote:

> This series fixes a NULL pointer dereference when unregistering
> unpopulated triggers and continues with a set of cleanups that move the
> driver to firmware-agnostic property APIs and device-managed resources.
Series looks good to me. The question I had on the device properties
thing was more for my own interest than something that is strictly
necessary, though if you spin again for other feedback then add a note
on that. Anyhow, will leave it on list for a little while to give time
for other reviewers to take a final look.

Thanks,

Jonathan
